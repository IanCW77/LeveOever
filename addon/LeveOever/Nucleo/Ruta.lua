-- El motor: qué paso toca, qué metas faltan y cuándo pasar al siguiente. Nunca juega por ti: solo lee y muestra.
local _, LF = ...
local C, G, V, L = LF.C, LF.G, LF.V, LF.L
local R = {}
LF.R = R

local function ch() return LF.char end

---------------------------------------------------------------- Metas
local vista = {} -- metas cumplidas en esta sesión que el juego no recuerda (llegar, hablar, vender)
local function clave(m) return m end
function R.Hecha(m) vista[clave(m)] = true end

local function alguna(lista, fn) for _, q in ipairs(lista) do if fn(q) then return q end end end

-- ¿Se puede entregar esa misión en este paso? Sí, si ya está completa o si aquí mismo queda algo suyo por hacer.
-- Si no (un botín que no cayó, un objetivo que saltaste), la ruta sigue y te la recuerda cuando esté completa.
local function posible(paso, q)
	if C.Lista(q) then return true end
	for _, m in ipairs(paso.metas) do
		if m.q == q and m.tipo ~= "accept" and m.tipo ~= "turnin" then
			local e, bloquea = R.Estado(m, paso)
			if e == "falta" and bloquea then return true end
		end
	end
	return false
end

-- Distancia del jugador a una meta (al punto más cercano si tiene varios) y ese punto.
local function lejos(m, c, n, o)
	local mejor, punto = math.huge, nil
	local function mira(p)
		local pc, pn, po = G.Mundo(p)
		if pc then
			local d = V.Dist(c, n, o, pc, pn, po)
			if d < mejor or not punto then mejor, punto = d, p end
		end
	end
	if m.cand then for _, p in ipairs(m.cand) do mira(p) end
	elseif m.puntos then for _, p in ipairs(m.puntos) do mira(p) end
	elseif m.pos then mira(m.pos)
	elseif m.tipo == "fly" and m.nd and V.Nodo(m.nd) then
		local v = V.Nodo(m.nd)
		mira({ c = v.c, n = v.n, o = v.o, m = v.m })
	end
	return mejor, punto
end
R.Lejos = lejos

local function enZona(area, ingles)
	for _, z in pairs({ C.Zonas() }) do if V.EsLugar(z, area, ingles) then return true end end
	return false
end

-- Estado de una meta: "hecho" | "falta" | "omite" ; bloquea (si no, es de apoyo) ; lleva, pide ; aviso
local M = {}

function M.accept(m, paso)
	local q = m.q
	if C.Entregada(q) or C.EnDiario(q) then return "hecho" end
	if ch().saltadas[q] then return "omite" end
	if m.cl and alguna(m.cl, function(x) return C.Entregada(x) or C.EnDiario(x) end) then return "omite" end
	local nivel = C.Nivel()
	if m.g and not LF.R.Permite(m) then return "omite" end
	if m.ml and nivel < m.ml then
		if m.ml - nivel > 1 then return "omite", nil, nil, nil, "nivel" end
		return "falta", true, nil, nil, L["needs level %d"]:format(m.ml)
	end
	if not R.enClase and m.ql and C.Gris(m.ql, nivel) and ch().grises ~= true then return "omite" end
	local falta
	if m.pr and not alguna(m.pr, C.Entregada) then
		falta = alguna(m.pr, function(x) return C.EnDiario(x) end)
		if not falta then return "omite" end
	end
	if m.pa then
		for _, x in ipairs(m.pa) do
			if not C.Entregada(x) then
				if not C.EnDiario(x) then return "omite" end
				falta = falta or x
			end
		end
	end
	if falta then
		if not posible(paso, falta) then return "omite" end
		return "falta", not m.op, nil, nil, L["take %s first"]:format(LF.N("quest", falta))
	end
	if m.i and not m.n and not m.b and C.Cuenta(m.i) < 1 then
		-- Empieza con un objeto que aún no tienes. En una cadena de clase hace falta; en la ruta, solo si cae.
		return "falta", R.enClase and not m.op, nil, nil, L["with this item: %s"]:format(LF.N("item", m.i))
	end
	return "falta", not m.op
end

function M.turnin(m, paso)
	local q = m.q
	if C.Entregada(q) then return "hecho" end
	if ch().saltadas[q] then return "omite" end
	if m.di and not C.EnDiario(q) then return vista[m] and "hecho" or "falta", false end
	if not C.EnDiario(q) then return "omite" end
	if C.Lista(q) then return "falta", not m.op end
	return "falta", not m.op and posible(paso, q), nil, nil, L["not finished yet"]
end

local function objetivo(m)
	local q = m.q
	if C.Entregada(q) then return "hecho" end
	if ch().saltadas[q] or not C.EnDiario(q) then return "omite" end
	if m.g and not R.Permite(m) then return "omite" end
	if C.Lista(q) then return "hecho" end
	local obs = C.Objetivos(q)
	local o = obs and m.oi and obs[m.oi]
	if o then
		local pide = m.up and math.min(m.up, o.pide) or o.pide
		if o.hecho or o.lleva >= pide then return "hecho", nil, o.lleva, pide end
		return "falta", not m.op, o.lleva, pide
	end
	return "falta", not m.op
end

local function porObjeto(m)
	local pide = m.c or 1
	local n = C.Cuenta(m.i)
	if n >= pide then return "hecho", nil, n, pide end
	return "falta", not m.op, n, pide
end

function M.kill(m) if m.q then return objetivo(m) end return vista[m] and "hecho" or "falta", false end
function M.collect(m) if m.q then return objetivo(m) end return porObjeto(m) end
M.complete = objetivo
function M.interact(m) if m.q then return objetivo(m) end return vista[m] and "hecho" or "falta", false end
function M.talk(m)
	if m.q then
		if vista[m] and not m.oi then return "hecho" end
		return objetivo(m)
	end
	return vista[m] and "hecho" or "falta", not m.op
end
function M.use(m)
	if m.q then return objetivo(m) end
	if vista[m] then return "hecho" end
	if m.i and C.Cuenta(m.i) < 1 then return "omite" end
	return "falta", false
end
M["goto"] = function(m) return vista[m] and "hecho" or "falta", not m.op end
function M.fly(m) return vista[m] and "hecho" or "falta", not m.op end
function M.enter(m)
	if vista[m] or enZona(m.a, m.lo) then return "hecho" end
	return "falta", not m.op
end
function M.getfp(m)
	if V.Conoce(m.nd) or vista[m] then return "hecho" end
	return "falta", not m.op
end
function M.sethome(m)
	local l = C.Hogar()
	if V.EsLugar(l, m.a, m.lo) then return "hecho" end
	local p = V.Posada()
	if p and m.n and p.npc == m.n then return "hecho" end
	return "falta", not m.op
end
function M.train(m)
	if vista[m] then return "hecho" end
	if m.k then
		if m.cand == nil and not m.pos then return "omite" end
		if (ch().entreno or 0) >= C.Nivel() - 1 then return "hecho" end
		return "falta", true
	end
	return "falta", false
end
function M.vendor(m) return vista[m] and "hecho" or "falta", false end
function M.buy(m) return porObjeto(m) end
function M.level(m)
	if m.xp then
		local n, xp = C.Nivel(), C.Limpio(UnitXP and UnitXP("player"))
		if n > m.lv or n == m.lv and (xp or 0) >= m.xp then return "hecho" end
	elseif C.NivelExacto() >= m.lv - 0.0001 then return "hecho" end
	return "falta", true
end
function M.equip(m) return C.Equipado(m.i) and "hecho" or "falta", false end
function M.abandon(m) return C.EnDiario(m.q) and "falta" or "hecho", false end
function M.die(m) return vista[m] and "hecho" or "falta", false end
function M.task(m) return vista[m] and "hecho" or "falta", false end

-- Grupo y mazmorra: solo si el jugador los pidió. Una élite suelta se muestra con aviso.
function R.Permite(m)
	local g = m.g
	if not g then return true end
	if g:sub(1, 1) == "g" and R.enClase then return true end -- lo que pide tu clase se muestra siempre, con su aviso
	if g == "d" or g:sub(1, 1) == "g" then return ch().grupo == true end
	return true
end

function R.Estado(m, paso)
	local fn = M[m.tipo]
	if not fn then return "omite" end
	local e, bloquea, lleva, pide, aviso = fn(m, paso or R.paso)
	if m.manual then return "hecho" end
	return e, bloquea and true or false, lleva, pide, aviso
end

---------------------------------------------------------------- Condiciones de un paso
local function compara(texto, valor)
	local op, n = texto:match("^([<>]=?)(.+)$")
	n = tonumber(n)
	if not n then return true end
	if op == "<" then return valor < n elseif op == "<=" then return valor <= n elseif op == ">" then return valor > n end
	return valor >= n
end
local function trozos(v) local a, b = v:match("^([^/]*)/(.*)$") return a, b end
local W = {
	onquest = function(v) for q in v:gmatch("%d+") do if C.EnDiario(tonumber(q)) then return true end end return false end,
	complete = function(v) return C.Lista(tonumber(v)) end,
	turnedin = function(v) for q in v:gmatch("%d+") do if C.Entregada(tonumber(q)) then return true end end return false end,
	available = function(v)
		local qs, ml, pre = v:match("^([^/]*)/([^/]*)/(.*)$")
		if C.Nivel() < (tonumber(ml) or 0) then return false end
		local libre, tienePre, hechaPre = false, false, false
		for q in qs:gmatch("%d+") do q = tonumber(q) if not C.Entregada(q) and not C.EnDiario(q) and not ch().saltadas[q] then libre = true end end
		for q in pre:gmatch("%d+") do tienePre = true if C.Entregada(tonumber(q)) then hechaPre = true end end
		return libre and (not tienePre or hechaPre)
	end,
	group = function() return ch().grupo == true end,
	level = function(v) return compara(v, C.NivelExacto()) end,
	money = function(v) return compara(v, C.Dinero()) end,
	zone = function(v) local a, n = trozos(v) return enZona(tonumber(a), n) end,
	subzone = function(v) local a, n = trozos(v) return enZona(tonumber(a), n) end,
	bound = function(v) local a, n = trozos(v) return V.EsLugar(C.Hogar(), tonumber(a), n) end,
	skill = function(v) local a, n = trozos(v) return (C.Habilidad(tonumber(a)) or 0) >= tonumber(n) end,
	knows = function(v) return C.Conoce(tonumber(v)) end,
	buff = function(v) return C.TieneAura(tonumber(v)) end,
	has = function(v) local a, n = trozos(v) return C.Cuenta(tonumber(a)) >= tonumber(n) end,
	equipped = function(v) return C.Equipado(tonumber(v)) end,
	taxi = function(v) return V.Conoce(tonumber(v)) end,
	rep = function(v) local a, n = trozos(v) return (C.Reputacion(tonumber(a)) or 0) >= tonumber(n) end,
	done = function(v) return ch().ruta.hechos[v] == true end,
	dungeon = function() return false end,
	indoors = function() return C.Llama(IsIndoors) and true or false end,
}
function R.Cumple(lista)
	for _, w in ipairs(lista or {}) do
		local fn = W[w.k]
		local r = fn and fn(w.v) and true or false
		if fn and r == w.no then return false end
	end
	return true
end

-- Modo de área sin ruta comprobada para esta clase: solo se mide la experiencia.
function R.SinRuta() return ch().modo == "area" and #G.DeArea(LF.yo) == 0 end

---------------------------------------------------------------- Avance
R.guia, R.paso, R.enClase = nil, nil, false
R.dePaso = {}

local function pasos() return R.guia and G.Pasos(R.guia, LF.yo) or {} end

-- Último paso de la guía del que ya hay misiones tomadas o entregadas: antes de él no se piden viajes ni compras.
local function progreso(lista)
	local u = 0
	for i, s in ipairs(lista) do
		for _, m in ipairs(s.metas) do
			if m.tipo == "accept" and (C.Entregada(m.q) or C.EnDiario(m.q)) or m.tipo == "turnin" and C.Entregada(m.q) then u = i break end
		end
	end
	return u
end

local DE_MISION = { accept = true, turnin = true, kill = true, collect = true, complete = true, interact = true, use = true, talk = true }

-- ¿Queda algo que bloquee en este paso?
local function pendiente(s, i, u)
	if not R.Cumple(s.cuando) then return false end
	for _, m in ipairs(s.metas) do
		local e, bloquea = R.Estado(m, s)
		if e == "falta" and bloquea and (i >= u or (m.q and DE_MISION[m.tipo])) then return true end
	end
	return false
end

-- Un punto intermedio se da por pasado si el siguiente destino ya queda más cerca que él.
local function pasada(lista, i)
	local s = lista[i]
	if not s.via then return false end
	local m = s.metas[1]
	local c, n, o = C.Donde()
	if not (m and c) then return false end
	local d, p = lejos(m, c, n, o)
	if d < 40 then return true end
	if not p then return true end
	if d == math.huge then return false end
	for j = i + 1, math.min(i + 6, #lista) do
		if not lista[j].via and R.Cumple(lista[j].cuando) then
			for _, x in ipairs(lista[j].metas) do
				local dd, pp = lejos(x, c, n, o)
				if pp then
					local pc, pn, po = G.Mundo(p)
					local qc, qn, qo = G.Mundo(pp)
					return dd <= V.Dist(pc, pn, po, qc, qn, qo)
				end
			end
		end
	end
	return false
end

-- Dónde se entrega cada misión: q -> { {g = guía, o = orden en la cadena, i = paso, m = meta}, ... }
local entregas, ordenDe, entregasModo
local function entregasDe(q)
	if not entregas or entregasModo ~= ch().modo then
		entregas, ordenDe, entregasModo = {}, {}, ch().modo
		local function mira(g, o)
			for i, s in ipairs(G.Pasos(g, LF.yo)) do
				for _, m in ipairs(s.metas) do
					if m.tipo == "turnin" then
						entregas[m.q] = entregas[m.q] or {}
						table.insert(entregas[m.q], { g = g, o = o, i = i, m = m })
					end
				end
			end
		end
		for o, g in ipairs(G.Cadena(LF.yo)) do ordenDe[g] = o mira(g, o) end
		for _, g in ipairs(G.DeClase(LF.yo)) do mira(g, math.huge) end
	end
	return entregas[q] or {}
end

---------------------------------------------------------------- Objetos que inician una misión
-- Si llevas uno, el panel te dice que hagas clic derecho en él; con la misión lista, dónde se entrega si pasas cerca.
local hallazgos, mirar = {}, true
local CERCA = 1000 -- yardas
local function metasDe(h)
	if h.toma then return end
	h.toma = { tipo = "accept", q = h.q, ml = h.ml, ql = h.ql, i = h.i[1] }
	h.entrega = { tipo = "turnin", q = h.q, n = h.npc, b = h.obj, m = h.m, pos = { c = h.c, n = h.n, o = h.o, m = h.m } }
end
local function meSirve(h)
	if h.f and h.f ~= (LF.yo.faccion == "Horde" and 2 or 1) then return false end
	if not h.cl then return true end
	for _, c in ipairs(h.cl) do if c == LF.yo.clase then return true end end
	return false
end
function R.Hallazgos()
	if mirar then
		mirar, hallazgos = false, {}
		local nivel = C.Nivel()
		for _, h in ipairs(LF.Hallazgos or {}) do
			if meSirve(h) and nivel >= h.ml and not C.Entregada(h.q) and not ch().saltadas[h.q] and #entregasDe(h.q) == 0
				and (ch().grises == true or not C.Gris(h.ql, nivel)) then
				if C.EnDiario(h.q) then
					metasDe(h)
					hallazgos[#hallazgos + 1] = h.entrega
				else
					for _, i in ipairs(h.i) do
						if C.Cuenta(i) > 0 then metasDe(h) h.toma.i = i hallazgos[#hallazgos + 1] = h.toma break end
					end
				end
			end
		end
	end
	local t = {}
	local c, n, o = C.Donde()
	for _, m in ipairs(hallazgos) do
		if not m.manual then
			if m.tipo == "accept" then t[#t + 1] = m
			elseif c and C.Lista(m.q) then
				m.lejos = V.Dist(c, n, o, m.pos.c, m.pos.n, m.pos.o)
				if m.lejos <= CERCA then t[#t + 1] = m end
			end
		end
	end
	return t
end
for _, ev in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "BAG_UPDATE_DELAYED", "PLAYER_LEVEL_UP", "PLAYER_ENTERING_WORLD" }) do
	LF.Al(ev, function() mirar = true end)
end

function R.Avanza()
	local r = ch().ruta
	local lista = pasos()
	local u = r.progreso or 0
	local vueltas = 0
	while r.paso <= #lista do
		vueltas = vueltas + 1
		if vueltas > 2000 then break end
		local s = lista[r.paso]
		local salto
		if s.sk and R.Cumple(s.sk.w) then
			for j = r.paso + 1, #lista do if lista[j].l == s.sk.a then salto = j break end end
		end
		if salto then
			r.paso = salto
		elseif s.al then
			r.paso = r.paso + 1 -- metas "de paso": se muestran aparte
		elseif pendiente(s, r.paso, u) and not pasada(lista, r.paso) then
			break
		else
			if s.l then r.hechos[s.l] = true end
			r.paso = r.paso + 1
		end
	end
	R.paso = lista[r.paso]
	-- Metas "de paso" abiertas hasta su etiqueta.
	R.dePaso = {}
	for i = 1, math.min(r.paso - 1, #lista) do
		local s = lista[i]
		if s.al then
			local fin
			for j = i + 1, #lista do if lista[j].l == s.al then fin = j break end end
			if fin and r.paso < fin and R.Cumple(s.cuando) then
				for _, m in ipairs(s.metas) do if R.Estado(m, s) == "falta" then R.dePaso[#R.dePaso + 1] = m end end
			end
		end
	end
	-- Misiones que ya están completas y cuya entrega quedó atrás.
	for _, q in ipairs(C.Diario()) do
		if not ch().saltadas[q] and C.Lista(q) then
			local atras, delante
			for _, x in ipairs(entregasDe(q)) do
				if x.g == R.guia and x.i >= r.paso then delante = true
				elseif x.g == R.guia or not R.enClase and x.o < (ordenDe[R.guia] or 0) then atras = x.m end
			end
			if atras and not delante then R.dePaso[#R.dePaso + 1] = atras end
		end
	end
	for _, m in ipairs(R.Hallazgos()) do R.dePaso[#R.dePaso + 1] = m end
	return R.paso ~= nil
end

local function abre(g, paso)
	R.guia = g
	local r = ch().ruta
	r.guia, r.paso, r.hechos = g.id, paso or 1, paso and r.hechos or {}
	r.progreso = progreso(pasos())
end

-- Elige la guía de la cadena para el nivel actual.
function R.Elige()
	local cad = G.Cadena(LF.yo)
	local nivel = C.Nivel()
	for i, g in ipairs(cad) do
		if nivel < g.max or i == #cad then return g end
	end
end

function R.Reinicia()
	local g = R.Elige()
	local ru = ch().ruta
	ru.vuelta = nil
	R.enClase = false
	if g then abre(g) else R.guia, R.paso = nil, nil end
	R.Refresca()
end

---------------------------------------------------------------- Misiones de clase
local function pendientesDeClase(g)
	local viejo = R.enClase
	R.enClase = true
	local primera, nivelEspera
	for _, s in ipairs(G.Pasos(g, LF.yo)) do
		local toca = R.Cumple(s.cuando)
		for _, m in ipairs(s.metas) do
			if m.q and not C.Entregada(m.q) then
				local e, bloquea, _, _, por = R.Estado(m, s)
				if e == "falta" and bloquea and toca then primera = primera or m
				elseif por == "nivel" then nivelEspera = nivelEspera or m.ml end
			end
		end
		if primera then break end
	end
	R.enClase = viejo
	return primera, nivelEspera
end

local function cuentaEntregas(g)
	local entregadas, total = 0, 0
	for _, s in ipairs(G.Pasos(g, LF.yo)) do
		for _, x in ipairs(s.metas) do
			if x.tipo == "turnin" then total = total + 1 if C.Entregada(x.q) then entregadas = entregadas + 1 end end
		end
	end
	return entregadas, total
end

-- "hecha" | "omitida" | "nivel", n | "disponible", meta
function R.EstadoClase(g)
	local c = ch().clase
	if c.hecha[g.id] then return "hecha" end
	if g.rw then
		local todas = true
		for _, h in ipairs(g.rw) do if not C.Conoce(h) then todas = false end end
		if todas then c.hecha[g.id] = true return "hecha" end
	end
	if c.no[g.id] then return "omitida" end
	local nivel = C.Nivel()
	if nivel < g.min then return "nivel", g.min end
	if c.espera[g.id] and nivel < c.espera[g.id] then return "nivel", c.espera[g.id] end
	local m, n = pendientesDeClase(g)
	if m then return "disponible", m end
	if n then return "nivel", n end
	-- Sin nada que tomar todavía: algunas guías empiezan yendo a un sitio o entrenando.
	local entregadas, total = cuentaEntregas(g)
	if total > 0 and entregadas > 0 then return "hecha" end
	if total == 0 then return "disponible" end
	return "cerrada"
end

-- ¿La ruta normal ya va a tomar esa misión pronto?
local function vieneEnRuta(q)
	local r = ch().ruta
	local lista = pasos()
	for i = r.paso, #lista do for _, m in ipairs(lista[i].metas) do if m.q == q then return true end end end
	local cad = G.Cadena(LF.yo)
	for i, g in ipairs(cad) do
		if g == R.guia and cad[i + 1] then
			for _, s in ipairs(G.Pasos(cad[i + 1], LF.yo)) do for _, m in ipairs(s.metas) do if m.q == q then return true end end end
		end
	end
	return false
end

function R.EntraClase(g)
	local r = ch().ruta
	if R.guia and not R.enClase then
		r.vuelta = { guia = r.guia, paso = r.paso, hechos = r.hechos }
	end
	R.enClase = true
	ch().clase.no[g.id] = nil
	abre(g)
	LF.Dice(L["Class quest first: %s"]:format(LF.T(g.t)), true)
	R.Refresca()
end

local function sale(g, terminada)
	local r = ch().ruta
	if g then
		local queda, espera = pendientesDeClase(g)
		local entregadas, total = cuentaEntregas(g)
		if espera and espera > C.Nivel() then ch().clase.espera[g.id] = espera
		elseif terminada and queda then ch().clase.espera[g.id] = C.Nivel() + 1 -- saltaste algo: vuelve a ofrecerse al subir
		elseif terminada and (total == 0 or entregadas > 0) then ch().clase.hecha[g.id] = true end
	end
	R.enClase = false
	local v = r.vuelta
	r.vuelta = nil
	if v and G.todas[v.guia] then
		R.guia = G.todas[v.guia]
		r.guia, r.paso, r.hechos = v.guia, v.paso, v.hechos or {}
		r.progreso = progreso(pasos())
		LF.Dice(L["Back to the route"], true)
	else
		local g2 = R.Elige()
		if g2 then abre(g2) end
	end
end

function R.OmiteClase(id)
	ch().clase.no[id] = true
	if R.enClase and R.guia and R.guia.id == id then sale(R.guia, false) end
	R.Refresca()
end

-- Busca una misión de clase que convenga empezar ahora. Las necesarias y recomendadas entran solas;
-- las opcionales, solo si el jugador las pidió. Si la ruta va a pasar pronto más cerca, espera.
local proximaMirada = 0
function R.MiraClase() proximaMirada = 0 end
local function revisaClase()
	if R.enClase or R.SinRuta() or GetTime() < proximaMirada then return end
	proximaMirada = GetTime() + 20
	local tope = ch().opcionales and 3 or 2
	for _, g in ipairs(G.DeClase(LF.yo)) do
		if g.rel <= tope and C.Nivel() >= g.min then
			local e, m = R.EstadoClase(g)
			if e == "disponible" and not (m and vieneEnRuta(m.q) and C.Nivel() < g.min + 3) then
				local c, n, o = C.Donde()
				local entra = true
				if c and m and m.pos and C.Nivel() < g.min + 2 then
					local ahora = lejos(m, c, n, o)
					local mc, mn, mo = G.Mundo(m.pos)
					for _, p in ipairs(R.Proximos(60)) do
						if mc and V.Dist(p.c, p.n, p.o, mc, mn, mo) < 0.6 * ahora and ahora > 400 then entra = false break end
					end
				end
				if entra then return g end
			end
		end
	end
end

---------------------------------------------------------------- Mirar adelante
local TRABAJO = { kill = 12, collect = 25, complete = 90, use = 20, interact = 10 }
-- ¿Ese paso ya no se va a mostrar pase lo que pase? Solo mira lo que no puede cambiar por el camino:
-- tus ajustes y lo que ya entregaste. Lo demás (tener una misión, tu nivel) puede cumplirse al llegar.
local function descartado(s)
	for _, w in ipairs(s.cuando or {}) do
		if (w.k == "group" or w.k == "dungeon" or w.k == "done" and w.no or w.k == "turnedin" and w.no) and not R.Cumple({ w }) then return true end
	end
	return false
end
local function acabada(m)
	if m.q and (C.Entregada(m.q) or ch().saltadas[m.q]) then return true end
	if m.g and not R.Permite(m) then return true end
	if m.tipo == "getfp" then return V.Conoce(m.nd) end
	return false
end
-- Próximos destinos de la ruta: { c, n, o, ligar, trabajo }
function R.Proximos(cuantos)
	local r = ch().ruta
	local lista, t = pasos(), {}
	for i = r.paso + 1, #lista do
		local s = lista[i]
		if not s.via and not s.al and not descartado(s) then
			local p, trabajo, ligar = nil, 0, false
			for _, m in ipairs(s.metas) do if not acabada(m) then
				local x = m.pos or (m.cand and m.cand[1]) or (m.tipo == "fly" and V.Nodo(m.nd))
				p = p or x
				if m.tipo == "sethome" then ligar, p = true, x or p end
				trabajo = trabajo + (TRABAJO[m.tipo] or 5) * ((m.tipo == "kill" or m.tipo == "collect") and math.min(m.c or 1, 15) or 1)
			end end
			if p then
				local c, n, o
				if p.c then c, n, o = p.c, p.n, p.o else c, n, o = G.Mundo(p) end
				if c then t[#t + 1] = { c = c, n = n, o = o, ligar = ligar, trabajo = trabajo, m = p.m, t = s.t } end
			end
			if #t >= cuantos then break end
		end
	end
	return t
end

-- Próximos cambios de piedra de hogar de toda la ruta que queda.
function R.ProximasPosadas(cuantas)
	local t, r = {}, ch().ruta
	local cad, desde = G.Cadena(LF.yo), nil
	for i, g in ipairs(cad) do if g.id == (r.vuelta and r.vuelta.guia or r.guia) then desde = i end end
	if not desde then return t end
	for i = desde, #cad do
		local pp = G.Pasos(cad[i], LF.yo)
		for j = (i == desde and (r.vuelta and r.vuelta.paso or r.paso) or 1), #pp do
			for _, m in ipairs(pp[j].metas) do
				if m.tipo == "sethome" then t[#t + 1] = { m = m, g = cad[i] } if #t >= cuantas then return t end end
			end
		end
	end
	return t
end

---------------------------------------------------------------- Destino de la flecha
local CERCA_CAMPO = 200 -- yardas: desde ahí la flecha recorre los puntos uno a uno
function R.Destino()
	if not R.paso or R.SinRuta() then return nil end
	local c, n, o = C.Donde()
	if not c then return nil end
	local mejor, punto, meta = nil, nil, nil
	-- Primera meta que bloquea y tiene posición; entre metas de matar y recoger del mismo paso, la más cercana.
	for _, m in ipairs(R.paso.metas) do
		local e, bloquea = R.Estado(m, R.paso)
		if e == "falta" and bloquea then
			local d, p = lejos(m, c, n, o)
			if p then
				local campo = m.tipo == "kill" or m.tipo == "collect" or m.tipo == "interact" or m.tipo == "use" or m.tipo == "complete"
				-- Ya en la zona: al siguiente sitio donde puede haber, no siempre al mismo.
				if LF.Z.EsCampo(m) and d <= CERCA_CAMPO then
					local x, dx = LF.Z.Busca(m, c, n, o)
					if x then x.m, p, d = p.m, x, dx end
				elseif LF.Z.EsCampo(m) and m.va then
					-- Entre dos grupos separados sigue al que ya te mandó, salvo que el otro quede mucho más cerca.
					local dv = V.Dist(c, n, o, m.va.c, m.va.n, m.va.o)
					if dv <= CERCA_CAMPO * 2 then local x, dx = LF.Z.Busca(m, c, n, o) if x then x.m, p, d = p.m, x, dx end end
				end
				if not mejor then
					mejor, punto, meta = d, p, m
					if not campo then break end
				elseif campo and d < mejor then
					mejor, punto, meta = d, p, m
				elseif not campo then
					break
				end
			end
		end
	end
	-- Misiones que se pueden tomar, hacer o entregar a un paso de aquí, antes de seguir.
	local z = LF.Z.Desvio(mejor or math.huge)
	if z then
		local p, d = z.pos, z.lejos
		if LF.Z.EsCampo(z) then
			local x, dx = LF.Z.Busca(z, c, n, o)
			if x then p, d = x, dx end
		end
		return { c = p.c, n = p.n, o = p.o, m = C.MapaJugador() }, z, d
	end
	if not punto then return nil end
	local pc, pn, po = G.Mundo(punto)
	return { c = pc, n = pn, o = po, m = punto.m, npc = punto.npc }, meta, mejor
end

---------------------------------------------------------------- Refresco
local sucio, trabajando = true, false
function R.Refresca()
	if trabajando then return end
	trabajando = true
	if R.guia then
		for _ = 1, 40 do
			if not R.enClase then
				local g = revisaClase()
				if g then
					trabajando = false
					R.EntraClase(g)
					return
				end
			end
			if R.Avanza() then
				-- En una guía de clase, un "sube a nivel N" que aún no toca devuelve a la ruta.
				local m
				for _, x in ipairs(R.enClase and R.paso.metas or {}) do
					if x.tipo == "level" and R.Estado(x, R.paso) == "falta" then m = x end
				end
				if m then
					ch().clase.espera[R.guia.id] = math.ceil(m.lv)
					sale(nil)
				else
					break
				end
			elseif R.enClase then
				sale(R.guia, true)
			else
				local cad, sig = G.Cadena(LF.yo), nil
				for i, g in ipairs(cad) do if g == R.guia then sig = cad[i + 1] end end
				if not sig then break end
				abre(sig)
				if C.Nivel() < sig.min - 1 then LF.Dice(L["You are %d levels below this zone. Kill enemies near your quests until you catch up."]:format(sig.min - C.Nivel()), true) end
			end
		end
	end
	trabajando = false
	sucio = false
	LF.Avisa("RUTA")
end
function R.Ensucia() sucio = true end
LF.Cuando("RUTA_SUCIA", R.Ensucia)

function R.Salta()
	if not R.paso then return end
	local r = ch().ruta
	-- Saltar una misión que no quieres hacer la omite para siempre, con lo que cuelga de ella.
	for _, m in ipairs(R.paso.metas) do
		if m.q and m.tipo == "accept" and R.Estado(m, R.paso) == "falta" then ch().saltadas[m.q] = true end
	end
	r.paso = r.paso + 1
	R.Refresca()
end
function R.Atras()
	local r = ch().ruta
	local lista = pasos()
	local i = r.paso - 1
	while i >= 1 do
		local s, util = lista[i], false
		for _, m in ipairs(s.metas) do
			if m.q and ch().saltadas[m.q] and not C.Entregada(m.q) then ch().saltadas[m.q] = nil util = true end
			m.manual = nil
			vista[m] = nil
		end
		if util or (not s.via and not s.al and R.Cumple(s.cuando) and pendiente(s, i, 0)) then break end
		i = i - 1
	end
	if i >= 1 then r.paso = i r.progreso = 0 end
	R.Refresca()
end
function R.Marca(m) m.manual = true R.Refresca() end

-- Metas que se cumplen al llegar o al hablar con alguien.
function R.Pulso()
	if not LF.char or not R.paso or C.EnVuelo() then return end
	local c, n, o = C.Donde()
	if c then
		for i, m in ipairs(R.paso.metas) do
			if (m.tipo == "goto" or m.tipo == "fly" or m.tipo == "enter") and not vista[m] then
				local d = lejos(m, c, n, o)
				local r = m.tipo == "goto" and math.max(m.r or 12, 12) or m.tipo == "fly" and 250 or 60
				local despues = false
				if m.tipo == "goto" then
					for j = i + 1, #R.paso.metas do
						local x = R.paso.metas[j]
						if x.q and R.Estado(x, R.paso) == "hecho" and x.tipo ~= "accept" then despues = true end
					end
				end
				if d <= r or despues then vista[m] = true sucio = true end
			end
		end
	end
	if R.paso.via then sucio = true end
	if sucio then R.Refresca() end
end

local function conNpc(tipos)
	return function()
		if not R.paso then return end
		local id = C.IdNpc("npc") or C.IdNpc("target")
		for _, m in ipairs(R.paso.metas) do
			if tipos[m.tipo] and (not m.n or m.n == id) then vista[m] = true sucio = true end
		end
	end
end
LF.Al("GOSSIP_SHOW", conNpc({ talk = true }))
LF.Al("MERCHANT_SHOW", conNpc({ vendor = true }))
LF.Al("TRAINER_SHOW", function()
	conNpc({ train = true })()
	-- ¿Es el entrenador de la clase?
	local id = C.IdNpc("npc") or C.IdNpc("target")
	for _, s in ipairs({ R.paso }) do
		for _, m in ipairs(s.metas) do
			for _, p in ipairs(m.cand or {}) do if p.npc == id then ch().entreno = C.Nivel() vista[m] = true end end
		end
	end
	sucio = true
end)

for _, ev in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED", "BAG_UPDATE_DELAYED",
	"PLAYER_LEVEL_UP", "ZONE_CHANGED", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS", "PLAYER_ENTERING_WORLD", "PLAYER_CONTROL_GAINED",
	"PLAYER_EQUIPMENT_CHANGED", "SPELLS_CHANGED", "PLAYER_XP_UPDATE" }) do
	LF.Al(ev, R.Ensucia)
end
-- El juego marca la misión como entregada un instante después del aviso.
LF.Al("PLAYER_LEVEL_UP", R.MiraClase)
LF.Al("QUEST_TURNED_IN", function(_, q)
	q = C.Limpio(q)
	if q and LF.char then LF.char.hechas[q] = true end
	R.MiraClase()
	if C_Timer then C_Timer.After(0.5, R.Ensucia) end
end)

function R.Inicia()
	local r = ch().ruta
	local g = r.guia and G.todas[r.guia]
	if g and G.EsMia(g, LF.yo) then
		R.guia = g
		R.enClase = g.rel ~= nil
		r.progreso = progreso(pasos())
	else
		R.Reinicia()
	end
	R.Refresca()
end

---------------------------------------------------------------- Texto de cada meta
local function conNivel(m)
	if not m.g then return nil end
	if m.g == "d" then return L["dungeon"] end
	if m.g:sub(1, 1) == "g" then return L["group of %s"]:format(m.g:sub(2)) end
	return L["elite, level %s"]:format(m.g:sub(2))
end
function R.Texto(m)
	local N, t = LF.N, m.tipo
	local s, extra
	if m.texto then return m.texto, L["for %s"]:format(N("quest", m.q)) end -- objetivo con las palabras del propio juego
	if t == "accept" or t == "turnin" then
		s = L[t == "accept" and "Accept: %s" or "Turn in: %s"]:format(N("quest", m.q))
		extra = m.n and L["with %s"]:format(N("npc", m.n)) or m.b and L["with %s"]:format(N("object", m.b))
			or m.i and t == "accept" and L["right-click %s in your bags"]:format(N("item", m.i)) or nil
		if m.lejos then extra = extra .. ", " .. L["%d yd"]:format(m.lejos) end
	elseif t == "kill" then s = L["Kill %s"]:format(N("npc", m.n))
	elseif t == "collect" then
		s = L["Collect %s"]:format(N("item", m.i))
		if m.fk then extra = L["from %s"]:format(N(m.fk:sub(1, 1) == "n" and "npc" or "object", tonumber(m.fk:sub(2)))) end
	elseif t == "complete" then s = L["Complete: %s"]:format(N("quest", m.q))
	elseif t == "use" then s = L["Use %s"]:format(m.i and N("item", m.i) or m.s and N("spell", m.s) or "?")
	elseif t == "interact" then s = L["Click %s"]:format(N("object", m.b))
	elseif t == "talk" then s = L["Talk to %s"]:format(N("npc", m.n))
	elseif t == "goto" then s = L["Go to %s"]:format(LF.T(m.tt) or (m.a and N("area", m.a)) or L["the marked point"])
	elseif t == "fly" then s = L["Fly to %s"]:format(m.a and N("area", m.a) or m.lo or "?")
	elseif t == "getfp" then s = L["Learn the flight path: %s"]:format(m.a and N("area", m.a) or m.lo or "?") extra = m.n and N("npc", m.n)
	elseif t == "sethome" then s = L["Set your hearthstone here: %s"]:format(m.a and N("area", m.a) or m.lo) extra = m.n and L["with %s"]:format(N("npc", m.n))
	elseif t == "train" then
		if m.k then
			local quien = L["your class trainer"]
			local c, n, o = C.Donde()
			if c then local _, p = lejos(m, c, n, o) if p and p.npc then quien = N("npc", p.npc) end end
			s = L["Train your class: %s"]:format(quien)
		else s = L["Train with %s"]:format(N("npc", m.n)) end
	elseif t == "vendor" then s = L["Sell and repair"] extra = m.n and N("npc", m.n)
	elseif t == "buy" then s = L["Buy %s"]:format(N("item", m.i)) extra = m.n and L["with %s"]:format(N("npc", m.n))
	elseif t == "level" and m.farm then
		s = L["Kill groups here until level %s"]:format(m.lv)
		if m.xp then s = s .. " + " .. L["%s XP"]:format(LF.X.Corto(m.xp)) end
		local v = {}
		for _, k in ipairs(m.en or {}) do v[#v + 1] = N("npc", k) end
		if #v > 0 then extra = table.concat(v, ", ") end
	elseif t == "level" then s = L["Reach level %s"]:format(m.lv)
	elseif t == "enter" then s = L["Enter %s"]:format(m.a and N("area", m.a) or m.lo)
	elseif t == "equip" then s = L["Equip %s"]:format(N("item", m.i))
	elseif t == "abandon" then s = L["Abandon: %s"]:format(N("quest", m.q))
	elseif t == "die" then s = L["Die on purpose and resurrect at the spirit healer: %s"]:format(m.lo or "?")
	elseif t == "task" then s = LF.T(m.tt) or "?"
	else s = t end
	local av = {}
	if extra then av[#av + 1] = extra end
	local g = conNivel(m)
	if g then av[#av + 1] = g end
	if m.es then av[#av + 1] = L["escort"] end
	if m.li then av[#av + 1] = L["time limit: %d min"]:format(math.floor(m.li / 60)) end
	return s, #av > 0 and table.concat(av, ", ") or nil
end
