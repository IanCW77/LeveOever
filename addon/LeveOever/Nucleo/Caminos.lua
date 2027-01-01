-- La flecha por los caminos: rodea montañas, entra por las puertas y cruza por los puentes.
-- El buscador y los mapas son de Polestar (GPL-3.0), en addons aparte que se cargan solo cuando hacen falta.
-- Si faltan, si el mapa no está o si no encuentra camino, la flecha apunta en línea recta, como siempre.
local _, LF = ...
local C, V = LF.C, LF.V
local K = {}
LF.K = K

local DELANTE = 40   -- yardas de camino por delante a las que apunta la flecha, como mucho
local ANCHO = 2.5    -- yardas que la línea recta puede apartarse del camino (para no cortar esquinas)
local FUERA = 35     -- más lejos que esto de la línea, se busca otro camino
local CERCA = 20     -- a esta distancia se apunta directo al destino
local sqrt, huge = math.sqrt, math.huge

local cargado, motor, camino, trabajo
local proximo = 0

function K.Quiere() return LF.char.caminos ~= false end

-- Carga el motor la primera vez que hace falta, nunca en combate.
function K.Motor()
	if motor then return motor end
	if cargado or not K.Quiere() or C.EnCombate() then return nil end
	cargado = true
	local carga = C_AddOns and C_AddOns.LoadAddOn or LoadAddOn
	if carga then C.Llama(carga, "LeveOever_Caminos") end
	motor = LeveOeverCaminos
	return motor
end

local function largo(a, b) return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end

-- Quita los ramales de ida y vuelta: si el camino vuelve al mismo punto poco después, se salta el paseo.
local function limpia(p)
	local r, i = {}, 1
	while i <= #p do
		r[#r + 1] = p[i]
		local s, salto = 0, nil
		for j = i + 1, #p do
			s = s + largo(p[j - 1], p[j])
			if s > 90 then break end
			if j > i + 1 and s > 6 and largo(p[i], p[j]) < 3 and math.abs((p[i].z or 0) - (p[j].z or 0)) < 4 then salto = j end
		end
		i = salto or i + 1
	end
	return r
end
K.Limpia = limpia

local function olvida()
	if trabajo and motor then C.Llama(motor.Cancel, trabajo) end
	camino, trabajo = nil, nil
end
K.Olvida = olvida

local function busca(c, n, o, d)
	local ahora = GetTime()
	if trabajo or ahora < proximo then return end
	proximo = ahora + 2
	local mio, listo = { c = d.c, n = d.n, o = d.o }, false
	local ok, t = pcall(motor.Find, c, { x = n, y = o }, { x = d.n, y = d.o }, function(puntos)
		trabajo, listo = nil, true
		mio.falla = not (puntos and #puntos > 1) and GetTime() + 20 or nil
		if puntos and #puntos > 1 then
			puntos = limpia(puntos)
			mio.p, mio.i, mio.resta = puntos, 1, { [#puntos] = 0 }
			for i = #puntos - 1, 1, -1 do mio.resta[i] = mio.resta[i + 1] + largo(puntos[i], puntos[i + 1]) end
		end
		camino = mio
	end, { profile = LF.yo.faccion, waterWalking = false })
	if ok and not listo then trabajo = t end
end

-- Punto del camino al que hay que mirar y yardas que faltan por él; nil si no hay camino.
function K.Punto(c, n, o, d)
	if not K.Quiere() or not d or d.c ~= c or V.Dist(c, n, o, d.c, d.n, d.o) < CERCA then return nil end
	local M = K.Motor()
	if not M or not C.Llama(M.Available, c) then return nil end
	local k = camino
	if k and (k.c ~= d.c or V.Dist(k.c, k.n, k.o, d.c, d.n, d.o) > 5) then olvida() k = nil proximo = 0 end
	if not k then busca(c, n, o, d) return nil end
	if not k.p then
		if GetTime() >= (k.falla or 0) then camino = nil end
		return nil
	end
	local p = k.p
	-- Tramo más cercano desde el último en adelante; solo se vuelve atrás si el jugador se ha salido.
	local mejor, mi, mt = huge, k.i, 0
	local function mira(desde, hasta, margen)
		for i = desde, hasta do
			local a, b = p[i], p[i + 1]
			local vx, vy = b.x - a.x, b.y - a.y
			local l2 = vx * vx + vy * vy
			local t = l2 > 0 and ((n - a.x) * vx + (o - a.y) * vy) / l2 or 0
			t = t < 0 and 0 or t > 1 and 1 or t
			local x, y = a.x + vx * t - n, a.y + vy * t - o
			local q = sqrt(x * x + y * y)
			if q < mejor - margen then mejor, mi, mt = q, i, t end
		end
	end
	local ultimo = #p - 1
	mira(k.i, k.i, 0)
	local tope, s = k.i, 0
	while tope < ultimo and s < 120 do tope = tope + 1 s = s + largo(p[tope], p[tope + 1]) end
	mira(k.i + 1, tope, mejor < 6 and 0 or 0.5)
	if mejor > FUERA then mejor = huge mira(1, ultimo, 0) end
	if mejor > FUERA then olvida() busca(c, n, o, d) return nil end
	k.i = mi
	local a, b = p[mi], p[mi + 1]
	local tramo = largo(a, b)
	local ax, ay = a.x + (b.x - a.x) * mt, a.y + (b.y - a.y) * mt
	local faltan = k.resta[mi + 1] + tramo * (1 - mt)
	-- Punto que queda a tantas yardas por el camino, y el último vértice que deja atrás.
	local function alli(yd)
		local i, x, y, hasta = mi, ax, ay, tramo * (1 - mt)
		while yd >= hasta and i < ultimo do yd = yd - hasta i = i + 1 x, y = p[i].x, p[i].y hasta = largo(p[i], p[i + 1]) end
		if yd >= hasta then return p[i + 1].x, p[i + 1].y, i end
		local r = yd / hasta
		return x + (p[i + 1].x - x) * r, y + (p[i + 1].y - y) * r, i
	end
	-- La línea recta del jugador al punto no puede separarse del camino: si lo hace, se mira más cerca.
	local yd = DELANTE
	local x, y, hasta = alli(yd)
	while yd > 5 do
		local vx, vy = x - n, y - o
		local l2, bien = vx * vx + vy * vy, true
		for i = mi + 1, hasta do
			local t = l2 > 0 and ((p[i].x - n) * vx + (p[i].y - o) * vy) / l2 or 0
			t = t < 0 and 0 or t > 1 and 1 or t
			local qx, qy = n + vx * t - p[i].x, o + vy * t - p[i].y
			if qx * qx + qy * qy > math.max(ANCHO, mejor) ^ 2 then bien = false break end
		end
		if bien then break end
		yd = yd * 0.75
		x, y, hasta = alli(yd)
	end
	return x, y, faltan
end
function K.Actual() return camino end
LF.Al("PLAYER_ENTERING_WORLD", olvida)
