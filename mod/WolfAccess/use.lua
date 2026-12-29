-- Using a thing as the game does when it is clicked (Navigate.lua): he walks to it if he has to, turns to it and uses it. A
-- movement key on the way breaks it off, and then nothing is used.
local WA = ...
local strings = WA.strings

local AT_ONCE, SHOWS = 0.3, 0.8 -- seconds: a use that is over sooner did nothing, unless something shows by then

local going, wanted, latest = nil, nil, nil -- what he is on his way to; what comes after it; what was asked for last
local using = nil -- what he is on his way to or uses, until that is over

local function pathToAndUse()
  local onMouse = WA.kept(Navigate_OnButtonSouth, "OnMouseLDown")
  local onUse = WA.kept(onMouse, "OnUseAgent")
  return WA.kept(onUse, "PathToAndUseAgent")
end

-- The game says that it begins to use something. What follows can last as long as a whole fight.
local function onUse()
  local use = going
  going = nil
  if not use then return end
  use.began, use.mode = os.clock(), Game_GetMode()
end

local function close(use) return WA.kept(pathToAndUse(), "PlayerWithinAgentUseRadius")(use.agent) end

-- Whether he let go of it on the way: a movement key, a menu or a scene does that.
local function letGo() return WA.kept(pathToAndUse(), "mPathToAgent") == nil end

-- Why nothing was used, in a sentence; nothing when a scene took over on the way, or when the player chose something else.
local function reason(use)
  local mode = Game_GetMode()
  if use.dropped or Reticle_IsCombatMode() or not (mode.bPlayMode or WA.paused()) then return nil end
  if letGo() then return strings.walk_off end
  return close(use) and strings.nothing or strings.no_way
end

-- Whether what began was over at once and left everything as it was: the story has nothing there yet.
local function idle(use)
  if os.clock() - use.began > AT_ONCE then return false end
  while os.clock() - use.began < SHOWS do
    WaitForNextFrame()
  end
  local same = Game_GetMode() == use.mode and Reticle_IsSelectionEnabled()
  return same and latest == use and not Reticle_IsCombatMode()
end

local function run(use)
  Reticle_SelectAgent(use.agent)
  if going ~= use then return end -- a thing that is used as soon as it is pointed at
  Reticle_SelectDirection(use.direction or WA.kept(Reticle_SelectDirection, "mReticleDirections")[1])
  WA.ontoGround()
  pathToAndUse()(use.agent)
  -- The game gives up when the walk ends a step short of its place. Once he is near enough, the same call uses the thing.
  local again = going == use and not letGo() and close(use) and AgentGetProperty(use.agent, "Game Selectable")
  if again then pathToAndUse()(use.agent) end
end

local function go()
  WaitForNextFrame() -- what was asked for is said first
  while wanted do
    local use = wanted
    going, wanted, using = use, nil, use.agent
    WA.guard(run, use)
    using = nil
    if going == use then
      going = nil
      local words = reason(use)
      if words then WA.sayOnceOn(words) end
    elseif idle(use) then
      WA.add(strings.nothing) -- she can have gone on in the list by now
    end
  end
end

-- What he is on his way to, to use it: its name.
function WA.underway()
  local use = wanted or going
  return use and use.name
end
function WA.using() return using end

-- Lets go of the thing that he is on his way to.
function WA.letGo()
  if not going then return end
  going.dropped = true
  WA.kept(Navigate_OnButtonUp, "StopPathing")()
end

-- Uses an agent with what stands on that button (the first when none is given). False when he is on his way there already
-- for the same. `name` is what it is called.
function WA.use(agent, name, direction)
  if going and going.agent == agent and going.direction == direction and not going.dropped then return false end
  WA.stopWalking()
  wanted = { agent = agent, name = name, direction = direction }
  latest = wanted
  if going then
    WA.letGo()
  else
    WA.start(go)
  end
  return true
end

WA.hear("Callback_OnUseAgent", onUse)
