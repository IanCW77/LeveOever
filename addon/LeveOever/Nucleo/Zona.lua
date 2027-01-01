-- Lo que hay alrededor: misiones que puedes tomar aquí, las del diario que puedes ir haciendo a la vez y los puntos donde aparece lo que piden.
-- La flecha usa esto para desviarse un poco y para no quedarse clavada en un punto donde ya no hay nada.
local _, LF = ...
local C, G, V, L = LF.C, LF.G, LF.V, LF.L
local Z = { tomar = {}, hacer = {}, entregar = {} }
LF.Z = Z

local VER = 500              -- yardas: lo que enseña el panel
local DESVIO, HACER = 350, 150 -- yardas que la flecha se aparta de la ruta: para tomar o entregar, y para avanzar un objetivo
local CAMPO = 350            -- yardas alrededor de los puntos de la ruta donde se buscan más enemigos u objetos
local LLEGA, DESCANSA = 18, 180 -- a esa distancia un punto cuenta como visto, y durante esos segundos no se vuelve a él
local LIBRES = 3             -- huecos del diario que se guardan para la ruta
local huge = math.huge

local function ch() return LF.char end

---------------------------------------------------------------- Datos
local RAZA = { Human = "H", Orc = "O", Dwarf = "D", NightElf = "N", Scourge = "U", Tauren = "T", Gnome = "G", Troll = "R" }
local CLASE = { WARRIOR = "w", PALADIN = "p", HUNTER = "h", ROGUE = "r", PRIEST = "s", SHAMAN = "c", MAGE = "m", WARLOCK = "b", DRUID = "d" }
local mias, porId, porDador -- solo las de este personaje
local bruto, sitios = nil, {}
local origen

local function numeros(s)
	if s == "" then return nil end
	local t = {}
	for n in s:gmatch("%d+") do t[#t + 1] = tonumber(n) end
	return t
end
local function claves(s)
	local t = {}
	for k in s:gmatch("[no]%d+") do t[#t + 1] = k end
	return t
end
-- Puntos de un personaje ("n123") o de un objeto del mundo ("o123").
local function Sitios(k)
	if not bruto then
		bruto = {}
		for clave, v in LF.Sitios:gmatch("(%w+)=([^\n]+)") do bruto[clave] = v end
		LF.Sitios = nil
	end
	local t = sitios[k]
	if t then return t end
	t = {}
	for c, v in (bruto[k] or ""):gmatch("(%d+):([^|]+)") do
		c = tonumber(c)
		for n, o in v:gmatch("(-?%d+),(-?%d+)") do t[#t + 1] = { c = c, n = tonumber(n), o = tonumber(o) } end
	end
	sitios[k] = t
	return t
end
Z.Sitios = Sitios

local function carga()
	mias, porId, porDador = {}, {}, {}
	local r = LF.yo.raza == "Skyborne" and (LF.yo.faccion == "Horde" and "K" or "A") or RAZA[LF.yo.raza] or "?"
	local cl = CLASE[LF.yo.clase] or "?"
	for linea in LF.Misiones:gmatch("[^\n]+") do
		local q, lv, ml, marca, razas, clases, pr, pa, lleva, ex, ini, fin, ob =
			linea:match("^(%d+)\t(%d+)\t(%d+)\t(%u*)\t(%u*)\t(%l*)\t([%d,]*)\t([%d,]*)\t([%d,]*)\t([%d,]*)\t([^\t]*)\t([^\t]*)\t(.*)$")
		if q and (razas == "" or razas:find(r, 1, true)) and (clases == "" or clases:find(cl, 1, true)) then
			local d = { q = tonumber(q), lv = tonumber(lv), ml = tonumber(ml), cerca = marca:find("L", 1, true) ~= nil, elite = marca:find("E", 1, true) ~= nil,
				pr = numeros(pr), pa = numeros(pa), lleva = numeros(lleva), ex = numeros(ex), ini = claves(ini), fin = claves(fin), ob = {} }
			for n, tipo, id, k in ob:gmatch("(%d+)(%l)(%d*):([^;]*)") do d.ob[tonumber(n)] = { tipo = tipo, id = tonumber(id), k = claves(k) } end
			mias[#mias + 1] = d
			porId[d.q] = d
			for _, k in ipairs(d.ini) do porDador[k] = porDador[k] or {} table.insert(porDador[k], d) end
		end
	end
	LF.Misiones = nil
end

-- Punto más cercano de una lista de personajes u objetos.
local function cercano(ks, c, n, o)
	local mejor, punto, clave = huge, nil, nil
	for _, k in ipairs(ks) do
		for _, p in ipairs(Sitios(k)) do
			if p.c == c then
				local a, b = p.n - n, p.o - o
				local d = a * a + b * b
				if d < mejor then mejor, punto, clave = d, p, k end
			end
		end
	end
	return mejor < huge and math.sqrt(mejor) or huge, punto, clave
end

---------------------------------------------------------------- ¿Se puede tomar?
local enRuta, rutaDe, rutaPaso = {}, nil, nil -- misiones que la guía actual aún va a tomar
local delante = {}                            -- misiones con algo por hacer o entregar más adelante en la guía
local despues = {}                            -- y en las guías siguientes
local function miraRuta()
	local R = LF.R
	local r = ch().ruta
	if rutaDe == R.guia and rutaPaso == r.paso then return end
	-- Las guías que vienen después ya tienen organizadas sus misiones: se enseñan, pero no desvían la flecha.
	if rutaDe ~= R.guia then
		despues = {}
		local pasada = false
		local function anota(g) for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do if m.q and m.tipo ~= "accept" then despues[m.q] = true end end end end
		for _, g in ipairs(G.DeClase(LF.yo)) do anota(g) end
		local actual = r.vuelta and G.todas[r.vuelta.guia] or R.guia
		for _, g in ipairs(G.Cadena(LF.yo)) do
			if pasada then anota(g) end
			pasada = pasada or g == actual
		end
	end
	rutaDe, rutaPaso, enRuta, delante = R.guia, r.paso, {}, setmetatable({}, { __index = despues })
	local function lee(g, desde)
		if not g then return end
		local lista = G.Pasos(g, LF.yo)
		for i = desde, #lista do
			for _, m in ipairs(lista[i].metas) do
				if m.q then if m.tipo == "accept" then enRuta[m.q] = true else delante[m.q] = true end end
			end
		end
	end
	lee(R.guia, r.paso)
	if r.vuelta then lee(G.todas[r.vuelta.guia], r.vuelta.paso or 1) end
end

local function alguna(lista, fn) for _, x in ipairs(lista or {}) do if fn(x) then return true end end return false end
local function tomada(q) return C.Entregada(q) or C.EnDiario(q) end
local function disponible(d, todas)
	local nivel, q = C.Nivel(), d.q
	if nivel < d.ml or ch().saltadas[q] then return false end
	if (ch().noofrece[q] or -1) >= nivel then return false end
	if C.Gris(d.lv, nivel) and ch().grises ~= true then return false end
	if d.elite and not ch().grupo then return false end
	if not todas and not enRuta[q] and (not d.cerca or d.lv > nivel + 3) then return false end
	if tomada(q) or alguna(d.lleva, tomada) or alguna(d.ex, tomada) then return false end
	if d.pr and not alguna(d.pr, C.Entregada) then return false end
	if d.pa then for _, x in ipairs(d.pa) do if not C.Entregada(x) then return false end end end
	return true
end
local function quiere() return ch() and ch().zona ~= false and LF.R.guia and not LF.R.guia.area and not LF.R.SinRuta() end
-- Para el aceptado automático.
function Z.Recomienda(q)
	if not quiere() or not q then return false end
	if not mias then carga() end
	miraRuta()
	local d = porId[q]
	return d ~= nil and C.HuecosDiario() > LIBRES and disponible(d)
end
function Z.Conoce(q) return mias ~= nil and ch().zona ~= false and porId[q] ~= nil end

---------------------------------------------------------------- Lo que hay cerca
local metas = {} -- una sola meta por misión y objetivo, para que la flecha y el panel hablen de la misma
local function meta(k, t)
	local m = metas[k]
	if not m then t.zona = true metas[k] = t m = t end
	return m
end
local TIPO = { k = "kill", i = "collect", o = "interact", t = "talk", e = "complete" }
local mirado, fijo = -1, nil

function Z.Mira()
	if GetTime() - mirado < 1 and not Z.sucio then return end
	mirado, Z.sucio = GetTime(), false
	Z.tomar, Z.hacer, Z.entregar, Z.lleno = {}, {}, {}, false
	if not quiere() then return end
	local c, n, o = C.Donde()
	if not c then return end
	if not mias then carga() end
	miraRuta()
	-- Lo que el panel ya enseña en el paso o en "De paso".
	local visto = {}
	local function apunta(m) if m.q then visto[m.tipo .. m.q .. ":" .. (m.oi or "")] = true if m.tipo ~= "accept" and m.tipo ~= "turnin" and not m.oi then visto[m.q] = true end end end
	for _, m in ipairs(LF.R.paso and LF.R.paso.metas or {}) do apunta(m) end
	for _, m in ipairs(LF.R.dePaso) do apunta(m) end
	Z.lleno = C.HuecosDiario() <= LIBRES
	do
		for _, d in ipairs(mias) do
			local lejos, p, k = cercano(d.ini, c, n, o)
			if lejos <= VER and not visto["accept" .. d.q .. ":"] and disponible(d) then
				local m = meta("a" .. d.q, { tipo = "accept", q = d.q })
				m.lejos, m.pos, m.n, m.b = lejos, p, k:sub(1, 1) == "n" and tonumber(k:sub(2)) or nil, k:sub(1, 1) == "o" and tonumber(k:sub(2)) or nil
				Z.tomar[#Z.tomar + 1] = m
			end
		end
	end
	for _, q in ipairs(C.Diario()) do
		local d = porId[q]
		if d and not ch().saltadas[q] then
			if C.Lista(q) then
				if not delante[q] and not visto["turnin" .. q .. ":"] then
					local lejos, p, k = cercano(d.fin, c, n, o)
					if lejos <= VER * 2 then
						local m = meta("t" .. q, { tipo = "turnin", q = q })
						m.lejos, m.pos, m.n, m.b = lejos, p, k:sub(1, 1) == "n" and tonumber(k:sub(2)) or nil, k:sub(1, 1) == "o" and tonumber(k:sub(2)) or nil
						Z.entregar[#Z.entregar + 1] = m
					end
				end
			elseif not visto[q] then
				for i, x in ipairs(C.Objetivos(q) or {}) do
					local b = d.ob[i]
					if b and not x.hecho and #b.k > 0 then
						local t = TIPO[b.tipo]
						if not visto[t .. q .. ":" .. i] then
							local lejos, p = cercano(b.k, c, n, o)
							if lejos <= VER then
								local m = meta("o" .. q .. ":" .. i, { tipo = t, q = q, oi = i, k = b.k })
								m.lejos, m.pos, m.texto, m.suelta = lejos, p, x.texto, not delante[q]
								Z.hacer[#Z.hacer + 1] = m
							end
						end
					end
				end
			end
		end
	end
	for _, t in ipairs({ Z.tomar, Z.hacer, Z.entregar }) do table.sort(t, function(a, b) if a.lejos ~= b.lejos then return a.lejos < b.lejos end return a.q < b.q end) end
end

-- Todas las que puedes tomar en el mapa que estás mirando: { {q, n, b, x, y}, ... }
function Z.EnMapa(mapa)
	local t = {}
	if not quiere() or not mapa then return t end
	if not mias then carga() end
	miraRuta()
	local visto = {}
	for _, m in ipairs(LF.R.paso and LF.R.paso.metas or {}) do if m.tipo == "accept" then visto[m.q] = true end end
	for _, d in ipairs(mias) do
		if #t >= 60 then break end
		if not visto[d.q] and disponible(d, true) then
			local k = d.ini[1]
			local p = Sitios(k)[1]
			local x, y
			if p then x, y = C.MundoAMapa(p.c, p.n, p.o, mapa) end
			if x and x >= 0 and x <= 100 and y >= 0 and y <= 100 then
				t[#t + 1] = { tipo = "accept", q = d.q, fuera = not d.cerca, lv = d.lv, x = x, y = y, n = k:sub(1, 1) == "n" and tonumber(k:sub(2)) or nil, b = k:sub(1, 1) == "o" and tonumber(k:sub(2)) or nil }
			end
		end
	end
	return t
end

---------------------------------------------------------------- Desvío corto de la flecha
-- "ruta" son las yardas hasta el destino de la ruta en este continente (o huge). Devuelve la meta que conviene hacer antes.
function Z.Desvio(ruta)
	Z.Mira()
	local mejor
	local function mira(m, tope)
		if m.lejos <= tope and not m.soltada and (not mejor or m.lejos < mejor.lejos) then mejor = m end
	end
	local sigue
	-- Con el diario casi lleno se enseñan, pero la flecha no te lleva: los huecos son para la ruta.
	for _, m in ipairs(Z.lleno and {} or Z.tomar) do mira(m, DESVIO) sigue = sigue or m == fijo and m end
	for _, m in ipairs(Z.entregar) do mira(m, DESVIO) sigue = sigue or m == fijo and m end
	for _, m in ipairs(Z.hacer) do if m.suelta then mira(m, HACER) end sigue = sigue or m == fijo and m end
	-- La que ya estabas siguiendo no cambia por unos metros.
	if sigue and (sigue.elegida or sigue.lejos <= DESVIO * 1.5 and (not mejor or mejor.lejos > sigue.lejos * 0.5)) then mejor = sigue end
	if mejor and not mejor.elegida and mejor.lejos > ruta then mejor = nil end
	fijo = mejor
	return mejor
end
-- Clic en una fila: la flecha va ahí. Clic derecho: no te la vuelve a proponer.
function Z.Elige(m)
	if fijo then fijo.elegida = nil end
	m.elegida, m.soltada, fijo = true, nil, m
	LF.Avisa("RUTA")
end
function Z.Quita(m)
	ch().saltadas[m.q] = true
	if fijo == m then fijo = nil end
	Z.sucio = true
	LF.R.Refresca()
end

---------------------------------------------------------------- Dónde buscar enemigos y objetos
local CAMPOS = { kill = true, collect = true, interact = true, talk = false }
function Z.EsCampo(m) return CAMPOS[m.tipo] or m.tipo == "complete" and m.q ~= nil or false end
local function deMeta(m)
	if m.k then return m.k end
	local t = {}
	local d = m.q and porId and porId[m.q]
	local b = d and m.oi and d.ob[m.oi]
	if m.tipo == "kill" and m.n then t[1] = "n" .. m.n
	elseif m.tipo == "interact" and m.b then t[1] = "o" .. m.b
	elseif m.tipo == "collect" then
		if m.fk then t[1] = m.fk end
		if not origen then
			origen = {}
			for i, v in LF.Origen:gmatch("(%d+)=([^\n]+)") do origen[tonumber(i)] = v end
		end
		for _, k in ipairs(claves(origen[m.i] or "")) do if k ~= m.fk then t[#t + 1] = k end end
	elseif b then t = b.k end
	return t
end
-- Puntos de la ruta, los demás de la misma zona y los sitios donde ya te contó algo.
local function campo(m)
	local base = m.puntos or m.pos and { m.pos } or {}
	local vistos = m.q and ch().vistos[m.q .. ":" .. (m.oi or 0)]
	local marca = (vistos and #vistos or 0) .. (m.zona and m.pos and ":" .. m.pos.n .. "," .. m.pos.o or "")
	if m.campo and m.marca == marca then return m.campo end
	local t = {}
	local function mete(c, n, o)
		for _, p in ipairs(t) do if p.c == c and (p.n - n) ^ 2 + (p.o - o) ^ 2 < 100 then return end end
		t[#t + 1] = { c = c, n = n, o = o }
	end
	local centros = {}
	for _, p in ipairs(base) do
		local c, n, o = G.Mundo(p)
		if c then centros[#centros + 1] = { c = c, n = n, o = o } mete(c, n, o) end
	end
	for _, p in ipairs(vistos or {}) do mete(p[1], p[2], p[3]) end
	for _, k in ipairs(deMeta(m)) do
		for _, p in ipairs(Sitios(k)) do
			for _, b in ipairs(centros) do
				if b.c == p.c and (b.n - p.n) ^ 2 + (b.o - p.o) ^ 2 <= CAMPO * CAMPO then mete(p.c, p.n, p.o) break end
			end
			if #t >= 150 then break end
		end
	end
	-- Lo que ya habías recorrido sigue recorrido.
	for _, a in ipairs(m.campo or {}) do
		if a.visto then for _, p in ipairs(t) do if p.c == a.c and p.n == a.n and p.o == a.o then p.visto = a.visto end end end
	end
	m.campo, m.marca = t, marca
	return t
end
Z.Campo = campo

-- El siguiente sitio donde mirar: el más cercano que no acabas de recorrer. Si ya los viste todos, el que hace más que viste.
function Z.Busca(m, c, n, o)
	if not mias then carga() end
	local t, ahora = campo(m), GetTime()
	local mejor, punto, viejo, cuando = huge, nil, nil, huge
	for _, p in ipairs(t) do
		if p.c == c then
			local d = V.Dist(c, n, o, p.c, p.n, p.o)
			if d <= LLEGA then p.visto = ahora end
			if p.visto and ahora - p.visto < DESCANSA then
				if p.visto < cuando then viejo, cuando = p, p.visto end
			elseif d < mejor then mejor, punto = d, p end
		end
	end
	local va = m.va
	if va and va.c == c and not (va.visto and ahora - va.visto < DESCANSA) then
		local d = V.Dist(c, n, o, va.c, va.n, va.o)
		for _, p in ipairs(t) do if p == va and mejor > d * 0.6 then mejor, punto = d, va break end end
	end
	-- Con un solo punto conocido no hay a dónde seguir: la flecha se queda en él.
	punto = punto or viejo
	m.va = punto
	if not punto then return nil end
	return punto, V.Dist(c, n, o, punto.c, punto.n, punto.o)
end

-- Alguno de los que buscas está en pantalla (por su placa de nombre): devuelve su número.
function Z.ALaVista(m)
	local ks = deMeta(m)
	if #ks == 0 then return nil end
	local busca = {}
	for _, k in ipairs(ks) do if k:sub(1, 1) == "n" then busca[tonumber(k:sub(2))] = true end end
	if not next(busca) then return nil end
	for i = 0, 40 do
		local u = i == 0 and "target" or "nameplate" .. i
		local id = C.IdNpc(u)
		if id and busca[id] and not C.Llama(UnitIsDead, u) then return id end
	end
end

---------------------------------------------------------------- Aprende de lo que ve
-- Cada vez que sube la cuenta de un objetivo se apunta dónde estabas: ahí sí hay.
local cuenta = {}
local function progreso()
	local c, n, o
	for _, q in ipairs(C.Diario()) do
		for i, x in ipairs(C.Objetivos(q) or {}) do
			local k = q .. ":" .. i
			if cuenta[k] and x.lleva > cuenta[k] and not C.EnVuelo() then
				if not c then c, n, o = C.Donde() end
				if c then
					local t = ch().vistos[k] or {}
					ch().vistos[k] = t
					local nuevo = #t < 15
					for _, p in ipairs(t) do if p[1] == c and (p[2] - n) ^ 2 + (p[3] - o) ^ 2 < 400 then nuevo = false break end end
					if nuevo then t[#t + 1] = { c, math.floor(n + 0.5), math.floor(o + 0.5) } end
				end
			end
			cuenta[k] = x.lleva
		end
	end
end
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED" }) do LF.Al(ev, function() if ch() and ch().vistos then progreso() end end) end
local function olvida(_, q)
	q = C.Limpio(q)
	Z.sucio = true
	if not (q and ch() and ch().vistos) then return end
	for i = 0, 10 do ch().vistos[q .. ":" .. i] = nil cuenta[q .. ":" .. i] = nil end
end
LF.Al("QUEST_TURNED_IN", olvida)
LF.Al("QUEST_REMOVED", olvida)
LF.Al("QUEST_ACCEPTED", function() Z.sucio = true end)

-- Un dador que no ofrece una misión (profesión, reputación, otra que la excluye): no se propone más en este nivel.
local function ofrece(lista)
	if not (ch() and mias and type(lista) == "table") then return end
	local id = C.IdNpc("npc")
	if not id then return end
	for _, d in ipairs(porDador["n" .. id] or {}) do
		if not lista[d.q] and not tomada(d.q) and disponible(d) then ch().noofrece[d.q] = C.Nivel() Z.sucio = true end
	end
end
LF.Al("GOSSIP_SHOW", function()
	local v = C.Llama(C_GossipInfo and C_GossipInfo.GetAvailableQuests)
	if type(v) ~= "table" then return end
	local t = {}
	for _, x in ipairs(v) do
		local q = C.Limpio(x.questID)
		if not q then return end
		t[q] = true
	end
	ofrece(t)
end)
LF.Al("QUEST_GREETING", function()
	local t = {}
	for i = 1, C.Llama(GetNumAvailableQuests) or 0 do
		local _, _, _, _, q = C.Llama(GetAvailableQuestInfo, i)
		if not q then return end
		t[q] = true
	end
	ofrece(t)
end)
-- Un desvío que no sale se suelta solo y la flecha vuelve a la ruta: 20 segundos junto a quien no ofrece nada, 5 minutos sin avanzar en un objetivo.
local espera, quien, lleva = 0, nil, nil
function Z.Pulso()
	Z.Mira()
	local m = fijo
	if not m or m.elegida then quien = nil return end
	local campo = Z.EsCampo(m)
	if not campo and m.lejos > 8 then quien = nil return end
	local x = campo and (C.Objetivos(m.q) or {})[m.oi]
	if quien ~= m or x and x.lleva ~= lleva then quien, espera, lleva = m, GetTime(), x and x.lleva end
	if GetTime() - espera > (campo and 300 or 20) then
		if m.tipo == "accept" then ch().noofrece[m.q] = C.Nivel() else m.soltada = true end
		quien, fijo, Z.sucio = nil, nil, true
	end
end
function Z.Ficha(q) if not mias then carga() end return porId[q] end
