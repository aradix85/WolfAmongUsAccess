"""What is around on made-up things: the list and its names, spots, walking there, what is new, close-ups and books."""

import re
from pathlib import Path

import pytest

from conftest import Mod

SEEN = 24  # frames in which the mod is sure that he is free and has looked around


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.told_that_he_can_move()
    made.said()
    return made


def names(mod: Mod, *things: str) -> list[str]:
    """What the list calls these, from near to far. A thing is its agent, the word of the game, and its name by the
    makers when that is not the same."""
    made = [f"T[{i}] = THING({thing.split(', ')[0]}, 'x', 0, {i})" for i, thing in enumerate(things, 1)]
    for i, thing in enumerate(things, 1):
        _, word, name = thing.split(", ")
        made.append(f"T[{i}].mProps['Useable - Name'] = {name} WORD[{name}] = {word}")
    code = "T, WORD = {}, {}" + " ".join(made)
    mod.do(code + " Game_GetPopUpText = function(a) return WORD[a.mProps['Useable - Name']] end SCENE(table.unpack(T))")
    return [re.split(r", (?:close by|\d+ o'clock)", mod.press("pagedown")[-1])[0][1:] for _ in things]


def test_the_word_of_the_game_goes_first_and_then_the_makers_name_as_words(mod: Mod) -> None:
    assert names(
        mod,
        "'obj_couch', 'Couch', 'couch'",
        "'obj_wallLogical', '', 'crackedWall'",
        "'obj_wrist', 'crack', 'woodsmanWrist'",  # what he does is no name
        "'obj_maze', '', 'labyrinthStation'",
        "'obj_head', '', 'headPunch2'",
        "'obj_bed', '', 'bedStationFromCouch'",
    ) == ["Couch", "Cracked wall", "Woodsman wrist", "Maze of blocks", "Head punch", "Bed"]


def test_a_person_is_called_by_name_also_when_a_fight_calls_them_all_the_same(mod: Mod) -> None:
    code = """
        COMBAT = true
        local one, two = THING("Porgie", "", -1, 1), THING("JerseyDevil", "", 1, 1)
        for _, person in ipairs({ one, two }) do
          person.globals["character.prop"], person.mProps["Useable - Name"] = true, "goon"
        end
        SCENE(one, two)
    """
    assert mod.do(code, 14) == ["!1, Georgie. 2, Jersey."]


def test_of_two_with_one_word_the_makers_name_tells_which(mod: Mod) -> None:
    assert names(
        mod,
        "'obj_door1', 'Door', 'door3B'",
        "'obj_door2', 'Door', 'door3C'",
        "'obj_chest', 'Display Case', 'treasureChest'",
        "'obj_case', 'Display Case', 'leftCase'",
        "'obj_sink', 'Sink', 'sink'",
        "'obj_pocket1', 'Pocket', 'pocket1'",
        "'obj_pocket2', 'Pocket', 'pocket2'",
    ) == ["Door 3B", "Door 3C", "Display Case, treasure chest", "Left case", "Sink", "Pocket 1", "Pocket 2"]


ROOM = """
    DESK = THING("obj_desk", "Desk", 0, 5, { verbs = { South = "Open", North = "Examine" } })
    SHIP = THING("obj_ship", "Ship", 3, 0) SHIP.pos.y, SHIP.from = 12, Vector(7, 0, 20)
    LAMP = THING("obj_lamp", "Lamp", 1, 0) LAMP.pos.y = 7
    SET = THING("obj_mirror", "Mirror", 1, 0) SET.pos.y, SET.from = -60, Vector(10, 0, 20)
    FLOORS = { 7, 0 }
    WALLED = THING("obj_wall", "Wall", 0, 1, { silent = true })
    OFF = THING("obj_off", "Off", 0, 1) OFF.mProps["Game Selectable"] = false
    SCENE(DESK, SHIP, LAMP, SET, WALLED, OFF)
"""


def test_the_list_has_what_does_something_and_is_not_on_another_floor(mod: Mod) -> None:
    mod.do(ROOM)
    assert mod.press("pagedown") == ["!Desk, 12 o'clock, 5 meters, 1 of 2. 1 Open, 2 Examine"]
    assert mod.press("pagedown") == [
        "!Ship, 3 o'clock, 12 meters, 2 of 2. Examine"
    ]  # high up, and used from his own floor
    assert mod.press("pagedown") == ["!Desk, 12 o'clock, 5 meters, 1 of 2. 1 Open, 2 Examine"]
    assert mod.press("home") == ["!Desk, 12 o'clock, 5 meters, 1 of 2. 1 Open, 2 Examine"]
    assert mod.faults() == ""


def test_nothing_there_and_what_went_away_is_said(mod: Mod) -> None:
    mod.do('CHAIR = THING("obj_chair", "Chair", 0, 2) SCENE(CHAIR)')
    assert mod.press("backspace") == ["!Page Down chooses something first."]
    assert mod.press("enter") == []
    mod.press("pagedown")
    mod.do("CHAIR.hidden = true", 70)
    assert mod.press("enter") == ["!It is no longer there."]
    assert mod.press("pagedown") == ["!Nothing nearby."]


SPOTS = """
    for _, node in ipairs({ "cs_water", "cs_far", "bg_steam", "logic_things", "trigger_lights", "insideRoom" }) do
      NODES[node] = true
    end
    SILENT.insideRoom, SILENT.logic_things = true, true
    SPOTS = {
      SPOT("trigger_dialog_inRoom", "insideRoom", 0, 2),
      SPOT("trigger_dialog_afterWater", "cs_water", 0, 3), SPOT("trigger_dialog_deepWater", "cs_water", 0, 6),
      SPOT("trigger_dialog_shedDoor", "cs_far", 0, 8), SPOT("trigger_old", "cs_gone", 0, 1),
      SPOT("trigger_steam", "bg_steam", 0, 1), SPOT("trigger_dialog_backstageUsables", "logic_things", 0, 9),
      SPOT("trigger_dialog_kitchen", "trigger_lights", 0, 1),
    }
    SCENE()
"""


def test_a_spot_is_offered_when_walking_into_it_does_something_and_each_once(mod: Mod) -> None:
    mod.do(SPOTS)
    assert mod.press("pagedown") == ["!Room, 12 o'clock, 3 meters, 1 of 3"]
    assert mod.press("pagedown") == ["!Way on, 12 o'clock, 8 meters, 2 of 3"]
    assert mod.press("pagedown") == ["!Backstage, 12 o'clock, 9 meters, 3 of 3"]
    mod.do("PLAYED.cs_water, PLAYED.logic_things = true, true", 70)
    assert mod.press("pagedown") == ["!Way on, 12 o'clock, 8 meters, 1 of 2"]  # a scene that was played, and no scene
    mod.do("GROUND = -2", 70)  # the ground he can walk on ends two metres before each: closed
    assert mod.press("pagedown") == ["!Nothing nearby."]
    mod.do("GROUND = 0 Callback_OnNavigate:Add(print)", 70)
    assert mod.press("pagedown") == ["!Nothing nearby."]  # he walks by himself


def test_what_is_high_up_or_on_another_floor_or_switched_off(mod: Mod) -> None:
    mod.do("""
        FLOORS = { 0, 7 }
        KNIGHT = THING("obj_knight", "Knight", 0, 9) KNIGHT.pos.y = 4.5 -- nothing to stand on within two metres of it
        NODES.cs_up, NODES.cs_off, NODES.cs_here = true, true, true
        SPOTS = {
          SPOT("trigger_up", "cs_up", 0, 1), SPOT("trigger_off", "cs_off", 0, 1), SPOT("trigger_here", "cs_here", 0, 1),
        }
        SPOTS[1].pos.y = 7
        SPOTS[2].mProps["Trigger Enabled"] = false
        SCENE(KNIGHT)
    """)
    assert mod.press("pagedown") == ["!Way on, close by, 1 of 2"]
    assert mod.press("pagedown") == ["!Knight, out of reach, 12 o'clock, 10 meters, 2 of 2. Examine"]


def test_a_way_that_opens_is_told_each_time_and_another_spot_that_does_the_same_is_not(mod: Mod) -> None:
    mod.do(SPOTS, SEEN)
    away = "PLAYER.pos = Vector(10, 0, 26)"  # now the other spot with the water is the nearest
    assert mod.do(away, SEEN) == []
    assert mod.do("SPOTS[4].mProps['Trigger Enabled'] = false", SEEN) == []
    assert mod.do("SPOTS[4].mProps['Trigger Enabled'] = true", SEEN) == ["New: Way on, 12 o'clock, 2 meters"]
    assert mod.do("WALKS, MODE = false, eModeCloseUp", SEEN) == ["Close-up. Backspace to leave."]
    assert mod.do("WALKS, MODE = true, eModeNavigate", SEEN) == []


def test_a_spot_behind_a_closed_door_is_there_when_the_door_opens(mod: Mod) -> None:
    mod.do(
        """
        NODES.cs_near, NODES.cs_far, SHUT = true, true, 34
        SPOTS = {
          SPOT("trigger_dialog_unlockCloset", "cs_near", 0, 12), SPOT("trigger_dialog_window", "cs_far", 0, 16),
        }
        SCENE()
    """,
        SEEN,
    )
    assert mod.press("pagedown") == ["!Closet, 12 o'clock, 12 meters, 1 of 1"]
    mod.press("backspace")
    assert mod.do("SHUT = nil", 1) == []
    assert mod.press("pagedown")[0].endswith(" 1 of 1")  # while he walks it is not asked: that would stop him
    assert mod.do("", 60) == ["!Arrived: closet.", "New: Place by the window, 12 o'clock, 4 meters"]


def test_in_a_scene_and_in_a_menu_the_list_is_silent(mod: Mod) -> None:
    mod.do(
        'BIRD = THING("obj_bird", "Bird", 0, 3) SCENE(THING("obj_door", "Door", 0, 1), BIRD) BIRD.hidden = true', SEEN
    )
    mod.do("MODE = eModeMenu BIRD.hidden = false", 60)
    assert mod.press("pagedown") == []
    assert mod.do("MODE = eModeCutscene") + mod.press("pagedown") == []
    assert mod.do("MODE = eModeNavigate COMBAT = true WALKS = true", 8) == []


def test_a_close_up_has_a_list_of_its_own_at_once(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_door", "Door", 0, 1), THING("obj_far", "Far", 9, 1, { screen = "offscreen" }))', SEEN)
    mod.press("pagedown")
    mod.do("WALKS, MODE = false, eModeCloseUp", 2)
    assert mod.press("pagedown")[0] == "!Door, 1 of 1. Examine"


def test_backspace_walks_there_and_says_what_can_be_done(mod: Mod) -> None:
    mod.do(ROOM)
    assert (
        mod.lua.eval('WalkBoxesPosOnWalkBoxes(Vector(0, 1, 5), 0, "ground").y') == 0
    )  # the game itself, on two floors
    mod.press("pagedown")
    assert mod.press("backspace") == ["!Walking to Desk, 5 meters."]
    assert mod.do("", 20) == ["!Arrived: Desk. 1 Open, 2 Examine"]
    assert mod.lua.eval("PLAYER.pos.y") == 0
    assert mod.list("USED") == []
    mod.press("pagedown")
    mod.do("WALL = true")
    mod.press("backspace")
    assert mod.do("", 80) == ["!Stopped. Ship: 5 o'clock, 6 meters. Examine"]
    assert mod.faults() == ""


def test_a_thing_far_from_where_he_can_stand_is_not_reached(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_knight", "Knight", 0, 9))')
    mod.press("pagedown")
    mod.do("WalkBoxesPosOnWalkBoxes = function(at) return Vector(at.x, 0, math.min(at.z, 22)) end")
    assert mod.press("backspace") == [
        "!Walking to Knight, 9 meters.",
        "!Stopped. Knight: 12 o'clock, 7 meters. Examine",
    ]


def test_a_movement_key_or_a_scene_ends_the_walk(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("backspace")
    assert mod.do("MOVING = true Navigate_OnButtonUp()") == ["!Walk interrupted."]
    mod.do("MOVING, WALL = false, true")
    mod.press("backspace")
    assert mod.do("MODE, POINTER = eModeMenu, false PathAgentStop()") == []
    assert mod.do("MODE, POINTER = eModeNavigate, true", 20) == ["Walk interrupted."]
    mod.press("backspace")
    assert mod.do("MODE, POINTER = eModeCutscene, false PathAgentStop()", 20) == []


def test_using_something_on_the_way_takes_the_place_of_the_walk(mod: Mod) -> None:
    mod.do(ROOM)
    mod.press("pagedown")
    mod.press("backspace")
    assert mod.press("enter") == ["!Open."]
    assert mod.do("", 40) == []
    assert mod.list("USED") == ["obj_desk South"]


def test_where_he_cannot_walk_backspace_says_so(mod: Mod) -> None:
    mod.do(ROOM + "WALKS = false")
    assert mod.press("backspace") == ["!Cannot leave for now."]


def test_a_spot_that_the_game_does_not_notice_is_run_once(mod: Mod) -> None:
    mod.do(SPOTS)
    mod.press("pagedown")
    assert mod.press("enter") + mod.do("", 40) == [
        "!Walking to room, 3 meters.",
        "!Arrived: room.",
    ]
    assert mod.list("DONE") == ["trigger_dialog_afterWater"]
    mod.press("pagedown")
    mod.press("backspace")
    mod.do("SPOTS[4].mDialogID = 99", 60)  # the game ran it on the way
    assert mod.list("DONE") == ["trigger_dialog_afterWater"]


def test_a_spot_that_he_left_again_is_not_run(mod: Mod) -> None:
    mod.do(SPOTS)
    mod.press("pagedown")
    mod.press("backspace")
    mod.do("", 4)
    mod.do("PLAYER.pos = Vector(50, 0, 20)", 40)
    assert mod.list("DONE") == []


def test_what_appears_is_told_and_becomes_the_chosen_one_when_it_came_from_that(mod: Mod) -> None:
    mod.do('WINDOW, MARKS = THING("obj_window", "Window", 0, 1), THING("obj_marks", "Marks", 0, 2) MARKS.hidden = true')
    mod.do('BIRD, BELL = THING("obj_bird", "Bird", 0, 3), THING("obj_bell", "Bell", 0, 4) BIRD.hidden = true')
    assert mod.do("BELL.hidden = true SCENE(WINDOW, MARKS, BIRD, BELL)", SEEN) == []  # a room is no news
    mod.press("pagedown")
    assert mod.do("BIRD.hidden, BELL.hidden = false, false", SEEN) == [
        "New: Bird, 12 o'clock, 3 meters. Examine",
        "And one more new thing.",
    ]
    assert mod.press("home") == ["!Window, close by, 1 of 3. Examine"]
    mod.press("enter")
    assert mod.do("MARKS.hidden = false", SEEN) == ["New: Marks, 12 o'clock, 2 meters. Examine"]
    assert mod.press("home") == ["!Marks, 12 o'clock, 2 meters, 2 of 4. Examine"]
    assert mod.do("MARKS.hidden = true", SEEN) + mod.do("MARKS.hidden = false", SEEN) == []  # known by now
    mod.do('CAT = THING("obj_cat", "Cat", 0, 5) CAT.hidden = true SCENE(WINDOW, MARKS, BIRD, BELL, CAT)')
    mod.do("", SEEN)
    assert mod.do("CAT.hidden = false", SEEN) == ["New: Cat, 12 o'clock, 5 meters. Examine"]
    assert mod.press("home") == ["!Marks, 12 o'clock, 2 meters, 2 of 5. Examine"]  # that did not come from using them


def test_a_whole_room_that_opens_up_is_news_and_a_moment_to_choose_is_not_told_twice(mod: Mod) -> None:
    mod.do('BUST = THING("obj_bust", "Bust", 0, 2) HALL = THING("obj_hall", "Hall", 0, 1) SCENE(HALL)', SEEN)
    assert mod.do("SCENE(BUST)", SEEN) == ["New: Bust, 12 o'clock, 2 meters. Examine"]
    code = 'WALKS = false SCENE(THING("obj_closet", "Closet", -2, 5), THING("obj_window", "Window", 2, 5))'
    assert mod.do(code, 40) == ["!1, Closet. 2, Window."]


def test_a_new_verb_of_what_is_chosen_is_told(mod: Mod) -> None:
    mod.do('MOUTH = THING("obj_mouth", "Mouth", 0, 1) SCENE(MOUTH)', SEEN)
    mod.press("pagedown")
    assert mod.do('MOUTH.verbs = { South = "Take", North = "Examine" }', SEEN) == ["Mouth. 1 Take, 2 Examine"]
    assert mod.do("", SEEN) == []
    assert mod.press("3") == ["!There is no such action."]


def test_a_fight_makes_him_forget_what_was_chosen(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_door", "Door", 0, 1))', SEEN)
    mod.press("pagedown")
    mod.do("MODE = eModeAction")
    mod.do("MODE = eModeNavigate", SEEN)
    assert mod.press("enter") == []
    assert mod.list("USED") == []


def test_a_close_up_is_told_once_and_backspace_leaves_it(mod: Mod) -> None:
    mod.do('BAG = THING("obj_bag", "Bag", 0, 1) BAG.hidden = true SCENE(THING("obj_door", "Door", 0, 1), BAG)', SEEN)
    assert mod.do("BAG.hidden, WALKS, MODE = false, false, eModeCloseUp", SEEN) == [
        "Close-up: Door, Bag. Backspace to leave."  # and the bag is no news after that
    ]
    assert mod.do("MODE = eModeCutscene") + mod.do("MODE = eModeCloseUp", SEEN) == []
    assert mod.do("CAMERA.name = 'camera2'", SEEN) == ["Close-up: Door, Bag. Backspace to leave."]
    mod.press("backspace")
    assert mod.lua.eval("MODE == eModeNavigate")
    mod.do("", SEEN)
    assert mod.do("LEAVES, WALKS, MODE = false, false, eModeCloseUp", SEEN) == ["Close-up: Door, Bag."]
    assert mod.press("backspace") == ["!Cannot leave for now."]
    mod.do("WALKS, MODE = true, eModeNavigate", SEEN)
    assert mod.do("MODE = eModeCloseUp", SEEN) == [
        "Close-up: Door, Bag."
    ]  # after a fight the game can think that he walks


@pytest.mark.parametrize("own", [True, False])
def test_a_book_tells_its_pages(mod: Mod, own: bool) -> None:
    if own:  # the book of symbols, which has no script of the game's own
        mod.do('function TURN(to) LOGIC["2BusinessOffice - Book Page"] = to end')
    else:
        mod.do("""
            local mCurrentPage, mMaxPages = 1, 4
            function bookStart() return mCurrentPage, mMaxPages end
            function TURN(to) mCurrentPage = to end
        """)
    mod.do('TURN(0) ACTIVE["ui_hud_book.scene"] = true' if own else "")  # the page comes a moment after the book
    assert mod.do('TURN(1) ACTIVE["ui_hud_book.scene"] = true') == [
        "Book, 4 pages. Page 1. Left and right arrows turn the pages."
    ]
    assert mod.do("TURN(2)") == ["Page 2 of 4."]
    assert mod.do('ACTIVE["ui_hud_book.scene"] = false') == ["The book is closed."]
