-- WolfAccess for The Wolf Among Us Remastered: reads the game aloud and lets the keyboard play it.
-- Made by jeremdo95 (MIT, LICENSE.txt) and changed since by aradix85; CONTRIBUTING.md says what is where.
--
-- Range.lua runs this file at the start of every Lua state: each menu and each scene has one of its own. The first time,
-- before the game exists, AT_START is true: then there is only the log to begin.
local AT_START = ...

local WA = { build = "1.0 aradix85" }
WolfAccess = WA

local DIR = "WolfAccess/"
WA.LOG = DIR .. "wolfaccess.log"
local logFile = assert(io.open(WA.LOG, "a"))

-- What was said and what went wrong, a line each, that is there too when the game stops.
function WA.log(text)
  logFile:write(os.date("%Y-%m-%d %H:%M:%S "), tostring(text), "\n")
  logFile:flush()
end

-- Runs a function inside the game: a fault is written down, once, and does not stop the game.
local complained = {}
function WA.guard(fn, ...)
  local ok, result = pcall(fn, ...)
  if ok then return result end
  if not complained[result] then
    complained[result] = true
    WA.log("error: " .. tostring(result))
  end
end

-- Runs a file of the mod and gives what it returns. (The engine's own loadfile looks in the game's archives.)
function WA.load(name)
  local file = assert(io.open(DIR .. name .. ".lua", "rb"))
  local source = file:read("*a")
  file:close()
  return assert(load(source, "@" .. name .. ".lua", "t"))(WA)
end

-- What the game may wait in, such as opening a page, gets a thread of its own.
function WA.start(fn, ...)
  local given = table.pack(...)
  ThreadStart(function() WA.guard(fn, table.unpack(given, 1, given.n)) end)
end

-- The one clock: every frame each part has its turn, in the order in which they asked.
local parts = {}
function WA.everyFrame(fn) parts[#parts + 1] = fn end

-- The game's scripts load after the mod: `fn` runs once, when the game has something by this name.
local awaited = {}
function WA.whenThere(name, fn) awaited[#awaited + 1] = { name = name, fn = fn } end

-- `fn` hears what the game tells through a callback of its own.
function WA.hear(name, fn)
  WA.whenThere(name, function()
    _G[name]:Add(function(...) WA.guard(fn, ...) end)
  end)
end

local function arrivals()
  for i = #awaited, 1, -1 do
    if rawget(_G, awaited[i].name) then WA.guard(table.remove(awaited, i).fn) end
  end
end

if AT_START then
  WA.log("start " .. WA.build)
  return
end

WA.strings, WA.settings = WA.load("strings"), WA.load("settings")
for _, name in ipairs({
  "ask",
  "keyboard",
  "history",
  "speech",
  "pace",
  "pause", -- before all that has something to say when the game goes on
  "title",
  "swift",
  "menus",
  "talks",
  "choices",
  "defeat",
  "names",
  "sight",
  "free",
  "where",
  "around",
  "path",
  "use",
  "targets",
  "walks",
  "cylinder",
  "places",
  "overview",
  "list",
  "search",
  "carry",
  "books",
  "prompts",
  "mash",
  "meter",
  "status",
  "describe",
}) do
  WA.load(name)
end

ThreadStart(function()
  while true do
    WaitForNextFrame()
    arrivals()
    for _, part in ipairs(parts) do
      WA.guard(part)
    end
  end
end)
