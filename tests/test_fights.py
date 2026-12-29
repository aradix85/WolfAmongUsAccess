"""Fights and choices with arrows on made-up scenes: what is asked for, hammering, places, the cylinder, a defeat."""

from pathlib import Path

import pytest

from conftest import Mod


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.told_that_he_can_move()
    made.do("SCENE()")
    made.said()
    return made


ASK = 'PROMPTS = { { mProps = { ["%s Enabled"] = true } }, { mProps = { ["%s Enabled"] = true } } }'


def test_the_arrow_that_a_fight_asks_for_is_said_and_once_more(mod: Mod) -> None:
    assert mod.do(ASK % ("Move Left", "Attack Left"), 4) == ["!left"]  # a dodge and a blow on one key
    assert mod.lua.eval("SCALES[#SCALES]") == 0.75
    assert mod.do("", 20) == ["!left"]
    assert mod.do("", 20) == []
    assert mod.do(ASK % ("Attack Right", "Move Up"), 2) == ["!up, right"]
    assert mod.do("PROMPTS = {}", 20) == []
    assert mod.faults() == ""


def test_it_is_not_said_again_while_the_game_stands_still(mod: Mod) -> None:
    mod.do(ASK % ("Move Down", "Move Down"), 4)
    assert mod.do("MODE = eModeMenu", 40) == []
    assert mod.do("MODE = eModeAction", 2) == ["!down"]


def test_hammering_is_asked_for_and_it_is_said_when_it_is_won(mod: Mod) -> None:
    assert mod.do("MODE = eModeStruggle STRUGGLE = 0.3") == ["!Press Q fast!"]
    assert mod.do("STRUGGLE = 1.01") == []
    assert mod.do("MODE = eModeNavigate STRUGGLE = 0") == ["Done."]
    mod.do("MODE = eModeStruggle STRUGGLE = 0.8")
    assert mod.do("MODE = eModeNavigate STRUGGLE = 0") == []  # lost: the scene that follows tells it


def test_a_pause_is_said_and_that_it_is_over(mod: Mod) -> None:
    assert mod.do("MODE = eModePaused") == ["!Paused. Space resumes."]
    assert mod.do("MODE = eModeNavigate") == ["!Resumed."]
    assert mod.do("MODE = eModeMenu") == []  # a menu speaks for itself


@pytest.mark.parametrize(
    ("asks", "told"),
    [
        ("MODE = eModeAction " + ASK % ("Move Left", "Move Left"), "!left"),
        ("MODE = eModeStruggle STRUGGLE = 1.01", "!Press Q fast!"),
        ('ACTIVE["WallThrow.imap"] = true', "!Throw Beast: left. right."),
    ],
)
def test_what_a_fight_asks_for_is_told_anew_after_a_pause(mod: Mod, asks: str, told: str) -> None:
    assert mod.do(asks, 2) == [told]
    assert mod.do("BEFORE, MODE = MODE, eModePaused", 40) == ["!Paused. Space resumes."]
    assert mod.do("MODE = BEFORE", 2) == ["!Resumed.", told]


def test_a_last_blow_after_hammering_is_enough_to_say(mod: Mod) -> None:
    mod.do("MODE = eModeStruggle STRUGGLE = 1.01")
    assert mod.do("MODE = eModeAction " + ASK % ("Attack Left", "Attack Left"), 2) == ["!left"]


PLACES = """
    READY = READY ~= false
    MODE, ACTIVE["ui_hud_choice.scene"] = eModeChoice, true
    for side, words in pairs({ left = "DEE'S OFFICE", center = "CRANE'S APARTMENT", right = "HOLLY'S BAR" }) do
      local button = WIDGET("ui_hud_choice_mouse_button_" .. side, words)
      button.mProps["Button - Command"] = ("DONE[#DONE + 1] = %q"):format(side)
      button.hidden = not READY
      table.insert(AGENTS, button)
    end
"""


def test_places_to_go_are_told_by_the_arrow_that_leads_there_and_enter_takes_one(mod: Mod) -> None:
    told = (
        "Choose a place. Left arrow: DEE'S OFFICE. Up arrow: CRANE'S APARTMENT. Right arrow: HOLLY'S BAR. Then Enter."
    )
    assert mod.do(PLACES) == [told]
    assert mod.press("enter") == mod.press("home") == mod.press("f6") == ["!" + told]
    assert mod.press("up") == ["!CRANE'S APARTMENT"]
    assert mod.press("right") == ["!HOLLY'S BAR"]
    assert mod.press("enter") == ["!HOLLY'S BAR."]
    assert mod.list("DONE") == ["right"]
    assert mod.do("MODE = eModeCutscene") == []
    assert mod.press("left") == []


def test_two_places_have_no_arrow_up(mod: Mod) -> None:
    (told,) = mod.do(PLACES + 'AgentFind("ui_hud_choice_mouse_button_center").hidden = true')
    assert "Up" not in told
    assert mod.press("up") == []
    mod.do("PRESSED[68] = true")
    assert mod.do("PRESSED[68] = nil PRESSED[13] = true") == ["!HOLLY'S BAR."]  # D leans as well


def test_places_are_told_once_they_can_be_taken(mod: Mod) -> None:
    assert mod.do("READY = false" + PLACES, 40) == []
    assert mod.press("enter") == []
    (told,) = mod.do("for _, a in ipairs(AGENTS) do a.hidden = false end")
    assert told.startswith("Choose a place.")


ARROWS = """
    local mLeftDialog, mRightDialog, mUpDialog = %s
    function StreetChase_StartActionChoice() return mLeftDialog, mRightDialog, mUpDialog end
    ACTIVE["ActionChoice.imap"] = true
"""


@pytest.mark.parametrize(
    ("nodes", "told"),
    [
        ('"action_oneWayStreet", nil, "action_jumpOnTruck"', "left: one way street. up: jump on truck"),
        ('"action_dodgeLeft", "action_dodgeRight", nil', "left. right"),
    ],
)
def test_arrows_without_words_are_told_by_what_they_do(mod: Mod, nodes: str, told: str) -> None:
    assert mod.do(ARROWS % nodes) == [f"!Choice: {told}."]
    assert mod.lua.eval("SCALES[#SCALES]") == 0.35
    assert mod.do('ACTIVE["ActionChoice.imap"] = false') == []
    assert mod.faults() == ""


def test_a_side_to_throw_at_is_there_once(mod: Mod) -> None:
    assert mod.do('ACTIVE["WallThrow.imap"] = true') == ["!Throw Beast: left. right."]
    mod.do('ACTIVE["WallThrow.imap"] = false LOGIC["3OpenArmsFight - Beast Left Station Used"] = true')
    assert mod.do('ACTIVE["WallThrow.imap"] = true') == ["!Throw Beast: right."]


CYLINDER = """
    for i, face in ipairs({ 3, 1, 2, 4 }) do
      LOGIC["2CorpseInvestigation - Cylinder Face on Panel " .. i] = face
    end
    ACTIVE["WitchingWellGlamourCylinder.imap"] = true
"""


def test_the_cylinder_tells_the_ring_he_holds_and_how_many_are_right(mod: Mod) -> None:
    (told,) = mod.do(CYLINDER)
    assert told.startswith("Cylinder with four rings.")
    assert told.endswith("Ring 1, position 3. 1 of 4 in position 1.")
    right = "PLAY_PIECE('env_well_cylinderPanelRight_1fixed')"
    assert mod.do(right) == ["!Ring 2, position 1, correct. 1 of 4 in position 1."]
    assert mod.do("PLAY_PIECE('env_well_cylinderPanelLeft_1fixed')") == ["!Ring 4, position 4. 1 of 4 in position 1."]
    assert mod.do("PLAY_PIECE('env_well_logic_cylinderTwistClockwise_9')", 20) == [
        "!Ring 3, position 2. 1 of 4 in position 1."
    ]
    assert mod.press("home") == mod.press("f6") == ["!Ring 3, position 2. 1 of 4 in position 1."]
    mod.do('ACTIVE["WitchingWellGlamourCylinder.imap"] = false')
    assert mod.do(right) == []


def test_after_a_defeat_enter_finds_its_button_chosen(mod: Mod) -> None:
    code = """
        CHOICES = 0
        local button = WIDGET("ui_menu_gameover_button", "REPLAY FROM CHECKPOINT")
        function button:Select() self.mbSelected, CHOICES = true, CHOICES + 1 end
        table.insert(AGENTS, button)
        ACTIVE["Death.imap"] = true
    """
    mod.do(code)
    assert mod.lua.eval("CHOICES") == 1
