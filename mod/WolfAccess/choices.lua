-- The answers in a talk. The game draws them, moves its choice with the arrows and takes it with Enter; this says them,
-- and takes one by its number. It never lets the time run out for the player: silence is an answer to choose.
local WA = ...
local strings = WA.strings

local MOST = 4
-- Seconds of silence in the talk before the answers are read: when no more lines are expected, and when there are (that
-- count can be one too high). And the longest wait, for a talk that goes on and on.
local QUIET, SILENT, LONGEST = 1.5, 6, 20

local now = { shown = "", found = nil, chosen = nil, since = nil }
local takeDefault = nil -- the game's own way to answer when the time is up

-- The answers that can be taken now. Nil when there are none, or while the game puts them away or shows the next four.
local function answers()
  if not takeDefault or Game_GetMode() ~= eModeDialog or not InputMapperIsActive("GameDialog.imap") then return nil end
  local prefix = Input_UseCursor() and "ui_hud_dialog_available" or "ui_dialog_facebutton"
  local onA = GameDialog_OnButtonA
  local before = WA.kept(onA, "GetVisibleChoiceIndex")(WA.kept(onA, "mCurrentPage"), 0)
  local found = {}
  for i = 1, MOST do
    local agent = AgentFind(prefix .. i)
    local drawn = agent and not AgentIsHidden(agent) and WA.drawn(agent)
    if drawn then
      local choice = WA.kept(onA, "mVisibleChoices")[before + i]
      local words = strings.choice:format(i, drawn:find("%w") and drawn or strings.silence) -- it draws "..." for that
      if choice.mbNew == false then words = words .. ", " .. strings.asked end -- the game draws these grey
      found[i] = { words = words, choice = choice }
    end
  end
  return #found > 0 and found or nil
end

local function chosen()
  local button = Buttons_GetSelected(WA.kept(GameDialog_OnDown, "mScene"))
  return button and tonumber(AgentGetName(button):match("%d$"))
end

function WA.choicesShown() return now.found ~= nil end

-- All of them as one text, for one braille display: "1, Who? 2, Why?, asked before. 3, ..."
local function all() return (now.shown:gsub("([^%.%?!])|", "%1. "):gsub("|", " ")) end

WA.whenThere("GameDialog_SelectDefaultChoice", function()
  takeDefault = GameDialog_SelectDefaultChoice
  GameDialog_SelectDefaultChoice = function(...)
    if Game_GetMode() ~= eModeDialog then return takeDefault(...) end
  end
  -- A mouse pointer that lies still would choose the answer that comes up under it.
  GameDialog_OnRollOn = function() end
  GameDialog_OnRollOff = GameDialog_OnRollOn
end)

WA.everyFrame(function()
  local found, parts, time = answers(), {}, os.clock()
  for i, answer in ipairs(found or {}) do
    parts[i] = answer.words
  end
  local shown = table.concat(parts, "|")
  if shown ~= now.shown then
    if found and now.shown == "" then WA.add((strings.choices[#found] or strings.choices.other):format(#found)) end
    now = { shown = shown, found = found, chosen = found and chosen(), since = found and time }
  end
  if not found then return end
  local number = chosen() or now.chosen
  if number ~= now.chosen then
    now.chosen, now.since = number, nil
    WA.say(found[number].words)
  end
  if not now.since then return end
  local silence = time - math.max(now.since, WA.lastLineAt)
  if silence > SILENT or silence > QUIET and not WA.linesPending() or time - now.since > LONGEST then
    now.since = nil
    WA.add(all())
  end
end)

WA.onKey(function(key, isDown)
  local number = tonumber(key)
  if not now.found or not (number or WA.AGAIN[key]) then return false end
  local answer = now.found[number]
  if isDown and WA.AGAIN[key] then
    now.since = nil
    WA.say(all())
  elseif isDown and answer then
    WA.say(answer.words)
    WA.start(WA.kept(GameDialog_OnButtonA, "ActivateChoice"), answer.choice)
  end
  return true
end)
