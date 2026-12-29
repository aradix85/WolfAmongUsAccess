-- What a thing or a spot is called: the game's own word, and else the makers' name for it as words. The few names of theirs
-- that nobody would understand stand in strings.lua.
local WA = ...
local strings = WA.strings

-- The word that the game shows with a thing. One that says what he does and not what it is ("grab") is no name.
local function shown(agent)
  local name = AgentGetProperty(agent, "Useable - Name")
  local words = name and name ~= "" and WA.clean(Game_GetPopUpText(agent)) or ""
  return words ~= "" and not words:find("^%l") and words or nil
end

-- A person by name, as the makers know them: MrToad is "Toad".
function WA.personName(name)
  local known = strings.people[name:lower():gsub("%A", "")]
  return known or (WA.words(name:gsub("%d+$", "")):lower():gsub("^%l", string.upper))
end

local function makers(agent)
  if PropertyHasGlobal(AgentGetProperties(agent), "character.prop") then return WA.personName(AgentGetName(agent)) end
  local name = AgentGetProperty(agent, "Useable - Name")
  if not name or name == "" then name = AgentGetName(agent) end
  -- A place to throw at says where he comes from as well: sinkStationFromBed.
  return strings.things[name:gsub("%d+$", "")] or WA.words((name:gsub("Station.*$", "")))
end

-- What a thing is called. When something else of `among` has the same word on the screen, such as four pictures or two
-- doors, the makers' name tells which it is.
function WA.nameOf(agent, among)
  local own = shown(agent)
  if not own then return (makers(agent):gsub(" %d+$", "")) end -- the same blow has a number for each time it comes
  for _, other in ipairs(among) do
    if other ~= agent and shown(other) == own then
      local which = makers(agent)
      if which:lower() == own:lower() then return own end
      local says = which:lower():find(own:lower():match("%S+$"), 1, true)
      return says and which or strings.which:format(own, which)
    end
  end
  return own
end

-- A spot has no word of the game, and the makers' name can tell what is going to happen there.
function WA.spotName(spot) return strings.spots[AgentGetName(spot)] or strings.way_on end

-- The buttons of a controller, the one to confirm first: that is Enter and 1.
local BUTTONS = { "South", "East", "West", "North", "AlternateWest", "AlternateEast" }

-- What can be done with a thing: the button of each and its words. A blow has none.
function WA.verbs(agent)
  local assigned, found = WA.kept(Reticle_UpdateVerbs, "AssignVerbsToDirections")(agent), {}
  for _, button in ipairs(BUTTONS) do
    local words = assigned[button] and assigned[button].Text
    if words and words ~= "" then found[#found + 1] = { button = button, words = WA.clean(words) } end
  end
  return found
end

local used = {} -- agent -> true, in this scene
WA.hear("Callback_OnUseAgent", function(agent)
  if agent then used[agent] = true end -- the game also calls it for no agent at all
end)

-- Whether it still has something that was not seen yet, by the game's own memory. What can be done with a thing leads to a
-- node each, and with only one of them the thing itself does. Where nothing is played, such as at a table that only opens
-- a close-up, the game remembers nothing.
function WA.fresh(agent)
  local node = Game_GetUseNodeName(agent)
  local dialog = node and Game_GetDialog(node)
  if not dialog then return true end -- a person with a dialogue of their own
  local choice = false
  for _, verb in ipairs(Reticle_GetVerbs(agent) or { {} }) do
    if DlgObjectLeadsToUnplayedNode("exchange", verb.Dlog or dialog, verb["Node ID"] or node, 2) then return true end
    choice = choice or verb["Node ID"] ~= nil
  end
  return not (choice or used[agent] or DlgEvaluateToNode(dialog, node, "exchange", false))
end

-- What can be done with it in one text: the only one by itself, more with the number that does it.
function WA.verbsSaid(agent)
  local verbs, parts = WA.verbs(agent), {}
  for i, verb in ipairs(verbs) do
    parts[i] = #verbs > 1 and i .. " " .. verb.words or verb.words
  end
  return table.concat(parts, ", ")
end
