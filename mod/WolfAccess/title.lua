-- The title screen: the game waits for Start or a click, and shows that only as a picture. After that it takes some ten
-- seconds, and shows what it is doing.
local WA = ...
local START, SCENE, DOING = 519, "ui_menu_title.scene", "text_update"

local function waiting() return InputMapperIsActive("pressStart.imap") == true end

local said = false
WA.everyFrame(function()
  if waiting() and not said then
    said = true
    WA.say(WA.strings.title)
  end
end)

local told = nil
WA.everyFrame(function()
  local agent = SceneIsActive(SCENE) and AgentFind(DOING)
  local words = agent and not AgentIsHidden(agent) and WA.drawn(agent) or nil
  if words and words ~= told then WA.add(words) end
  told = words
end)

WA.onKey(function(key, isDown)
  if key ~= "enter" or not waiting() then return false end
  InputMapperQueueEvent(START, isDown and 0 or 1)
  return true
end)
