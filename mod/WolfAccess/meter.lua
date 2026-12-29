-- The meter that runs out at the bottom of the screen (PanicMeter.lua): how much is left, at every quarter.
local WA = ...
local LONG = 5 -- seconds: when a quarter is gone sooner, it is over before it is said

local since, left = nil, 4 -- when this quarter began, and how many are left

-- What is left as it was last told, or nil when there is no meter or it has only begun.
function WA.timeLeft() return since and WA.strings.meter[left] end

WA.everyFrame(function()
  if not SceneIsActive("ui_panicMeter.scene") then
    since, left = nil, 4
    return
  end
  local time = os.clock()
  since = since or time
  local quarters = math.ceil(AgentGetProperty("logic_panicMeter", "Panic Meter - Timer Value") * 4)
  if quarters < left then
    if time - since > LONG and WA.strings.meter[quarters] then WA.add(WA.strings.meter[quarters]) end
    since, left = time, quarters
  end
end)
