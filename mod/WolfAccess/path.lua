-- Walking to a thing or a spot without using it. A movement key breaks it off, as the game has it.
local WA = ...
local strings = WA.strings

local NEAR = 1 -- metres from where he was going that count as there
local STUCK = 3 -- seconds without getting any further
local FIRES = 1 -- seconds in which the game notices that he stands on a spot

local STOREY = 2 -- metres up or down: ground that is further can be that of another floor
local A_STEP = 0.5 -- metres: scenes begin with him twenty centimetres off; further away he is somewhere else, such as on a car

local walking = nil -- the walk he is on

-- The game asks where the nearest ground is without saying how high to look, and then can get the floor above: a click, and
-- Enter, sent him seven metres up in Toad's building. With a height the answer is right, but any corner when there is
-- nothing within it, such as under a ship at the ceiling. This stands in its place, for the game too.
local nearest = WalkBoxesPosOnWalkBoxes
WalkBoxesPosOnWalkBoxes = function(at, offset, boxes, height)
  if height then return nearest(at, offset, boxes, height) end
  local on = nearest(at, offset, boxes, STOREY)
  return math.abs(on.y - at.y) <= STOREY and on or nearest(at, offset, boxes)
end

function WA.ground(at) return WalkBoxesPosOnWalkBoxes(at, 0, PathAgentGetWalkBoxes(Game_GetPlayer())) end

-- A scene or a use can leave him beside the ground that he walks on, and from there the game finds no way to anything, or
-- puts him on another floor. The movement keys put him back on it at every step; this does the same before he sets off.
function WA.ontoGround()
  local player = Game_GetPlayer()
  local at = AgentGetWorldPos(player)
  local on = WA.ground(at)
  if Navigate_IsEnabled() and VectorDistance(at, on) < A_STEP then AgentSetWorldPos(player, on) end
end

function WA.walking() return walking ~= nil end

-- Where he is going, for who asks on the way: to walk there or to use something (use.lua). Nil when he is not.
function WA.goingSaid()
  local name = walking and walking.name or WA.underway()
  local left = PathAgentGetPathDistanceRemaining(Game_GetPlayer())
  return name and strings.under_way:format(name, WA.metres(left))
end

-- Whether he already stands where he would go for it.
function WA.there(entry)
  local _, on = WA.wayTo(entry)
  return VectorDistance(AgentGetWorldPos(Game_GetPlayer()), on) <= NEAR
end

function WA.stopWalking()
  if walking then PathAgentStop(Game_GetPlayer()) end
  walking = nil
end

-- Waits until the path ends. What is left of the path counts, not the straight line: he can have to go round something.
local function follow(walk)
  local player, least, at = Game_GetPlayer(), math.huge, os.clock()
  while walking == walk and PathAgentIsPathing(player) do
    local left = PathAgentGetPathDistanceRemaining(player)
    if left < least - 0.1 or WA.paused() then
      least, at = math.min(left, least), os.clock()
    end
    if os.clock() - at > STUCK then PathAgentStop(player) end
    WaitForNextFrame()
  end
end

-- The game runs what a spot does when he walks into it. Not always when he arrives by a path: then this does.
local function stepInto(spot, before, on)
  local since = os.clock()
  while os.clock() - since < FIRES do
    WaitForNextFrame()
    local left = VectorDistance(AgentGetWorldPos(Game_GetPlayer()), on) > NEAR
    if left or spot.mDialogID ~= before or not Game_GetMode().bPlayMode then return end
  end
  Trigger_OnEnterDialog(spot)
end

local function go(walk)
  local player, spot = Game_GetPlayer(), walk.entry.spot and walk.entry.agent
  local before = spot and spot.mDialogID
  WA.ontoGround()
  local to, on = WA.wayTo(walk.entry)
  PathAgentTo(player, on)
  WaitForNextFrame()
  follow(walk)
  if walking ~= walk then return end
  walking = nil
  local mode = Game_GetMode()
  if WA.paused() or mode.bPlayMode and DirectControl_IsMoving() then
    walk.entry.brokenOff = true
    return WA.sayOnceOn(strings.walk_off)
  end
  if not mode.bPlayMode then return end -- a scene took over, and speaks for itself
  local at = AgentGetWorldPos(player)
  local away = VectorDistance(at, to)
  local can = spot and "" or WA.verbsSaid(walk.entry.agent)
  if walk.more then can = (can == "" and "" or can .. ". ") .. walk.more end
  if can ~= "" then can = " " .. can end
  if VectorDistance(at, on) <= NEAR and WA.inReach(at, to) then
    WA.say(strings.arrived:format(walk.name) .. can)
    if spot then stepInto(spot, before, on) end
  else
    WA.say(strings.stopped:format(walk.name, WA.where({ at = to, away = away })) .. can)
  end
end

-- `more` is said once he is there.
function WA.walkTo(entry, name, more)
  WA.letGo()
  WA.stopWalking()
  walking = { entry = entry, name = name, more = more }
  WA.say(strings.walk_to:format(name, WA.metres(entry.away)))
  WA.start(go, walking)
end
