"""Talks on made-up lines and answers: subtitles, notices and cards, and the answers to choose from."""

from pathlib import Path

import pytest

from conftest import Mod


@pytest.fixture
def mod(folder: Path) -> Mod:
    made = Mod(folder)
    made.lua.execute("function Subtitle_OnCreate() end")
    made.frames()
    made.said()
    return made


def test_a_line_is_said_with_who_says_it_as_the_game_shows_it(mod: Mod) -> None:
    mod.lua.execute('LINES[1] = { "obj_couch", "Sit^font:x^ down." } LINES[2] = { "MrToad", "." }')
    assert mod.do("Subtitle_OnCreate(1)") == ["Couch: Sit down."]
    assert mod.do("Subtitle_OnCreate(1)") == []  # the game sometimes makes a line twice
    assert mod.do("Subtitle_OnCreate(2)") == []  # a cough: no word in it
    mod.lua.execute('LINES[3] = { "MrToad", "Hey!" } WolfAccess.settings.speakers = false')
    assert mod.do("Subtitle_OnCreate(3)") == ["Hey!"]


def test_with_subtitles_off_the_voices_do_it(mod: Mod) -> None:
    assert mod.do("SUBTITLE.hidden = true Subtitle_OnCreate(7)") == []


def test_a_notice_and_a_card_are_said_when_they_appear(mod: Mod) -> None:
    code = """
        PLACE, TIME = WIDGET("ui_hud_titleCard_title", "The Bar"), WIDGET("ui_hud_titleCard_time", "Night")
        SAVING = WIDGET("ui_hud_notification_save_text", "Saving...")
        local before = SceneGetAgents
        function SceneGetAgents(scene)
          return scene == "ui_hud_titlecard.scene" and { PLACE, TIME, SAVING } or before(scene)
        end
        ACTIVE["ui_hud_titlecard.scene"] = true
    """
    assert mod.do(code) == ["The Bar. Night"]
    assert mod.do("") == []
    mod.do("PLACE.mProps['Text Alpha Multiply'] = 0")
    assert mod.do("PLACE.mProps['Text Alpha Multiply'] = 1") == []  # it blinks as it fades in
    mod.do("PLACE.hidden = true", 60)
    assert mod.do("PLACE.hidden = false") == ["The Bar"]


def test_the_same_lines_made_twice_are_said_once_and_a_cough_is_no_line(mod: Mod) -> None:
    mod.do('SCENE() EXPECTED = { 4, 5, 6 } LINES[4] = { "Snow", "No." } LINES[5] = { "KIDTOAD", "Yes." }')
    mod.lua.execute("LINES[6] = { 'Bigby', '.' } LINES[7] = { 'Bigby', 'Well.' } PLAY_PIECE('cs_talk')")
    for number in (4, 5, 4, 5, 6):
        mod.lua.execute(f"Subtitle_OnCreate({number})")
    assert mod.said() == ["Snow: No.", "TJ: Yes."]
    assert mod.lua.eval("WolfAccess.linesPending()")  # two of the three came
    mod.lua.execute("Subtitle_OnCreate(7)")
    assert not mod.lua.eval("WolfAccess.linesPending()")
    mod.lua.execute("PLAY_PIECE('cs_more') Callback_DialogOnExchangeEnd:Run('dialog', 'cs_talk')")
    assert mod.lua.eval("WolfAccess.linesPending()")  # the end of the one before
    mod.lua.execute("Callback_DialogOnExchangeEnd:Run('dialog', 'cs_more')")
    assert not mod.lua.eval("WolfAccess.linesPending()")


def test_the_screen_after_a_death_and_the_credits_are_told(mod: Mod) -> None:
    code = """
        local before, over = SceneGetAgents, { WIDGET("title", "GAME OVER"), WIDGET("button", "REPLAY") }
        function SceneGetAgents(scene) return scene == "ui_menu_gameover.scene" and over or before(scene) end
        ACTIVE["ui_menu_gameover.scene"] = true
    """
    assert mod.do(code) == ["GAME OVER. REPLAY"]
    (told,) = mod.do('ACTIVE["ui_credits.scene"] = true')
    assert told.startswith("Credits.")


def test_answers_are_counted_at_once_and_read_when_the_talk_is_quiet(mod: Mod) -> None:
    assert mod.do('TALK("Who?", { "Why?", old = true }, "...")', 4) == ["Choice, 3 answers."]
    assert mod.do("SPEAKING = 7", 80) == []  # a long line
    assert mod.do("SPEAKING = nil", 25) == []
    assert mod.do("", 12) == ["1, Who? 2, Why?, asked before. 3, say nothing"]  # NVDA passes over "..."
    assert mod.do("", 60) == []


def test_answers_do_not_wait_long_for_a_line_that_does_not_come(mod: Mod) -> None:
    mod.do('WolfAccess.linesPending = function() return true end TALK("Who?")')
    assert mod.do("", 100) == []
    assert mod.do("", 30) == ["1, Who?"]


def test_the_answer_that_the_game_moves_to_is_said_the_first_too(mod: Mod) -> None:
    mod.do('TALK("Who?", "Why?")')
    assert mod.do('CHOSEN = WIDGET("ui_hud_dialog_available1")') == ["!1, Who?"]
    assert mod.do('CHOSEN = WIDGET("ui_hud_dialog_available2")') == ["!2, Why?"]
    assert mod.do("", 60) == []  # who walks through them has no need of the whole row


def test_home_and_f6_say_all_the_answers_again_and_then_they_do_not_come_by_themselves(mod: Mod) -> None:
    mod.do('TALK("Who?", "[Leave]", "...")')
    assert mod.press("f6") == mod.press("home") == ["!1, Who? 2, [Leave]. 3, say nothing"]
    assert mod.do("", 60) == []


def test_after_a_pause_the_answers_come_again_behind_the_word_for_it(mod: Mod) -> None:
    mod.do("TALK('Yes', 'No')")
    assert mod.do("MODE = eModePaused") == ["!Paused. Space resumes."]
    assert mod.do("MODE = eModeDialog") == ["!Resumed.", "Choice, 2 answers."]


def test_a_mouse_that_lies_still_chooses_nothing(mod: Mod) -> None:
    mod.do('TALK("Who?", "Why?")')
    assert mod.do("GameDialog_OnRollOn()") == []
    assert mod.lua.eval("CHOSEN") is None


def test_a_number_takes_its_answer_once_and_time_takes_none(mod: Mod) -> None:
    mod.do('TALK("Who?", "Why?")')
    mod.do("GameDialog_SelectDefaultChoice()")
    assert mod.list("TAKEN") == []
    assert mod.press("2") == ["!2, Why?"]
    assert mod.press("1") == []
    assert mod.list("TAKEN") == ["Why?"]
    assert mod.do("", 60) == []  # and what is answered is not read any more
    mod.do("MODE = { name = 'Navigate' } GameDialog_SelectDefaultChoice()")
    assert mod.list("TAKEN") == ["Why?", "silence"]
    assert mod.faults() == ""
