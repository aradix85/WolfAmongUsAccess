// Stands in for NVDA's controller client: writes down in nvda.txt what it is asked, with the time in milliseconds, and
// is "speaking" from 50 to 400 ms after it got a text, unless that is cut off. NVDA itself hears nothing of it.
#include <windows.h>

#include <atomic>
#include <filesystem>
#include <fstream>
#include <string>

namespace {

constexpr ULONGLONG BEGINS = 50;
constexpr ULONGLONG ENDS = 400;
std::atomic<ULONGLONG> spokenAt = 0;

void note(const std::wstring& what, const wchar_t* text) {
  std::wstring path(MAX_PATH, L'\0');
  path.resize(GetModuleFileNameW(nullptr, path.data(), MAX_PATH));
  const std::wstring line = std::to_wstring(GetTickCount64()) + L"\t" + what + L"\t" + text + L"\n";
  std::string bytes(line.size() * 3, '\0');
  bytes.resize(WideCharToMultiByte(CP_UTF8, 0, line.c_str(), static_cast<int>(line.size()), bytes.data(),
                                   static_cast<int>(bytes.size()), nullptr, nullptr));
  std::ofstream(std::filesystem::path(path).parent_path() / "nvda.txt", std::ios::app) << bytes;
}

}  // namespace

extern "C" {

__declspec(dllexport) error_status_t __stdcall nvdaController_cancelSpeech() {
  spokenAt = 0;
  note(L"cancel", L"");
  return 0;
}

__declspec(dllexport) error_status_t __stdcall nvdaController_speakText(const wchar_t* text) {
  spokenAt = GetTickCount64();
  note(L"speak", text);
  return 0;
}

__declspec(dllexport) error_status_t __stdcall nvdaController_brailleMessage(const wchar_t* text) {
  note(L"braille", text);
  return 0;
}

__declspec(dllexport) error_status_t __stdcall nvdaController_isSpeaking(boolean* speaking) {
  const ULONGLONG since = GetTickCount64() - spokenAt;
  *speaking = since >= BEGINS && since < ENDS ? 1 : 0;
  return 0;
}
}
