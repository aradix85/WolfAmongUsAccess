-- I says how things stand: who he is and in which episode, where he is walking to, the time that is left, what he carries.
local WA = ...
local strings = WA.strings

local function status(player)
  local carried = table.concat(WA.carried(), ", ")
  local parts = {
    strings.who:format(WA.personName(AgentGetName(player)), SubProject_GetCurrent():match("%d$")),
    WA.goingSaid() or "",
    WA.timeLeft() or "",
    carried == "" and strings.carries_nothing or strings.carries:format(carried),
  }
  return WA.clean(table.concat(parts, " "))
end

WA.onKey(function(key, isDown)
  local player = key == "i" and WA.ask("Game_GetPlayer")
  if not player then return false end -- the main menu has none
  if isDown then WA.say(status(player)) end
  return true
end)
