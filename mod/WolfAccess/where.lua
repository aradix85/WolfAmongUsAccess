-- Where something is, in words: the hour that it lies at, from the way he faces, and how far. Within reach the hour is
-- left out: he turns to it by himself.
local WA = ...
local strings = WA.strings
local REACH = 1.5 -- metres

function WA.metres(away)
  local whole = math.floor(away + 0.5)
  return (strings.metres[whole] or strings.metres.other):format(whole)
end

-- 12 is straight ahead, 3 to the right. We take +z for north, and then east is -x.
local function hour(at)
  local player = Game_GetPlayer()
  local way, faces = VectorSubtract(at, AgentGetWorldPos(player)), AgentGetForwardVec(player)
  local turned = math.deg(math.atan2(-way.x, way.z) - math.atan2(-faces.x, faces.z))
  local whole = math.floor(turned % 360 / 30 + 0.5) % 12
  return whole == 0 and 12 or whole
end

-- Of an entry of the list (around.lua), or anything with the same `at` and `away`.
function WA.where(entry)
  if entry.away < REACH then return strings.close_by end
  return strings.where:format(hour(entry.at), WA.metres(entry.away))
end
