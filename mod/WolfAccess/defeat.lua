-- The screen after a defeat has one button, for a mouse to point at. Chosen, it is pressed with Enter.
local WA = ...

WA.everyFrame(function()
  if not InputMapperIsActive("Death.imap") then return end
  local button = AgentFind("ui_menu_gameover_button")
  if not button.mbSelected then button:Select(true) end
end)
