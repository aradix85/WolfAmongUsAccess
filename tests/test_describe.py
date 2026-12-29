"""Descriptions: each part at its time in the piece of animation, whatever the game does with that clock."""

import re
from pathlib import Path

import pytest

import mod as package
from conftest import Mod

TEXTS = """return {
  ["cs_plain"] = "He nods.",
  ["cs_walk"] = { { t = 0, text = "He gets up." }, { t = 2, text = "He walks." }, { t = 5, text = "He sits." } },
  ["cs_mirror"] = "A face.",
  ["101:cs_mirror"] = "Another face.",
}"""


@pytest.fixture
def mod(folder: Path) -> Mod:
    (folder / "WolfAccess" / "descriptions.lua").write_text(TEXTS, encoding="utf-8")
    made = Mod(folder)
    made.told_that_he_can_move()
    made.do("SCENE()")
    made.said()
    return made


def test_a_part_is_said_when_the_piece_has_come_that_far(mod: Mod) -> None:
    assert mod.do("PLAY_PIECE('cs_walk')", 60) == ["He gets up."]
    assert mod.do("PIECES[1].time = 1.9") == []
    assert mod.do("PIECES[1].time = 2") == ["He walks."]
    assert mod.do("PIECES[1].time = 5.1") == ["He sits."]
    assert mod.do("PLAY_PIECE('cs_walk')") == []  # once in a scene
    assert mod.faults() == ""


def test_a_stretch_that_the_game_skips_is_left_out(mod: Mod) -> None:
    mod.do("PLAY_PIECE('cs_walk')")
    assert mod.do("PIECES[1].time = 5") == ["He sits."]


def test_a_piece_that_ends_early_keeps_what_was_not_seen_to_itself(mod: Mod) -> None:
    mod.do("PLAY_PIECE('cs_walk') PIECES[1].time = 1.5")
    assert mod.do("PIECES[1].playing = false") == ["He walks."]
    assert mod.do("PIECES[1].playing, PIECES[1].time = true, 5") == []


def test_two_pieces_go_on_beside_each_other(mod: Mod) -> None:
    mod.do("PLAY_PIECE('cs_walk', 1)")
    assert mod.do("PLAY_PIECE('cs_plain', 2)") == ["He nods."]
    assert mod.do("PIECES[1].time = 2") == ["He walks."]


def test_a_piece_that_never_begins_is_let_go(mod: Mod) -> None:
    mod.do("PLAY_PIECE('cs_walk') PIECES[1] = nil", 60)
    assert mod.do("PIECES[1] = { time = 5, playing = true }") == []


def test_the_text_of_the_episode_goes_before_and_f3_silences_them(mod: Mod) -> None:
    assert mod.do("PLAY_PIECE('cs_mirror')") == ["Another face."]
    assert mod.do("PLAY_PIECE('cs_mirror')") == []
    mod.press("f3")
    assert mod.do("PLAY_PIECE('cs_plain')") == []


def test_every_description_has_its_times_in_order() -> None:
    text = package.files()["WolfAccess/descriptions.lua"].decode()
    rows = re.findall(r'^  \["([^"]+)"\] = (.+),$', text, re.M)
    assert len(rows) > 2000
    assert len({name for name, _ in rows}) == len(rows)
    for name, parts in rows:
        times = [float(time) for time in re.findall(r"\bt = ([\d.]+)", parts)]
        assert times == sorted(times), name
        assert bool(times) == parts.startswith("{"), name
        assert re.fullmatch(r"(\d+:)?\w+", name), name
