-- H reads back what was said, a line per press; Shift and H goes forward again. Either end is silent. Something new that is
-- said begins at the newest again.
local WA = ...
local LINES, TAIL = 50, 20000 -- lines to go back, and bytes of the log that hold more than that

-- Every scene is a Lua state of its own: what was said before it stands in the log, from the start of the game on.
local function before()
  local file = assert(io.open(WA.LOG, "rb"))
  file:seek("set", math.max(0, file:seek("end") - TAIL))
  local text, found = "\n" .. file:read("*a"), {}
  file:close()
  local start = text:match(".*()\n%S+ %S+ start ") or 1
  for line in text:sub(start):gmatch("\n%S+ %S+ say!? ([^\r\n]+)") do
    found[#found + 1] = line
  end
  return found
end

local said, back = before(), 0 -- and how many lines back was read last

function WA.remember(text)
  said[#said + 1], back = text, 0
end

WA.onKey(function(key, isDown)
  if key ~= "h" then return false end
  local to = back + (WA.isDown("shift") and -1 or 1)
  if isDown and to >= 1 and to <= math.min(#said, LINES) then
    back = to
    WA.sayAgain(said[#said + 1 - to])
  end
  return true
end)
