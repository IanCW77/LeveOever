-- Plan de talentos de la rama elegida, comparado con el árbol que muestra el juego.
-- Si Forever mueve o quita un talento, se busca por hechizo, por casilla o por nombre; lo que no aparezca se avisa y se salta.
local _, LF = ...
local C, L = LF.C, LF.L
local T = {}
LF.Tal = T

function T.Datos() return LF.yo and LF.yo.clase and LF.Talentos[LF.yo.clase] end
function T.Planes() local d = T.Datos() return d and d.planes or {} end
function T.Plan()
	local d = T.Datos()
	if not d then return nil end
	for _, p in ipairs(d.planes) do if p.k == LF.char.rama then return p end end
	for _, p in ipairs(d.planes) do if p.k == d.mejor then return p end end
	return d.planes[1]
end
local RAMA = { -- nombres de las ramas en español; en inglés se usan los del plan
	["Balance"] = "Equilibrio", ["Feral Combat"] = "Combate feral", ["Restoration"] = "Restauración", ["Beast Mastery"] = "Bestias", ["Marksmanship"] = "Puntería",
	["Survival"] = "Supervivencia", ["Arcane"] = "Arcano", ["Fire"] = "Fuego", ["Frost"] = "Escarcha", ["Holy"] = "Sagrado", ["Protection"] = "Protección",
	["Retribution"] = "Reprensión", ["Discipline"] = "Disciplina", ["Shadow"] = "Sombra", ["Assassination"] = "Asesinato", ["Combat"] = "Combate", ["Subtlety"] = "Sutileza",
	["Elemental"] = "Elemental", ["Enhancement"] = "Mejora", ["Affliction"] = "Aflicción", ["Demonology"] = "Demonología", ["Destruction"] = "Destrucción",
	["Arms"] = "Armas", ["Fury"] = "Furia",
}
function T.NombreRama(p)
	local en = T.Datos().ramas[p.r]
	local t = LF.es and RAMA[en] or en
	if p.k:find("_aoe") then t = t .. (LF.es and " (área)" or " (AoE)") end
	return t
end
function T.Resumen(p) return LF.es and p.es or p.en end

-- Lista de 51 puntos: índice del talento y rango.
function T.Puntos(p)
	if p.lista then return p.lista end
	local t, r = {}, {}
	for i = 1, #p.p, 2 do
		for _ = 1, p.p[i + 1] do
			local k = p.p[i]
			r[k] = (r[k] or 0) + 1
			t[#t + 1] = { k = k, rango = r[k] }
		end
	end
	p.lista = t
	return t
end

---------------------------------------------------------------- Árbol del juego
local function config()
	local S = C_SpecializationInfo
	local g = S and C.Llama(S.GetActiveSpecGroup)
	local c = g and C.Llama(S.GetCombatConfigIDForSpecGroup, g)
	return c or C.Llama(C_ClassTalents and C_ClassTalents.GetActiveConfigID)
end

local function grupos(lista, hueco)
	table.sort(lista)
	local t = {}
	for _, v in ipairs(lista) do
		local u = t[#t]
		if u and v - u[2] <= hueco then u[2] = v else t[#t + 1] = { v, v } end
	end
	return t
end
local function cual(t, v) for i, g in ipairs(t) do if v >= g[1] and v <= g[2] then return i end end end

-- nodos[id] = { rango, visto, max, hechizo, nombre, rama, fila, col, puede }
function T.Lee()
	local d, X = T.Datos(), C_Traits
	local conf = config()
	if not (d and X and conf) then return nil end
	local arbol = d.arbol
	local info = C.Llama(X.GetConfigInfo, conf)
	if type(info) == "table" and type(info.treeIDs) == "table" and info.treeIDs[1] then arbol = info.treeIDs[1] end
	local ids = C.Llama(X.GetTreeNodes, arbol)
	if type(ids) ~= "table" or #ids == 0 then return nil end
	local nodos, xs, ys = {}, {}, {}
	for _, id in ipairs(ids) do
		local n = C.Llama(X.GetNodeInfo, conf, id)
		if type(n) == "table" and n.ID and n.ID ~= 0 and n.isVisible ~= false then
			local ent = (n.activeEntry and n.activeEntry.entryID) or (n.entryIDs and n.entryIDs[1])
			local e = ent and C.Llama(X.GetEntryInfo, conf, ent)
			local def = type(e) == "table" and e.definitionID and C.Llama(X.GetDefinitionInfo, e.definitionID)
			local h = type(def) == "table" and def.spellID or nil
			local nom = type(def) == "table" and def.overrideName
			if not nom or nom == "" then nom = h and C.Llama(C_Spell and C_Spell.GetSpellName, h) end
			nodos[id] = { id = id, rango = n.activeRank or 0, visto = n.currentRank or n.activeRank or 0, max = n.maxRanks or 1,
				hechizo = h, nombre = nom, x = n.posX, y = n.posY, puede = n.canPurchaseRank and true or false }
			if n.posX and n.posY then xs[#xs + 1], ys[#ys + 1] = n.posX, n.posY end
		end
	end
	local ramas, filas = grupos({ unpack(xs) }, 1200), grupos(ys, 100)
	for _, r in ipairs(ramas) do
		local cols = {}
		for _, x in ipairs(xs) do if x >= r[1] and x <= r[2] then cols[#cols + 1] = x end end
		r.cols = grupos(cols, 100)
	end
	for _, n in pairs(nodos) do
		if n.x then
			n.rama = cual(ramas, n.x)
			n.fila = cual(filas, n.y)
			n.col = n.rama and cual(ramas[n.rama].cols, n.x)
		end
	end
	local total
	for _, m in ipairs(C.Llama(X.GetTreeCurrencyInfo, conf, arbol, false) or {}) do
		if type(m) == "table" and type(m.quantity) == "number" then total = (total or 0) + m.quantity end
	end
	return { conf = conf, nodos = nodos, libres = total, tresRamas = #ramas == 3 }
end

-- Une los talentos del plan con los del juego. mapa[k] = nodo
function T.Une(vivo)
	local d = T.Datos()
	local porHechizo, porCasilla, porNombre = {}, {}, {}
	for _, n in pairs(vivo.nodos) do
		if n.hechizo then porHechizo[n.hechizo] = n end
		if vivo.tresRamas and n.rama then porCasilla[n.rama .. ":" .. n.fila .. ":" .. n.col] = n end
		if n.nombre then porNombre[n.nombre] = n end
	end
	local mapa, faltan, usado = {}, 0, {}
	local usa = {}
	for _, p in ipairs(T.Puntos(T.Plan())) do usa[p.k] = true end
	local function toma(k, n) if n and not usado[n.id] then mapa[k] = n usado[n.id] = true return true end end
	for k, t in ipairs(d.n) do if t[2] > 0 then toma(k, porHechizo[t[2]]) end end
	for k, t in ipairs(d.n) do if not mapa[k] then toma(k, porNombre[t[7]]) end end
	for k, t in ipairs(d.n) do
		if not mapa[k] then
			local n = porCasilla[t[3] .. ":" .. t[4] .. ":" .. t[5]]
			if n and n.max == t[6] then toma(k, n) end
		end
	end
	for k in pairs(usa) do if not mapa[k] then faltan = faltan + 1 end end
	return mapa, faltan
end

-- Estado del plan: { plan, siguiente = {k, rango, nodo, orden}, hechos, total, libres, ajenos, faltan, orden = {[nodo]=n}, nivel }
function T.Estado()
	local plan = T.Plan()
	if not plan then return nil end
	local vivo = T.Lee()
	local e = { plan = plan, total = 51, hechos = 0, faltan = 0, orden = {} }
	local lista = T.Puntos(plan)
	if not vivo then e.sinArbol = true e.lista = lista return e end
	local mapa, faltan = T.Une(vivo)
	e.vivo, e.mapa, e.faltan, e.lista = vivo, mapa, faltan, lista
	local previsto, gastados = {}, 0
	local primero
	for i, p in ipairs(lista) do
		local n = mapa[p.k]
		if n then
			previsto[n.id] = math.max(previsto[n.id] or 0, math.min(p.rango, n.max))
			if p.rango <= n.max then
				if n.visto >= p.rango then e.hechos = e.hechos + 1
				else
					e.orden[n.id] = e.orden[n.id] or i
					local x = { k = p.k, rango = p.rango, nodo = n, orden = i }
					primero = primero or x
					-- Si el juego dice que otro del plan ya se puede tomar y el primero no, se ofrece ese.
					if not e.siguiente and n.puede and p.rango == n.visto + 1 then e.siguiente = x end
				end
			end
		end
	end
	for id, n in pairs(vivo.nodos) do
		gastados = gastados + n.visto
		if n.visto > (previsto[id] or 0) then e.ajenos = true end
	end
	e.libres = vivo.libres or math.max(0, math.min(51, C.Nivel() - 9) - gastados)
	if e.libres == 0 or not e.siguiente then e.siguiente = e.libres > 0 and primero or e.siguiente or primero end
	if e.libres == 0 then e.siguiente = primero end
	return e
end
function T.NombreTalento(k, nodo)
	local t = T.Datos().n[k]
	return nodo and nodo.nombre or (t[2] > 0 and C.Llama(C_Spell and C_Spell.GetSpellName, t[2])) or t[7]
end
function T.Icono(k, nodo)
	local h = nodo and nodo.hechizo or T.Datos().n[k][2]
	return h and h > 0 and C.Llama(C_Spell and C_Spell.GetSpellTexture, h) or 134400
end

local espera
function T.Cambia()
	if espera then return end
	espera = true
	C_Timer.After(0.1, function() espera = false LF.Avisa("TALENTOS") end)
end
for _, ev in ipairs({ "TRAIT_CONFIG_UPDATED", "TRAIT_NODE_CHANGED", "TRAIT_TREE_CURRENCY_INFO_UPDATED", "ACTIVE_TALENT_GROUP_CHANGED", "PLAYER_TALENT_UPDATE" }) do LF.Al(ev, T.Cambia) end
LF.Al("PLAYER_LEVEL_UP", function()
	C_Timer.After(2, function()
		LF.Avisa("TALENTOS")
		local e = C.Nivel() >= 10 and T.Estado()
		if e and e.siguiente and (e.libres or 0) > 0 then
			LF.Dice(L["You have a talent point: %s"]:format(T.NombreTalento(e.siguiente.k, e.siguiente.nodo)), true)
		end
	end)
end)
