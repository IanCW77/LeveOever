-- luajit area_vuelca.lua <archivos de Forever/MageAoE de APR> : las rutas de área de mago como JSON
local function nombre() return setmetatable({}, { __index = function(_, x) return x end }) end
APR = { RouteQuestStepList = {}, PREFAB_TYPES = nombre(), EXPANSIONS = nombre(), GAME_VERSIONS = nombre(), CATEGORIES = nombre(), RACES = nombre(), Classes = nombre(),
	worldCoordinateConverter = { ConvertMapCoordinate = function(_, m, x, y) return { m = m, x = x, y = y } end, ConvertMapTrigger = function(_, m, x, y) return { m = m, x = x, y = y } end } }
setmetatable(APR, { __index = function() return nombre() end })
function LibStub() return { GetLocale = function() return nombre() end } end
for i = 1, #arg do assert(loadfile(arg[i]))("APR", APR) end
local function j(v)
	if type(v) == "string" then return '"' .. v:gsub('[\\"]', "\\%0"):gsub("\n", "\\n") .. '"' end
	if type(v) ~= "table" then return tostring(v) end
	local t = {}
	if #v > 0 or next(v) == nil then for _, x in ipairs(v) do t[#t + 1] = j(x) end return "[" .. table.concat(t, ",") .. "]" end
	for k, x in pairs(v) do t[#t + 1] = '"' .. tostring(k) .. '":' .. j(x) end
	return "{" .. table.concat(t, ",") .. "}"
end
local r = {} for id, x in pairs(APR.RouteQuestStepList) do r[id] = x.steps end
print(j(r))
