-- What the player can point at. The game tests that itself for every thing, for what the camera shows now
-- (ReticleSelection.lua). In many close-ups and some fights the camera turns with the pointer, and then there is more.
local WA = ...
local ASIDE = 70 -- degrees from where the camera looks: what these cameras turn to lies within, the room around beyond
local BESIDE = 3 -- metres from what a close-up shows; Faith's window is 2.8 from the rest, the room's own things are further

-- Whether using it does anything: the scene has a node for it, or the person has a dialogue of their own.
function WA.hasUse(agent)
  local node = Game_GetUseNodeName(agent)
  return node and Game_GetDialog(node) ~= nil or AgentGetProperty(agent, "Speaker - Dialog File") ~= nil
end

local function aside(agent, camera)
  local way = VectorSubtract(AgentGetWorldPos(agent), AgentGetWorldPos(camera))
  local cosine = VectorDot(way, AgentGetForwardVec(camera, true)) / VectorLength(way)
  return math.deg(math.acos(Clamp(cosine, -1, 1)))
end

-- Of these agents the ones that the player can point at, now or once the camera has turned.
function WA.within(agents)
  local clickable = WA.kept(ReticleSelection_GetClosestAgent, "AgentIsClickable")
  local camera = SceneGetCamera(Game_GetScene())
  local leans = PropertyHasGlobal(AgentGetProperties(camera), "Peek.prop") -- moves away with an arrow key, and further
  local turns = leans or AgentGetProperty(camera, "Pan Cam - Enabled")
  local found, outside = {}, {}
  for _, agent in ipairs(agents) do
    local shown, why = clickable(agent)
    if shown or why == "occlusion" then -- behind something else: using it works all the same
      found[#found + 1] = agent
    elseif why == "offscreen" and turns and WA.hasUse(agent) and (leans or aside(agent, camera) < ASIDE) then
      outside[#outside + 1] = agent
    end
  end
  local shown = #found
  for _, agent in ipairs(outside) do
    local near = Game_GetMode() ~= eModeCloseUp or shown == 0 and aside(agent, camera) < ASIDE
    for i = 1, shown do
      near = near or VectorDistance(AgentGetWorldPos(agent), AgentGetWorldPos(found[i])) <= BESIDE
    end
    if near then found[#found + 1] = agent end
  end
  return found
end
