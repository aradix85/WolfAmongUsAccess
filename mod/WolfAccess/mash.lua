-- Hammering on Q (Struggle.lua): that it is asked for, and that it is won. The game takes the key itself.
local WA = ...
local WON = 0.9 -- of the ring: from there the game counts it as full

local on, best = false, 0

local function finish()
  -- A last blow that is asked for then says enough.
  if best >= WON and #Action_GetActiveActions() == 0 then WA.add(WA.strings.hammered) end
  best = 0
end

WA.everyFrame(function()
  local mode = WA.ask("Game_GetMode")
  local now = mode ~= nil and mode == eModeStruggle
  if now and not on then
    best = 0
    WA.say(WA.strings.hammer)
  end
  for _, agent in ipairs(now and Struggle_GetAllActive() or {}) do
    best = math.max(best, AgentGetProperty(agent, "Button Mash - Current Percentage"))
  end
  if on and not now and not WA.paused() then finish() end
  on = now
end)
