-- Whether the player has his hands free: he can point at things and use them, and no scene, talk, blow or menu is on. And
-- what he can do then, which is told once it is settled (overview.lua).
local WA = ...
local SETTLED = 0.5 -- seconds: the game lets go and takes over again within a moment
local LONG = 5 -- seconds: after a wait like that it is told again

local moment, since = nil, 0 -- what he can do, and since when; nil when he can do nothing
local lost = os.clock() -- since when nothing is settled
local last = lost -- the frame before

-- Whether he is free at this moment; `free` says so once it lasts.
function WA.able()
  if not WA.ask("Reticle_IsEnabled") then return false end
  return Game_GetMode().bPlayMode and Reticle_IsSelectionEnabled()
end

function WA.free() return lost == nil and WA.able() end

-- One word for it, or the name of the camera of a close-up.
local function whatHeCan()
  if WA.aiming() then return "hit" end
  if Game_GetMode() == eModeCloseUp then return AgentGetName(SceneGetCamera(Game_GetScene())) end
  if Reticle_IsCombatMode() then return "hit" end
  if WA.oneWay() then return "one way" end
  return WA.still() and "look" or "walk"
end

WA.everyFrame(function()
  local time = os.clock()
  local passed = time - last
  last = time
  if not WA.able() and WA.paused() then
    lost = lost and lost + passed -- a menu is no waiting
    return
  end
  local now = WA.able() and whatHeCan() or nil
  if now ~= moment then
    moment, since, lost = now, time, lost or time
  end
  if not moment or not lost or time - since < SETTLED then return end
  local long = since - lost > LONG
  lost = nil
  WA.tell(moment, long)
end)
