-- WolfAccess, entrance. The engine runs every Archives\\_resdesc_*.lua once at its start. This one registers a set of files
-- that goes before the game's: Archives\\WolfAccess, with our Range.lua in it, which starts the mod in every Lua state.
local set = {}
set.name = "WolfAccess"
set.setName = "WolfAccess"
set.descriptionFilenameOverride = ""
set.logicalName = "<WolfAccess>"
set.logicalDestination = "<>"
set.priority = 900
set.localDir = _currentDirectory .. "WolfAccess/"
set.enableMode = "constant"
set.version = "trunk"
set.descriptionPriority = 0
set.gameDataName = "WolfAccess Game Data"
set.gameDataPriority = 0
set.gameDataEnableMode = "constant"
set.localDirIncludeBase = true
set.localDirRecurse = false
set.localDirIncludeOnly = nil
set.localDirExclude = {}
set.gameDataArchives = {}
RegisterSetDescription(set)

local file = assert(io.open("WolfAccess/main.lua", "rb"))
assert(load(file:read("*a"), "@main.lua", "t"))(true)
file:close()
