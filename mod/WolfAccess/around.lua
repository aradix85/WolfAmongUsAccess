-- What there is around the player, nearest first: the things that he can use, and the spots where something happens when he
-- walks into them (Trigger.lua).
local WA = ...

local FLOOR = 3.5 -- metres up or down: another floor, unless he uses it from his own, such as a ship under the ceiling
local SET = 25 -- metres up or down: something else that was built out of sight in the same scene
local BESIDE = 1.5 -- metres that the ground he can walk on is beside the middle of a spot: further, and the way is closed
local ENDS = 0.5 -- metres that a path may end beside where it goes
local REACH = 4 -- metres from where he stands to where he would use it
local STEP, MARGIN = 0.25, 0.3 -- metres: how far apart a path is looked at, and how near a spot is too near
-- How the makers begin the name of what goes on behind the scenes: lights, steam, a clock. That is nothing to choose.
local BACKSTAGE = { bg = true, logic = true, ambient = true, trigger = true }
-- Spots where nothing is seen or heard, but where walking in opens what is there: the doors and things behind it.
local OPENS = {
  trigger_dialog_backstageUsables = true,
  trigger_dialog_bedroomHallway = true,
  trigger_dialog_unlockCloset = true,
}

-- What he can use now, near or far. In a close-up only what the player can point at.
local function things(still)
  local found = {}
  for _, agent in ipairs(WA.kept(ReticleSelection_GetClosestAgent, "mCurrentUseables")) do
    if not AgentIsHidden(agent) and AgentGetProperty(agent, "Game Selectable") and WA.hasUse(agent) then
      found[#found + 1] = agent
    end
  end
  return still and WA.within(found) or found
end

-- Where he uses it from: some things name another for that.
local function usedFrom(agent)
  local other = AgentGetProperty(agent, "Useable - Use Agent")
  local target = other and other ~= "" and AgentFind(other) or agent
  return PathAgentGetUsePosition(Game_GetPlayer(), target)
end

local function middle(spot)
  local low, high = AgentGetProperty(spot, kExtentsMin), AgentGetProperty(spot, kExtentsMax)
  return AgentLocalToWorld(spot, Vector((low.x + high.x) / 2, (low.y + high.y) / 2, (low.z + high.z) / 2))
end

-- Whether walking into a spot does something, by the node that it runs. A scene (cs_) that has been played would come once
-- more, such as arriving at a door from inside the room; stairs do the same each time, and are there for that.
local function offers(spot, node)
  if not node or node == "" or AgentGetProperty(spot, "Trigger Enabled") == false then return false end
  local dialog = AgentGetProperty(spot, "Trigger - Dialog") or Game_GetDialog(node)
  if not dialog or not DlgIsObjVisible(dialog, node) then return false end
  if OPENS[AgentGetName(spot)] then return true end
  if BACKSTAGE[node:match("^(%l+)_")] or not DlgEvaluateToNode(dialog, node, "exchange", false) then return false end
  return not node:find("^cs_") or DlgObjectLeadsToUnplayedNode("exchange", dialog, node, 2)
end

-- The spots that do something, with the node of each. Not on a walk with one way: there is nothing to choose there.
local function spots()
  local found = {}
  if Callback_OnNavigate:Exists() then return found end
  for _, spot in ipairs(WA.kept(Trigger_SetDefaultTarget, "mTriggers")) do
    local node = AgentGetProperty(spot, "Trigger - Dialog Node Enter")
    if offers(spot, node) then found[#found + 1] = { agent = spot, node = node } end
  end
  return found
end

-- How far two places are apart on the map: a spot can be a box of four metres high.
local function apart(a, b) return VectorDistance(Vector(a.x, 0, a.z), Vector(b.x, 0, b.z)) end

-- Whether he cannot walk, and only looks: a close-up, or a moment like it.
function WA.still() return Game_GetMode() == eModeCloseUp or not Navigate_IsEnabled() end

-- Where he goes for it, and the ground that he can stand on there.
function WA.wayTo(entry)
  local to = entry.spot and middle(entry.agent) or usedFrom(entry.agent)
  return to, WA.ground(to)
end

-- The game's path to some ground, as places a step apart. The game makes one to anywhere, and it ends at the door when that
-- is closed. Nil while he follows one, for asking would break that off; walking with the arrow keys goes on.
local function pathTo(on)
  local player = Game_GetPlayer()
  if PathAgentIsPathing(player) then return nil end
  WA.ontoGround()
  local places = { AgentGetWorldPos(player) }
  PathAgentTo(player, on)
  if PathAgentIsPathing(player) then
    local length = PathAgentGetPathDistanceRemaining(player)
    for away = STEP, length + STEP, STEP do
      places[#places + 1] = PathAgentSamplePath(player, math.min(away, length))
    end
  end
  PathAgentStop(player)
  return places
end

local function getsThere(places, on) return apart(places[#places], on) <= ENDS end

local reached = {} -- spot -> whether there was a way to it when that was last asked

local function reaches(spot, on)
  local places = pathTo(on)
  if places then reached[spot] = getsThere(places, on) end
  return reached[spot]
end

-- Whether a place is in a spot, or no further than `margin` from it.
local function inside(spot, place, margin)
  local low, high = AgentGetProperty(spot, kExtentsMin), AgentGetProperty(spot, kExtentsMax)
  local at = AgentWorldToLocal(spot, place)
  return at.x >= low.x - margin and at.x <= high.x + margin and at.z >= low.z - margin and at.z <= high.z + margin
end

-- Whether he can use something from there; a knight high on a wall he cannot.
function WA.inReach(at, to) return VectorDistance(at, to) <= REACH end

-- Whether he can get to a thing, and whether he walks into a spot on the way. Nil while he is walking somewhere.
function WA.way(entry)
  local to, on = WA.wayTo(entry)
  local places, into = pathTo(on), false
  if not places then return nil end
  for _, spot in ipairs(spots()) do
    for _, place in ipairs(inside(spot.agent, places[1], 0) and {} or places) do
      into = into or inside(spot.agent, place, MARGIN)
    end
  end
  return getsThere(places, on) and WA.inReach(on, to), into
end

-- Everything there is, nearest first: the agent, where it is and how far away, and for a spot the node that it runs.
function WA.around()
  local still, from = WA.still(), AgentGetWorldPos(Game_GetPlayer())
  local found = {}
  for _, agent in ipairs(things(still)) do
    local at = AgentGetWorldPos(agent)
    local height = math.abs(at.y - from.y)
    local other = height > SET or height > FLOOR and math.abs(WA.ground(usedFrom(agent)).y - from.y) > FLOOR
    if still or not other then found[#found + 1] = { agent = agent, at = at, away = VectorDistance(from, at) } end
  end
  for _, spot in ipairs(still and {} or spots()) do
    local at = middle(spot.agent)
    local on = WA.ground(at)
    if apart(at, on) <= BESIDE and math.abs(on.y - from.y) <= FLOOR and reaches(spot.agent, on) then
      found[#found + 1] = { agent = spot.agent, at = at, away = apart(from, at), spot = spot.node }
    end
  end
  table.sort(found, function(a, b) return a.away < b.away end)
  -- Of spots that do the same the nearest is enough.
  local nodes, once = {}, {}
  for _, entry in ipairs(found) do
    if not (entry.spot and nodes[entry.spot]) then once[#once + 1] = entry end
    if entry.spot then nodes[entry.spot] = true end
  end
  return once
end
