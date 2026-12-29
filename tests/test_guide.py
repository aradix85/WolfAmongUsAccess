"""The player's guide, README.md, beside the mod: a key that is new has a line there, and what it quotes is said.

Whether what it tells of a key is right, no test knows.
"""

import re
from collections.abc import Iterator
from typing import Any

from lupa import lua52

import mod

GUIDE = (mod.MOD.parent / "README.md").read_text(encoding="utf-8")
WORDS = {"pageup": "Page Up", "pagedown": "Page Down", **dict.fromkeys(("up", "down", "left", "right"), "Arrows")}
WORDS |= dict.fromkeys("1234", "1 to 4")
THE_GAMES_OWN = ("space", "q")  # the mod does not listen to them, and says what they do


def table(name: str) -> Any:
    return lua52.LuaRuntime(encoding="utf-8").execute((mod.MOD / "WolfAccess" / name).read_text(encoding="utf-8"))


def texts(value: Any) -> Iterator[str]:
    if isinstance(value, str):
        yield value
    elif lua52.lua_type(value) == "table":
        for one in value.values():
            yield from texts(one)


def test_every_key_of_the_mod_is_in_the_guide() -> None:
    lines = GUIDE.split("## Keys")[1].split("\n## ")[0]
    heads = " ".join([*re.findall(r"^- ([^:\n]+):", lines, re.MULTILINE), "Shift"])  # it stands behind what it changes
    names = [*table("keys.lua"), *THE_GAMES_OWN]
    assert [name for name in names if not re.search(rf"\b{WORDS.get(name, name.capitalize())}\b", heads)] == []


def test_what_the_guide_quotes_is_what_the_mod_says() -> None:
    own = [text for text in texts(table("strings.lua")) if re.search("[a-z]", re.sub(r"%[sd]", "", text))]
    said = [re.compile(re.sub(r"%[sd]", ".+", re.escape(text))) for text in own]
    quoted = re.findall(r'"([^"]+)"', GUIDE)
    assert quoted
    assert [text for text in quoted if not any(one.fullmatch(text) for one in said)] == []
