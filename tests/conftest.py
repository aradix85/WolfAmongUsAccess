"""The game without the game: the mod runs in Lua 5.2 on stand-ins for the engine (engine.lua)."""

from pathlib import Path

import pytest
from lupa import lua52

import mod

HERE = Path(__file__).parent


class Game:
    """One start of the game: first the files for resource sets, in the order of their names, then one Lua state."""

    speaker = False  # whether the program that speaks runs

    def __init__(self, folder: Path) -> None:
        self.path = folder
        starting = self.state()
        for path in sorted((folder / "Archives").glob("_resdesc_*.lua")):
            starting.execute(path.read_text(encoding="utf-8"))
        self.sets = list(starting.globals().SETS.values())
        self.scene()

    def scene(self) -> None:
        """The next scene or menu: a Lua state of its own. Each set has a Range.lua, and that of the first counts."""
        self.lua = self.state()
        self.lua.globals().SPEAKER = self.speaker
        self.lua.execute((self.path / "Archives" / self.sets[0] / "Range.lua").read_text(encoding="utf-8"))
        self.frames()
        self.speaker = self.lua.globals().SPEAKER

    @staticmethod
    def state() -> lua52.LuaRuntime:
        lua = lua52.LuaRuntime(encoding="utf-8")
        lua.execute((HERE / "engine.lua").read_text(encoding="utf-8"))
        return lua

    def frames(self, count: int = 3) -> None:
        for _ in range(count):
            self.lua.globals().FRAME()

    def sent(self) -> list[str]:
        return list(self.lua.globals().SENT.values())


KEYS = {
    "up": 38, "down": 40, "left": 37, "right": 39, "enter": 13, "escape": 27, "x": 88, "1": 49, "2": 50, "3": 51,
    "f3": 114, "f5": 116, "f6": 117, "pagedown": 34, "pageup": 33, "home": 36, "backspace": 8, "h": 72, "i": 73,
    "a": 65,
}  # fmt: skip


class Mod(Game):
    """The mod in a Lua state, a tester's hands on its keys and ears on its words."""

    speaker = True
    heard = 0  # how many texts of this scene the tester has heard

    def scene(self) -> None:
        super().scene()
        self.heard = 0

    def said(self) -> list[str]:
        """What was said since the last time: what cuts off with ! before it."""
        new = self.sent()[self.heard :]
        self.heard += len(new)
        return [text.removeprefix("+") for text in new]

    def do(self, code: str, frames: int = 8) -> list[str]:
        self.lua.execute(code)
        self.frames(frames)
        return self.said()

    def told_that_he_can_move(self) -> None:
        """That sentence comes in every scene, and only test_overview.py is about it."""
        self.lua.execute("""
            local add = WolfAccess.add
            WolfAccess.add = function(text)
              if not text:find("^Bigby can ") then add(text) end
            end
        """)

    def press(self, key: str) -> list[str]:
        return self.do(f"PRESSED[{KEYS[key]}] = true", 2) + self.do(f"PRESSED[{KEYS[key]}] = nil", 6)

    def list(self, name: str) -> list[str]:
        return list(self.lua.globals()[name].values())

    def faults(self) -> str:
        return "\n".join(line for line in self.log().splitlines() if "error" in line)

    def log(self) -> str:
        return (self.path / "WolfAccess" / "wolfaccess.log").read_text(encoding="utf-8")


@pytest.fixture
def folder(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Path:
    """A game folder with the mod in it."""
    mod.put(tmp_path, mod.files())
    monkeypatch.chdir(tmp_path)
    return tmp_path
