-- Moments to hit or take something while the time runs: in a fight, and where he cannot walk and there are only things
-- without a verb (which way the chase of episode 1 goes on). One goes with Enter. Of more each has a number, from left to
-- right, and all are said at once: there is no time to walk through a list.
local WA = ...
local strings = WA.strings

local LOOK, STEADY = 0.1, 4 -- seconds between two looks, and how many have to agree: the camera has to come to rest
local AGAIN = 1.5 -- seconds in which the same is not said again: the game lets go for a moment and comes back
local LONGEST = 20 -- seconds of slow motion for one choice

local now = nil -- the moment: its targets, what they are called together, which is chosen, since when
local seen, looks, lookedAt = "", 0, 0
local last = { key = "", at = -AGAIN }

local function pointing()
  if not WA.ask("Reticle_IsEnabled") or not Reticle_IsSelectionEnabled() or ChoredMovement_IsActive() then
    return false
  end
  return Reticle_IsCombatMode() or Game_GetMode() == eModeNavigate and not Navigate_IsEnabled()
end

-- Whether a thing is there to look at or use at ease: such a verb has a picture. A blow has none, and some targets have
-- no verb at all. The game can be in its fighting mode long before the fight, while he walks around among such things.
local function ordinary(agent)
  for _, verb in ipairs(Reticle_GetVerbs(agent) or {}) do
    if verb.Icon then return true end
  end
  return false
end

-- What there is now, from left to right, and one text that tells whether it is something else than before.
local function look()
  local found, names, others, agents = {}, {}, false, {}
  local fight = pointing() and Reticle_IsCombatMode()
  local all = fight and Game_GetMode() == eModeNavigate and not Navigate_IsEnabled() -- anything can be thrown
  for _, agent in ipairs(pointing() and WA.within(WA.kept(ReticleSelection_GetClosestAgent, "mCurrentUseables")) or {}) do
    local usable = WA.hasUse(agent)
    if usable and not all and ordinary(agent) then
      others = true
    elseif usable then
      found[#found + 1] = { agent = agent, x = AgentGetLogicalScreenPos(agent).x }
      agents[#agents + 1] = agent
      names[#names + 1] = AgentGetName(agent) .. Game_GetUseNodeName(agent) -- the next blow can be to the same thing
    end
  end
  if others and not fight then return {}, "" end -- time to look around: the list has them all
  for _, target in ipairs(found) do
    target.words = WA.nameOf(target.agent, agents)
  end
  table.sort(found, function(a, b) return a.x < b.x end)
  table.sort(names)
  return found, table.concat(names, " ")
end

-- Of things with the same name it is said where they are.
local function tellApart(targets)
  local same = {}
  for _, target in ipairs(targets) do
    same[target.words] = same[target.words] or {}
    table.insert(same[target.words], target)
  end
  for _, row in pairs(same) do
    for i, target in ipairs(#row > 1 and row or {}) do
      local side = i == 1 and "left" or i == #row and "right" or "middle"
      target.words = target.words .. " " .. strings.sides[side]
    end
  end
end

local function sentence(targets)
  if #targets == 1 then return strings.target:format(targets[1].words) end
  local parts = {}
  for i, target in ipairs(targets) do
    parts[i] = strings.choice:format(i, target.words)
  end
  return table.concat(parts, ". ") .. "."
end

WA.everyFrame(function()
  local time = os.clock()
  if now and time - now.since < LONGEST then WA.slow(#now.targets > 1 and WA.CHOICE or WA.FIGHT) end
  if time - lookedAt < LOOK then return end
  lookedAt = time
  local targets, key = look()
  looks = key == seen and looks + 1 or 1
  seen = key
  if looks ~= STEADY or key == (now and now.key or "") then return end
  now = nil
  if #targets == 0 then return end
  tellApart(targets)
  now = { key = key, targets = targets, words = sentence(targets), chosen = nil, since = time }
  if key ~= last.key or time - last.at > AGAIN then WA.say(now.words) end
  last = { key = key, at = time }
end)

-- Hits what was chosen as soon as the game lets it: the pointer can be gone for a moment. What stays away is not hit.
WA.everyFrame(function()
  local target = now and now.hit
  if not target or not pointing() or #WA.within({ target.agent }) == 0 then return end
  now.hit = nil
  WA.say(target.words)
  WA.use(target.agent, target.words)
end)

-- Whether there is such a moment, or one is coming.
function WA.aiming() return seen ~= "" end

local STEPS = { pagedown = 1, pageup = -1 }

WA.onKey(function(key, isDown)
  local number, step = tonumber(key), STEPS[key]
  if not now or not (number or step or key == "enter" or WA.AGAIN[key]) then return false end
  if not isDown then return true end
  local targets = now.targets
  if step then
    now.chosen = now.chosen and (now.chosen - 1 + step) % #targets + 1 or step > 0 and 1 or #targets
    WA.say(targets[now.chosen].words)
  elseif number then
    now.hit = targets[number]
  elseif key == "enter" and (now.chosen or #targets == 1) then
    now.hit = targets[now.chosen or 1]
  else
    WA.say(now.words)
  end
  return true
end)
