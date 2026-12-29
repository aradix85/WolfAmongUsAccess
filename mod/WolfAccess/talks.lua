-- What the game puts on the screen by itself: subtitles, notices, title cards, the credits.
local WA = ...

---------------------------------------------------------------------------------------------------
-- Subtitles. The game makes one for every line, also when they are off; it is said when the game shows it.
---------------------------------------------------------------------------------------------------

local SUBTITLE = "ui_subtitle_text"
local AGAIN = 2.5 -- the game sometimes makes the same lines twice within this time, and a text can blink as it fades in

WA.lastLineAt = -100 -- when somebody was last speaking: the answers wait for the talk
local saidAt = {}

-- How many lines the piece of the talk that runs now has, and how many have come: the answers wait for the rest.
local piece = { expected = 0, begun = 0 }
function WA.linesPending() return piece.begun < piece.expected end

WA.hear("Callback_DialogOnExchangeBegin", function(dialog, node)
  local lines = DlgGetExchangeNodeTextIDs(dialog, node, true) or {}
  piece = { dialog = dialog, node = node, expected = #lines, begun = 0 }
end)
-- The end of one can come after the next has begun.
WA.hear("Callback_DialogOnExchangeEnd", function(dialog, node)
  if piece.dialog == dialog and piece.node == node then piece.expected = 0 end
end)

local function line(id)
  local who, words, time = SubtitleGetAgentName(id), WA.clean(SubtitleGetText(id)), os.clock()
  local key = who .. words
  if not words:find("%w") or time - (saidAt[key] or -AGAIN) < AGAIN then return end
  saidAt[key] = time
  if not AgentIsHidden(SUBTITLE) then
    WA.add(WA.settings.speakers and WA.strings.key:format(WA.personName(who), words) or words)
  end
  piece.begun = piece.begun + 1
end

WA.everyFrame(function()
  if rawget(_G, "Subtitle_GetCurrentID") and Subtitle_GetCurrentID() ~= -1 then WA.lastLineAt = os.clock() end
end)

WA.whenThere("Subtitle_OnCreate", function()
  local original = Subtitle_OnCreate
  Subtitle_OnCreate = function(id)
    original(id)
    WA.guard(line, id)
  end
end)

---------------------------------------------------------------------------------------------------
-- Notices and cards: whatever text appears in these scenes.
---------------------------------------------------------------------------------------------------

local SCENES = { "ui_hud_notification.scene", "ui_hud_titlecard.scene", "ui_titles.scene", "ui_menu_gameover.scene" }
-- "Saving...", at every step, and "Back Out", which a close-up tells with its key.
local LEFT_OUT = { ui_hud_notification_save_text = true, ui_hud_notification_Back_text = true }
local LOOK_AGAIN = 0.2
local lookedAt, shown = 0, {}

WA.everyFrame(function()
  local time = os.clock()
  if time - lookedAt < LOOK_AGAIN then return end
  lookedAt = time
  for _, scene in ipairs(SCENES) do
    local there = SceneIsActive(scene) and not SceneIsHidden(scene)
    local fresh = {}
    for _, agent in ipairs(there and SceneGetAgents(scene) or {}) do
      local name = AgentGetName(agent)
      local words = not AgentIsHidden(agent) and WA.drawn(agent)
      if words and not LEFT_OUT[name] then
        local last = shown[name]
        if not last or last.words ~= words or time - last.at > AGAIN then fresh[#fresh + 1] = words end
        shown[name] = { words = words, at = time }
      end
    end
    if #fresh > 0 then WA.add(table.concat(fresh, ". ")) end
  end
end)

-- The credits go by in pages of twenty lines: only that they are there, and how to go on.
local credits = false
WA.everyFrame(function()
  local there = SceneIsActive("ui_credits.scene")
  if there and not credits then WA.add(WA.strings.credits) end
  credits = there
end)
