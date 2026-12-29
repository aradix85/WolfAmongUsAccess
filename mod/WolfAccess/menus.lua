-- Menus, all of them by one rule: say what is chosen, with every word that hangs under it, as the game draws it.
--
-- While a menu is open the game is told that a controller is in use. Then it chooses the first thing by itself, moves by
-- its own rules and says in a legend what each button does; the keys only become the buttons of that controller.
local WA = ...
local strings, ask = WA.strings, WA.ask

-- stylua: ignore
local BUTTONS = {
  up = 524, down = 525, left = 527, right = 526, enter = 512, escape = 513, x = 514, y = 515, pageup = 516, pagedown = 517,
}
-- In these layouts Escape and the arrow keys do something beside what their button does: one press would count twice.
local DOUBLED = {
  "Menu_CoverFlow.imap",
  "Menu_CoverFlow_Chapters.imap",
  "Menu_Grid.imap",
  "uiz_Setting.imap",
  "backbutton.imap",
}
local STEPS = { up = -1, down = 1 }
local KEYS = { [27] = true, [37] = true, [39] = true }
local ORDERS = { { "facebutton_down", "Enter" }, { "facebutton_left", "X" }, { "facebutton_up", "Y" } } -- and their keys
local ICONS = { lock_icon = strings.locked, new_icon = strings.new }
-- Tiles that show only a picture: what the game calls them, by the title of the page.
local TILES = {
  header_fablepedia = { name = "Fablespedia_GetName", open = "Fablespedia_IsUnlocked", secret = true },
  header_achievements = { name = "Achievements_GetName", open = "Achievements_IsUnlocked" },
}
local CONTROLS = "header_viewcontrols" -- a picture of the keys, without ours: the mod has a list in its place
local SETTLED = 0.1 -- seconds without a change before a new page is said
local NOTHING_TO_CHOOSE = 2 -- seconds after which a page without anything chosen is said too
local LOOK_AGAIN = 0.1 -- seconds between looks at a thing that stays chosen, for its value
local AFTER_KEY = 0.3 -- seconds after a key in which it looks every frame: an answer has to come at once

local function menu() return ask("UIZ_GetActiveMenu") end

local function playing() return rawget(_G, "isVideoPlaying") == true end

local now = {} -- the page that is open, and what was last seen of it

-- Whether a page takes keys. The game switches its layouts on last, when everything stands where it belongs, and off
-- first when the page closes.
local function ready(page)
  for layout in pairs(page.inputMaps) do
    if InputMapperIsActive(layout) then return not playing() end
  end
  return false
end

---------------------------------------------------------------------------------------------------
-- What a page says
---------------------------------------------------------------------------------------------------

local function legend(page)
  local found = {}
  for _, widget in ipairs(page.registeredWidgets) do
    for _, button in ipairs(widget.gamepadOnly and widget.buttons or {}) do
      found[button.whichButton] = button
    end
  end
  return found
end

-- One text of many, with a mark between them where the one before does not end in one.
local function join(list, mark)
  local text = ""
  for _, one in ipairs(list) do
    if one ~= "" then text = text == "" and one or text .. (text:find("[%.%?!:]$") and " " or mark) .. one end
  end
  return text
end

-- Every word and mark on an agent and on what hangs under it.
local function words(agent, skip)
  local found = {}
  for _, one in ipairs(WA.seen(agent, skip)) do
    local name = AgentGetName(one)
    for icon, word in pairs(ICONS) do
      if name:find(icon, 1, true) then found[#found + 1] = word end
    end
    found[#found + 1] = WA.drawn(one)
  end
  return found
end

local function append(list, more)
  for _, one in ipairs(more) do
    list[#list + 1] = one
  end
end

local function tile(page, cell)
  local entry, kind = cell.fpName, TILES[page.titleText]
  if type(entry) == "table" then return { WA.clean(entry.name) } end
  if not kind then return {} end
  local open, found = ask(kind.open, entry), {}
  if open or not kind.secret then found[1] = WA.clean(ask(kind.name, entry)) end
  if not open then found[#found + 1] = strings.locked end
  return found
end

local function indexOf(list, wanted)
  for i, one in ipairs(list) do
    if one == wanted then return i end
  end
end

-- The place of a tile among those with the same name and another number: f1_3 is the third of f1.
local function placeOf(page, cell)
  local name, number = AgentGetName(cell):match("^(.-)(%d+)$")
  local count = 0
  for _, one in ipairs(page.cells) do
    if AgentGetName(one):match("^(.-)%d+$") == name then count = count + 1 end
  end
  return strings.place:format(tonumber(number), count)
end

-- What is chosen and its words, with its place where the page shows a row or a wall of them.
local function chosen(page)
  if page.titleText == CONTROLS then
    return now.line, { strings.controls[now.line], strings.place:format(now.line, #strings.controls) }
  end
  if page.panels and not page.getCell then
    local panel = page.desiredPanel
      or (page.isCoverFlow and CoverFlow_GetCenterPanel or VerticalList_GetCenterPanel)(page)
    if not panel then return nil, {} end
    local found = words(panel)
    found[#found + 1] = strings.place:format(indexOf(page.panels, panel), #page.panels)
    return panel, found
  end
  local item = Buttons_GetSelected(UIZ_GetScene())
  if not item then
    Buttons_SelectDefault(UIZ_GetScene()) -- the game does this as the page opens, when its buttons may still be hidden
    return nil, {}
  end
  local found = page.getCell and tile(page, item) or {}
  append(found, words(item))
  if page.getCell and page.cells then found[#found + 1] = placeOf(page, item) end
  return item, found
end

-- The words that stand still beside what can be chosen: the title, a message, the question of a popup.
local function around(page)
  if page.titleText == CONTROLS then return strings.controls_title end
  local found, done = {}, {}
  local function skip(agent)
    local moves = agent.mbSelected ~= nil or agent.cursorOnly or agent.gamepadOnly or agent == page.contentParent
    if done[agent] or moves or page.panels and indexOf(page.panels, agent) then return true end
    done[agent] = true
  end
  for _, widget in ipairs(page.registeredWidgets) do
    append(found, words(widget, skip))
  end
  append(found, words(page, skip)) -- what the page draws without having it in its list
  for i = #found, 1, -1 do
    if not found[i]:find("%a") then table.remove(found, i) end -- the clock of a film
  end
  return join(found, ". ")
end

-- What the legend lets a key do beside choosing: Enter: Rewind. X: Change Save File.
local function orders(page)
  local entries, found = legend(page), {}
  for _, order in ipairs(ORDERS) do
    local entry = entries[order[1]]
    local does = entry and entry.command and WA.drawn(entry)
    if does then found[#found + 1] = strings.key:format(order[2], does) end
  end
  return join(found, ". ")
end

---------------------------------------------------------------------------------------------------
-- When it is said
---------------------------------------------------------------------------------------------------

-- The game goes back to the mouse at every arrow key and every move of the mouse: not while a menu is open. It holds on
-- to the function it called first, so ours have to stand there before the first key of a scene.
local function takeInput()
  for _, name in ipairs({ "Input_OnKeyboardEvent", "Input_OnMouseMove", "Input_OnMouseEvent" }) do
    local original = _G[name]
    _G[name] = function(event)
      if not menu() then return original(event) end
    end
  end
  ForceInputMode(true) -- the game remembers the controller of the menu that this scene was chosen in
end

-- The game begins a page at the button that it made first, and that can be one halfway: which, depends on the pages that
-- were open before. Now it is the highest, and of two beside each other the left one.
local function startAtTheTop()
  local original = Buttons_SelectDefault
  Buttons_SelectDefault = function(scene, ...)
    if scene.mButtons then scene.mButtons = WA.fromTheTop(scene.mButtons) end
    return original(scene, ...)
  end
end
WA.whenThere("Buttons_SelectDefault", startAtTheTop)

local function cutDoubled()
  for _, layout in ipairs(DOUBLED) do
    for i = InputMapperGetNumEvents(layout) - 1, 0, -1 do
      if KEYS[InputMapperGetInput(layout, i)] then InputMapperDeleteEvent(layout, i) end
    end
  end
end

local function new(words_)
  local before, found = {}, {}
  for _, word in ipairs(now.words) do
    before[word] = true
  end
  for _, word in ipairs(words_) do
    if not before[word] then found[#found + 1] = word end
  end
  return found
end

local function open(page)
  if not page then
    now.page = nil
    ForceInputMode(true)
    return
  end
  if cutDoubled then
    cutDoubled()
    cutDoubled = nil
  end
  ForceInputMode(false)
  local time = os.clock()
  now = {
    page = page,
    line = 1,
    item = nil,
    words = {},
    around = "",
    orders = "",
    said = false,
    openedAt = time,
    changedAt = time,
    itemAt = time,
    keyAt = 0,
    lookedAt = 0,
  }
end

local function sayPage()
  local whole = join({ now.around, join(now.words, ", "), now.orders }, ". ")
  if whole ~= "" then WA.say(whole) end
  now.said = true
end

WA.everyFrame(function()
  if takeInput then
    if not rawget(_G, "ForceInputMode") then return end -- the game's own scripts can be later than the mod
    takeInput()
    takeInput = nil
  end
  local page = menu()
  if page ~= now.page then open(page) end
  if not page or not ready(page) then return end
  local time = os.clock()
  if now.said and time - now.keyAt > AFTER_KEY and time - now.lookedAt < LOOK_AGAIN then return end
  now.lookedAt = time
  local item, found = chosen(page)
  if not item and now.item then return end -- the game lets go of it for a moment, and then takes the same again
  local beside, does = around(page), orders(page)
  if does == "" then does = now.orders end -- the game takes the legend away for a moment at every step
  local other, changed = item ~= now.item, table.concat(found, "|") ~= table.concat(now.words, "|")
  if not (other or changed or beside ~= now.around or does ~= now.orders) then
    local whole = item or time - now.openedAt > NOTHING_TO_CHOOSE
    if not now.said and whole and time - now.changedAt > SETTLED then sayPage() end
    return
  end
  now.changedAt = time
  local news = join({
    beside ~= now.around and beside or "",
    join(other and found or new(found), ", "),
    does ~= now.orders and does or "",
  }, ". ")
  now.item, now.words, now.around, now.orders = item, found, beside, does
  -- An answer to a key cuts off what is being said. What only comes later waits: a legend, the name of a chapter.
  if other then now.itemAt = time end
  local answer = other or changed and now.keyAt > now.itemAt
  if now.said and news ~= "" then (answer and WA.say or WA.add)(news) end
end)

local wasPlaying = false
WA.everyFrame(function()
  if playing() ~= wasPlaying then
    wasPlaying = not wasPlaying
    WA.say(wasPlaying and strings.video or strings.video_over)
  end
end)

---------------------------------------------------------------------------------------------------
-- Keys
---------------------------------------------------------------------------------------------------

-- The button to confirm: what the legend says it does, and else a press on what is chosen, as a click gives.
local function confirm(isDown)
  if not ready(now.page) then return end
  local entry = legend(now.page).facebutton_down
  if entry and type(entry.command) == "string" then return end
  local scene = UIZ_GetScene()
  if not Buttons_GetSelected(scene) then Buttons_SelectDefault(scene) end -- PLAY, under a panel: that is not chosen
  local event = { controller = -1, type = isDown and 0 or 1, x = 0, y = 0, code = BUTTONS.enter, agentName = "" }
  WA.start(isDown and MenuButton_OnMouseLDown or MenuButton_OnMouseLUp, event)
end

-- A page whose legend has no way back, such as the statistics after an episode, can still have the button for the mouse.
local function goBack()
  if legend(now.page).facebutton_right then return end
  for _, widget in ipairs(now.page.registeredWidgets) do
    if AgentGetName(widget) == "ui_button_back" then WA.start(widget.Execute, widget) end
  end
end

WA.onKey(function(key, isDown)
  if not now.page then return false end
  if WA.AGAIN[key] then
    if isDown and now.said then sayPage() end
    return true
  end
  local step = now.page.titleText == CONTROLS and STEPS[key]
  if step then
    if isDown and strings.controls[now.line + step] then
      now.line, now.keyAt = now.line + step, os.clock()
    end
    return true
  end
  local button = BUTTONS[key]
  if not button then return false end
  if isDown then now.keyAt = os.clock() end
  InputMapperQueueEvent(button, isDown and 0 or 1) -- the kinds of event of the game: 0 begins, 1 ends
  if key == "enter" then confirm(isDown) end
  if key == "escape" and isDown and ready(now.page) then goBack() end
  return true
end)
