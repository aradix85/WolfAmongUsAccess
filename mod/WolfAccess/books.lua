-- The two books whose pages turn: how many there are, and which one is open. The game turns them itself with left and right.
local WA = ...
local strings = WA.strings

local page = nil -- the one that was said last

-- Which page is open and how many there are, or nil when none is open yet. One script serves them (Book.lua), but the book of symbols in episode 1
-- has functions of its own in its scene.
local function open()
  if not SceneIsActive("ui_hud_book.scene") then return nil end
  if rawget(_G, "bookStart") then return WA.kept(bookStart, "mCurrentPage"), WA.kept(bookStart, "mMaxPages") end
  local symbols = LogicGet("2BusinessOffice - Book Page")
  if symbols > 0 then return symbols, 4 end
end

WA.everyFrame(function()
  local now, pages = open()
  if now == page then return end
  if not page then
    WA.add(strings.book:format(pages, now))
  elseif now then
    WA.add(strings.page:format(now, pages))
  else
    WA.add(strings.book_closed)
  end
  page = now
end)
