-- Speech: every text goes to a small program of ours, which hands it to NVDA, speech and braille in one. Its pipe opens as
-- a file does, and a text is a line in it; mod\speech\WolfAccess.cpp is the other side. It runs as long as the game.
local WA = ...

local PIPE = [[\\.\pipe\WolfAccess]]
local PROGRAM = [[WolfAccess\nvda\WolfAccess.exe]]
local pipe, started, waiting = io.open(PIPE, "wb"), false, ""

-- The game's own way to run a program, without a window; it comes back when that program ends, and at once, with false,
-- when it did not start. The program says its first words by itself: at the start of the game this Lua state is gone
-- before the pipe is there.
local function start()
  if started then return end
  started = true
  WA.log("starts the program that speaks")
  WA.start(
    function() assert(PlatformLaunchProcess(PROGRAM .. " " .. WA.strings.loaded) ~= false, PROGRAM .. " does not start") end
  )
end
if not pipe then start() end

-- What cannot go yet, because the program is still starting, goes along with a later frame.
local function deliver()
  if waiting == "" then return end
  pipe = pipe or io.open(PIPE, "wb") or start()
  if pipe and pipe:write(waiting) and pipe:flush() then
    waiting = ""
  else
    pipe = nil
  end
end
WA.everyFrame(deliver)

local function send(kind, text)
  waiting = waiting .. kind .. text .. "\n"
  deliver()
end

local function speak(kind, mark, text)
  text = text:gsub("%s+", " ") -- a line end would end the text
  -- Not the address of the player, on the page of the Telltale account: a log is a thing to send along with a question.
  WA.log(mark .. " " .. text:gsub("%S+@%S+", WA.strings.address))
  WA.remember(text)
  send(kind, text)
end

-- An answer to a key: it cuts off what is being said.
function WA.say(text) speak("!", "say!", text) end

-- What comes by itself: it waits its turn.
function WA.add(text) speak("+", "say", text) end

-- What was said before (history.lua).
function WA.sayAgain(text) send("!", text) end
