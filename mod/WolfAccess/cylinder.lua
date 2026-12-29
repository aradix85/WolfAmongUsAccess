-- The cylinder with four rings in episode 2 (WitchingWell.lua): which ring he holds, how each stands, and when it is solved.
-- The game turns it itself with the arrow keys.
local WA = ...
local strings = WA.strings

local LAYOUT = "WitchingWellGlamourCylinder.imap"
local FACE = "2CorpseInvestigation - Cylinder Face on Panel %d"
local RINGS, FACES = 4, 4
local TURNED, MOVED = 0.7, 0.1 -- seconds: after a turn the game has yet to note how the ring stands

local on, ring, sayAt = false, 1, nil

local function state()
  local right = 0
  for i = 1, RINGS do
    if LogicGet(FACE:format(i)) == 1 then right = right + 1 end
  end
  local face = LogicGet(FACE:format(ring))
  return (face == 1 and strings.ring_right or strings.ring):format(ring, face, right, RINGS)
end

-- The piece of animation that plays tells which ring it is about: turning one plays number 1 to 4 for the first ring, 5 to
-- 8 for the second, and so on; going to another plays the number of the ring that he leaves.
local function follow(dialog, node)
  local chore = on and DlgExchangeGetChore(dialog, node)
  if not chore then return end
  local name = ResourceGetName(chore):lower()
  local turned = name:match("logic_cylindertwist%a+_(%d+)")
  local way, left = name:match("cylinderpanel(%a+)_(%d+)fixed")
  if turned then
    ring = math.ceil(turned / FACES)
  elseif way then
    ring = (left - 1 + (way == "right" and 1 or -1)) % RINGS + 1
  else
    return
  end
  sayAt = os.clock() + (turned and TURNED or MOVED)
end

WA.hear("Callback_DialogOnExchangeBegin", follow)

WA.everyFrame(function()
  local now = InputMapperIsActive(LAYOUT) == true
  if now and not on then
    ring, sayAt = 1, nil
    WA.add(strings.cylinder .. " " .. state())
  end
  on = now
  if on and sayAt and os.clock() >= sayAt then
    sayAt = nil
    WA.say(state())
  end
end)

WA.onKey(function(key, isDown)
  if not on or not WA.AGAIN[key] then return false end
  if isDown then WA.say(state()) end
  return true
end)
