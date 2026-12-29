"""The menu half on made-up pages: every page by one rule, and the keys as the buttons of a controller."""

from pathlib import Path

import pytest

from conftest import Game, Mod


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.said()
    return made


LIST = """
    PLAY, EXTRAS = BUTTON("ui_play", "PLAY"), BUTTON("ui_extras", "EXTRAS", WIDGET("ui_extras_new_icon"))
    PAGE = { titleText = "header", registeredWidgets = {
      WIDGET("ui_title", "SETTINGS"), PLAY, EXTRAS,
      LEGEND({ { "facebutton_down", "Select" }, { "facebutton_right", "Back", "UIZ_PopMenu()" } }) } }
"""


def test_a_page_is_said_whole_once_something_is_chosen(mod: Mod) -> None:
    assert mod.do(LIST) == []
    assert mod.do("CHOSEN = PLAY") == ["!SETTINGS. PLAY"]
    assert mod.do("CHOSEN = EXTRAS") == ["!EXTRAS, new"]
    assert mod.faults() == ""


def test_home_and_f6_say_the_page_again(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY", 12)
    assert mod.press("home") == mod.press("f6") == ["!SETTINGS. PLAY"]


def test_the_first_thing_is_chosen_when_the_game_was_too_early_for_it(mod: Mod) -> None:
    mod.do(LIST)
    assert mod.do("DEFAULT = PLAY") == ["!SETTINGS. PLAY"]


def test_a_page_begins_at_its_top_whatever_was_made_first(mod: Mod) -> None:
    mod.do(LIST + "PLAY.pos.y, EXTRAS.pos.y = 1, 2 UIZ_GetScene().mButtons = { PLAY, EXTRAS }", 12)
    assert mod.lua.eval("CHOSEN == EXTRAS")


def test_a_choice_that_is_gone_for_a_moment_is_not_said_again(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY", 12)
    assert mod.do("CHOSEN = nil") == []
    assert mod.do("CHOSEN = PLAY") == []


def test_the_picture_of_the_keys_becomes_a_list_of_the_keys_of_the_mod(mod: Mod) -> None:
    (told,) = mod.do('PAGE = { titleText = "header_viewcontrols", registeredWidgets = {} }')
    count = mod.lua.eval("#WolfAccess.strings.controls")
    assert told.startswith("!Controls. In the menus.") and told.endswith(f", 1 of {count}")
    assert mod.press("up") == []
    assert mod.press("down") == [f"!Enter: take it. Escape: go back, 2 of {count}"]
    assert [mod.press("down") for _ in range(count - 1)][-1] == []
    assert mod.press("home")[0].endswith(f"{count} of {count}")


def test_a_page_with_nothing_to_choose_is_said_after_a_while(mod: Mod) -> None:
    code = 'PAGE = { registeredWidgets = { WIDGET("popup_message", "Loading... "), WIDGET("bar") } }'
    assert mod.do(code, 30) == []
    assert mod.do("", 20) == ["!Loading..."]


def test_what_is_hidden_or_still_being_made_is_not_said(mod: Mod) -> None:
    mod.do(LIST + "PLAY.children = { WIDGET('ui_lock_icon') }")
    mod.do("CHOSEN, ACTIVE['Button.imap'] = PLAY, false")
    assert mod.said() == []
    assert mod.do("PLAY.children[1].hidden = true ACTIVE['Button.imap'] = true") == ["!SETTINGS. PLAY"]


def test_a_text_that_cannot_be_seen_is_not_said(mod: Mod) -> None:
    mod.lua.execute(LIST + "PAGE.registeredWidgets[1].mProps['Text Alpha Multiply'] = 0")
    assert mod.do("CHOSEN = PLAY") == ["!PLAY"]


def test_a_page_that_closes_has_nothing_to_say_and_nothing_to_click(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY")
    assert mod.do("ACTIVE['Button.imap'], PAGE.registeredWidgets = false, nil") == []
    mod.press("enter")
    assert mod.list("CLICKS") == []
    assert mod.faults() == ""


def test_of_a_setting_only_the_new_value_is_said_and_words_that_come_late_wait(mod: Mod) -> None:
    mod.do(LIST + 'VALUE = WIDGET("knob", "40") CHOSEN = BUTTON("slider", "VOLUME", VALUE)')
    mod.press("right")
    assert mod.do("VALUE.text = '50'") == ["!50"]
    mod.do("CHOSEN = PLAY")
    assert mod.do("PLAY.children = { WIDGET('more', 'CHAPTER 1') }") == ["CHAPTER 1"]


def test_the_question_of_a_popup_and_the_extra_buttons_come_with_it(mod: Mod) -> None:
    code = """
        CHOSEN = BUTTON("ok", "YES")
        PAGE = { registeredWidgets = { WIDGET("popup_header", "QUIT GAME"), WIDGET("popup_message", "Are you sure?"),
          CHOSEN, LEGEND({ { "facebutton_left", "Change Save File", "Change()" } }) } }
    """
    assert mod.do(code) == ["!QUIT GAME. Are you sure? YES. X: Change Save File"]


def test_what_enter_does_is_said_when_the_game_gives_it_an_order_of_its_own(mod: Mod) -> None:
    code = """
        DOES = LEGEND({ { "facebutton_down", "Play", "Choose()" }, { "facebutton_right", "Back", "UIZ_PopMenu()" } })
        ONE, TWO = BUTTON("one", "CHAPTER 1"), BUTTON("two", "CHAPTER 2")
        CHOSEN, PAGE = ONE, { registeredWidgets = { ONE, TWO, DOES } }
    """
    assert mod.do(code) == ["!CHAPTER 1. Enter: Play"]
    assert mod.do("CHOSEN = TWO") == ["!CHAPTER 2"]
    assert mod.do("CHOSEN, DOES.buttons[1].text = ONE, 'Rewind'") == ["!CHAPTER 1. Enter: Rewind"]


def test_what_comes_later_or_comes_back_neither_cuts_off_nor_is_said_again(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY")
    mod.do("LATE = LEGEND({ { 'facebutton_down', 'Apply', 'Apply()' } })")
    assert mod.do("PAGE.registeredWidgets[4] = LATE") == ["Enter: Apply"]
    assert mod.do("PAGE.registeredWidgets[4] = nil") == []
    assert mod.do("PAGE.registeredWidgets[4] = LATE") == []


def test_words_that_end_in_a_full_stop_get_no_second_mark(mod: Mod) -> None:
    code = 'CHOSEN = BUTTON("one", "Finish it.", WIDGET("more", "Now")) PAGE = { registeredWidgets = { CHOSEN } }'
    assert mod.do(code) == ["!Finish it. Now"]


def test_a_page_that_shows_one_thing_at_a_time_tells_its_place(mod: Mod) -> None:
    code = """
        ONE = WIDGET("panel_1", nil, WIDGET("name", "SAVE FILE 1"), WIDGET("date", "yesterday"))
        TWO = WIDGET("panel_2", nil, WIDGET("name", "SAVE FILE 2"))
        PAGE = { isCoverFlow = true, panels = { ONE, TWO }, desiredPanel = ONE, registeredWidgets = {
          WIDGET("ui_title", "SAVES"), ONE, TWO } }
    """
    assert mod.do(code) == ["!SAVES. SAVE FILE 1, yesterday, 1 of 2"]
    assert mod.do("PAGE.desiredPanel = TWO") == ["!SAVE FILE 2, 2 of 2"]
    assert mod.do("PAGE.registeredWidgets[4] = WIDGET('time', '0:00')") == []
    title = "PAGE.desiredPanel = ONE PAGE.registeredWidgets[1].text = 'OTHER'"
    assert mod.do(title) == ["!OTHER. SAVE FILE 1, yesterday, 1 of 2"]


@pytest.mark.parametrize(
    "title, won, lost",
    [
        ("header_achievements", "Name of won, 1 of 2", "Name of lost, locked, 2 of 2"),
        ("header_fablepedia", "Name of won, 1 of 2", "locked, 2 of 2"),  # its name would give it away
    ],
)
def test_a_tile_that_is_only_a_picture_gets_its_name_from_the_game(mod: Mod, title: str, won: str, lost: str) -> None:
    code = f"""
        WON, LOST, OTHER = BUTTON("tile_1"), BUTTON("tile_2"), BUTTON("else_1")
        WON.fpName, LOST.fpName, CHOSEN = "won", "lost", WON
        PAGE = {{ isCoverFlow = true, getCell = true, cells = {{ WON, LOST, OTHER }}, titleText = "{title}",
          registeredWidgets = {{ WON, LOST, OTHER }} }}
    """
    assert mod.do(code) == [f"!{won}"]
    assert mod.do("CHOSEN = LOST") == [f"!{lost}"]
    assert mod.do("OTHER.fpName = { name = 'Sketches' } CHOSEN = OTHER") == ["!Sketches, 1 of 1"]


def test_a_tile_that_is_new_keeps_its_name(mod: Mod) -> None:
    code = """
        CHOSEN = BUTTON("tile_1", nil, WIDGET("tile_1_new_icon"))
        CHOSEN.fpName = "won"
        PAGE = { getCell = true, cells = { CHOSEN }, titleText = "header_fablepedia", registeredWidgets = { CHOSEN } }
    """
    assert mod.do(code) == ["!Name of won, new, 1 of 1"]


def test_a_list_that_only_scrolls_is_read_row_by_row(mod: Mod) -> None:
    code = """
        ONE = WIDGET("row_1", nil, WIDGET("title", "Did you help?"), WIDGET("text", "You and 60% did."))
        TWO = WIDGET("row_2", nil, WIDGET("title", "Did you stay?"))
        PAGE = { panels = { ONE, TWO }, registeredWidgets = { WIDGET("ui_title", "PLAYER CHOICES"), ONE, TWO } }
    """
    assert mod.do(code) == ["!PLAYER CHOICES. Did you help? You and 60% did. 1 of 2"]
    assert mod.do("PAGE.desiredPanel = TWO") == ["!Did you stay? 2 of 2"]


def test_what_a_page_draws_itself_is_read_and_columns_are_read_one_by_one(mod: Mod) -> None:
    code = """
        local left, right = WIDGET("left", nil, WIDGET("a", "Ann"), WIDGET("b", "is well")), nil
        right = WIDGET("right", nil, WIDGET("c", "Bob"), WIDGET("d", "is not"))
        right.pos.x, CHOSEN = 5, BUTTON("join", "JOIN")
        PAGE = WIDGET("page", nil, WIDGET("header", "ACCOUNT"), WIDGET("columns", nil, left, right), CHOSEN)
        PAGE.children[2].children[2].pos.y = -1
        PAGE.registeredWidgets = {}
    """
    assert mod.do(code) == ["!ACCOUNT. Ann. is well. Bob. is not. JOIN"]


def test_a_scene_begins_with_the_keyboard_whatever_the_menu_before_it_left(folder: Path) -> None:
    late = Game.state()
    late.execute("CURSOR = false FORCE, ForceInputMode = ForceInputMode, nil")
    late.execute((folder / "Archives" / "WolfAccess" / "Range.lua").read_text(encoding="utf-8"))
    for _ in range(3):
        late.globals().FRAME()
    late.execute("ForceInputMode = FORCE")  # the game's own scripts can be later than the mod
    late.globals().FRAME()
    assert late.eval("CURSOR") is True


def test_escape_leaves_a_page_that_shows_its_way_back_to_the_mouse_only(mod: Mod) -> None:
    code = """
        BACK = BUTTON("ui_button_back", "Previous menu")
        BACK.cursorOnly, BACK.Execute = true, function(self) CLICKS[#CLICKS + 1] = self.name end
        PAGE = { registeredWidgets = { BACK, LEGEND({ { "facebutton_down", "Continue", "UIZ_PopMenu()" } }) } }
    """
    mod.do(code)
    mod.press("escape")
    assert mod.list("CLICKS") == ["ui_button_back"]
    mod.do(LIST + "table.insert(PAGE.registeredWidgets, BACK)")
    mod.press("escape")
    assert mod.list("CLICKS") == ["ui_button_back"]


def test_a_legend_that_still_has_to_appear_is_not_said(mod: Mod) -> None:
    mod.do(LIST + "LATE = LEGEND({ { 'facebutton_down', 'Apply', 'Apply()' } }) CHOSEN = PLAY")
    assert mod.do("LATE.buttons[1].mProps['Text Alpha Multiply'] = 0 PAGE.registeredWidgets[4] = LATE") == []
    assert mod.do("LATE.buttons[1].mProps['Text Alpha Multiply'] = 1") == ["Enter: Apply"]


def test_keys_are_the_buttons_of_a_controller_while_a_page_is_open(mod: Mod) -> None:
    mod.press("down")
    assert mod.list("QUEUED") == []
    mod.do(LIST + "CHOSEN = PLAY")
    assert mod.lua.eval("CURSOR") is False
    mod.press("down")
    mod.press("x")
    assert mod.list("QUEUED") == ["525:0", "525:1", "514:0", "514:1"]
    assert mod.do("PAGE = nil") == []
    assert mod.lua.eval("CURSOR") is True


def test_enter_clicks_what_is_chosen_unless_the_legend_has_an_order_for_it(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY")
    mod.press("enter")
    assert mod.list("CLICKS") == ["down", "up"]
    mod.do('PAGE = { registeredWidgets = { LEGEND({ { "facebutton_down", "Apply", "Apply()" } }) } }')
    mod.press("enter")
    assert mod.list("CLICKS") == ["down", "up"]
    assert mod.list("QUEUED") == ["512:0", "512:1"] * 2


def test_enter_on_a_panel_presses_the_button_that_stands_under_it(mod: Mod) -> None:
    code = """
        ONE, DEFAULT = WIDGET("panel_1", "A SCENE"), BUTTON("play_video", "PLAY")
        PAGE = { isCoverFlow = true, panels = { ONE }, desiredPanel = ONE, registeredWidgets = { ONE, DEFAULT } }
    """
    assert mod.do(code) == ["!A SCENE, 1 of 1"]
    mod.press("enter")
    assert mod.list("CLICKS") == ["down", "up"]


def test_a_real_arrow_key_neither_brings_the_mouse_back_nor_counts_twice(mod: Mod) -> None:
    mod.do("EVENT('Input_OnKeyboardEvent')")  # in the scene, before the first page
    mod.do(LIST + "CHOSEN = PLAY")
    mod.do("EVENT('Input_OnKeyboardEvent') EVENT('Input_OnMouseMove')")
    assert mod.lua.eval("CURSOR") is False
    assert mod.lua.eval('table.concat(LAYOUTS["Menu_Grid.imap"], " ")') == "526 527"
    mod.do("PAGE = nil CURSOR = false")
    mod.do("CURSOR = false EVENT('Input_OnKeyboardEvent')")
    assert mod.lua.eval("CURSOR") is True


def test_a_film_tells_its_keys_and_escape_leaves_it(mod: Mod) -> None:
    mod.do(LIST + "CHOSEN = PLAY")
    (told,) = mod.do("isVideoPlaying = true")
    assert told.startswith("!Playing.")
    mod.press("escape")
    mod.press("enter")
    assert mod.list("QUEUED") == ["513:0", "513:1", "512:0", "512:1"]
    assert mod.list("CLICKS") == []
    assert mod.do("isVideoPlaying = false") == ["!The video has stopped."]


def test_the_title_screen_says_what_it_waits_for(mod: Mod) -> None:
    assert mod.do('ACTIVE["pressStart.imap"] = true') == ["!The Wolf Among Us. Enter to begin."]
    mod.press("enter")
    assert mod.list("QUEUED") == ["519:0", "519:1"]


def test_the_title_screen_says_what_it_is_doing_after_that(mod: Mod) -> None:
    mod.lua.execute('STATUS = WIDGET("text_update", "Connecting...") AGENTS[#AGENTS + 1] = STATUS')
    assert mod.do('ACTIVE["ui_menu_title.scene"] = true') == ["Connecting..."]
    assert mod.do("STATUS.hidden = true") == []


def test_a_page_slides_in_ten_times_as_fast_and_nothing_else_does(mod: Mod) -> None:
    mod.do("""
        SPEED, SLEPT, WAITED = {}, {}, {}
        function ChorePlay(name) return name end
        function ChorePlayAndWait(name) WAITED[#WAITED + 1] = name end
        function ControllerWait(name) WAITED[#WAITED + 1] = name end
        function ControllerSetTimeScale(name, to) SPEED[name] = to end
        function Sleep(seconds) SLEPT[#SLEPT + 1] = seconds end
        function UIZ_DeactivateMenu() end
        function UIZ_ActivateMenu(page) ChorePlayAndWait(page) Sleep(1) error("the game's own fault") end
    """)
    mod.do('UIZ_ActivateMenu("page") ChorePlayAndWait("walk") Sleep(1)')
    assert mod.lua.eval("SPEED.page, SPEED.walk") == (10, None)
    assert mod.lua.eval("SLEPT[1], SLEPT[2]") == (0.1, 1)
    assert mod.list("WAITED") == ["page", "walk"]


def test_a_switch_is_said_and_kept(mod: Mod, folder: Path) -> None:
    assert mod.press("f3") == ["!Descriptions off."]
    assert (folder / "WolfAccess" / "settings.txt").read_text() == "descriptions off\nslow on\nspeakers on\n"
    again = Mod(folder)
    assert again.lua.eval("WolfAccess.settings.descriptions") is False


def test_a_fault_in_one_part_is_written_down_once_and_stops_nothing(mod: Mod) -> None:
    mod.do("WolfAccess.everyFrame(function() error('broken') end)")
    assert mod.faults().count("broken") == 1
    assert mod.do(LIST + "CHOSEN = PLAY") == ["!SETTINGS. PLAY"]
