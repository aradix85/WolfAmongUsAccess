-- Walks with only one way to go: he moves on while a key is held. The game draws an arrow for most, and nothing for some.
local WA = ...
local strings = WA.strings
local WAIT = 0.4 -- seconds: the arrow is drawn before the walk begins, and the camera has to stand where it will

local AGAIN = 2 -- seconds: a scene that ends brings the walk back, and then once is enough

local since = nil -- when a walk was asked for that is not said yet
local walking = false
local toldAt = nil -- when a walk was told last

-- Which arrow goes on: the game looks at how he stands before the camera, and turns it round for some.
local function onward()
  local mover = WA.kept(ChoredMovement_Start, "mMoveAgent")
  local up = WA.kept(ChoredMovement_SetJoystickDirection, "getPlayerRelativeDirection")(Vector(0, 1, 0))
  if AgentGetProperty(mover, "Chored Movement - Reverse Controls") then up = -up end
  return up > 0 and strings.up or strings.down
end

local function sentence()
  if ChoredMovement_IsActive() then return strings.one_way:format(onward()) end
  -- A function of the scene that hears the keys: there he walks by himself, and faster with the key.
  return Callback_OnNavigate:Exists() and strings.walk_faster or strings.walk_on
end

local function tell(say)
  toldAt = os.clock()
  say(sentence())
end

-- Whether he is on such a walk. After a long scene on the way it is told again.
function WA.oneWay() return walking or Callback_OnNavigate:Exists() end
function WA.tellWalk()
  if not since and toldAt and os.clock() - toldAt > AGAIN then tell(WA.add) end
end

WA.everyFrame(function()
  if not rawget(_G, "ChoredMovement_IsActive") then return end
  local now = ChoredMovement_IsActive() and not WA.paused() -- a pause stops him where Backspace had him walk
  if now and not walking then since = os.clock() end
  walking = now
  if since and os.clock() - since > WAIT then
    since = nil
    tell(WA.say)
  end
end)

WA.whenThere("ActionUI_Set", function()
  local original = ActionUI_Set
  ActionUI_Set = function(shown, attacks, moves, ...)
    -- An arrow up by itself, and no blow or dodge that is asked for: those are told by the fights.
    if shown and #attacks == 0 and #moves == 1 and moves[1] == "Move Up" and #Action_GetActiveActions() == 0 then
      since = os.clock()
    end
    return original(shown, attacks, moves, ...)
  end
end)

-- Backspace lets him walk the whole way, by the game's own function for who clicks. A movement key stops that.
WA.onKey(function(key, isDown)
  if key == "backspace" and walking then
    if isDown then WA.start(ChoredMovement_Path) end
    return true
  elseif WA.AGAIN[key] and toldAt and WA.able() and WA.oneWay() then
    if isDown then tell(WA.say) end
    return true
  end
  return false
end)
