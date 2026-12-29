-- Choosing where to go: two or three places on the screen, each a button with its name, and arrows to lean towards one
-- (BigChoice.lua, and FabletownWoodlands.lua in episode 1). The keyboard has no key to confirm: that is Enter here.
-- And the arrows without words in the action of episodes 2 and 5: a way to dodge, or something to throw at.
local WA = ...
local strings = WA.strings

local BUTTON = "ui_hud_choice_mouse_button_"
local LEANS = { a = "left", d = "right", w = "up" } -- the game leans with these as well
local PLACES = { { key = "left", side = "left" }, { key = "up", side = "center" }, { key = "right", side = "right" } }

local now = "" -- what there is to choose, as it was said
local places = {} -- key -> its words and the line of Lua that its button runs
local leaning = nil -- the place that the last arrow went to

local function find()
  local found, parts = {}, {}
  local mode = WA.ask("Game_GetMode")
  if not mode or mode ~= eModeChoice or not SceneIsActive("ui_hud_choice.scene") then return found, parts end
  for _, place in ipairs(PLACES) do
    -- Shown once it can be taken: the game first plays what there is to choose from.
    local button = AgentFind(BUTTON .. place.side)
    local command = button and not AgentIsHidden(button) and AgentGetProperty(button, "Button - Command")
    if command and command ~= "" then
      found[place.key] = { words = WA.drawn(button), command = command }
      parts[#parts + 1] = strings.arrow_to:format(strings.keys[place.key], found[place.key].words)
    end
  end
  return found, parts
end

WA.everyFrame(function()
  local found, parts = find()
  local words = table.concat(parts, ". ")
  if words == now then return end
  now, places, leaning = words, found, nil
  if words ~= "" then WA.add(strings.places:format(words)) end
end)

WA.onKey(function(key, isDown)
  key = LEANS[key] or key
  if not (places[key] or now ~= "" and (key == "enter" or WA.AGAIN[key])) then return false end
  if not isDown then return true end
  if places[key] then
    leaning = places[key] -- the game leans that way by itself
    WA.say(leaning.words)
  elseif key == "enter" and leaning then
    WA.say(leaning.words .. ".")
    WA.start(assert(load(leaning.command)))
  else
    WA.say(strings.places:format(now))
  end
  return true
end)

---------------------------------------------------------------------------------------------------
-- The arrows without words. Each scene has its own script for them; a layout of keys is on while they can be pressed.
---------------------------------------------------------------------------------------------------

local SIDES = {
  { side = "Left", kept = "mLeftDialog" },
  { side = "Right", kept = "mRightDialog" },
  { side = "Up", kept = "mUpDialog" },
}
-- What each keeps per side: the node that the arrow runs, or nothing when that side is not there.
local ARROWS = {
  ["ActionChoice.imap"] = function(one) return WA.kept(StreetChase_StartActionChoice, one.kept) end,
  ["CrookedActionChoice.imap"] = function(one) return WA.kept(CrookedManLair_StartActionChoice, one.kept) end,
  ["WallThrow.imap"] = function(one) -- each side once
    return one.side ~= "Up" and not LogicGet(("3OpenArmsFight - Beast %s Station Used"):format(one.side)) and ""
  end,
}

local open = nil -- the layout whose arrows were told

local function tell(layout)
  local parts = {}
  for _, one in ipairs(SIDES) do
    local node = ARROWS[layout](one)
    if node then
      local words, arrow = WA.words(node:gsub("^action_", "")), strings.arrows[one.side]
      -- "dodge left" says it all; what is thrown at does not say where it is.
      parts[#parts + 1] = (words == "" or words:find(arrow, 1, true)) and arrow or strings.key:format(arrow, words)
    end
  end
  WA.say((strings.sides_open[layout] or strings.sides_open.other):format(table.concat(parts, ". ")))
end

WA.everyFrame(function()
  local found = nil
  for layout in pairs(ARROWS) do
    if InputMapperIsActive(layout) and not WA.paused() then found = layout end
  end
  if found then WA.slow(WA.CHOICE) end
  if found and found ~= open then tell(found) end
  open = found
end)
