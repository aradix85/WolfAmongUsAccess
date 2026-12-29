"""Scenes on made-up things: what there is to hit, using, what a close-up shows, walks with one way, slow motion."""

from pathlib import Path

import pytest

from conftest import Mod

SEEN = 14  # frames in which the mod is sure of what there is


def paces(mod: Mod) -> list[float]:
    """How fast the mod let the game run, in the order in which it changed that."""
    return [float(scale) for scale in mod.list("SCALES")]


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.told_that_he_can_move()
    made.said()
    return made


FIGHT = """
    COMBAT = true
    BED, SHELF = THING("obj_bed", "Bed", -2, 5), THING("obj_shelf", "Shelf", 2, 3)
    SCENE(SHELF, BED)
"""


def test_all_there_is_to_hit_is_said_at_once_from_left_to_right_and_goes_by_number(mod: Mod) -> None:
    assert mod.do(FIGHT, SEEN) == ["!1, Bed. 2, Shelf."]
    assert paces(mod)[-1] == 0.35
    assert mod.press("enter") == ["!1, Bed. 2, Shelf."]  # which of the two is not for the mod to choose
    assert mod.list("USED") == []
    assert mod.press("2") == ["!Shelf"]
    assert mod.list("USED") == ["obj_shelf South"]
    assert mod.do("POINTER = false", 60) == []
    assert paces(mod)[-1] == 1
    assert mod.faults() == ""


def test_the_ones_to_hit_can_be_walked_through_as_well(mod: Mod) -> None:
    mod.do(FIGHT, SEEN)
    assert mod.press("pagedown") == ["!Bed"]
    assert mod.press("pagedown") == ["!Shelf"]
    assert mod.press("home") == ["!1, Bed. 2, Shelf."]
    assert mod.press("enter") == ["!Shelf"]
    assert mod.list("USED") == ["obj_shelf South"]


def test_one_to_hit_goes_with_enter(mod: Mod) -> None:
    assert mod.do('COMBAT = true SCENE(THING("obj_head", "Head", 0, 1))', SEEN) == ["!Head, Enter!"]
    assert paces(mod)[-1] == 0.75
    assert mod.press("enter") == ["!Head"]
    assert mod.list("USED") == ["obj_head South"]


def test_the_same_is_said_again_only_when_it_was_gone_for_a_while(mod: Mod) -> None:
    mod.do(FIGHT, SEEN)
    assert mod.do("POINTER = false", SEEN) + mod.do("POINTER = true", SEEN) == []
    assert mod.do("POINTER = false", 60) + mod.do("POINTER = true", SEEN) == ["!1, Bed. 2, Shelf."]


def test_two_with_one_name_are_told_apart_by_their_place(mod: Mod) -> None:
    code = 'COMBAT = true SCENE(THING("obj_case2", "Case", 3, 5), THING("obj_case1", "Case", -3, 5))'
    assert mod.do(code, SEEN) == ["!1, Case left. 2, Case right."]


def test_two_doors_are_told_apart_by_the_number_on_them(mod: Mod) -> None:
    code = """
        COMBAT = true
        ONE, TWO = THING("obj_door1", "door3C", 2, 5), THING("obj_door2", "door3B", -2, 5)
        Game_GetPopUpText = function() return "Door" end
        SCENE(ONE, TWO)
    """
    assert mod.do(code, SEEN) == ["!1, door 3B. 2, door 3C."]


def test_what_cannot_be_used_or_is_somewhere_else_is_no_target(mod: Mod) -> None:
    code = """
        COMBAT = true
        SCENE(
          THING("obj_a", "Generator", 5, 4, { screen = "offscreen" }), -- the camera turns to it
          THING("obj_b", "Door", 14, 2, { screen = "offscreen" }), -- the room around
          THING("obj_c", "Lamp", 0, 4, { silent = true }), -- nothing happens there
          THING("obj_d", "Wrist", 1, 4, { screen = "occlusion" })
        )
    """
    assert mod.do(code, SEEN) == ["!1, Wrist. 2, Generator."]


def test_before_a_fight_what_is_in_the_room_is_no_target_and_time_stays(mod: Mod) -> None:
    code = """
        COMBAT = true
        PHONE = THING("obj_phone", "Phone", 0, 1, { verbs = { South = "Look At" } })
        SCENE(PHONE)
    """
    assert mod.do(code, SEEN) == []
    assert paces(mod) == [1]
    assert mod.do('SCENE(PHONE, THING("obj_head", "Head", 1, 1, { blow = true }))', SEEN) == ["!Head, Enter!"]
    assert mod.do("WALKS = false", SEEN) == ["!1, Phone. 2, Head."]  # to throw


def test_outside_a_fight_things_without_a_verb_are_a_moment_too_unless_there_is_more(mod: Mod) -> None:
    code = """
        WALKS = false
        CLOSET, WINDOW = THING("obj_closet", "Closet", -2, 5), THING("obj_window", "Window", 2, 5)
        SCENE(CLOSET, WINDOW)
    """
    assert mod.do(code, SEEN) == ["!1, Closet. 2, Window."]
    assert paces(mod)[-1] == 0.35
    code = 'SCENE(CLOSET, THING("obj_cigar", "Cigar", 0, 1, { verbs = { South = "Use" } }))'
    assert mod.do(code, SEEN) == []  # time to look around: the list has them all
    assert mod.press("home") == ["!Cigar, 1 of 2. Use"]


def test_what_is_gone_or_hit_already_is_not_hit_again(mod: Mod) -> None:
    mod.do('COMBAT = true HEAD = THING("obj_head", "Head", 0, 1) SCENE(HEAD)', SEEN)
    mod.do("HEAD.hidden = true", 1)
    assert mod.do("PRESSED[13] = true", 1) + mod.do("PRESSED[13] = nil", 1) == []
    assert mod.list("USED") == []


def test_a_blow_while_the_pointer_is_gone_for_a_moment_lands_when_it_is_back(mod: Mod) -> None:
    mod.do('COMBAT = true SCENE(THING("obj_head", "Head", 0, 1))', SEEN)
    mod.do("POINTER = false", 1)
    assert mod.do("PRESSED[13] = true", 2) + mod.do("PRESSED[13] = nil", 1) == []
    assert mod.do("POINTER = true", 3) == ["!Head"]
    assert mod.list("USED") == ["obj_head South"]


def test_whom_to_chase_in_the_bar_is_a_choice_of_two(mod: Mod) -> None:
    code = """
        COMBAT, WALKS = true, false
        SCENE(
          THING("obj_woodsmanChoice", "Woodsman", 2, 5, { blow = true }),
          THING("obj_deeChoice", "Dee", -2, 5, { blow = true })
        )
    """
    assert mod.do(code, SEEN) == ["!1, Dee. 2, Woodsman."]
    assert mod.press("2") == ["!Woodsman"]
    assert mod.list("USED") == ["obj_woodsmanChoice South"]


def test_the_next_blow_to_the_same_thing_is_said(mod: Mod) -> None:
    mod.do('COMBAT = true HEAD = THING("obj_head", "Mary", 0, 1) SCENE(HEAD)', SEEN)
    code = """
        local before = Game_GetDialog
        Game_GetUseNodeName = function() return "use_second" end
        Game_GetDialog = function(node) return node == "use_second" and "dialog" or before(node) end
    """
    assert mod.do(code, SEEN) == ["!Mary, Enter!"]


def test_a_close_up_lists_what_its_camera_turns_to_and_not_the_room(mod: Mod) -> None:
    code = """
        WALKS = false
        local use = { South = "Look At" }
        SCENE(
          THING("obj_snow", "Snow", 0, 0.3, { verbs = use }),
          THING("obj_faith", "Faith", 0.4, 0.3, { verbs = use, screen = "offscreen" }),
          THING("obj_window", "Window", 0.5, 3, { verbs = use, screen = "offscreen" }),
          THING("obj_ship", "Ship", 4, 23, { verbs = use, screen = "offscreen" }),
          THING("obj_lamp", "Lamp", 1, 0.1, { verbs = use, screen = "offscreen" })
        )
        MODE = eModeCloseUp
    """
    assert mod.do(code, SEEN) == ["Close-up: Snow, Faith, Window. Backspace to leave."]
    assert mod.press("pagedown") == ["!Snow, 1 of 3. Look At"]
    assert mod.press("pagedown") == ["!Faith, 2 of 3. Look At"]
    assert mod.press("pagedown") == ["!Window, 3 of 3. Look At"]
    assert mod.do("COMBAT = true", SEEN) == []  # to look at, not to hit
    assert mod.faults() == ""


ROOM = """
    DESK = THING("obj_desk", "Desk", 0, 5, { far = 30, verbs = { South = "Open", North = "Examine" } })
    CHAIR = THING("obj_chair", "Chair", 0, 8, { far = 5 })
    SCENE(DESK, CHAIR)
"""


def test_using_walks_there_first_and_takes_the_verb_that_was_asked_for(mod: Mod) -> None:
    mod.do(ROOM)
    assert mod.press("pagedown") == ["!Desk, 12 o'clock, 5 meters, 1 of 2. 1 Open, 2 Examine"]
    assert mod.press("2") == ["!Examine."]
    assert mod.list("USED") == []
    mod.do("", 30)
    assert mod.list("USED") == ["obj_desk North"]


def test_a_second_enter_on_the_way_does_not_use_it_twice(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("enter")
    assert mod.press("enter") == []
    mod.do("", 60)
    assert mod.list("USED") == ["obj_desk South"]


def test_another_verb_on_the_way_takes_the_place_of_the_first(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("enter")
    assert mod.press("2") == ["!Examine."]
    mod.do("", 60)
    assert mod.list("USED") == ["obj_desk North"]


def test_a_step_short_of_it_is_near_enough(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_safe", "Safe", 0, 1, { short = true }))')
    mod.press("pagedown")
    assert mod.press("enter") == ["!Examine."]
    assert mod.list("USED") == ["obj_safe South"]


def test_he_steps_back_onto_the_ground_before_he_sets_off_unless_that_is_far(mod: Mod) -> None:
    mod.do(ROOM + "GROUND = 0.002")
    mod.press("pagedown")
    mod.press("enter")
    mod.do("", 40)
    assert mod.list("USED") == ["obj_desk South"]
    mod.do("GROUND = 3")
    assert mod.press("enter")[-1] == "!Nothing happens for now. Try something else."


def test_a_use_that_is_over_at_once_did_nothing(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_door", "Door", 0, 1, { lasts = 0 }))')
    mod.press("pagedown")
    enter = "PRESSED[13] = true"
    assert mod.do(enter, 30) == ["!Examine.", "Nothing happens for now. Try something else."]
    assert mod.do("PRESSED[13] = nil WALKS = false MODE = eModeCloseUp", SEEN) == [
        "Close-up: Door. Backspace to leave."
    ]
    assert mod.press("pagedown") == ["!Door, 1 of 1. Examine"]
    assert mod.do(enter, 30) == ["!Examine.", "Nothing happens for now. Try something else."]


def test_it_says_nothing_of_that_once_something_else_is_used(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_door", "Door", 0, 1, { lasts = 0 }), THING("obj_chair", "Chair", 0, 2, { far = 30 }))')
    mod.press("pagedown")
    mod.do("PRESSED[13] = true", 2)
    mod.do("PRESSED[13] = nil PRESSED[34] = true", 2)
    assert mod.do("PRESSED[34] = nil PRESSED[13] = true", 60) == ["!Examine."]
    assert mod.list("USED") == ["obj_door South", "obj_chair South"]


@pytest.mark.parametrize("key", ["enter", "backspace"])
@pytest.mark.parametrize(
    ("mode", "told", "over"), [("Menu", [], []), ("Paused", ["!Paused. Space resumes."], ["!Resumed."])]
)
def test_a_pause_ends_the_walk_and_that_is_told_when_it_is_over(
    mod: Mod, key: str, mode: str, told: list[str], over: list[str]
) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press(key)
    assert mod.do(f"MODE = eMode{mode} Navigate_OnButtonUp()", 60) == told
    assert mod.do("MODE = eModeNavigate", 60) == [*over, "Walk interrupted."]
    assert mod.list("USED") == []


def test_a_movement_key_on_the_way_leaves_the_thing_alone(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("enter")
    assert mod.do("Navigate_OnButtonUp()", 60) == ["!Walk interrupted."]
    assert mod.list("USED") == []


def test_another_thing_on_the_way_takes_the_place_of_the_first(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("enter")
    mod.press("pagedown")
    assert mod.press("enter") == ["!Examine."]
    mod.do("", 60)
    assert mod.list("USED") == ["obj_chair South"]


def test_what_cannot_be_reached_or_does_nothing_says_so(mod: Mod) -> None:
    mod.do('WALL_ = THING("obj_wall", "Wall", 0, 2, { far = 9 })')
    mod.do('SCENE(THING("obj_safe", "Safe", 0, 1, { blocked = true }), WALL_)')
    mod.press("pagedown")
    assert mod.press("enter") == ["!Examine.", "!There is no way to it now."]
    mod.press("pagedown")
    assert mod.press("enter") == ["!Examine."]
    assert mod.do("WALL_.silent = true", 20) == ["!Nothing happens for now. Try something else."]


def test_a_scene_that_takes_over_on_the_way_speaks_for_itself(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("enter")
    assert mod.do("MODE, POINTER = eModeCutscene, false Navigate_OnButtonUp()", 60) == []
    assert mod.list("USED") == []


def test_slow_motion_ends_with_the_scene_and_with_f5(mod: Mod, folder: Path) -> None:
    mod.do(FIGHT, SEEN)
    assert paces(Mod(folder)) == [1]  # the next Lua state puts the pace back that this one left
    mod.press("f5")
    assert paces(mod)[-1] == 1


def test_a_walk_with_one_way_is_told_and_backspace_walks_it(mod: Mod) -> None:
    mod.do("SCENE()")
    assert mod.do("ONE_WAY = true", SEEN) == ["!Only one way: hold Up, or Backspace."]
    assert mod.press("backspace") == []
    assert mod.list("DONE") == ["walked"]
    assert mod.do("MODE = eModePaused", SEEN) == ["!Paused. Space resumes."]
    assert mod.do("MODE = eModeNavigate", SEEN) == ["!Resumed.", "!Only one way: hold Up, or Backspace."]
    mod.do("ONE_WAY = false PLAYER.mProps['Chored Movement - Reverse Controls'] = true")
    assert mod.do("ONE_WAY = true", SEEN) == ["!Only one way: hold Down, or Backspace."]


def test_a_walk_with_one_way_is_told_again_on_request_and_after_a_long_scene(mod: Mod) -> None:
    told = "Only one way: hold Up, or Backspace."
    mod.do("SCENE()")
    assert mod.do("ONE_WAY = true", 24) == ["!" + told]
    assert mod.press("f6") == mod.press("home") == ["!" + told]
    assert mod.do("MODE = eModeCutscene", 120) + mod.do("MODE = eModeNavigate", 24) == [told]
    for frames in (0, 2, 6):  # a new one, that begins a moment after he is let go: once is enough
        mod.do("ONE_WAY = false MODE = eModeCutscene", 120)
        mod.do("MODE = eModeNavigate", frames)
        assert mod.do("ONE_WAY = true", 24) == ["!" + told]
    mod.do("ONE_WAY = false")
    assert mod.press("home") == ["!Nothing nearby."]


def test_an_arrow_that_the_game_draws_for_a_walk_is_told_once(mod: Mod) -> None:
    mod.do("SCENE()")
    draw = 'ActionUI_Set(true, {}, { "Move Up" })'
    assert mod.do(draw, SEEN) == ["!Hold Up to walk on."]
    assert mod.do(draw + " Callback_OnNavigate:Add(print)", SEEN) == ["!Bigby walks on his own. Hold Up to go faster."]
    assert mod.do(draw + " ONE_WAY = true", SEEN) == ["!Only one way: hold Up, or Backspace."]
    assert mod.do("PROMPTS = { {} } " + draw, SEEN) == []  # a dodge: the fights tell it
    assert mod.list("DONE") == ["arrow"] * 4


def test_the_meter_is_told_by_the_quarter_unless_it_flies(mod: Mod) -> None:
    code = """
        LEFT = 1
        METER = WIDGET("logic_panicMeter") table.insert(AGENTS, METER)
        local before = AgentGetProperty
        function AgentGetProperty(a, key) return a == "logic_panicMeter" and LEFT or before(a, key) end
        ACTIVE["ui_panicMeter.scene"] = true
    """
    assert mod.do(code, 120) == []
    assert mod.do("LEFT = 0.74", 120) == ["Time: three quarters left."]
    assert mod.do("LEFT = 0.5", 20) == ["Time: half left."]
    assert mod.do("LEFT = 0.2", 20) == []
