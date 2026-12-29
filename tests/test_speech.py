"""From the mod to NVDA: first what the mod does with the pipe, then the program behind it.

That is built anew and runs beside a stand-in for NVDA's client (nvda.cpp), which "speaks" a text from 50 to 400 ms
after it got it. NVDA itself hears nothing, and a game that is being played is left alone: the pipe is called after the
program's file, and each test has a name of its own.
"""

import os
import shutil
import subprocess
import sys
import threading
import time
from collections.abc import Callable, Iterator
from pathlib import Path
from typing import BinaryIO, NamedTuple

import pytest
from lupa import lua52

import build
from conftest import Game

pytestmark = pytest.mark.xdist_group("speech")  # one worker builds it, once


def test_the_mod_has_the_program_started_once(folder: Path) -> None:
    game = Game(folder)
    (command,) = game.lua.globals().STARTED.values()
    assert command.startswith(r"WolfAccess\nvda\WolfAccess.exe WolfAccess loaded.")
    game.scene()
    game.lua.execute('WolfAccess.add("The lobby.") WolfAccess.say("Couch.")')
    assert game.sent() == ["+The lobby.", "!Couch."]
    assert game.lua.eval("#STARTED") == 0


def test_what_was_said_before_the_program_is_there_goes_along_later(folder: Path) -> None:
    game = Game(folder)
    game.scene()  # one that found it running
    game.lua.execute('WolfAccess.say("Desk.") SPEAKER = false WolfAccess.say("Couch.") WolfAccess.add("New: door.")')
    assert game.lua.eval("#STARTED") == 1
    game.lua.execute("SENT = {}")  # the stand-in writes down what it refused too
    game.frames()
    assert game.sent() == ["!Couch.", "+New: door."]
    assert game.lua.eval("#STARTED") == 1
    assert "error" not in (folder / "WolfAccess" / "wolfaccess.log").read_text(encoding="utf-8")


def test_a_program_that_does_not_start_is_in_the_log(folder: Path) -> None:
    game = Game(folder)
    game.scene()
    game.lua.execute("SPEAKER, MISSING = false, true WolfAccess.say('Couch.') WolfAccess.say('Desk.')")
    game.frames()
    log = (folder / "WolfAccess" / "wolfaccess.log").read_text(encoding="utf-8")
    assert log.count("error:") == 1 and r"WolfAccess\nvda\WolfAccess.exe does not start" in log


class Asked(NamedTuple):
    at: int  # milliseconds
    what: str
    text: str


class Program:
    def __init__(self, folder: Path) -> None:
        (self.path,) = folder.glob("*.exe")
        self.command = f"{self.path} WolfAccess loaded."  # as the game does, without quotes
        self.process = subprocess.Popen(self.command)
        self.pipe = rf"\\.\pipe\{self.path.stem}"
        self.asked(0)

    @staticmethod
    def wait(until: Callable[[], bool]) -> None:
        deadline = time.time() + 5
        while not until():
            assert time.time() < deadline
            time.sleep(0.01)

    def open(self) -> BinaryIO:
        """As the Lua of a scene does."""
        return open(self.pipe, "wb", buffering=0)

    def asked(self, count: int) -> list[Asked]:
        """What NVDA was asked after the first words, once that is `count` things."""
        path, first = self.path.parent / "nvda.txt", 3
        self.wait(lambda: path.is_file() and path.read_bytes().count(b"\n") >= first + count)
        rows = [line.split("\t") for line in path.read_text(encoding="utf-8").splitlines()]
        assert [(what, text) for _, what, text in rows[:first]] == [
            ("cancel", ""),
            ("speak", "WolfAccess loaded."),
            ("braille", "WolfAccess loaded."),
        ]
        return [Asked(int(at), what, text) for at, what, text in rows[first:]]


@pytest.fixture(scope="module")
def built(tmp_path_factory: pytest.TempPathFactory) -> Path:
    folder = tmp_path_factory.mktemp("built")
    build.program(folder / "WolfAccess.exe", folder)
    build.compiled(Path(__file__).parent / "nvda.cpp", folder / "nvdaControllerClient.dll", folder, "/DLL")
    return folder


@pytest.fixture
def beside(built: Path, tmp_path: Path) -> Path:
    shutil.copy(built / "nvdaControllerClient.dll", tmp_path)
    shutil.copy(built / "WolfAccess.exe", tmp_path / f"WolfAccessTest{os.getpid()}{tmp_path.name}.exe")
    return tmp_path


@pytest.fixture
def program(beside: Path) -> Iterator[Program]:
    made = Program(beside)
    yield made
    made.process.kill()
    made.process.wait()


def test_the_mods_own_lua_is_heard_through_the_pipe(program: Program) -> None:
    lua = lua52.LuaRuntime(encoding="utf-8")
    lua.globals().NAME = program.pipe
    lua.execute("""
        local open = io.open
        io.open = function(_, mode) return open(NAME, mode) end
        local function nothing() end
        WA = { strings = { address = "" }, everyFrame = nothing, log = nothing, remember = nothing }
    """)
    source = (build.BASE / "mod" / "WolfAccess" / "speech.lua").read_text(encoding="utf-8")
    lua.globals().load(source)(lua.globals().WA)
    lua.execute("WA.add('Café.')")
    assert program.asked(2)[0].text == "Café."  # while the pipe is still open


def test_a_text_that_waits_its_turn_comes_when_nvda_is_silent_in_speech_and_braille(program: Program) -> None:
    with program.open() as pipe:
        pipe.write("+Café, 100%.\n+Snow — “hi”\n".encode())
        first, shown, second, after = program.asked(4)
    assert first[1:] == ("speak", "Café, 100%.") and shown[1:] == ("braille", "Café, 100%.")
    assert second[1:] == ("speak", "Snow — “hi”") and after[1:] == ("braille", "Snow — “hi”")
    assert 390 <= second.at - first.at < 600


def test_an_answer_to_a_key_cuts_off_what_is_said_and_what_waits(program: Program) -> None:
    with program.open() as pipe:
        pipe.write(b"+one\n+two\n+three\n")
        start = program.asked(2)[0].at
        pipe.write(b"!four\n+five\n")
        asked = program.asked(7)
    assert [(what, text) for _, what, text in asked if what != "braille"] == [
        ("speak", "one"),
        ("cancel", ""),
        ("speak", "four"),
        ("speak", "five"),
    ]
    assert asked[2].at - start < 200


def test_the_next_scene_goes_on_and_the_last_words_of_the_one_before_are_said(program: Program) -> None:
    for scene in range(3):  # each opens the pipe as soon as the one before has closed it
        with program.open() as pipe:
            pipe.write(b"+hal")
            pipe.write(b"f %d\n" % scene)
            program.asked(4 * scene + 2)
            pipe.write(b"+last %d\n" % scene)
    said = [text for _, what, text in program.asked(12) if what == "speak"]
    assert said == ["half 0", "last 0", "half 1", "last 1", "half 2", "last 2"]


def test_a_scene_is_heard_while_something_holds_the_pipe_of_the_one_before(program: Program) -> None:
    with program.open() as before:
        before.write(b"+one\n")
        program.asked(2)
        with program.open() as pipe:
            pipe.write(b"+two\n")
            assert program.asked(4)[2].text == "two"


def test_it_never_ends_before_the_game_which_would_stop_with_a_fault(program: Program) -> None:
    second = subprocess.Popen(program.command)
    (program.path.parent / "alone").mkdir()
    without_client = shutil.copy(program.path, program.path.parent / "alone" / f"{program.path.stem}Alone.exe")
    alone = subprocess.Popen(f"{without_client} WolfAccess loaded.")
    program.wait(lambda: f"{program.path.stem}Alone" in os.listdir(r"\\.\pipe"))  # to ask for the pipe itself opens it
    lines = b"+said to nobody, and the game is not held up\n" * 5000
    writer = threading.Thread(
        target=lambda: Path(rf"\\.\pipe\{program.path.stem}Alone").write_bytes(lines), daemon=True
    )
    writer.start()
    writer.join(5)
    assert not writer.is_alive()
    with pytest.raises(subprocess.TimeoutExpired):
        second.wait(0.5)
    with program.open() as pipe:  # and the second one keeps out of it
        pipe.write(b"!one\n")
        assert [text for _, what, text in program.asked(3) if what == "speak"] == ["one"]
    assert alone.poll() is None and program.process.poll() is None
    for one in (second, alone):
        one.kill()
        one.wait()
    assert "does not load: 126" in (Path(without_client).parent / "nvda.log").read_text(encoding="utf-8")


def test_it_ends_with_the_game(beside: Path) -> None:
    (path,) = beside.glob("*.exe")
    code = "import subprocess, sys; subprocess.Popen(sys.argv[1]); sys.stdin.read()"
    game = subprocess.Popen([sys.executable, "-c", code, f"{path} WolfAccess loaded."], stdin=subprocess.PIPE)
    Program.wait(lambda: path.stem in os.listdir(r"\\.\pipe"))
    game.communicate()
    Program.wait(lambda: path.stem not in os.listdir(r"\\.\pipe"))


def test_started_by_hand_it_leaves_at_once(beside: Path) -> None:
    (path,) = beside.glob("*.exe")
    assert subprocess.run([path], timeout=5).returncode == 0


def test_it_writes_down_what_nvda_answers_once(program: Program) -> None:
    with program.open() as pipe:
        pipe.write(b"!one\n")
        program.asked(3)
    log = (program.path.parent / "nvda.log").read_text(encoding="utf-8").splitlines()
    assert [line[9:] for line in log] == ["NVDA answers 0 to speech and 0 to braille"]
