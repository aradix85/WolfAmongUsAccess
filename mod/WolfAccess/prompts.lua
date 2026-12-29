-- The arrows that a fight asks for: a blow or a dodge (Action.lua). The game takes the arrow keys for them itself.
local WA = ...
local strings = WA.strings

local DIRECTIONS = { "Up", "Down", "Left", "Right" }
local AGAIN = 0.6 -- seconds: when it still asks by then, it is said once more

local last = "" -- what was asked in the frame before
local againAt = nil

-- Which it asks for now. A blow and a dodge to the same side are the same key.
local function asked()
  local found = {}
  for _, direction in ipairs(DIRECTIONS) do
    for _, agent in ipairs(Action_GetActiveActions()) do
      local wanted = AgentGetProperty(agent, ("Move %s Enabled"):format(direction))
        or AgentGetProperty(agent, ("Attack %s Enabled"):format(direction))
      if wanted and found[#found] ~= direction then found[#found + 1] = direction end
    end
  end
  return found
end

local function words(directions)
  local parts = {}
  for i, direction in ipairs(directions) do
    parts[i] = strings.arrows[direction]
  end
  return table.concat(parts, ", ")
end

WA.everyFrame(function()
  if not rawget(_G, "Action_GetActiveActions") then return end
  if #Action_GetActiveActions() > 0 then WA.slow(WA.FIGHT) end
  local time, now = os.clock(), WA.paused() and "" or words(asked())
  if now ~= last then
    last, againAt = now, nil
    if now == "" then return end
    WA.say(now)
    againAt = time + AGAIN
  end
  if againAt and time >= againAt then
    againAt = nil
    WA.say(now)
  end
end)
