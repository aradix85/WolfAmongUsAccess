-- What the player can switch, kept in settings.txt: a name and on or off, a line each.
local PATH = "WolfAccess/settings.txt"
local settings = { speakers = true, descriptions = true, slow = true }

local file = io.open(PATH, "r")
if file then
  for name, value in file:read("*a"):gmatch("(%a+) (%a+)") do
    if settings[name] ~= nil then settings[name] = value == "on" end
  end
  file:close()
end

-- Turns a setting round and keeps it. How it is now.
function settings:switch(name)
  self[name] = not self[name]
  local lines = {}
  for key, value in pairs(self) do
    if type(value) == "boolean" then lines[#lines + 1] = key .. (value and " on" or " off") end
  end
  table.sort(lines)
  local out = assert(io.open(PATH, "w"))
  out:write(table.concat(lines, "\n"), "\n")
  out:close()
  return self[name]
end

return settings
