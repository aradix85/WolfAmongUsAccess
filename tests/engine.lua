-- Stand-ins for the engine functions that are called, so that the mod can run without the game.
-- FRAME() plays one frame, a twentieth of a second. The player stands at (10, 0, 20) and faces +z.
local threads = {}
CLOCK = 100
os.clock = function() return CLOCK end
PRESSED = {}
_currentDirectory = "Archives/"
SETS = {}
SCALES = {} -- the paces that were set, in order
function SetTimeScale(to) SCALES[#SCALES + 1] = to end
function RegisterSetDescription(set) SETS[#SETS + 1] = set.name end
function InputPCIsVKeyPressed(code) return PRESSED[code] == true end
-- A thread runs at once, until it waits for the first time.
function ThreadStart(fn)
  threads[#threads + 1] = coroutine.create(fn)
  assert(coroutine.resume(threads[#threads]))
end
function WaitForNextFrame() coroutine.yield() end
function FRAME()
  CLOCK = CLOCK + 0.05
  for _, thread in ipairs(threads) do
    if coroutine.status(thread) ~= "dead" then assert(coroutine.resume(thread)) end
  end
end

-- The program that speaks. A test never reaches the real one, which may be speaking in the owner's game.
STARTED = {} -- programs the mod asked for; the one that speaks is there two frames later
SPEAKER = false -- whether it is there; conftest.py keeps that from scene to scene
SENT = {} -- what it got, a line each
function PlatformLaunchProcess(command)
  STARTED[#STARTED + 1] = command
  if MISSING then return false end
  WaitForNextFrame()
  WaitForNextFrame()
  SPEAKER = true
  while true do
    WaitForNextFrame()
  end
end
local open = io.open
io.open = function(path, mode)
  if path ~= [[\\.\pipe\WolfAccess]] then return open(path, mode) end
  if not SPEAKER then return nil end
  return {
    write = function(_, lines)
      for line in lines:gmatch("(.-)\n") do
        SENT[#SENT + 1] = line
      end
      return SPEAKER
    end,
    flush = function() return SPEAKER end,
  }
end

local function agent(name, x, z, props, templates)
  local globals = {}
  for _, template in ipairs(templates or {}) do
    globals[template] = true
  end
  return { name = name, pos = { x = x, y = 0, z = z }, mProps = props or {}, globals = globals, children = {} }
end
PLAYER = agent("Bigby", 10, 20, {}, { "character.prop", "useable.prop" })
AGENTS = {
  PLAYER,
  agent("obj_couch", 7, 20, { ["Game Selectable"] = true, ["Useable - Name"] = "Couch" }, { "useable.prop" }),
  agent("trigger_exit", 10, 25, { ["Trigger Enabled"] = false }, { "trigger.prop" }),
  agent("light_lamp", 10, 19),
}
AGENTS[4].hidden = true
TITLE = agent("title", 0, 0)
MODE = { name = "Navigate" }

function Game_GetPlayer() return PLAYER end
function Game_GetScene() return "scene" end
function Game_GetMode() return MODE end
function Game_GetCurrentScript() return "House" end
function Game_GetPopUpText(a) return a.mProps["Useable - Name"] or "" end
function SubProject_GetCurrent() return "Fables101" end
function Navigate_IsEnabled() return true end
function ScriptManagerGetCurrentScriptName() return "House.lua" end
PREFS = { ["Volume Master"] = 1 }
SAVED = 0
function GetPreferences() return PREFS end
function PropertySet(props, key, value) props[key] = value end
function PropertyCreate(props, key, _, value) props[key] = value end
function SavePrefs() SAVED = SAVED + 1 end
UNLOCKED = 0
function PlatformUnlockAchievement() UNLOCKED = UNLOCKED + 1 end
function LangGetCurLanguage() return "english" end
function AgentGetName(a) return a.name end
function AgentFind(name)
  for _, a in ipairs(AGENTS) do
    if a.name == name then return a end
  end
end
function AgentGetWorldPos(a) return a.pos end
function AgentGetForwardVec() return { x = 0, y = 0, z = 1 } end
function AgentGetProperty(a, key) return a.mProps[key] end
function AgentGetProperties(a) return a end
function AgentIsHidden(a) return a.hidden == true end
function AgentGetChildren(a) return a.children end
function PropertyHasGlobal(a, template) return a.globals ~= nil and a.globals[template] == true end
function PropertyGetKeys(a)
  local keys = {}
  for key in pairs(a.mProps) do
    keys[#keys + 1] = key
  end
  return keys
end
function SceneGetSceneAgent() return agent("adv_house.scene", 0, 0) end
function SceneGetActiveSceneNames() return { "adv_house.scene", "ui_menu.scene" } end
function SceneGetAgents(scene) return scene == "ui_menu.scene" and { TITLE } or AGENTS end
function SceneIsHidden() return false end
function TextGet(a) return a == TITLE and "Main\nmenu" or a.text end
WORDS = { label_play = "^font:Big^PLAY^font:Small^", label_extras = "EXTRAS" }
function Dialog_GetText(_, node) return WORDS[node] or "" end
function SubtitleGetText(id) return "Line " .. id .. "." end
function SubtitleGetAgentName() return "Snow" end

---------------------------------------------------------------------------------------------------
-- Menus and talks, only as far as the mod asks for them. A test makes the page.
---------------------------------------------------------------------------------------------------

LAYOUTS = { ["Menu_Grid.imap"] = { 526, 39, 527, 37 }, ["Menu_CoverFlow.imap"] = { 39, 526, 37 } }
QUEUED = {} -- the buttons that the mod pressed: code and kind
CLICKS = {} -- what the mod pressed as a click: down and up
CURSOR = true -- whether the game takes a mouse to be in use
ACTIVE = {} -- layouts and scenes that are on

function InputMapperIsActive(layout) return ACTIVE[layout] == true end
function InputMapperGetNumEvents(layout) return #(LAYOUTS[layout] or {}) end
function InputMapperGetInput(layout, i) return LAYOUTS[layout][i + 1] end
function InputMapperDeleteEvent(layout, i) table.remove(LAYOUTS[layout], i + 1) end
function InputMapperQueueEvent(code, kind) QUEUED[#QUEUED + 1] = code .. ":" .. kind end
function Input_UseCursor() return CURSOR end
function ForceInputMode(cursor) CURSOR = cursor end
function Input_OnKeyboardEvent() CURSOR = true end
Input_OnMouseMove, Input_OnMouseEvent = Input_OnKeyboardEvent, Input_OnKeyboardEvent
-- A real key or mouse: the engine holds on to the function that it called the first time.
local held = {}
function EVENT(name)
  held[name] = held[name] or _G[name]
  held[name]({})
end
function MenuButton_OnMouseLDown() CLICKS[#CLICKS + 1] = CHOSEN and "down" or "nothing" end
function MenuButton_OnMouseLUp() CLICKS[#CLICKS + 1] = "up" end
function SceneIsActive(scene) return ACTIVE[scene] == true end

-- An agent of a page: its name, its words, and what hangs under it, from top to bottom.
function WIDGET(name, text, ...)
  local widget = agent(name, 0, 0)
  widget.text, widget.children = text, { ... }
  for i, child in ipairs(widget.children) do
    child.pos.y = -i
  end
  return widget
end
-- A button of a page; BUTTONS below keep what a test chooses.
function BUTTON(name, text, ...)
  local button = WIDGET(name, text, ...)
  button.mbSelected = false
  return button
end
-- The legend of a page: a table per button with whichButton, its words, and a command if it has one.
function LEGEND(entries)
  local legend = WIDGET("legend")
  legend.gamepadOnly, legend.buttons = true, {}
  for i, entry in ipairs(entries) do
    local button = WIDGET("legend_" .. i, entry[2])
    button.whichButton, button.command = entry[1], entry[3]
    legend.buttons[i] = button
  end
  return legend
end
-- A page is an agent too: a test gives only what matters of it.
function UIZ_GetActiveMenu()
  if PAGE and not PAGE.name then
    PAGE.name, PAGE.mProps = "page", {}
  end
  if PAGE and not PAGE.inputMaps then
    PAGE.inputMaps, ACTIVE["Button.imap"] = { ["Button.imap"] = "Button.imap" }, true
  end
  return PAGE
end
local MENU = {}
function UIZ_GetScene() return MENU end
function Buttons_GetSelected() return CHOSEN end
function Buttons_SelectDefault(scene)
  if not CURSOR then CHOSEN = scene.mButtons and scene.mButtons[1] or DEFAULT end
end
function VerticalList_GetCenterPanel(page) return page.panels[1] end
function Achievements_GetName(id) return "Name of " .. id end
function Achievements_IsUnlocked(id) return id == "won" end
Fablespedia_GetName, Fablespedia_IsUnlocked = Achievements_GetName, Achievements_IsUnlocked

---------------------------------------------------------------------------------------------------
-- Talks. TALK() puts answers on the screen the way GameDialog.lua does; its functions keep the variables that the mod
-- reads, by the same names.
---------------------------------------------------------------------------------------------------

LINES = {} -- number -> who and what
TAKEN = {} -- the answers that were given
eModeDialog = { name = "Dialog" }
local answers = {}

function SubtitleGetText(id) return LINES[id] and LINES[id][2] or "Line " .. id .. "." end
function SubtitleGetAgentName(id) return LINES[id] and LINES[id][1] or "Snow" end

function Subtitle_GetCurrentID() return SPEAKING or -1 end

-- An answer is its words, or a table with its words and `old` for one that brings nothing new.
function TALK(...)
  MODE, answers, ACTIVE["GameDialog.imap"] = eModeDialog, {}, true
  for i, answer in ipairs({ ... }) do
    answers[i] = type(answer) == "table" and { text = answer[1], mbNew = not answer.old }
      or { text = answer, mbNew = true }
  end
  local mDialogChoices, mVisibleChoices, mCurrentPage, mScene = answers, answers, 1, "talk"
  local function GetVisibleChoiceIndex(page, number) return (page - 1) * 4 + number end
  local function ActivateChoice(choice)
    TAKEN[#TAKEN + 1], ACTIVE["GameDialog.imap"] = choice.text, false -- the answers stay on the screen for a moment
  end
  function GameDialog_OnButtonA() return mVisibleChoices, mCurrentPage, GetVisibleChoiceIndex, ActivateChoice end
  function GameDialog_OnDown() return mScene end
  function GameDialog_SelectDefaultChoice() return mDialogChoices and ActivateChoice({ text = "silence" }) end
  function GameDialog_OnRollOn() CHOSEN = WIDGET("ui_hud_dialog_available1") end
end
local find = AgentFind
function AgentFind(name)
  local number = name:match("^ui_hud_dialog_available(%d)$")
  local answer = number and answers[tonumber(number)]
  if number then return answer and WIDGET(name, answer.text) end
  return name == "ui_subtitle_text" and SUBTITLE or find(name)
end
SUBTITLE = WIDGET("ui_subtitle_text")
local hidden = AgentIsHidden
function AgentIsHidden(a) return hidden(type(a) == "string" and AgentFind(a) or a) end

---------------------------------------------------------------------------------------------------
-- Scenes in play. SCENE(...) puts things there and hands over the pointer, the way the game's Reticle, ReticleSelection,
-- Navigate, ChoredMovement and Trigger keep it: the same functions, and the variables that the mod reads by the same names.
---------------------------------------------------------------------------------------------------

eModeNavigate, eModeCloseUp = { name = "Navigate", bPlayMode = true }, { name = "CloseUp", bPlayMode = true }
eModeCutscene, eModeMenu = { name = "Cutscene" }, { name = "Menu", bPausesGame = true }
eModePaused = { name = "Paused", bPausesGame = true }
eModeAction, eModeStruggle, eModeChoice = { name = "Action" }, { name = "Struggle" }, { name = "Choice" }
kExtentsMin, kExtentsMax = "Extents Min", "Extents Max"
USED = {} -- what was used, with the button of the verb
DONE = {} -- what else the mod asked for: a walk to its end

local function callback()
  local heard = {}
  return {
    Add = function(_, fn) heard[#heard + 1] = fn end,
    Exists = function() return #heard > 0 end,
    Run = function(_, ...)
      for _, fn in ipairs(heard) do
        fn(...)
      end
    end,
  }
end

function Vector(x, y, z) return { x = x, y = y, z = z } end
function VectorSubtract(a, b) return Vector(a.x - b.x, a.y - b.y, a.z - b.z) end
function VectorDot(a, b) return a.x * b.x + a.y * b.y + a.z * b.z end
function VectorLength(a) return math.sqrt(VectorDot(a, a)) end
function VectorDistance(a, b) return VectorLength(VectorSubtract(a, b)) end
function Clamp(value, low, high) return math.max(low, math.min(high, value)) end
function AgentWorldToLocal(a, at) return VectorSubtract(at, a.pos) end
function AgentLocalToWorld(a, at) return Vector(a.pos.x + at.x, a.pos.y + at.y, a.pos.z + at.z) end

-- A thing to use, metres to the right (x) and ahead (z) of the player, who stands at (10, 0, 20) as the camera does; both
-- look to +z, and then the right is -x.
-- `more`: verbs (button -> words), blow (a verb that only fights have), short (he stops a step short of it), lasts (frames
-- that using it takes), far (frames to walk), blocked, silent (no node), screen ("offscreen", "occlusion"), seen (nothing new
-- about it), left (of its verbs the only button that still has something new).
function THING(name, label, x, z, more)
  local thing = agent(name, 10 - x, 20 + z, { ["Game Selectable"] = true, ["Useable - Name"] = label })
  for key, value in pairs(more or {}) do
    thing[key] = value
  end
  return thing
end

-- A spot to walk into, with the node that it runs. Its box begins where it stands, is two metres long to the north and
-- has its middle 1.8 metres up.
function SPOT(name, node, x, z)
  local spot = agent(name, 10 - x, 19 + z, { ["Trigger Enabled"] = true, ["Trigger - Dialog Node Enter"] = node })
  spot.mProps[kExtentsMin], spot.mProps[kExtentsMax] = Vector(0, 0, 0), Vector(0, 3.6, 2)
  return spot
end

NODES = {} -- the nodes of the scene that a spot can run
PLAYED = {} -- those that were played to their end
SILENT = {} -- those where nothing is seen or heard
function DlgEvaluateToNode(_, node) return not SILENT[node] and "exchange" or nil end
function DlgIsObjVisible(_, node) return NODES[node] == true end
function DlgObjectLeadsToUnplayedNode(_, dialog, node)
  assert(dialog == (tostring(node):find("^verb ") and "verbs" or "dialog"), "a node of another dialogue")
  return not PLAYED[node] and not SILENT[node]
end
local inventoryItems = {}
for _, key in ipairs({ "Inventory - Money", "Inventory - Matchbook" }) do
  inventoryItems[#inventoryItems + 1] =
    { key = key, ShouldDisplay = function(item) return CARRIED[item.key] == true end }
end
CARRIED = {} -- what he carries: key -> true
WORDS["Inventory - Money"], WORDS["Inventory - Matchbook"] = "Money", "Matchbook"
function Inventory_Refresh() return inventoryItems end
SPOTS = {}
COMBAT, WALKS = false, true

function SCENE(...)
  MODE, POINTER = eModeNavigate, true
  CAMERA = agent("camera", 10, 20, { ["Pan Cam - Enabled"] = true })
  Callback_OnUseAgent, Callback_OnNavigate = callback(), callback()
  Callback_DialogOnExchangeBegin, Callback_DialogOnExchangeEnd = callback(), callback()
  local mUseables, mCurrentUseables = { ... }, { ... }
  local mReticleDirections, mDirectionVerbs, mPathToAgent, mTriggers = {}, {}, nil, SPOTS
  local chosen

  local function AgentIsClickable(a)
    if AgentIsHidden(a) then return false, "visibility" end
    if a.screen then return false, a.screen end
    return true, "occlusion"
  end
  function ReticleSelection_GetClosestAgent() return mCurrentUseables, AgentIsClickable end
  function Trigger_SetDefaultTarget() return mTriggers end
  function Reticle_IsEnabled() return POINTER end
  Reticle_IsSelectionEnabled = Reticle_IsEnabled
  function Reticle_IsCombatMode() return COMBAT end
  for _, one in ipairs({ ... }) do
    if one.seen then PLAYED["use_" .. one.name] = true end
  end
  -- Of more than one verb each leads to a node of its own.
  function Reticle_GetVerbs(a)
    if not a.verbs then return a.blow and { {} } or nil end
    local found = {}
    for button in pairs(a.verbs) do
      local node = a.left and "verb " .. a.name .. button or nil
      if a.left and a.left ~= button then PLAYED[node] = true end
      found[#found + 1] = { Icon = "hand", ["Node ID"] = node, Dlog = node and "verbs" }
    end
    return found
  end
  local function AssignVerbsToDirections(a)
    local found = {}
    for button, words in pairs(a.verbs or { South = "Examine" }) do
      found[button] = { Text = words }
    end
    return found
  end
  function Reticle_UpdateVerbs() return AssignVerbsToDirections end
  function Reticle_SelectAgent(a)
    mReticleDirections, mDirectionVerbs = {}, AssignVerbsToDirections(a)
    for button in pairs(mDirectionVerbs) do
      table.insert(mReticleDirections, button)
    end
  end
  function Reticle_SelectDirection(button)
    chosen = mReticleDirections and mDirectionVerbs[button] and button
    return chosen ~= nil
  end

  function Game_GetUseNodeName(a) return a.mProps["Useable - Name"] and "use_" .. a.name end
  function Game_GetDialog(node)
    for _, a in ipairs(mUseables) do
      if node == "use_" .. a.name and not a.silent then return "dialog" end
    end
    return NODES[node] and "dialog" or nil
  end

  local function PlayerWithinAgentUseRadius(a) return not a.blocked end
  local function PathToAndUseAgent(a)
    mPathToAgent = a
    if GROUND ~= 0 then return end -- off the ground there is no way to anything
    for _ = 1, a.far or 0 do
      WaitForNextFrame()
      if not mPathToAgent then return end
    end
    if a.short then
      a.short = false
      return
    end
    if not PlayerWithinAgentUseRadius(a) or a.silent then return end
    Callback_OnUseAgent:Run(a)
    USED[#USED + 1] = a.name .. " " .. tostring(chosen)
    for _ = 1, a.lasts or 10 do
      WaitForNextFrame()
    end
  end
  local function StopPathing()
    mPathToAgent = nil
    PathAgentStop()
  end
  local function OnUseAgent() return PathToAndUseAgent end
  local function OnMouseLDown() return OnUseAgent end
  function Navigate_OnButtonSouth() return OnMouseLDown end
  function Navigate_OnButtonUp() return StopPathing() end
  function Navigate_IsEnabled() return WALKS end

  local mMoveAgent = PLAYER
  local function getPlayerRelativeDirection(way) return way.y end
  function ChoredMovement_Start() return mMoveAgent end
  function ChoredMovement_SetJoystickDirection() return getPlayerRelativeDirection end
  function ChoredMovement_IsActive() return ONE_WAY == true end
  function ChoredMovement_Path() DONE[#DONE + 1] = "walked" end
  function ActionUI_Set() DONE[#DONE + 1] = "arrow" end
  function Action_GetActiveActions() return PROMPTS or {} end
end

---------------------------------------------------------------------------------------------------
-- Walking without using: half a metre in a frame, unless WALL stands in the way.
---------------------------------------------------------------------------------------------------

local path = nil -- where he is going
WALL, MOVING = false, false
SHUT = nil -- a door: how far north he can get
function PathAgentIsPathing() return path ~= nil end
function PathAgentSamplePath(player, away)
  local share = math.min(1, away / VectorDistance(player.pos, path))
  local x, z = player.pos.x + (path.x - player.pos.x) * share, player.pos.z + (path.z - player.pos.z) * share
  return Vector(x, path.y, math.min(z, SHUT or z))
end
function PathAgentStop() path = nil end
function PathAgentGetPathDistanceRemaining() return path and VectorDistance(PLAYER.pos, path) or 0 end
function PathAgentGetUsePosition(_, a) return a.from or a.pos end
function DirectControl_IsMoving() return MOVING end
function PathAgentTo(player, to)
  if GROUND ~= 0 then return end -- off the ground there is no way to anything
  path = to
  ThreadStart(function()
    while path == to and VectorDistance(player.pos, to) > 0.25 do
      WaitForNextFrame()
      if path ~= to then return end
      local left = VectorDistance(player.pos, to)
      local share = WALL and 0 or math.min(1, 0.5 / left)
      local way = VectorSubtract(to, player.pos)
      player.pos = Vector(player.pos.x + way.x * share, player.pos.y + way.y * share, player.pos.z + way.z * share)
    end
    if path == to then path = nil end
  end)
end
function Trigger_OnEnterDialog(spot)
  spot.mDialogID = #DONE + 1
  DONE[#DONE + 1] = spot.name
end

---------------------------------------------------------------------------------------------------
-- Close-ups, the memory of the story, hammering, and the pieces of animation that a talk plays.
---------------------------------------------------------------------------------------------------

LEAVES = true -- whether the close-up can be left
function CloseUp_CanBackout() return LEAVES and MODE == eModeCloseUp end
function CloseUp_Exit()
  MODE, WALKS = eModeNavigate, true
end

LOGIC = {}
function LogicGet(name) return LOGIC[name] end

STRUGGLE = nil -- how full the ring is
function Struggle_GetAllActive()
  return { { name = "ring", mProps = { ["Button Mash - Current Percentage"] = STRUGGLE or 0 } } }
end

PIECES = {} -- the talk -> its piece: how far it is, and whether it plays
function DlgExchangeGetChore(_, node) return node end
function ResourceGetName(name) return name .. ".chore" end
function DlgGetExchangeNodeTextIDs() return EXPECTED end
function DlgGetCurPlaybackController(talk) return PIECES[talk] end
function ControllerIsPlaying(piece) return piece.playing end
function ControllerGetTime(piece) return piece.time end
function PLAY_PIECE(name, talk)
  PIECES[talk or 1] = { time = 0, playing = true }
  Callback_DialogOnExchangeBegin:Run("dialog", name, talk or 1)
end

function SceneGetCamera() return CAMERA end
GROUND = 0 -- how far north of him the ground is that he can walk on
FLOORS = { 0 } -- the heights of the floors; without a reach the game takes the first
function PathAgentGetWalkBoxes() return "ground" end
function WalkBoxesPosOnWalkBoxes(at, _, _, reach)
  for _, floor in ipairs(FLOORS) do
    if not reach or math.abs(floor - at.y) <= reach then return Vector(at.x, floor, at.z + GROUND) end
  end
  return Vector(-5, FLOORS[1], -1) -- any corner
end
function AgentSetWorldPos(a, to)
  a.pos, GROUND = to, 0
end
function AgentGetLogicalScreenPos(a) return { x = -a.pos.x } end
