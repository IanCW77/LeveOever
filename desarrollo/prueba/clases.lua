package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
for _, x in ipairs({ {"Alliance","Human","WARRIOR"},{"Horde","Orc","WARRIOR"},{"Alliance","Human","PALADIN"},{"Horde","Scourge","PALADIN"},{"Alliance","Dwarf","HUNTER"},{"Horde","Troll","HUNTER"},{"Alliance","Human","ROGUE"},{"Horde","Orc","ROGUE"},{"Alliance","Human","PRIEST"},{"Horde","Troll","PRIEST"},{"Horde","Tauren","SHAMAN"},{"Alliance","Dwarf","SHAMAN"},{"Alliance","Gnome","MAGE"},{"Horde","Scourge","MAGE"},{"Alliance","Human","WARLOCK"},{"Horde","Orc","WARLOCK"},{"Alliance","NightElf","DRUID"},{"Horde","Tauren","DRUID"} }) do
	local S = J.nuevo("esMX", { clase = x[3], raza = x[2], faccion = x[1], nivel = 1 })
	S.arranca()
	print("==", x[1], x[2], x[3])
	local LF = S.LF
	for _, g in ipairs(LF.G.DeClase(LF.yo)) do local e = LF.R.EstadoClase(g) print("  ", g.min, "rel" .. g.rel, LF.T(g.t), "|", (LF.T(g.why) or ""):sub(1, 90)) end
	local n, t = 0, {}
	for _, g in ipairs(LF.G.Cadena(LF.yo)) do for l in g.d:gmatch("[^\n]+") do if l:find("^Gaccept") and l:find("c:[A-Z,]*" .. x[3]) then local q = tonumber(l:match("q=(%d+)")) t[#t + 1] = LF.N("quest", q) end end end
	print("   en la ruta:", table.concat(t, "; "))
end
