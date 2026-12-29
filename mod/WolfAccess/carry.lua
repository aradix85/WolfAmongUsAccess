-- What he carries (Inventory.lua): pictures at the side of the screen, each with its name for a moment when it is new.
local WA = ...
local strings = WA.strings
local LOOK = 0.5 -- seconds between two looks

-- The keys by which the game knows them: in episode 3 there are two that are both called "Key".
local function items()
  local found = {}
  for _, item in ipairs(WA.kept(Inventory_Refresh, "inventoryItems")) do
    if item:ShouldDisplay() then found[#found + 1] = item.key end
  end
  return found
end

local function nameOf(item) return WA.clean(Dialog_GetText("ui_episode.dlog", item)) end

function WA.carried()
  local names = {}
  for i, item in ipairs(items()) do
    names[i] = nameOf(item)
  end
  return names
end

local known, lookedAt = nil, 0 -- item -> true

WA.everyFrame(function()
  if os.clock() - lookedAt < LOOK or not WA.able() then return end -- in a scene they are not on the screen
  lookedAt = os.clock()
  local now = {}
  for _, item in ipairs(items()) do
    now[item] = true
    if known and not known[item] then WA.add(strings.gained:format(nameOf(item))) end
  end
  for item in pairs(known or {}) do
    if not now[item] then WA.add(strings.lost:format(nameOf(item))) end
  end
  known = now
end)
