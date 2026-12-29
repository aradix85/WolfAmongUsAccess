-- Slow motion: the whole game slows down while there is something to answer, if the player wants that (F5).
local WA = ...
WA.FIGHT = 0.75 -- a blow that is asked for
WA.CHOICE = 0.35 -- more than one thing to choose from
local LASTS = 2 -- seconds after the last one: a row of them stays slow

local scale, asked, last = 1, nil, -LASTS
-- The game keeps its pace from one Lua state to the next: a scene that ended in slow motion left the next one slow.
SetTimeScale(scale)

-- For as long as something asks for it, in every frame. Of two the slowest.
function WA.slow(to) asked = math.min(asked or to, to) end

WA.everyFrame(function()
  local time, to = os.clock(), asked
  if to then last = time end
  if not to and time - last < LASTS then to = WA.FIGHT end
  if not to or not WA.settings.slow then to = 1 end
  asked = nil
  if to == scale then return end
  scale = to
  SetTimeScale(to)
end)
