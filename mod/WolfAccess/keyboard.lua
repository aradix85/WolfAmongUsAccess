-- The keyboard. The engine tells only whether a key is down; this makes presses and releases of it.
local WA = ...

local CODES = WA.load("keys")
local TYPING = "keyboardInput.imap" -- on while the game takes a text, such as an e-mail address: letters are that text
local takers, down = {}, {}

-- The keys that ask to hear all of it once more, where a moment has its own words for that.
WA.AGAIN = { home = true, f6 = true }

-- `take` gets every key by name, with true when it goes down and false when it comes up. The first that returns true
-- keeps it: parts that ask earlier go before.
function WA.onKey(take) takers[#takers + 1] = take end
function WA.isDown(name) return down[name] == true end

WA.everyFrame(function()
  local typing = InputMapperIsActive(TYPING)
  for name, code in pairs(CODES) do
    local now = InputPCIsVKeyPressed(code) == true and not (typing and #name == 1 and not down[name])
    if now ~= (down[name] or false) then
      down[name] = now
      for _, take in ipairs(takers) do
        if WA.guard(take, name, now) then break end
      end
    end
  end
end)

for name, key in pairs({ speakers = "f2", descriptions = "f3", slow = "f5" }) do
  WA.onKey(function(pressed, isDown)
    if pressed ~= key then return false end
    if isDown then WA.say(WA.strings[name][WA.settings:switch(name) and "on" or "off"]) end
    return true
  end)
end
