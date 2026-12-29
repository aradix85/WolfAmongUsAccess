-- Pages of a menu open and close with pictures that slide in, one after another: one to three seconds in which there is
-- nothing to hear and keys are lost. Here they go by ten times as fast.
local WA = ...
local FASTER = 10

local changing = 0 -- how many pages are opening or closing now

local function swift()
  local play, playAndWait, sleep = ChorePlay, ChorePlayAndWait, Sleep
  ChorePlay = function(...)
    local controller = play(...)
    if controller and changing > 0 then ControllerSetTimeScale(controller, FASTER) end
    return controller
  end
  ChorePlayAndWait = function(...)
    if changing == 0 then return playAndWait(...) end
    ControllerWait(ChorePlay(...))
  end
  Sleep = function(seconds) return sleep(changing > 0 and seconds / FASTER or seconds) end
  for _, name in ipairs({ "UIZ_ActivateMenu", "UIZ_DeactivateMenu" }) do
    local original = _G[name]
    _G[name] = function(...)
      changing = changing + 1
      WA.guard(original, ...)
      changing = changing - 1
    end
  end
end

WA.whenThere("UIZ_ActivateMenu", swift)
