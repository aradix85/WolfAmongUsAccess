// Hands what the mod says to NVDA, speech and braille in one.
//
// The mod (speech.lua) has the game start this program, with its first words behind the name, and writes to its pipe: a
// line for each text, in UTF-8. One that begins with "!" goes in the place of what is being said. One that begins with
// "+" waits until NVDA is silent: else it would push a text off the braille display that is still being spoken. The
// program has no window.
//
// It ends with the game and never before it: when a program that the game started ends after the Lua state that started
// it, the game stops with a fault. So whatever goes wrong here, it waits; without NVDA's client it reads on in silence,
// for a pipe that nobody reads would hold the game up.
//
// The pipe is called after the program's file. A test runs a copy with another name, beside a client of its own, and so
// stays out of a game that is being played.
#include <windows.h>
// This one rests on it.
#include <tlhelp32.h>

#include <chrono>
#include <condition_variable>
#include <deque>
#include <filesystem>
#include <format>
#include <fstream>
#include <functional>
#include <mutex>
#include <string>
#include <string_view>
#include <thread>
#include <utility>

namespace {

using namespace std::chrono_literals;
using Clock = std::chrono::steady_clock;

constexpr auto ASK_AGAIN = 20ms;   // how often NVDA is asked whether it still speaks, while a text waits for that
constexpr auto BEGINS_IN = 200ms;  // NVDA takes a text at once and begins to speak it a moment later
constexpr DWORD PIPE_BYTES = 65536;
constexpr DWORD READ_BYTES = 4096;

struct Text {
  bool replaces;
  std::wstring words;
};

// NVDA, through its controller client. What it answers goes to nvda.log when that changes: 0 is taken, -1 is NVDA in
// sleep mode, 1722 is no NVDA.
class Nvda {
 public:
  explicit Nvda(const std::filesystem::path& folder) : log_(folder / "nvda.log") {
    client_ = LoadLibraryW((folder / "nvdaControllerClient.dll").c_str());
    if (client_ == nullptr) {
      note(std::format("nvdaControllerClient.dll does not load: {}", GetLastError()));
      return;
    }
    find(cancel_, "nvdaController_cancelSpeech");
    find(speak_, "nvdaController_speakText");
    find(braille_, "nvdaController_brailleMessage");
    find(isSpeaking_, "nvdaController_isSpeaking");
  }

  void say(const Text& text) {
    if (client_ == nullptr) {
      return;
    }
    if (text.replaces) {
      cancel_();
    }
    const auto spoken = static_cast<int>(speak_(text.words.c_str()));
    const auto shown = static_cast<int>(braille_(text.words.c_str()));
    spokenAt_ = Clock::now();
    auto answer = std::format("NVDA answers {} to speech and {} to braille", spoken, shown);
    if (answer != answer_) {
      note(answer);
      answer_ = std::move(answer);
    }
  }

  // An NVDA from before 2026.3 cannot tell, and then counts as silent.
  [[nodiscard]] bool speaking() const {
    if (client_ == nullptr) {
      return false;
    }
    if (Clock::now() - spokenAt_ < BEGINS_IN) {
      return true;
    }
    boolean speaks = 0;
    return isSpeaking_(&speaks) == 0 && speaks != 0;
  }

 private:
  template <typename Function>
  void find(Function& function, const char* name) {
    function = reinterpret_cast<Function>(GetProcAddress(client_, name));
  }

  void note(std::string_view what) {
    SYSTEMTIME now;
    GetLocalTime(&now);
    log_ << std::format("{:02}:{:02}:{:02} {}", now.wHour, now.wMinute, now.wSecond, what) << "\n" << std::flush;
  }

  HMODULE client_ = nullptr;
  error_status_t(__stdcall* cancel_)() = nullptr;
  error_status_t(__stdcall* speak_)(const wchar_t*) = nullptr;
  error_status_t(__stdcall* braille_)(const wchar_t*) = nullptr;
  error_status_t(__stdcall* isSpeaking_)(boolean*) = nullptr;
  std::ofstream log_;
  std::string answer_;
  Clock::time_point spokenAt_;
};

// The texts that are still to be said, in their order.
class Queue {
 public:
  void add(Text text) {
    {
      const std::scoped_lock lock(mutex_);
      if (text.replaces) {
        waiting_.clear();
      }
      waiting_.push_back(std::move(text));
    }
    arrived_.notify_one();
  }

  // The next text, when it may be said. Only one thread takes them, so what waits can change here but not run out.
  Text next(const Nvda& nvda) {
    std::unique_lock lock(mutex_);
    arrived_.wait(lock, [this] { return !waiting_.empty(); });
    while (!waiting_.front().replaces) {
      lock.unlock();  // NVDA can hang, and the game must be able to go on writing
      const bool speaking = nvda.speaking();
      lock.lock();
      if (!speaking) {
        break;
      }
      arrived_.wait_for(lock, ASK_AGAIN);
    }
    Text text = std::move(waiting_.front());
    waiting_.pop_front();
    return text;
  }

 private:
  std::mutex mutex_;
  std::condition_variable arrived_;
  std::deque<Text> waiting_;
};

std::filesystem::path ownPath() {
  std::wstring path(MAX_PATH, L'\0');
  DWORD length = 0;
  while ((length = GetModuleFileNameW(nullptr, path.data(), static_cast<DWORD>(path.size()))) == path.size()) {
    path.resize(path.size() * 2);
  }
  path.resize(length);
  return path;
}

std::wstring wide(std::string_view text) {
  const int bytes = static_cast<int>(text.size());
  std::wstring words(MultiByteToWideChar(CP_UTF8, 0, text.data(), bytes, nullptr, 0), L'\0');
  MultiByteToWideChar(CP_UTF8, 0, text.data(), bytes, words.data(), static_cast<int>(words.size()));
  return words;
}

HANDLE openPipe(const std::wstring& name, DWORD more) {
  return CreateNamedPipeW(name.c_str(), PIPE_ACCESS_INBOUND | more,
                          PIPE_TYPE_BYTE | PIPE_WAIT | PIPE_REJECT_REMOTE_CLIENTS, PIPE_UNLIMITED_INSTANCES, 0,
                          PIPE_BYTES, 0, nullptr);
}

// Everything that one Lua state of the game writes, until it goes. Another program that the game starts meanwhile holds
// on to this end of the pipe too, and then it never goes: hence a thread for each.
void readAll(HANDLE pipe, Queue& queue) {
  std::string buffer(READ_BYTES, '\0');
  std::string text;
  DWORD count = 0;
  while (ReadFile(pipe, buffer.data(), READ_BYTES, &count, nullptr) != 0) {
    text.append(buffer, 0, count);
    for (size_t end = 0; (end = text.find('\n')) != std::string::npos; text.erase(0, end + 1)) {
      if (end > 1) {
        queue.add({.replaces = text.front() == '!', .words = wide(std::string_view(text).substr(1, end - 1))});
      }
    }
  }
  CloseHandle(pipe);
}

// Reads the pipe and has everything said, as long as the program runs.
void serve(const std::wstring& firstWords) {
  const auto program = ownPath();
  const std::wstring name = LR"(\\.\pipe\)" + program.stem().wstring();
  HANDLE pipe = openPipe(name, FILE_FLAG_FIRST_PIPE_INSTANCE);
  if (pipe == INVALID_HANDLE_VALUE) {
    return;  // another one does it already
  }
  Nvda nvda(program.parent_path());
  Queue queue;
  queue.add({.replaces = true, .words = firstWords});
  const std::jthread speaker([&] {
    for (;;) {
      nvda.say(queue.next(nvda));
    }
  });
  for (;;) {
    ConnectNamedPipe(pipe, nullptr);
    std::thread(readAll, pipe, std::ref(queue)).detach();
    pipe = openPipe(name, 0);  // for the next scene, which is a Lua state of its own
  }
}

// The process that started this one.
HANDLE parent() {
  HANDLE all = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  PROCESSENTRY32W process{};
  process.dwSize = sizeof(process);
  for (BOOL more = Process32FirstW(all, &process); more != 0 && process.th32ProcessID != GetCurrentProcessId();) {
    more = Process32NextW(all, &process);
  }
  CloseHandle(all);
  return OpenProcess(SYNCHRONIZE, FALSE, process.th32ParentProcessID);
}

}  // namespace

// NOLINTNEXTLINE(readability-non-const-parameter): Windows lays down what this looks like
int WINAPI wWinMain(HINSTANCE /*instance*/, HINSTANCE /*previous*/, PWSTR lpCmdLine, int /*show*/) {
  if (*lpCmdLine == L'\0') {
    return 0;  // started by hand: only the game gives it words
  }
  std::thread(serve, std::wstring(lpCmdLine)).detach();
  WaitForSingleObject(parent(), INFINITE);
  ExitProcess(0);
}
