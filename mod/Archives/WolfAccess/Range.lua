-- Stands before the game's own Range.lua, a small file that every Lua state loads at its start: so the mod starts in every
-- menu and every scene. First it makes the seven functions that the game's file makes, for the game cannot do without them.

function Range(min, max) return { min = min, max = max } end

-- The game's own reads the global r and not what it is given.
function RangeCopy(_) return Range(r.min, r.max) end

function RangeRandom(range) return math.random() * (range.max - range.min) + range.min end

function RangeWithin(range, value) return InRange(value, range.min, range.max) end

function RangeClamp(range, value) return Clamp(value, range.min, range.max) end

function RangeToString(range) return ("%.6f, %.6f"):format(range.min, range.max) end

function RangePrint(range) Print(RangeToString(range)) end

local file = assert(io.open("WolfAccess/main.lua", "rb"))
assert(load(file:read("*a"), "@main.lua", "t"))(false)
file:close()
