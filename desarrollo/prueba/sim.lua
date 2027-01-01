package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local RAZAS = { Alliance = { Human = 1, Dwarf = 1, NightElf = 1, Gnome = 1, Skyborne = 1 }, Horde = { Orc = 1, Scourge = 1, Tauren = 1, Troll = 1, Skyborne = 1 } }
local CLASES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
-- Las 56 combinaciones que existen (CharBaseInfo del cliente 1.60.1.71619).
local COMBO = { Human = "WARRIOR PALADIN HUNTER ROGUE PRIEST MAGE WARLOCK", Dwarf = "WARRIOR PALADIN HUNTER ROGUE PRIEST SHAMAN", NightElf = "WARRIOR HUNTER ROGUE PRIEST DRUID",
	Gnome = "WARRIOR ROGUE PRIEST MAGE WARLOCK", Orc = "WARRIOR HUNTER ROGUE SHAMAN MAGE WARLOCK", Scourge = "WARRIOR PALADIN ROGUE PRIEST MAGE WARLOCK", Tauren = "WARRIOR HUNTER SHAMAN DRUID",
	Troll = "WARRIOR HUNTER ROGUE PRIEST SHAMAN MAGE WARLOCK", AllianceSkyborne = "WARRIOR HUNTER ROGUE MAGE DRUID", HordeSkyborne = "WARRIOR HUNTER ROGUE SHAMAN DRUID" }
local function existe(fac, raza, cl) return (" " .. (COMBO[raza] or COMBO[fac .. raza]) .. " "):find(" " .. cl .. " ", 1, true) end
local idioma = arg[1] or "esMX"
local solo = arg[2]
local detalle = arg[3]

local textos = {}
local function vive(fac, raza, clase)
	local S = J.nuevo(idioma, { clase = clase, raza = raza, faccion = fac, nivel = 1 })
	local LF = S.LF
	S.arranca()
	local R, G, C = LF.R, LF.G, LF.C
	LF.Asis.Guarda()
	-- Objetivos de cada misión según todas las guías de este personaje
	local maximo, cuenta = {}, {}
	for _, g in ipairs(G.orden) do if G.EsMia(g, LF.yo) then for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do
		if m.q and m.tipo ~= "accept" and m.tipo ~= "turnin" and m.tipo ~= "abandon" then
			local i = m.oi or 1
			maximo[m.q] = math.max(maximo[m.q] or 0, i)
			cuenta[m.q] = cuenta[m.q] or {}
			cuenta[m.q][i] = math.max(cuenta[m.q][i] or 1, m.up or 1, m.c or 1)
		end
	end end end end
	local res = { fac = fac, raza = raza, clase = clase, atascos = {}, clases = {}, usos = 0, guarda = 0, posadas = 0, sinpos = 0, entregas = 0 }
	local quieto, antes = 0, nil
	local RUTA, tomadaFuera = {}, {}
	for _, g in ipairs(G.orden) do if G.EsMia(g, LF.yo) then for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do if m.tipo == "accept" then RUTA[m.q] = true end end end end end
	local function acepta(q)
		S.enDiario[q] = true
		S.obj[q] = {}
		local ficha = LF.Z.Ficha(q)
		for i, b in pairs(ficha and ficha.ob or {}) do if i > (maximo[q] or 0) then maximo[q] = i end end
		for i = 1, maximo[q] or 0 do cuenta[q] = cuenta[q] or {} S.obj[q][i] = { n = 0, max = cuenta[q][i] or 1 } if not cuenta[q][i] and not (ficha and ficha.ob[i]) then S.obj[q][i].n = 1 end end
	end
	for vuelta = 1, 60000 do
		S.pasa(1)
		S.evento("QUEST_LOG_UPDATE")
		local p = R.paso
		if #LF.errores > 0 then res.error = LF.errores[1] break end
		if not p then res.fin = true break end
		if R.enClase then res.clases[R.guia.id] = true end
		-- nivel según el avance de la guía
		if not R.enClase then
			local g, r = R.guia, LF.char.ruta
			local n = g.min + (g.max - g.min) * r.paso / #G.Pasos(g, LF.yo)
			if n > S.nivel + S.xp / 1000 then
				local a = S.nivel
				S.nivel, S.xp = math.min(60, math.floor(n)), math.floor((n % 1) * 1000)
				if S.nivel > a then S.evento("PLAYER_LEVEL_UP", S.nivel) end
			end
		end
		local d, meta = R.Destino()
		if d then
			local v = LF.V.Hacia(d)
			if v and v.piedra == "usar" then
				res.usos = res.usos + 1
				S.piedra = S.t + 3600
				S.t = S.t + 15
			elseif v and v.piedra == "guardar" then res.guarda = res.guarda + 1 end
			if v and v.seg then S.t = S.t + v.seg end
			S.pos = { d.c, d.n, d.o }
		end
		local hizo = false
		-- Desvíos: lo que la flecha propone fuera del paso se toma, se hace o se entrega.
		if meta and meta.zona then
			local q = meta.q
			local function lejos() return LF.V.Dist(S.pos[1], S.pos[2], S.pos[3], meta.pos.c, meta.pos.n, meta.pos.o) end
			res.desvios = (res.desvios or 0) + 1
			if meta.tipo == "accept" then
				local f = LF.Z.Ficha(q)
				assert(f and S.nivel >= f.ml and not S.entregada[q] and not S.enDiario[q], "toma imposible " .. q)
				acepta(q) S.evento("QUEST_ACCEPTED", q) res.extras = (res.extras or 0) + 1 if not RUTA[q] then res.fuera = (res.fuera or 0) + 1 tomadaFuera[q] = true end
				local n = 0 for _ in pairs(S.enDiario) do n = n + 1 end res.diario = math.max(res.diario or 0, n)
			elseif meta.tipo == "turnin" then S.enDiario[q] = nil S.entregada[q] = true S.evento("QUEST_TURNED_IN", q, 100) res.extrasFin = (res.extrasFin or 0) + 1 if tomadaFuera[q] then res.fueraFin = (res.fueraFin or 0) + 1 end
			else local o = S.obj[q][meta.oi] o.n = o.max S.evento("QUEST_LOG_UPDATE") end
			p = { metas = {} }
			quieto = 0
		end
		for _, m in ipairs(p.metas) do
			local e, bloquea = R.Estado(m, p)
			if e == "falta" then
				local t = m.tipo
				if t == "accept" then
					if m.i and not m.n and not m.b then S.items[m.i] = 1 end
					if C.Nivel() >= (m.ml or 0) then local d = R.enClase or true for _, x in ipairs(m.pr or {}) do if S.enDiario[x] then d = false end end if d then acepta(m.q) hizo = true end else S.nivel, S.xp = m.ml, 0 S.evento('PLAYER_LEVEL_UP', m.ml) end
				elseif t == "turnin" then
					if S.lista(m.q) then S.enDiario[m.q] = nil S.entregada[m.q] = true S.evento("QUEST_TURNED_IN", m.q, 100) hizo = true res.entregas = res.entregas + 1 end
				elseif m.q and t ~= "abandon" then
					local obs = S.obj[m.q]
					if S.enDiario[m.q] and obs then
						if m.oi then obs[m.oi].n = math.max(obs[m.oi].n, m.up or obs[m.oi].max) else for _, o in ipairs(obs) do o.n = o.max end end
						hizo = true
					end
				elseif t == "goto" or t == "fly" then if m.pos == nil and not (t == "fly" and LF.V.Nodo(m.nd)) then res.sinpos = res.sinpos + 1 R.Marca(m) end hizo = true
				elseif t == "sethome" then S.hogar = C.NombreArea(m.a) S.npc = m.n S.evento("CONFIRM_BINDER") S.evento("HEARTHSTONE_BOUND") res.posadas = res.posadas + 1 hizo = true
				elseif t == "getfp" then LF.V.Nodo(1) LF.V.Aprende(m.nd) hizo = true
				elseif t == "level" then if not R.enClase or true then S.nivel, S.xp = math.floor(m.lv), math.floor((m.lv % 1) * 1000 + 0.5) hizo = true end
				elseif t == "enter" then S.zona = C.NombreArea(m.a) hizo = true
				elseif t == "train" then S.npc = m.n or (m.cand and m.cand[1].npc) S.evento("TRAINER_SHOW") hizo = true
				elseif t == "talk" then S.npc = m.n S.evento("GOSSIP_SHOW") hizo = true
				elseif t == "vendor" then S.npc = m.n S.evento("MERCHANT_SHOW") hizo = true
				elseif t == "buy" or t == "collect" then S.items[m.i] = m.c or 1 hizo = true
				elseif t == "equip" then S.equipo[m.i] = true hizo = true
				elseif bloquea then R.Marca(m) hizo = true end
			end
		end
		local ahora = R.guia.id .. ":" .. LF.char.ruta.paso .. ":" .. res.entregas
		if ahora == antes then quieto = quieto + 1 else quieto = 0 end
		antes = ahora
		if quieto > 6 then
			local txt = {}
			for _, m in ipairs(p.metas) do local e, b, l, pi, por = R.Estado(m, p) if e == "falta" and b then txt[#txt + 1] = m.tipo .. " q" .. tostring(m.q or m.i or m.a or m.lv) .. " " .. tostring(por) end end
			res.atascos[#res.atascos + 1] = R.guia.id .. " #" .. LF.char.ruta.paso .. ": " .. table.concat(txt, "; ")
			quieto = 0
			for _, m in ipairs(p.metas) do if m.q and S.enDiario[m.q] then S.enDiario[m.q] = nil S.entregada[m.q] = true end end
			R.Salta()
		end
		res.vueltas = vuelta
	end
	res.final = {}
	for _, g in ipairs(G.DeClase(LF.yo)) do if g.rel <= 2 then
		local vq, h, n = {}, 0, 0
		for _, st in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(st.metas) do if m.tipo == "accept" and not vq[m.q] then vq[m.q] = true n = n + 1 local si = S.entregada[m.q] for _, x in ipairs(m.cl or {}) do si = si or S.entregada[x] end if si then h = h + 1 elseif detalle then res.falta = (res.falta or "") .. " " .. m.q end end end end
		res.final[#res.final + 1] = g.id:gsub("class/", "") .. " " .. h .. "/" .. n .. " " .. tostring((R.EstadoClase(g)))
	end end
	local vq, h, n = {}, 0, 0
	for _, g in ipairs(G.Cadena(LF.yo)) do for _, st in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(st.metas) do if m.tipo == "turnin" and not vq[m.q] then vq[m.q] = true n = n + 1 if S.entregada[m.q] then h = h + 1 end end end end end
	res.ruta = h .. "/" .. n
	res.nivel, res.horas = S.nivel, (S.t - 1000) / 3600
	for t in pairs(J.textos) do textos[t] = true end
	res.des = S.desconocidas
	return res, S
end
clases = {}
local des, todos = {}, {}
for fac, rs in pairs(RAZAS) do for raza in pairs(rs) do for _, cl in ipairs(CLASES) do
	if existe(fac, raza, cl) and (not solo or solo == raza .. cl or solo == fac or solo == raza or solo == fac .. raza or solo == fac .. raza .. cl) then
		local ok, r, S = xpcall(function() return vive(fac, raza, cl) end, debug.traceback)
		if not ok then print("ROTO", fac, raza, cl, r) os.exit(1) end
		if clases then clases[#clases+1] = raza .. " " .. cl .. " ruta " .. r.ruta .. " | " .. table.concat(r.final, " ; ") end local nc = {} for k in pairs(r.clases) do nc[#nc + 1] = k end table.sort(nc)
		print(fac, raza, cl, r.fin and "FIN" or "NO", "nivel " .. r.nivel, "vueltas " .. tostring(r.vueltas), "entregas " .. r.entregas, "clase " .. #nc, "posadas " .. r.posadas, "piedra " .. r.usos, "guarda " .. r.guarda, "atascos " .. #r.atascos, "sinpos " .. r.sinpos, "desvíos " .. (r.desvios or 0), "juntadas " .. (r.extras or 0) - (r.fuera or 0) .. " de la ruta y " .. (r.fuera or 0) .. " de fuera", "de fuera entregadas " .. (r.fueraFin or 0), "diario " .. (r.diario or 0))
		if r.error then print("  ERROR", r.error) end
		for _, a in ipairs(r.atascos) do todos[a] = (todos[a] or 0) + 1 end
		for k in pairs(r.des) do des[k] = true end
		if detalle then print("faltan", r.falta) print(table.concat(nc, " ")) for _, s in ipairs(S.salida) do print("   ", s) end end
	end
end end end
print("--- atascos distintos")
for a, n in pairs(todos) do print(n, a) end
local t = {} for k in pairs(des) do t[#t + 1] = k end table.sort(t) print("globales nil leídas:", table.concat(t, " "))

for _, x in ipairs(clases) do print("CL", x) end

if detalle == "textos" then local f = io.open("textos_" .. idioma .. ".txt", "a") for t in pairs(textos) do f:write((t:gsub("\n", " / ")), "\n") end f:close() end
