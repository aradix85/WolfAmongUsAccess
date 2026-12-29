-- All that is around at once: with F6 in groups, in short when he can move for the first time in a scene, and what a close-up
-- shows when it begins.
local WA = ...
local strings = WA.strings

local ORDER = { "people", "ways", "things", "spent" }

-- Which group something belongs to. A way is a spot, or a thing whose word ends in one for a way, such as "Front Door" or
-- "Room 204".
function WA.groupOf(entry)
  if entry.spot then return "ways" end
  if PropertyHasGlobal(AgentGetProperties(entry.agent), "character.prop") then return "people" end
  local last = nil
  for word in WA.entryName(entry):lower():gmatch("%f[%w]%a%a+") do
    last = word
  end
  if strings.ways[last] then return "ways" end
  return WA.fresh(entry.agent) and "things" or "spent"
end

-- The names in each group, with where it is for who can walk there.
local function grouped(entries)
  local groups = {}
  for _, entry in ipairs(entries) do
    local group, name = WA.groupOf(entry), WA.entryName(entry)
    groups[group] = groups[group] or {}
    table.insert(groups[group], WA.still() and name or strings.placed:format(name, WA.where(entry)))
  end
  return groups
end

local function closeUp(entries)
  local names = {}
  for i, entry in ipairs(entries) do
    names[i] = WA.entryName(entry)
  end
  local words = #names == 0 and strings.close_up or strings.close_up_of:format(table.concat(names, ", "))
  return CloseUp_CanBackout() and words .. " " .. strings.leave or words
end

local function overview(entries)
  if #entries == 0 then return strings.nothing_near end
  local groups, parts = grouped(entries), {}
  for _, group in ipairs(ORDER) do
    if groups[group] then parts[#parts + 1] = strings.groups[group]:format(table.concat(groups[group], ", ")) end
  end
  return table.concat(parts, " ")
end

-- "2 people", "1 way"
function WA.counted(kind, count) return (strings.counts[kind][count] or strings.counts[kind].other):format(count) end

local function canGoOn()
  local words = WA.still() and strings.can_look or strings.can_move
  return words:format(WA.personName(AgentGetName(Game_GetPlayer())))
end

-- "Bigby can move. 1 person, 5 things, 2 ways."
local function place(entries)
  local groups, parts = grouped(entries), {}
  local things = #(groups.things or {}) + #(groups.spent or {})
  for _, count in ipairs({
    { "people", #(groups.people or {}) },
    { "things", things },
    { "ways", #(groups.ways or {}) },
  }) do
    if count[2] > 0 then parts[#parts + 1] = WA.counted(count[1], count[2]) end
  end
  return canGoOn() .. (#parts > 0 and " " .. table.concat(parts, ", ") .. "." or "")
end

local told = {} -- "walk" and "look" -> true, in this scene
local shown = nil -- the close-up that was told, until he is out of it: every use in it leaves its mode for a moment

-- What he can do now (free.lua): all there is when that is new, and after a long wait only that he can go on. A moment to
-- hit something and a walk with one way tell of themselves.
function WA.tell(moment, long)
  if moment == "hit" then return end
  if moment == "one way" then return long and WA.tellWalk() end
  local close = Game_GetMode() == eModeCloseUp
  local known = close and shown == moment or told[moment]
  shown = close and moment or nil
  told[moment] = not close
  if known then return long and WA.add(canGoOn()) end
  local entries = WA.look()
  WA.learn(entries)
  if moment == "look" and #entries == 0 then return end -- a gap in a walk that the scene leads
  WA.add(close and closeUp(entries) or place(entries))
end

WA.onKey(function(key, isDown)
  if key ~= "f6" or not WA.able() then return false end
  if isDown then WA.say(overview(WA.look())) end
  return true
end)
