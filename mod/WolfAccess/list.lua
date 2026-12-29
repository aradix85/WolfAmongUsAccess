-- The list of what is around: walking through it, saying what is chosen, using it or walking there, and telling what is new.
local WA = ...
local strings = WA.strings

local KEEPS, MOVED = 3, 1 -- seconds and metres: until then the list stays as it was, so that a step goes to the next thing
local LOOK = 0.5 -- seconds between two looks at what is new

local list = { entries = {}, at = -KEEPS } -- with where he stood, and whether he could only look
local chosen = nil -- the agent that is chosen
local told = nil -- what could be done with it when that was last said
local used = nil -- what he used last, until it is over and what came of it is told
local known, begun = {}, false -- thing, or the node of a spot -> true: what was there before; whether that is noted
local lookedAt = 0

local function take(entries)
  list = { entries = entries, at = os.clock(), from = AgentGetWorldPos(Game_GetPlayer()), still = WA.still() }
end

local function refresh()
  local old = os.clock() - list.at >= KEEPS or WA.still() ~= list.still
  if old or VectorDistance(AgentGetWorldPos(Game_GetPlayer()), list.from) >= MOVED then take(WA.around()) end
end

-- The place in the list of what is chosen, and nil when it is gone.
local function place()
  for i, entry in ipairs(list.entries) do
    if entry.agent == chosen then return i end
  end
end

function WA.entryName(entry)
  if entry.spot then return WA.spotName(entry.agent) end
  local all = {}
  for i, one in ipairs(list.entries) do
    all[i] = one.agent
  end
  return WA.nameOf(entry.agent, all)
end

local function verbsSaid(entry) return entry.spot and "" or WA.verbsSaid(entry.agent) end

-- One thing in full: "Desk, 2 o'clock, 5 meters", which of how many it is unless it is only told of, and what can be done
-- with it. In a close-up it is all in front of him.
local function sentence(entry, number)
  local parts = { (WA.entryName(entry):gsub("^%l", string.upper)) }
  if number and not entry.spot and not WA.fresh(entry.agent) then parts[#parts + 1] = strings.spent end
  if not WA.still() then
    if not entry.spot and WA.way(entry) == false then parts[#parts + 1] = strings.out_of_reach end
    parts[#parts + 1] = WA.where(entry)
  end
  if number then parts[#parts + 1] = strings.place:format(number, #list.entries) end
  local words, verbs = table.concat(parts, ", "), verbsSaid(entry)
  return verbs == "" and words or words .. ". " .. verbs
end

local function mark(entry)
  chosen, told = entry.agent, verbsSaid(entry)
end

local function choose(number)
  mark(list.entries[number])
  WA.say(sentence(list.entries[number], number))
end

local function step(by)
  refresh()
  local count = #list.entries
  if count == 0 then return WA.say(strings.nothing_near) end
  local now = place()
  choose(now and (now - 1 + by) % count + 1 or by > 0 and 1 or count)
end

-- What is around at this moment.
function WA.look()
  take(WA.around())
  return list.entries
end

-- Goes to one of those, or says it when he is there already. `more` is said once he is there.
function WA.goTo(entry, more)
  mark(entry)
  if not (WA.still() or WA.there(entry)) then return WA.walkTo(entry, WA.entryName(entry), more) end
  WA.say(sentence(entry, place()) .. (more and ". " .. more or ""))
end

local function again()
  WA.look()
  local number = place()
  if number then
    choose(number)
  else
    step(1)
  end
end

-- What is chosen, as it is now; that it went away is said.
local function current()
  refresh()
  local entry = list.entries[place()]
  if entry then return entry end
  chosen = nil
  WA.say(strings.gone)
end

local function walk()
  if WA.still() then
    if CloseUp_CanBackout() then return WA.start(CloseUp_Exit) end
    return WA.say(strings.no_way_out)
  end
  if not chosen then return WA.say(strings.choose_first) end
  local entry = current()
  if entry then WA.walkTo(entry, WA.entryName(entry)) end
end

local function use(number)
  local entry = chosen and current()
  if not entry then return end
  if entry.spot then return WA.walkTo(entry, WA.entryName(entry)) end -- there is nothing to use about it
  local verbs = WA.verbs(entry.agent)
  local verb = verbs[number]
  if not verb and (number > 1 or #verbs > 0) then return WA.say(strings.no_verb) end
  if not WA.use(entry.agent, WA.entryName(entry), verb and verb.button) then return end -- on his way there already
  used = entry.agent
  if verb then WA.say(verb.words .. ".") end
end

-- Takes all of this as known, and gives how much of it is new, with the first of that.
function WA.learn(entries)
  local new, first, here = 0, nil, {}
  for _, entry in ipairs(entries) do
    local key = entry.spot or entry.agent
    if not known[key] then
      new, first = new + 1, first or entry
    end
    known[key], here[key] = true, true
  end
  -- A way that closes is told again when it opens. Where he cannot choose his way there are no spots, open or not.
  local roams = not WA.still() and not Callback_OnNavigate:Exists()
  for key in pairs(known) do
    if roams and type(key) == "string" and not here[key] then known[key] = nil end
  end
  return new, first
end

-- What appeared is told, the nearest by name. It becomes the chosen one when it came from using that: a window that opens
-- shows what is on its ledge. A way that opens is news as well, such as an elevator; what is there when a scene begins is not.
local function tellNew(entries)
  local begins = not begun
  begun = true
  local new, first = WA.learn(entries)
  if new == 0 or begins then return false end
  take(entries)
  WA.add(strings.new_thing:format(sentence(first)))
  if new > 1 then WA.add((strings.new_more[new - 1] or strings.new_more.other):format(new - 1)) end
  if not place() or chosen == used then mark(first) end
  return true
end

-- Looking into a mouth can bring the verb that takes something out of it.
local function tellVerbs(entries)
  for _, entry in ipairs(entries) do
    local verbs = entry.agent == chosen and verbsSaid(entry) or ""
    if verbs ~= "" and verbs ~= told then
      told = verbs
      WA.add(WA.entryName(entry) .. ". " .. verbs)
    end
  end
end

WA.everyFrame(function()
  local mode = WA.ask("Game_GetMode")
  -- A door that was chosen before the fight may not take its keys.
  if mode and (mode == eModeAction or mode == eModeStruggle) then chosen = nil end
  local time, busy = os.clock(), WA.walking() or WA.underway() or WA.aiming()
  if time - lookedAt < LOOK or busy or not WA.free() or Reticle_IsCombatMode() then return end
  lookedAt = time
  local entries = WA.around()
  if not tellNew(entries) then tellVerbs(entries) end
  used = WA.using()
end)

local KEYS = {
  pagedown = function() step(1) end,
  pageup = function() step(-1) end,
  home = again, -- F6 tells them all (overview.lua)
  backspace = walk,
  enter = function() use(1) end,
}

WA.onKey(function(key, isDown)
  local number = tonumber(key)
  local act = KEYS[key] or number and function() use(number) end
  if not act or not WA.able() then return false end
  if isDown then act() end
  return true
end)
