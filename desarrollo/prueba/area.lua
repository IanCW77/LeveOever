-- luajit area.lua [idioma] [detalle] : recorre el modo de área completo con cada mago y comprueba que las demás clases no tienen ruta.
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local idioma, detalle = arg[1] or "esMX", arg[2] == "detalle"
local function vive(fac, raza, inicio)
	local S = J.nuevo(idioma, { clase = "MAGE", raza = raza, faccion = fac, nivel = inicio })
	local LF = S.LF
	S.arranca()
	local R, G, C = LF.R, LF.G, LF.C
	LF.Asis.Guarda()
	LF.char.modo = "area" R.Reinicia()
	S.sabe = S.sabe or {}
	local nobj = {}
	for _, g in ipairs(G.orden) do if G.EsMia(g, LF.yo) then for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do
		if m.q and m.tipo ~= "accept" and m.tipo ~= "turnin" and m.tipo ~= "abandon" then nobj[m.q] = nobj[m.q] or {} nobj[m.q][m.oi or 1] = math.max(nobj[m.q][m.oi or 1] or 1, m.up or 1, m.c or 1) end
	end end end end
	local guias, camp, atascos, quieto, antes, sinpos, saltadas = {}, {}, {}, 0, nil, 0, 0
	for vuelta = 1, 60000 do
		S.pasa(1) S.evento("QUEST_LOG_UPDATE")
		local p = R.paso
		if #LF.errores > 0 then error(LF.errores[1]) end
		if not p then break end
		if guias[#guias] ~= R.guia.id then guias[#guias + 1] = R.guia.id if detalle then print("  ", S.nivel, R.guia.id) end end
		local g = R.guia
		if not g.area and not R.enClase then
			local n = math.min(g.max, g.min + (g.max - g.min) * LF.char.ruta.paso / #G.Pasos(g, LF.yo))
			if n > S.nivel then S.nivel, S.xp = math.floor(n), 0 S.evento("PLAYER_LEVEL_UP", S.nivel) end
		end
		local d = R.Destino()
		if d then local v = LF.V.Hacia(d) if v and v.seg then S.t = S.t + v.seg end S.pos = { d.c, d.n, d.o } end
		for _, m in ipairs(p.metas) do
			local e, bloquea = R.Estado(m, p)
			if e == "falta" then
				local t = m.tipo
				if t == "accept" then
					if m.i and not m.n and not m.b then S.items[m.i] = 1 end
					if C.Nivel() >= (m.ml or 0) then S.enDiario[m.q] = true S.obj[m.q] = {} local mx = 0 for i in pairs(nobj[m.q] or {}) do mx = math.max(mx, i) end for i = 1, mx do S.obj[m.q][i] = { n = nobj[m.q][i] and 0 or 1, max = nobj[m.q][i] or 1 } end
					else S.nivel, S.xp = m.ml, 0 S.evento("PLAYER_LEVEL_UP", m.ml) end
				elseif t == "turnin" then if S.lista(m.q) then S.enDiario[m.q] = nil S.entregada[m.q] = true S.evento("QUEST_TURNED_IN", m.q, 100) end
				elseif t == "level" then
					if m.farm then camp[#camp + 1] = LF.N("npc", m.en[1]) .. " " .. m.lv if not m.pos then sinpos = sinpos + 1 end if detalle then print("       ", (R.Texto(m)), select(2, R.Texto(m)), LF.T(p.n)) end end
					S.nivel, S.xp = m.lv, m.xp and 999 or 0 if m.xp then R.Marca(m) end S.evento("PLAYER_LEVEL_UP", S.nivel)
				elseif t == "sethome" then S.hogar = C.NombreArea(m.a) S.npc = m.n S.evento("CONFIRM_BINDER") S.evento("HEARTHSTONE_BOUND")
				elseif t == "getfp" then LF.V.Nodo(1) LF.V.Aprende(m.nd)
				elseif t == "enter" then S.zona = C.NombreArea(m.a)
				elseif t == "train" then S.npc = m.n or (m.cand and m.cand[1].npc) S.evento("TRAINER_SHOW")
				elseif t == "buy" or t == "collect" and not m.q then S.items[m.i] = m.c or 1
				elseif m.q and t ~= "abandon" then for i, o in ipairs(S.obj[m.q] or {}) do if not m.oi or m.oi == i then o.n = o.max end end
				elseif bloquea then R.Marca(m) end
			end
		end
		local n = 0 for _ in pairs(S.entregada) do n = n + 1 end
		local ahora = R.guia.id .. LF.char.ruta.paso .. ":" .. n .. ":" .. S.nivel
		quieto = ahora == antes and quieto + 1 or 0 antes = ahora
		if quieto > 8 then
			local t = {} for _, m in ipairs(p.metas) do local e, b, _, _, por = R.Estado(m, p) if e == "falta" and b then t[#t + 1] = m.tipo .. " " .. tostring(m.q or m.i or m.lv) .. " " .. tostring(por) end end
			atascos[#atascos + 1] = R.guia.id .. " #" .. LF.char.ruta.paso .. " " .. table.concat(t, "; ") quieto = 0 R.Salta()
		end
	end
	local he, tot, vq = 0, 0, {}
	for _, g in ipairs(G.DeArea(LF.yo)) do for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do if m.tipo == "turnin" and not vq[m.q] then vq[m.q] = true tot = tot + 1 if S.entregada[m.q] then he = he + 1 end end end end end
	print(fac, raza, "desde " .. inicio, R.paso and "NO TERMINA" or "termina", "nivel " .. S.nivel, "guías " .. #guias, "campamentos " .. #camp, "sin posición " .. sinpos, "entregas de área " .. he .. "/" .. tot, "atascos " .. #atascos)
	for _, a in ipairs(atascos) do print("   atasco", a) end
	assert(not R.paso and S.nivel == 60 and sinpos == 0)
	-- Volver a misiones cambia la cadena
	LF.char.modo = "mision" R.Reinicia() assert(R.guia and not R.guia.area, "no vuelve a las misiones")
	return S
end
local n = 0
for _, x in ipairs({ { "Alliance", "Human" }, { "Alliance", "Gnome" }, { "Alliance", "Skyborne" }, { "Horde", "Orc" }, { "Horde", "Troll" }, { "Horde", "Scourge" } }) do
	vive(x[1], x[2], 1) vive(x[1], x[2], 45)
end
for _, x in ipairs({ { "Alliance", "Human", "PALADIN" }, { "Horde", "Orc", "WARRIOR" }, { "Alliance", "NightElf", "DRUID" }, { "Horde", "Scourge", "PRIEST" } }) do
	local S = J.nuevo(idioma, { clase = x[3], raza = x[2], faccion = x[1], nivel = 25 }) S.arranca() S.LF.Asis.Guarda() S.LF.char.modo = "area" S.LF.R.Refresca() S.pasa(1)
	assert(S.LF.R.SinRuta() and not S.LF.R.Destino() and #S.LF.errores == 0, x[3])
end
print("área bien", idioma)
