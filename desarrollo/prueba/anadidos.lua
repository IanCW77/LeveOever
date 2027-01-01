-- luajit anadidos.lua [idioma] : recorre las cadenas de clase nuevas, los pasos nuevos de la ruta y los objetos que inician misión.
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local idioma = arg[1] or "esMX"
local CASOS = {
	{ "class/paladin/pauldrons-of-vindication", "Alliance", "Human", "PALADIN", 37, { 78093 } },
	{ "class/paladin/whisper", "Alliance", "Dwarf", "PALADIN", 47, { 79970 } },
	{ "class/paladin/hammer-of-the-fallen-thane", "Alliance", "Human", "PALADIN", 55, {} },
	{ "class/paladin/sword-of-mourning", "Horde", "Scourge", "PALADIN", 54, {} },
	{ "class/mage/a-lesson-in-literacy", "Alliance", "Gnome", "MAGE", 46, {} },
	{ "class/mage/a-lesson-in-literacy", "Horde", "Troll", "MAGE", 46, {} },
	{ "class/druid/wisdom-of-the-guardians", "Alliance", "NightElf", "DRUID", 47, {} },
	{ "class/druid/wisdom-of-the-guardians", "Horde", "Tauren", "DRUID", 47, {} },
	{ "race/tauren/stalk-with-the-earthmother", "Horde", "Tauren", "WARRIOR", 10, {} },
}
local detalle = arg[2] == "detalle"
local function recorre(S, id, grupo)
	local LF = S.LF
	local R, C = LF.R, LF.C
	local g = assert(LF.G.todas[id], id)
	LF.char.grupo = grupo
	assert(LF.G.EsMia(g, LF.yo), id .. " no es de este personaje")
	assert(R.EstadoClase(g) == "disponible", id .. " " .. tostring(R.EstadoClase(g)))
	R.EntraClase(g)
	local n, hechas = 0, {}
	while R.enClase and R.guia == g do
		n = n + 1 assert(n < 400, id .. " se atasca en el paso " .. LF.char.ruta.paso)
		S.pasa(1)
		local p = R.paso
		if not (R.enClase and R.guia == g and p) then break end
		if detalle and hechas.p ~= p then hechas.p = p print("     paso:", LF.C.Limpio and LF.C.Limpio(p.t) or LF.T(p.t), "|", LF.T(p.n)) end
		local cambio
		for _, m in ipairs(p.metas) do
			local e, b = R.Estado(m, p)
			if e == "falta" then
				local t = m.tipo
				if detalle then print("        ", b and "*" or "o", (R.Texto(m)), select(2, R.Texto(m)) or "") end
				if t == "accept" then
					if m.i and not m.n and not m.b then S.items[m.i] = 1 end
					S.enDiario[m.q] = true
					S.obj[m.q] = {} for _, s in ipairs(LF.G.Pasos(g, LF.yo)) do for _, x in ipairs(s.metas) do if x.q == m.q and x.oi then S.obj[m.q][x.oi] = { n = 0, max = x.c or 1 } end end end
					for i = 1, 6 do if not S.obj[m.q][i] and next(S.obj[m.q]) and i < #S.obj[m.q] then S.obj[m.q][i] = { n = 1, max = 1 } end end
				elseif t == "turnin" then
					if S.lista(m.q) then S.enDiario[m.q] = nil S.entregada[m.q] = true hechas[#hechas + 1] = m.q S.evento("QUEST_TURNED_IN", m.q, 100) end
				elseif m.q then
					for i, o in ipairs(S.obj[m.q] or {}) do if not m.oi or m.oi == i then o.n = o.max end end
				elseif t == "level" then S.nivel = math.floor(m.lv) S.evento("PLAYER_LEVEL_UP", S.nivel)
				elseif t == "collect" then S.items[m.i] = m.c or 1
				else R.Marca(m) end
			end
		end
		S.evento("QUEST_LOG_UPDATE") S.evento("BAG_UPDATE_DELAYED")
	end
	assert(#LF.errores == 0, LF.errores[1])
	local dichas, faltan = {}, {}
	for _, s in ipairs(LF.G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do if m.tipo == "turnin" and not dichas[m.q] then dichas[m.q] = true if not S.entregada[m.q] then faltan[#faltan + 1] = m.q end end end end
	return #hechas, faltan, n
end
for _, c in ipairs(CASOS) do for _, grupo in ipairs({ true, false }) do
	local S = J.nuevo(idioma, { clase = c[4], raza = c[3], faccion = c[2], nivel = c[5] })
	for _, q in ipairs(c[6]) do S.entregada[q] = true end
	S.arranca() S.LF.Asis.Guarda()
	S.LF.char.grupo = grupo
	local n, faltan, v
	if S.LF.R.EstadoClase(S.LF.G.todas[c[1]]) == "disponible" then n, faltan, v = recorre(S, c[1], grupo) else n, faltan = 0, {} end
	if #faltan > 0 and S.nivel < 60 then -- la cadena espera a un nivel más alto: sube y vuelve a entrar
		S.nivel = 60 S.evento("PLAYER_LEVEL_UP", 60)
		if S.LF.R.EstadoClase(S.LF.G.todas[c[1]]) == "disponible" then local k k, faltan, v = recorre(S, c[1], grupo) n = n + k end
	end
	print(c[3], c[4], c[1], grupo and "con grupo" or "solo", "entregadas " .. n, "sin entregar " .. (#faltan > 0 and table.concat(faltan, ",") or "ninguna"))
	if grupo then assert(n > 0 and #faltan == 0, "faltan entregas") end
	for _ = 1, 30 do S.pasa(1) S.evento("QUEST_LOG_UPDATE") end
	assert(not S.LF.R.guia or S.LF.R.guia.id ~= c[1], "se queda dentro de la cadena")
end end
-- Que no se ofrezcan a quien no toca
local function mias(f, r, c) local S = J.nuevo(idioma, { clase = c, raza = r, faccion = f, nivel = 60 }) S.arranca() local t = {} for _, g in ipairs(S.LF.G.DeClase(S.LF.yo)) do t[g.id] = true end return t end
local h, t = mias("Horde", "Scourge", "PALADIN"), mias("Horde", "Tauren", "HUNTER")
assert(h["class/paladin/sword-of-mourning"] and not h["class/paladin/whisper"] and not h["class/paladin/pauldrons-of-vindication"] and not h["class/paladin/hammer-of-the-fallen-thane"])
assert(t["race/tauren/stalk-with-the-earthmother"] and not mias("Horde", "Orc", "HUNTER")["race/tauren/stalk-with-the-earthmother"] and not mias("Alliance", "Human", "PALADIN")["class/paladin/sword-of-mourning"])
-- El lobo del desierto solo sale a los chamanes
for _, x in ipairs({ { "Horde", "Orc", "SHAMAN", true }, { "Alliance", "Dwarf", "SHAMAN", true }, { "Horde", "Orc", "WARRIOR", false }, { "Alliance", "Dwarf", "PRIEST", false } }) do
	local S = J.nuevo(idioma, { clase = x[3], raza = x[2], faccion = x[1], nivel = 1 }) S.arranca()
	local hay = false
	for _, g in ipairs(S.LF.G.Cadena(S.LF.yo)) do for _, s in ipairs(S.LF.G.Pasos(g, S.LF.yo)) do for _, m in ipairs(s.metas) do if m.q == 95753 then hay = true end end end end
	assert(hay == x[4], "lobo del desierto " .. x[3])
end
-- Objetos que inician una misión
local S = J.nuevo(idioma, { clase = "WARRIOR", raza = "Orc", faccion = "Horde", nivel = 20 }) S.arranca() S.LF.Asis.Guarda()
local R, LF = S.LF.R, S.LF
local function de(q) S.pasa(1) R.Refresca() for _, m in ipairs(R.dePaso) do if m.q == q then return m end end end
local h for _, x in ipairs(LF.Hallazgos) do if x.q == 3513 then h = x end end
assert(h and not de(3513), "sale sin tener el objeto")
S.items[10621] = 1 S.evento("BAG_UPDATE_DELAYED")
local m = assert(de(3513), "no sale con el objeto") assert(m.tipo == "accept") local a, b = R.Texto(m) print("objeto:", a, "|", b) assert(b and b:find("%S"))
S.enDiario[3513] = true S.obj[3513] = {} S.evento("QUEST_ACCEPTED", 3513)
S.pos = { h.c, h.n + 5000, h.o } assert(not de(3513), "avisa de lejos")
S.pos = { h.c, h.n + 300, h.o } m = assert(de(3513), "no avisa cerca") assert(m.tipo == "turnin") a, b = R.Texto(m) print("entrega:", a, "|", b)
S.enDiario[3513] = nil S.entregada[3513] = true S.evento("QUEST_TURNED_IN", 3513, 1) assert(not de(3513), "sigue tras entregar")
S.items[1307] = 1 S.evento("BAG_UPDATE_DELAYED") assert(not de(123), "una misión de la Alianza sale a la Horda")
assert(#LF.errores == 0, LF.errores[1])
print("añadidos bien", idioma)
