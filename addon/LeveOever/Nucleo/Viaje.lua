-- Cómo llegar: a pie, en vuelo, en barco o zepelín, o con la piedra de hogar. Elige lo que menos tarda.
local _, LF = ...
local C, G, L = LF.C, LF.G, LF.L
local V = {}
LF.V = V
local sqrt, huge = math.sqrt, math.huge

local RODEO = 1.3      -- los caminos no son rectos
local VUELO = 30       -- yardas por segundo en vuelo
local LANZAR = 15      -- 10 s de lanzamiento y la pantalla de carga
local MIN_VIAJE = 180  -- la piedra (1 h de espera) solo se gasta en viajes de más de 3 min...
local MIN_AHORRO = 120 -- ...y si ahorra al menos 2
V.LANZAR, V.MIN_VIAJE, V.MIN_AHORRO = LANZAR, MIN_VIAJE, MIN_AHORRO

local function dist(c1, n1, o1, c2, n2, o2)
	if c1 ~= c2 then return huge end
	local a, b = n1 - n2, o1 - o2
	return sqrt(a * a + b * b)
end
V.Dist = dist

local function bando() return LF.yo and LF.yo.faccion == "Horde" and 2 or 1 end
local function vale(f) return f == 3 or f == bando() end

---------------------------------------------------------------- Rutas de vuelo conocidas
local vuelos, tramos
local function prepara()
	if vuelos then return end
	vuelos, tramos = {}, {}
	for _, t in ipairs(LF.Vuelos) do
		if vale(t[6]) then vuelos[t[1]] = { id = t[1], c = t[2], n = t[3], o = t[4], m = t[5] } end
	end
	local T = LF.Tramos
	for i = 1, #T - 2, 3 do
		local a, b, y = T[i], T[i + 1], T[i + 2]
		if vuelos[a] and vuelos[b] then
			tramos[a], tramos[b] = tramos[a] or {}, tramos[b] or {}
			tramos[a][b] = y
			tramos[b][a] = tramos[b][a] or y
		end
	end
end
function V.Nodo(id) prepara() return vuelos[id] end
function V.Conoce(id) return id and LF.char.vuelos[id] and true or false end
function V.Aprende(id)
	if id and vuelos and vuelos[id] and not LF.char.vuelos[id] then
		LF.char.vuelos[id] = true
		LF.Avisa("RUTA_SUCIA")
	end
end
local function aprendeCerca()
	prepara()
	local c, n, o = C.Donde()
	if not c then return end
	for id, v in pairs(vuelos) do
		if dist(c, n, o, v.c, v.n, v.o) < 60 then V.Aprende(id) end
	end
end
LF.Al("TAXIMAP_OPENED", function()
	prepara()
	aprendeCerca()
	local mapa = C.Llama(GetTaxiMapID)
	local lista = mapa and C_TaxiMap and C.Llama(C_TaxiMap.GetAllTaxiNodes, mapa)
	local E = Enum and Enum.FlightPathState
	for _, i in ipairs(type(lista) == "table" and lista or {}) do
		if i.nodeID and (i.state == (E and E.Current or 0) or i.state == (E and E.Reachable or 1)) then V.Aprende(i.nodeID) end
	end
end)
LF.Al("UI_INFO_MESSAGE", function(_, _, texto)
	if ERR_NEWTAXIPATH and C.Limpio(texto) == ERR_NEWTAXIPATH then aprendeCerca() end
end)

---------------------------------------------------------------- Posada a la que está ligada la piedra
local function igual(a, b) return a and b and strlower(a) == strlower(b) end
-- ¿El texto que da el juego es esta zona? Compara en el idioma del cliente y, por si acaso, en inglés.
function V.EsLugar(texto, area, ingles)
	return texto and (igual(texto, C.NombreArea(area)) or igual(texto, ingles)) or false
end
function V.Posada()
	local l = C.Hogar()
	if not l then return nil end
	local sab = LF.char.posada
	for _, p in ipairs(LF.Posadas) do
		if vale(p.f) then
			if sab and sab.nombre == l and sab.npc == p.npc then return p end
			if V.EsLugar(l, p.a) then return p end
			for _, t in ipairs(p.t) do if igual(l, t) then return p end end
		end
	end
end
local posadero
LF.Al("GOSSIP_SHOW", function() posadero = C.IdNpc("npc") end)
LF.Al("CONFIRM_BINDER", function() posadero = C.IdNpc("npc") or posadero end)
LF.Al("HEARTHSTONE_BOUND", function()
	local l = C.Hogar()
	if l and posadero then LF.char.posada = { nombre = l, npc = posadero } end
	LF.char.ligada = l
	LF.Avisa("RUTA_SUCIA")
end)

---------------------------------------------------------------- Planificador (Dijkstra pequeño)
-- p, d = { c, n, o }; piedra = { c, n, o, espera } o nil. Devuelve segundos y tramos { modo, c, n, o, m, id, seg }.
function V.Plan(p, d, piedra, vel)
	prepara()
	local paso = RODEO / (vel or 7)
	local N = { { c = p.c, n = p.n, o = p.o }, { c = d.c, n = d.n, o = d.o, m = d.m } }
	local fijo = {} -- aristas que no son andar: fijo[i] = { {j, seg, modo}, ... }
	local function pon(i, j, s, modo) fijo[i] = fijo[i] or {}; table.insert(fijo[i], { j, s, modo }) end
	local de = {}
	for id, v in pairs(vuelos) do
		if V.Conoce(id) then N[#N + 1] = { c = v.c, n = v.n, o = v.o, m = v.m, id = id }; de[id] = #N end
	end
	for a, i in pairs(de) do
		for b, y in pairs(tramos[a] or {}) do if de[b] then pon(i, de[b], y / VUELO + 8, "vuelo") end end
	end
	for _, t in ipairs(LF.Transportes) do
		if vale(t.f) and (not t.r or t.r == (LF.yo and LF.yo.raza)) then
			N[#N + 1] = { c = t.a[1], n = t.a[2], o = t.a[3], m = t.a[4], area = t.a[5], muelle = t.k }
			N[#N + 1] = { c = t.b[1], n = t.b[2], o = t.b[3], m = t.b[4], area = t.b[5], muelle = t.k }
			pon(#N - 1, #N, t.ab + t.e, t.k)
			if t.ba then pon(#N, #N - 1, t.ba + t.e, t.k) end
		end
	end
	if piedra then
		N[#N + 1] = { c = piedra.c, n = piedra.n, o = piedra.o, m = piedra.m }
		pon(1, #N, LANZAR + (piedra.espera or 0), "piedra")
	end
	local costo, antes, listo = {}, {}, {}
	for i = 1, #N do costo[i] = huge end
	costo[1] = 0
	while true do
		local u, mejor = nil, huge
		for i = 1, #N do if not listo[i] and costo[i] < mejor then u, mejor = i, costo[i] end end
		if not u or u == 2 then break end
		listo[u] = true
		local a = N[u]
		for j = 2, #N do
			if not listo[j] then
				local w = dist(a.c, a.n, a.o, N[j].c, N[j].n, N[j].o)
				if w < huge and mejor + w * paso < costo[j] then costo[j], antes[j] = mejor + w * paso, { u, "andar", w * paso } end
			end
		end
		for _, e in ipairs(fijo[u] or {}) do
			if mejor + e[2] < costo[e[1]] then costo[e[1]], antes[e[1]] = mejor + e[2], { u, e[3], e[2] } end
		end
	end
	if costo[2] == huge then return nil end
	local tr, i = {}, 2
	while i ~= 1 do
		local a = antes[i]
		table.insert(tr, 1, { modo = a[2], c = N[i].c, n = N[i].n, o = N[i].o, m = N[i].m, id = N[i].id, area = N[i].area, muelle = N[i].muelle, seg = a[3] })
		i = a[1]
	end
	return costo[2], tr
end

-- ¿Conviene más guardar la piedra para un viaje de la próxima hora? Mira los próximos puntos de la ruta.
local function mejorDespues(ahorro, destino)
	local puntos = LF.R and LF.R.Proximos and LF.R.Proximos(40) or {}
	local pos = V.Posada()
	pos = pos and { c = pos.c, n = pos.n, o = pos.o }
	local antes, t = destino, 0
	for _, x in ipairs(puntos) do
		if x.ligar then pos = x end
		if antes and pos then
			local d = dist(antes.c, antes.n, antes.o, x.c, x.n, x.o)
			local anda = d == huge and 600 or d * RODEO / 7
			local dp = dist(pos.c, pos.n, pos.o, x.c, x.n, x.o)
			local con = LANZAR + (dp == huge and 600 or dp * RODEO / 7)
			t = t + math.min(anda, con) + (x.trabajo or 20)
			if t > 3600 then return false end
			if not x.ligar and anda >= MIN_VIAJE and anda - con > ahorro * 1.5 and anda - con > ahorro + MIN_AHORRO then return true end
		end
		antes = x
	end
	return false
end

-- Plan completo hacia un destino. Devuelve { seg, tramos, piedra = "usar"|"guardar"|nil, ahorro }.
function V.Hacia(d)
	local c, n, o = C.Donde()
	if not (c and d and d.c) then return nil end
	local p = { c = c, n = n, o = o }
	local cerca = dist(c, n, o, d.c, d.n, d.o)
	if cerca < 250 then return { seg = cerca * RODEO / C.Velocidad(), tramos = { { modo = "andar", c = d.c, n = d.n, o = d.o, m = d.m } } } end
	local vel = C.Velocidad()
	local s, tr = V.Plan(p, d, nil, vel)
	local r = { seg = s, tramos = tr }
	local espera, posada = C.PiedraEspera(), V.Posada()
	if espera and espera < 60 and posada and not LF.char.sinPiedra then
		local s2, tr2 = V.Plan(p, d, { c = posada.c, n = posada.n, o = posada.o, m = posada.m, espera = espera }, vel)
		if s2 and tr2[1].modo == "piedra" and (not s or (s >= MIN_VIAJE and s - s2 >= MIN_AHORRO)) then
			local ahorro = s and s - s2 or 600
			if s and mejorDespues(ahorro, d) then
				r.piedra, r.ahorro = "guardar", ahorro
			else
				r = { seg = s2, tramos = tr2, piedra = "usar", ahorro = ahorro }
			end
		end
	end
	if not r.tramos then return nil end
	return r
end
