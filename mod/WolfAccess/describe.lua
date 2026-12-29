-- Descriptions: what can be seen and not heard, said at its moment. Each belongs to a piece of animation that a talk plays
-- (a chore), by its name; its parts have their time in it. The game's own clock of that piece goes along with slow motion,
-- with the menu, and when the game skips a stretch.
local WA = ...
local TEXTS = WA.load("descriptions")

local LATE = 1 -- seconds: what is later than this belongs to a stretch that was skipped
local EARLY = 1 -- seconds: a piece that ends this much before its last part has still shown it
local STARTS = 2 -- seconds in which the game has to begin with a piece

local running = {} -- the pieces that play, with the parts that are still to come
local told = {} -- name -> true: once in a scene

-- A name can be in two episodes for something else: then the number of the episode stands before it.
local function find(chore)
  local name = ResourceGetName(chore):lower():gsub("%.chore$", "")
  local episode = SubProject_GetCurrent():match("%d+") or ""
  local parts = TEXTS[episode .. ":" .. name] or TEXTS[name]
  if told[name] then return nil end
  told[name] = true
  return type(parts) == "string" and { { t = 0, text = parts } } or parts
end

local function say(part)
  if WA.settings.descriptions then WA.add(part.text) end
end

-- The game began with a piece. What belongs to its very start comes before the line that is spoken there.
local function begin(dialog, node, talk)
  local chore = DlgExchangeGetChore(dialog, node)
  local parts = chore and find(chore)
  if not parts then return end
  local rest = {}
  for _, part in ipairs(parts) do
    if part.t <= 0 then
      say(part)
    else
      rest[#rest + 1] = part
    end
  end
  if #rest > 0 then running[#running + 1] = { talk = talk, parts = rest, since = os.clock() } end
end

-- Says what is due of a piece. False when it is over.
local function follow(piece)
  piece.controller = piece.controller or DlgGetCurPlaybackController(piece.talk)
  if not piece.controller then return os.clock() - piece.since < STARTS end
  local playing = ControllerIsPlaying(piece.controller)
  if playing then piece.time = ControllerGetTime(piece.controller) end
  local time = piece.time or 0
  local due = playing and time or time + EARLY
  while piece.parts[1] and piece.parts[1].t <= due do
    local part = table.remove(piece.parts, 1)
    if part.t >= time - LATE then say(part) end
  end
  return playing and #piece.parts > 0
end

WA.hear("Callback_DialogOnExchangeBegin", begin)

WA.everyFrame(function()
  for i = #running, 1, -1 do
    if not follow(running[i]) then table.remove(running, i) end
  end
end)
