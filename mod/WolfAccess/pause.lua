-- Space stops the game, and then every other key of it is dead, Escape too. The game tells that only by a word on the
-- screen. And what a pause means for the rest: what was asked of the player before it is told anew when the game goes on.
local WA = ...

-- Whether the game stands still: this pause, or a menu.
function WA.paused()
  local mode = WA.ask("Game_GetMode")
  return mode ~= nil and mode.bPausesGame == true
end

local bySpace = false
WA.everyFrame(function()
  local now = WA.paused() and Game_GetMode() == eModePaused
  if now ~= bySpace then WA.say(now and WA.strings.paused or WA.strings.resumed) end
  bySpace = now
end)

-- News that a pause can bring about, such as a walk that it broke off: it would cut off what is said of the pause, so it
-- comes when the game goes on, behind the word for that.
function WA.sayOnceOn(text)
  if not WA.paused() then return WA.say(text) end
  WA.start(function()
    while WA.paused() do
      WaitForNextFrame()
    end
    WaitForNextFrame()
    WA.add(text)
  end)
end
