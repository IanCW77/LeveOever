-- Registro y lectura de las guías. Cada guía es texto compacto; se lee solo cuando toca.
local _, LF = ...
local C = LF.C
local G = { todas = {}, orden = {} }
LF.G = G

function LF.Guia(g)
	G.todas[g.id] = g
	G.orden[#G.orden + 1] = g
end

local function tiene(lista, v)
	for _, x in ipairs(lista) do if x == v then return true end end
	return false
end

-- "c:MAGE,DRUID;r:Orc;f:Horde" para este personaje
local function sirve(cond, yo)
	if not cond or cond == "" then return true end
	for k, v in cond:gmatch("(%a):([^;]*)") do
		local mio = k == "c" and yo.clase or k == "r" and yo.raza or yo.faccion
		if not (mio and ("," .. v .. ","):find("," .. mio .. ",", 1, true)) then return false end
	end
	return true
end
G.Sirve = sirve

function G.EsMia(g, yo)
	if g.f and g.f ~= yo.faccion then return false end
	if g.r and not tiene(g.r, yo.raza) then return false end
	if g.c and not tiene(g.c, yo.clase) then return false end
	return true
end

local function numeros(s)
	local t = {}
	for n in s:gmatch("%d+") do t[#t + 1] = tonumber(n) end
	return t
end
local function cond(s)
	local t = {}
	for parte in s:gmatch("[^|]+") do
		local no, k, v = parte:match("^(!?)(%l+)=(.*)$")
		if k then t[#t + 1] = { k = k, no = no == "!", v = v } end
	end
	return t
end
G.LeeCondicion = cond

local LISTA = { pr = true, pa = true, cl = true, en = true }
local TEXTO = { on = true, w = true, p = true, sp = true, lo = true, g = true, fk = true, l = true, al = true, sk = true }

local function campos(linea, desde)
	local t = {}
	for campo in linea:sub(desde):gmatch("[^\t]+") do
		local k, v = campo:match("^(%l+)=(.*)$")
		if k then
			if LISTA[k] then t[k] = numeros(v) elseif TEXTO[k] then t[k] = v else t[k] = tonumber(v) or v end
		else
			t.tipo = campo
		end
	end
	return t
end

-- Posición "w" (mundo) o "p" (mapa) -> cont, norte, oeste, calculada una vez.
local function lugar(mapa, clase, v)
	if clase == "w" then
		local c, n, o = v:match("^(-?[%d.]+),(-?[%d.]+),(-?[%d.]+)$")
		return { c = tonumber(c), n = tonumber(n), o = tonumber(o), m = mapa }
	end
	local x, y = v:match("^(-?[%d.]+),(-?[%d.]+)$")
	return { x = tonumber(x), y = tonumber(y), m = mapa }
end
function G.Mundo(p)
	if not p then return nil end
	if not p.c then
		local c, n, o = C.MapaAMundo(p.m, p.x, p.y)
		if not c then return nil end
		p.c, p.n, p.o = c, n, o
	end
	return p.c, p.n, p.o
end
function G.EnMapa(p, mapa)
	if p.x and p.m == mapa then return p.x, p.y end
	local c, n, o = G.Mundo(p)
	if c then return C.MundoAMapa(c, n, o, mapa) end
end

-- Pasos de una guía para este personaje (los de otras clases, razas o facciones ni se crean).
function G.Pasos(g, yo)
	if g.pasos then return g.pasos end
	local pasos, paso, meta = {}, nil, nil
	for linea in g.d:gmatch("[^\n]+") do
		local tipo = linea:sub(1, 1)
		if tipo == "S" then
			local s = campos(linea, 3)
			meta = nil
			if sirve(s.on, yo) then
				paso = { t = s.t, n = s.n, via = s.via, l = s.l, al = s.al, sk = nil, metas = {}, cuando = s.w and cond(s.w) }
				if s.sk then
					local a, w = s.sk:match("^([^@]+)@(.*)$")
					paso.sk = { a = a, w = cond(w) }
				end
				pasos[#pasos + 1] = paso
			else
				paso = nil
			end
		elseif paso and tipo == "G" then
			local m = campos(linea, 2)
			if sirve(m.on, yo) then
				meta = m
				if m.w then m.pos = lugar(m.m, "w", m.w) elseif m.p then m.pos = lugar(m.m, "p", m.p) end
				if m.sp then
					local cl, resto = m.sp:sub(1, 1), m.sp:sub(2)
					m.puntos = {}
					for v in resto:gmatch("[^;]+") do m.puntos[#m.puntos + 1] = lugar(m.m, cl, v) end
				end
				m.w, m.p, m.sp, m.on = nil, nil, nil, nil
				paso.metas[#paso.metas + 1] = m
			else
				meta = nil
			end
		elseif paso and meta and tipo == "C" then
			local npc, clases, fac, mapa, pos = linea:sub(2):match("^(%d+)\t([^\t]*)\t([^\t]*)\t(%d+)\t(.+)$")
			if npc and (clases == "" or ("," .. clases .. ","):find("," .. (yo.clase or "") .. ",", 1, true))
				and (fac == "" or fac == (yo.faccion == "Horde" and "H" or "A")) then
				meta.cand = meta.cand or {}
				local p = lugar(tonumber(mapa), pos:sub(1, 1), pos:sub(2))
				p.npc = tonumber(npc)
				meta.cand[#meta.cand + 1] = p
			end
		end
	end
	-- Fuera los pasos que se quedaron sin metas para este personaje.
	local fin = {}
	for _, s in ipairs(pasos) do
		if #s.metas > 0 or s.l or s.sk then fin[#fin + 1] = s end
	end
	g.pasos = fin
	return fin
end

-- Ruta de área de este personaje (solo hay para mago), en orden; vacía si no hay ninguna comprobada.
function G.DeArea(yo)
	if G.area then return G.area end
	local t = {}
	for _, g in ipairs(G.orden) do if g.area and G.EsMia(g, yo) then t[#t + 1] = g end end
	table.sort(t, function(a, b) return a.area < b.area end)
	G.area = t
	return t
end

-- Cadena de leveo de este personaje: de la zona inicial de su raza al 60.
-- En modo de área, las misiones llegan hasta donde empieza el primer campamento y de ahí sigue la ruta de área.
local cadenas = {}
function G.Cadena(yo)
	local modo = LF.char and LF.char.modo == "area" and G.DeArea(yo)[1] and "area" or "mision"
	if cadenas[modo] then return cadenas[modo] end
	if modo == "area" then
		local area, cad = G.DeArea(yo), {}
		for _, g in ipairs(G.CadenaDeMisiones(yo)) do if g.min < area[1].min then cad[#cad + 1] = g end end
		for _, g in ipairs(area) do cad[#cad + 1] = g end
		cadenas.area = cad
		return cad
	end
	cadenas.mision = G.CadenaDeMisiones(yo)
	return cadenas.mision
end
function G.CadenaDeMisiones(yo)
	if G.cadena then return G.cadena end
	local inicio
	for _, g in ipairs(G.orden) do
		if not g.rel and g.r and g.min == 1 and G.EsMia(g, yo) then inicio = g break end
	end
	local cad, visto = {}, {}
	local g = inicio
	while g and not visto[g.id] do
		visto[g.id] = true
		cad[#cad + 1] = g
		local sig
		for _, id in ipairs(g.nx or {}) do
			local s = G.todas[id]
			if s and G.EsMia(s, yo) then sig = s break end
		end
		g = sig
	end
	G.cadena = cad
	return cad
end

function G.DeClase(yo)
	local t = {}
	for _, g in ipairs(G.orden) do if g.rel and G.EsMia(g, yo) then t[#t + 1] = g end end
	table.sort(t, function(a, b) if a.min ~= b.min then return a.min < b.min end return a.id < b.id end)
	return t
end
