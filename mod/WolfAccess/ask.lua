-- Asking the game: its functions, the variables around them, and the words it draws.
local WA = ...

-- A function of the game by name. Which there are differs per Lua state: a scene has no menus until one opens.
function WA.ask(name, ...)
  local fn = rawget(_G, name)
  if fn then return fn(...) end
end

-- A variable that a function of the game keeps to itself. Read it from the game's own function, never from one that
-- stands in its place.
function WA.kept(fn, name)
  for i = 1, 60 do
    local found, value = debug.getupvalue(fn, i)
    if found == name then return value end
    if found == nil then return nil end
  end
end

-- A text without the game's marks for fonts and its line ends.
function WA.clean(text) return (text:gsub("%^[^%^]*%^", ""):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")) end

-- The words an agent draws, or nil. Most name a node in a dialogue that holds the words; the rest carry them.
function WA.drawn(agent)
  if AgentGetProperty(agent, "Text Alpha Multiply") == 0 then return nil end -- there, and not to be seen
  local node, text = AgentGetProperty(agent, "Text Dialog 2.0 Node Name"), nil
  if node and node ~= "" then text = Dialog_GetText(AgentGetProperty(agent, "Text Dialog 2.0 File"), node) end
  if not text or text == "" then text = TextGet(agent) end
  text = text and WA.clean(text) or ""
  return text ~= "" and text or nil
end

local ROW = 0.05 -- what differs less in height stands beside each other

-- These agents from the top down, and beside each other from left to right.
function WA.fromTheTop(agents)
  local places, sorted = {}, {}
  for i, agent in ipairs(agents) do
    local at = AgentGetWorldPos(agent)
    places[agent], sorted[i] = { row = math.floor(at.y / ROW + 0.5), x = at.x, order = i }, agent
  end
  table.sort(sorted, function(a, b)
    a, b = places[a], places[b]
    if a.row ~= b.row then return a.row > b.row end
    if a.x ~= b.x then return a.x < b.x end
    return a.order < b.order
  end)
  return sorted
end

-- What hangs on this agent and can be seen, itself first, and of each the same. What `skip` says yes to is left out, with
-- all that hangs on it.
function WA.seen(agent, skip, found)
  found = found or {}
  if AgentIsHidden(agent) or skip and skip(agent) then return found end
  found[#found + 1] = agent
  local children = {}
  for _, child in pairs(AgentGetChildren(agent) or {}) do
    children[#children + 1] = child
  end
  for _, child in ipairs(WA.fromTheTop(children)) do
    WA.seen(child, skip, found)
  end
  return found
end

-- A name of the makers as words, without those that only they use: "door3B" is "door 3B", "obj_deerSkullLogical" is
-- "deer skull".
function WA.words(name)
  local text = name
    :gsub("_", " ")
    :gsub("(%l)(%u)", function(before, after) return before .. " " .. after:lower() end)
    :gsub("(%l)(%d)", "%1 %2")
  local found = {}
  for word in text:gmatch("%S+") do
    if not WA.strings.makers[word:lower()] then found[#found + 1] = word end
  end
  return table.concat(found, " ")
end
