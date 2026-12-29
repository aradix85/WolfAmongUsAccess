"""What the player asks for: all there is, searching a place, what was said before, how things stand."""

from pathlib import Path

import pytest

from conftest import Mod

SEEN = 24  # frames in which the mod is sure that he is free and has looked around

ROOM = """
    SNOW = THING("Snow", "Snow", -4, 4) SNOW.globals["character.prop"] = true
    DESK = THING("obj_desk", "Desk", 0, 5, { verbs = { South = "Open" } })
    LAMP = THING("obj_lamp", "Lamp", 0, -3, { seen = true })
    DOOR = THING("obj_frontDoor", "Front Door", 6, 0)
    CUP = THING("obj_cup", "Cup", 0, 1)
    NODES.cs_up = true
    SPOTS = { SPOT("trigger_dialog_goUpstairs", "cs_up", 0, 8) }
    SCENE(SNOW, DESK, LAMP, DOOR, CUP)
"""


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.said()
    return made


CUT, BACK, LONG = "MODE = eModeCutscene", "MODE = eModeNavigate", 120  # frames that are a long scene


def test_when_he_can_move_it_is_said_with_what_there_is_and_later_only_after_a_long_scene(mod: Mod) -> None:
    assert mod.do(ROOM, SEEN) == ["Bigby can move. 1 person, 3 things, 2 ways."]
    assert mod.do(CUT, 60) + mod.do(BACK, SEEN) == []
    assert mod.do(CUT, LONG) + mod.do(BACK, SEEN) == ["Bigby can move."]
    mod.do(CUT, 4)
    mod.do("MODE = eModeMenu", 200)  # a menu is no waiting
    assert mod.do(BACK, SEEN) == []
    mod.do(CUT, LONG)
    assert mod.do(BACK, 4) + mod.do(CUT, 4) == []  # for a moment only
    assert mod.faults() == ""


def test_in_a_fight_nobody_is_told_that_he_can_move(mod: Mod) -> None:
    mod.do('PAN = THING("obj_pan", "Pan", 0, 2, { verbs = { South = "Take" } }) SCENE(PAN)', SEEN)
    assert mod.do(CUT, LONG) + mod.do("COMBAT = true " + BACK, SEEN) == []
    assert mod.do(CUT, LONG) + mod.do("COMBAT = false " + BACK, SEEN) == ["Bigby can move."]


def test_what_is_new_after_a_long_scene_comes_after_that(mod: Mod) -> None:
    mod.do(ROOM + "CUP.hidden = true", SEEN)
    mod.do(CUT + " CUP.hidden = false", LONG)
    assert mod.do(BACK, SEEN) == ["Bigby can move.", "New: Cup, close by. Examine"]


def test_after_a_long_use_in_a_close_up_he_can_look_around_again(mod: Mod) -> None:
    mod.do('WALKS, MODE = false, eModeCloseUp SCENE(THING("obj_neck", "Neck", 0, 1)) MODE = eModeCloseUp', SEEN)
    assert mod.do(CUT, LONG) + mod.do("MODE = eModeCloseUp", SEEN) == ["Bigby can look around."]
    mod.do(CUT, LONG)
    assert mod.do("CAMERA.name, MODE = 'another', eModeCloseUp", 4) == []  # the game can let go again
    assert mod.do("", SEEN) == ["Close-up: Neck. Backspace to leave."]


@pytest.mark.parametrize(
    "begins", ["WALKS, MODE = false, eModeCloseUp", "ONE_WAY = true", "WALKS = false", "COMBAT = true"]
)
def test_a_scene_that_begins_with_something_else_still_tells_of_the_room(mod: Mod, begins: str) -> None:
    mod.do(ROOM + begins, SEEN)
    ends = "WALKS, MODE, ONE_WAY, COMBAT = true, eModeNavigate, false, false"
    told = ["Bigby can move. 1 person, 3 things, 2 ways."]
    assert mod.do(ends, 3) + mod.do(CUT, SEEN) == []  # for a moment between that and a scene
    assert mod.do(BACK, SEEN) == told


@pytest.mark.parametrize(
    ("code", "told"),
    [
        ("SCENE()", ["Bigby can move."]),
        ("SCENE() WALKS = false", []),
        ('WALKS = false SCENE(THING("obj_cup", "Cup", 0, 1, { verbs = { South = "Take" } }))',
         ["Bigby can look around. 1 thing."]),
        ('WALKS = false SCENE(THING("obj_cup", "Cup", 0, 1), THING("obj_pan", "Pan", 1, 1))', ["!1, Cup. 2, Pan."]),
        ("SCENE() Callback_OnNavigate:Add(print)", []),
        ("SCENE() WALKS, MODE = false, eModeCloseUp", ["Close-up. Backspace to leave."]),
    ],
)  # fmt: skip
def test_what_tells_of_itself_is_not_told_twice(mod: Mod, code: str, told: list[str]) -> None:
    assert mod.do(code, SEEN) == told


def test_f6_tells_all_there_is_in_groups_by_the_clock(mod: Mod) -> None:
    mod.do(ROOM, SEEN)
    assert mod.press("f6") == [
        "!People: Snow (11 o'clock, 6 meters). "
        "Ways: Front Door (3 o'clock, 6 meters), stairs up (12 o'clock, 8 meters). "
        "Things: Cup (close by), Desk (12 o'clock, 5 meters). Nothing new: Lamp (6 o'clock, 3 meters)."
    ]
    turned = "AgentGetForwardVec = function() return Vector(1, 0, 0) end"  # he looks to the left of where he did
    assert "Desk (3 o'clock, 5 meters)" in mod.do(turned + " PRESSED[117] = true")[0]
    mod.do("PRESSED[117] = nil MODE = eModeCloseUp WALKS = false", SEEN)
    assert mod.press("f6") == ["!People: Snow. Ways: Front Door. Things: Cup, Desk. Nothing new: Lamp."]
    assert mod.do("SCENE()") + mod.press("f6") == ["!Nothing nearby."]


@pytest.mark.parametrize(
    ("word", "way"), [("Room 204", True), ("Toad's Apartment", True), ("Gate Lock", False), ("Magic Mirror", False)]
)
def test_a_way_is_known_by_its_last_word(mod: Mod, word: str, way: bool) -> None:
    mod.do(f'SCENE(THING("obj_one", "{word}", 0, 1))', SEEN)
    assert mod.press("f6") == [f"!{'Ways' if way else 'Things'}: {word} (close by)."]


def test_what_has_nothing_new_is_said_so_in_the_list_also_when_it_has_more_than_one_verb(mod: Mod) -> None:
    code = """
        local verbs = { South = "Open", North = "Examine" }
        SAFE = THING("obj_safe", "Safe", 0, 2, { verbs = verbs, left = "North" })
        SCENE(SAFE)
    """
    mod.do(code, SEEN)
    assert mod.press("pagedown") == ["!Safe, 12 o'clock, 2 meters, 1 of 1. 1 Open, 2 Examine"]
    mod.do("PLAYED['verb obj_safeNorth'] = true")
    assert mod.press("home") == ["!Safe, nothing new, 12 o'clock, 2 meters, 1 of 1. 1 Open, 2 Examine"]


def test_what_only_opens_a_close_up_is_new_until_it_was_used(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_table", "Table", 0, 1)) SILENT.use_obj_table = true', SEEN)
    assert mod.press("x") == ["!Table, close by, 1 of 1. Examine"]
    mod.press("enter")
    mod.do("", SEEN)
    assert mod.press("home") == ["!Table, nothing new, close by, 1 of 1. Examine"]


def test_x_goes_to_each_thing_with_something_new_and_then_says_what_is_left(mod: Mod) -> None:
    mod.do(ROOM + "DOOR.hidden, SNOW.hidden = true, true", SEEN)
    assert mod.press("x") == ["!Cup, close by, 1 of 4. Examine. 1 more to search."]
    assert mod.press("x") + mod.do("", 20) == ["!Walking to Desk, 5 meters.", "!Arrived: Desk. Open"]
    mod.press("enter")
    assert mod.list("USED") == ["obj_desk South"]
    mod.do("PLAYED.use_obj_desk = true", 20)
    again = ["!1 thing still has something new. X goes there again."]
    assert mod.press("x") == again
    assert mod.press("x") + mod.do("", 20) == ["!Walking to Cup, 4 meters.", "!Arrived: Cup. Examine"]
    assert mod.press("x") == again
    mod.do("DOOR.hidden, PLAYED.use_obj_cup, PLAYED.use_obj_frontDoor = false, true, true")
    assert mod.press("x") == ["!Nothing left to search here. 2 ways."]
    assert mod.faults() == ""


def test_x_says_how_many_are_left_once_he_is_there_and_does_not_walk_to_where_he_stands(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_desk", "Desk", 0, 9), THING("obj_bed", "Bed", 0, 25))', SEEN)
    assert mod.press("x") + mod.do("", 20) == [
        "!Walking to Desk, 9 meters.",
        "!Arrived: Desk. Examine. 1 more to search.",
    ]
    code = 'WELL = THING("obj_well", "Well", 0, 16) WELL.from = PLAYER.pos SCENE(WELL)'  # a big one: its middle is far
    assert mod.do(code, SEEN) == ["New: Well, 12 o'clock, 7 meters. Examine"]
    assert mod.press("x") == ["!Well, 12 o'clock, 7 meters, 1 of 1. Examine"]


def test_x_leaves_alone_what_is_out_of_reach_or_past_a_spot(mod: Mod) -> None:
    code = """
        SHUT, NODES.cs_talk = 45, true
        SPOTS = { SPOT("trigger_dialog_cs_talkToSnow", "cs_talk", 0, 10) }
        SCENE(THING("obj_cup", "Cup", 0, 5), THING("obj_pan", "Pan", 9, 15), THING("obj_table", "Table", 0, 15),
          THING("obj_tomb", "Tomb", 9, 40))
    """
    mod.do(code, SEEN)
    assert mod.press("x") + mod.do("", 20) == [
        "!Walking to Cup, 5 meters.",
        "!Arrived: Cup. Examine. 1 more to search.",
    ]
    assert mod.press("x") + mod.do("", 60) == ["!Walking to Pan, 13 meters.", "!Arrived: Pan. Examine"]
    mod.do("PLAYER.pos = Vector(10, 0, 20) PLAYED.use_obj_cup, PLAYED.use_obj_pan = true, true", 70)
    told = "!Nothing left to search here. 1 way. "
    assert mod.press("x") == [told + "2 things with something new are out of reach or past a way."]
    assert mod.press("pagedown")[0].startswith("!Tomb, out of reach, ")
    mod.do("PLAYER.pos = Vector(10, 0, 29)", 70)  # he stands in the spot: it is not on his way any more
    assert mod.press("x")[0] == "!Walking to Table, 6 meters."


def test_x_goes_past_no_spot_that_he_stands_just_beside_and_not_to_what_is_too_high(mod: Mod) -> None:
    mod.do(
        """
        NODES.cs_talk = true
        SPOTS = { SPOT("trigger_dialog_cs_talkToSnow", "cs_talk", 0, 1.2) }
        KNIGHT = THING("obj_knight", "Knight", 9, 0) KNIGHT.from = Vector(1, 4.5, 20)
        SCENE(THING("obj_table", "Table", 0.2, 9), KNIGHT)
    """,
        SEEN,
    )
    told = "2 things with something new are out of reach or past a way."
    assert mod.press("x") == ["!Nothing left to search here. 1 way. " + told]
    mod.do("SPOTS[1].pos.x = 10.2", 70)  # he would walk past it, but close
    assert mod.press("x") == ["!Nothing left to search here. 1 way. " + told]


def test_what_is_new_or_on_the_way_is_not_called_spent_or_out_of_reach(mod: Mod) -> None:
    mod.do(
        'BAG = THING("obj_bag", "Bag", 0, 3, { seen = true }) BAG.hidden = true DESK = THING("obj_desk", "Desk", 0, 40)'
    )
    mod.do("SCENE(BAG, DESK)", SEEN)
    assert mod.do("BAG.hidden = false", SEEN) == ["New: Bag, 12 o'clock, 3 meters. Examine"]
    mod.press("x")
    assert "out of reach" not in mod.press("home")[0]


def test_x_and_i_know_that_he_is_on_his_way_to_use_something(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_desk", "Desk", 0, 25, { far = 60 }), THING("obj_bed", "Bed", 0, 2))', SEEN)
    mod.press("pageup")
    mod.press("enter")
    assert mod.press("x") == ["!Walking to Desk, 0 meters to go."]  # the length of that path is not in the imitation
    assert mod.press("i") == ["!Bigby, episode 1. Walking to Desk, 0 meters to go. Carrying nothing."]
    mod.do("", 60)
    assert mod.list("USED") == ["obj_desk South"]


def test_x_goes_back_to_what_a_movement_key_kept_him_from(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_desk", "Desk", 0, 25), THING("obj_bed", "Bed", 0, 29))', SEEN)
    assert mod.press("x") == ["!Walking to Desk, 25 meters."]
    assert mod.press("x")[0].endswith(" meters to go.")
    assert mod.do("MOVING = true PathAgentStop()") == ["!Walk interrupted."]
    mod.do("MOVING = false")
    assert mod.press("x")[0].startswith("!Walking to Desk, ")


def test_x_in_a_close_up_goes_through_what_is_new(mod: Mod) -> None:
    code = """
        WALKS = false
        SCENE(THING("obj_wrist", "Wrist", 0, 2), THING("obj_eye", "Eye", 0, 3, { seen = true }))
        MODE = eModeCloseUp
    """
    mod.do(code, SEEN)
    assert mod.press("x") == ["!Wrist, 1 of 2. Examine"]
    mod.do("PLAYED.use_obj_wrist = true")
    assert mod.press("x") == ["!Nothing left to search here. Backspace to leave."]


def test_h_reads_back_and_shift_h_forward_and_both_ends_are_silent(mod: Mod) -> None:
    mod.do("WolfAccess.remember('One.') WolfAccess.remember('Two.')")
    assert mod.press("h") == ["!Two."]
    assert mod.press("h") == ["!One."]
    assert mod.press("h") == []
    mod.do("PRESSED[16] = true", 2)
    assert mod.press("h") == ["!Two."]
    assert mod.press("h") == []
    mod.do("PRESSED[16] = nil WolfAccess.add('Three.')")
    assert mod.press("h") == ["!Three."]
    assert mod.press("h") == ["!Two."]


def test_the_address_of_the_player_is_said_but_stays_out_of_the_log(mod: Mod) -> None:
    mod.lua.execute('WolfAccess.say("EMAIL. somebody@example.com, 1 of 3")')
    assert "somebody" in str(mod.lua.eval("SENT[#SENT]"))
    assert "somebody" not in mod.log()
    assert "say! EMAIL. (e-mail address) 1 of 3" in mod.log()


def test_h_goes_back_fifty_lines(mod: Mod) -> None:
    mod.do("for i = 1, 60 do WolfAccess.remember('Line ' .. i) end")
    lines = [mod.press("h") for _ in range(52)]
    assert lines[49:] == [["!Line 11"], [], []]


def test_h_goes_back_to_the_scene_before_but_not_to_the_game_before(folder: Path) -> None:
    yesterday = Mod(folder)
    yesterday.do("WolfAccess.say('Yesterday.')")
    mod = Mod(folder)
    mod.do("WolfAccess.say('Before.') WolfAccess.log('error: x') WolfAccess.add('The end, say.')")
    mod.scene()
    assert mod.press("h") == ["!The end, say."]
    assert mod.press("h") == ["!Before."]
    assert mod.press("h") == []


def test_i_says_how_things_stand(mod: Mod) -> None:
    mod.do('SCENE(THING("obj_desk", "Desk", 0, 25))', SEEN)
    assert mod.press("i") == ["!Bigby, episode 1. Carrying nothing."]
    mod.do("CARRIED['Inventory - Matchbook'], CARRIED['Inventory - Money'] = true, true", SEEN)
    mod.press("pagedown")
    mod.press("backspace")
    (told,) = mod.press("i")
    assert told.startswith("!Bigby, episode 1. Walking to Desk, ")
    assert told.endswith(" meters to go. Carrying: Money, Matchbook.")
    code = """
        METER = WIDGET("logic_panicMeter") table.insert(AGENTS, METER)
        local before = AgentGetProperty
        function AgentGetProperty(a, key) return a == "logic_panicMeter" and 0.5 or before(a, key) end
        ACTIVE["ui_panicMeter.scene"] = true
    """
    mod.do(code + "PathAgentStop()")
    assert mod.press("i") == ["!Bigby, episode 1. Time: half left. Carrying: Money, Matchbook."]
    mod.do("ACTIVE['ui_panicMeter.scene'] = false")
    assert mod.press("i") == ["!Bigby, episode 1. Carrying: Money, Matchbook."]
    mod.do("Game_GetPlayer = function() end")
    assert mod.press("i") == []  # the main menu


def test_what_he_gets_and_gives_is_said_once_he_can_act(mod: Mod) -> None:
    mod.do("CARRIED['Inventory - Money'] = true SCENE()", SEEN)
    assert mod.do("MODE = eModeCutscene CARRIED['Inventory - Matchbook'] = true", SEEN) == []
    assert mod.do("MODE = eModeNavigate", SEEN) == ["Now carrying: Matchbook."]
    assert mod.do("CARRIED['Inventory - Money'] = nil", SEEN) == ["No longer carrying: Money."]
    mod.do("WORDS['Inventory - Money'] = 'Matchbook'")
    assert mod.do("CARRIED['Inventory - Money'] = true", SEEN) == ["Now carrying: Matchbook."]  # another of that name


def test_letters_are_letters_while_the_game_takes_a_text(mod: Mod) -> None:
    mod.do("WolfAccess.remember('One.') ACTIVE['keyboardInput.imap'] = true")
    assert mod.press("h") == []
    assert mod.press("f3") == ["!Descriptions off."]  # that is no letter
    mod.do("ACTIVE['keyboardInput.imap'] = false")
    assert mod.press("h") == ["!Descriptions off."]


def test_a_letter_that_was_down_already_comes_up_again_while_typing(mod: Mod) -> None:
    mod.do("PAGE = { registeredWidgets = {} }")
    mod.do("PRESSED[88] = true")
    mod.do("ACTIVE['keyboardInput.imap'] = true")
    assert mod.list("QUEUED") == ["514:0"]
    mod.do("PRESSED[88] = nil")
    assert mod.list("QUEUED") == ["514:0", "514:1"]
