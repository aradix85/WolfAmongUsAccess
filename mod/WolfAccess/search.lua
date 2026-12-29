-- X searches the place: each press goes to the nearest thing that still has something new and that X did not go to yet.
-- After the last one it says what is left, and the next press goes round once more. What is out of reach, or beyond a spot that he
-- would walk into on the way, it leaves alone: going on with the story stays the player's choice.
local WA = ...
local strings = WA.strings

local been = {} -- agent -> true, in this round
local last = nil -- the entry that X went to last

local function counted(words, count) return (words[count] or words.other):format(count) end

local function open(entry)
  if WA.still() then return true end
  local gets, into = WA.way(entry)
  return gets ~= false and not into
end

-- What there is to say after a round: the things that still have something new, or else the ways and what lies beyond them.
local function over(fresh, ways, beyond)
  if fresh > 0 then return counted(strings.search_again, fresh) end
  local words = strings.searched
  if ways > 0 then words = words .. " " .. WA.counted("ways", ways) .. "." end
  if beyond > 0 then words = words .. " " .. counted(strings.search_beyond, beyond) end
  return CloseUp_CanBackout() and words .. " " .. strings.leave or words
end

WA.onKey(function(key, isDown)
  if key ~= "x" or not WA.able() then return false end
  if not isDown then return true end
  if WA.goingSaid() then
    WA.say(WA.goingSaid())
    return true
  end
  if last and last.brokenOff then been[last.agent] = nil end -- she stopped it on the way
  local left, fresh, ways, beyond = {}, 0, 0, 0
  for _, entry in ipairs(WA.look()) do
    if WA.groupOf(entry) == "ways" then ways = ways + 1 end
    if not entry.spot and WA.fresh(entry.agent) then
      if open(entry) then
        fresh = fresh + 1
        if not been[entry.agent] then left[#left + 1] = entry end
      else
        beyond = beyond + 1
      end
    end
  end
  last = left[1]
  if last then
    been[last.agent] = true
    local more = #left - 1
    WA.goTo(last, more > 0 and counted(strings.search_more, more) or nil)
  else
    been = {}
    WA.say(over(fresh, ways, beyond))
  end
  return true
end)
