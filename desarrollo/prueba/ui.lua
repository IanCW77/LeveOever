package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local ARBOLES = require("arboles") -- el árbol real del cliente, con sus requisitos
local function arbol(S, clase)
	local d = S.LF.Talentos[clase]
	local nodos, ids = {}, {}
	assert(ARBOLES[clase].arbol == d.arbol)
	for _, t in ipairs(ARBOLES[clase]) do
		local id = t[1]
		nodos[id] = { ID = id, posX = t[4], posY = t[5], currentRank = 0, activeRank = 0, maxRanks = t[6], isVisible = true, entryIDs = { id }, t = { id, t[2], t[7], t[8] }, pre = t[9] }
		ids[#ids + 1] = id
	end
	S.nodos = nodos
	local E = S.E
	E.C_SpecializationInfo = { GetActiveSpecGroup = function() return 1 end, GetCombatConfigIDForSpecGroup = function() return 77 end }
	local function gastado(r, f) local n = 0 for _, x in pairs(nodos) do if (not r or x.t[3] == r) and (not f or x.t[4] < f) then n = n + x.currentRank end end return n end
	local function requisitos(n) for _, q in ipairs(n.pre) do if nodos[q].currentRank < nodos[q].maxRanks then return false end end return true end
	S.libres = function() return math.max(0, S.nivel - 9) - gastado() end
	E.C_Traits = {
		GetConfigInfo = function() return { treeIDs = { d.arbol } } end,
		GetTreeNodes = function() return ids end,
		GetNodeInfo = function(_, id) local n = nodos[id] local c = {} for a, b in pairs(n) do c[a] = b end c.canPurchaseRank = S.libres() > 0 and n.currentRank < n.maxRanks and gastado(n.t[3], n.t[4]) >= 5 * (n.t[4] - 1) and requisitos(n) return c end,
		GetEntryInfo = function(_, e) return { definitionID = e } end,
		GetDefinitionInfo = function(e) return { spellID = nodos[e].t[2] } end,
		GetTreeCurrencyInfo = function() return { { quantity = S.libres() } } end,
	}
	local b = {}
	for id in pairs(nodos) do local o = S.objeto("Button") o.GetNodeID = function() return id end b[#b + 1] = o end
	local tf = S.objeto("Frame") tf.IsInspecting = function() return false end
	tf.EnumerateAllTalentButtons = function() local i = 0 return function() i = i + 1 return b[i] end end
	S.botones = b
	E.PlayerSpellsFrame = { TalentsFrame = tf }
	E.EventRegistry = { RegisterCallback = function(_, e, f, o) assert(o) end }
end
local function sano(S, donde)
	if #S.LF.errores > 0 then print("ERROR en " .. donde, S.LF.errores[1]) os.exit(1) end
end
local function clic(b) b.guiones.OnClick(b, "LeftButton") end

-- 1. Talentos: cada plan, punto a punto, en los tres idiomas
local FAC = { SHAMAN = { "Horde", "Orc" }, PALADIN = { "Alliance", "Human" }, DRUID = { "Alliance", "NightElf" } }
local planes = 0
for _, idioma in ipairs({ "enUS", "esES", "esMX" }) do
	for _, clase in ipairs({ "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }) do
		local f = FAC[clase] or { "Horde", "Troll" }
		local S = J.nuevo(idioma, { clase = clase, raza = f[2], faccion = f[1], nivel = 1 })
		arbol(S, clase)
		S.arranca()
		local LF = S.LF
		sano(S, "arranque")
		assert(S.E.LeveOeverAsistente.visto, "no preguntó al entrar")
		local ops = {}
		for _, m in ipairs(S.marcos) do if m.tipo == "Button" and m.k and m.padre == S.E.LeveOeverAsistente then ops[m.k] = m end end
		for _, p in ipairs(LF.Tal.Planes()) do
			for _, n in pairs(S.nodos) do n.currentRank, n.activeRank = 0, 0 end
			LF.Asis.Abre()
			clic(ops[p.k])
			assert(ops[p.k].si, "no marcó " .. p.k)
			LF.Asis.Guarda()
			assert(LF.char.rama == p.k)
			if not LF.E then end
			if not (S.E.LeveOeverTalentos and S.E.LeveOeverTalentos.visto) then LF.Tal.Ventana() end
			for lv = 10, 60 do
				S.nivel = lv
				local e = LF.Tal.Estado()
				assert(e.faltan == 0 and not e.ajenos and not e.sinArbol, clase .. p.k .. lv .. " faltan " .. e.faltan)
				assert(e.libres == 1 and e.siguiente, "sin siguiente " .. clase .. p.k .. lv)
				local n = S.nodos[e.siguiente.nodo.id]
				assert(S.E.C_Traits.GetNodeInfo(1, n.ID).canPurchaseRank, "no comprable " .. clase .. p.k .. lv)
				assert(e.siguiente.orden == lv - 9, "fuera de orden " .. clase .. p.k .. lv)
				LF.Avisa("TALENTOS")
				if lv % 10 == 0 then for _, b in ipairs(S.botones) do if b.guiones.OnEnter then S.E.GameTooltip:SetOwner(b) b.guiones.OnEnter(b) end end end
				n.currentRank, n.activeRank = n.currentRank + 1, n.activeRank + 1
			end
			local e = LF.Tal.Estado()
			assert(not e.siguiente and e.hechos == 51, "incompleto")
			LF.Avisa("TALENTOS")
			-- un punto fuera del plan se avisa
			for _, n in pairs(S.nodos) do if not e.orden[n.ID] and n.currentRank == 0 then n.currentRank = 1 assert(LF.Tal.Estado().ajenos) break end end
			sano(S, clase .. " " .. p.k)
			planes = planes + 1
		end
	end
end
print("planes comprobados", planes)

-- 2. Ventanas, órdenes, área, informe, recarga
for _, idioma in ipairs({ "enUS", "esES", "esMX" }) do
	local S = J.nuevo(idioma, { clase = "MAGE", raza = "Gnome", faccion = "Alliance", nivel = 32 }, { mapa = true })
	S.nivel = 32
	arbol(S, "MAGE")
	S.arranca()
	local LF, O = S.LF, S.E.SlashCmdList.LEVEOEVER
	LF.Asis.Guarda()
	assert(LF.R.guia and LF.R.guia.min <= 32 and LF.R.guia.max >= 32, "guía de otro nivel")
	S.pasa(1)
	local fl = S.E.LeveOeverFlecha
	for _ = 1, 20 do S.pasa(1) fl.guiones.OnUpdate(fl, 0.1) end
	for _, x in ipairs({ "panel", "panel", "talentos", "clase", "piedra", "saltar", "atras", "reiniciar", "informe", "zzz", "" }) do O(x) sano(S, "/leveo " .. x) end
	S.E.LeveOever_Compartimento() S.E.LeveOever_Compartimento()
	for _, m in ipairs(S.marcos) do for _, g in ipairs({ "OnEnter", "OnLeave", "OnDragStart", "OnDragStop" }) do if m.guiones[g] and m.visto then m.guiones[g](m) sano(S, g) end end end
	-- modo área
	LF.char.modo = "area" LF.R.Refresca() LF.U.Muestra(true) sano(S, "área")
	for i = 1, 200 do S.t = S.t + 10 S.xp = (S.xp + 20) % 1000 S.evento("PLAYER_XP_UPDATE") end
	LF.char.modo = "mision"
	for i = 1, 200 do S.t = S.t + 10 S.xp = (S.xp + 30) % 1000 S.evento("PLAYER_XP_UPDATE") end
	local a, q = LF.X.Compara()
	print(idioma, "exp/h área", math.floor(a), "misiones", math.floor(q), "total 20 min", math.floor(LF.X.PorHora()))
	LF.char.modo = "area" LF.U.Pinta() sano(S, "área medida")
	S.combate = true LF.Avisa("TALENTOS") LF.F.Piedra(true) S.combate = false S.evento("PLAYER_REGEN_ENABLED") sano(S, "combate")
	for _, l in ipairs(S.salida) do if idioma == "esMX" then print("   ", l) end end
	print("   ", (S.E.LeveOeverInforme and "informe ok"))
end

-- 3. Raza sin ruta, valores secretos, brújula dentro de mazmorra
do
	local S = J.nuevo("esMX", { clase = "MAGE", raza = "Raro", faccion = "Alliance", nivel = 5 })
	S.arranca() S.LF.Asis.Guarda() S.LF.U.Pinta() sano(S, "raza rara")
	assert(not S.LF.R.guia)
	local si for t in pairs(J.textos) do if t:find("No hay una ruta comprobada") then si = true end end
	assert(si, "no avisa")
	local S2 = J.nuevo("enUS", { clase = "MAGE", raza = "Gnome", faccion = "Alliance", nivel = 5 }, { secreto = true, mapa = true })
	S2.E.C_Map.GetPlayerMapPosition = function() return nil end
	S2.arranca() S2.LF.Asis.Guarda()
	local fl = S2.E.LeveOeverFlecha
	for _ = 1, 10 do S2.pasa(1) fl.guiones.OnUpdate(fl, 0.1) end
	sano(S2, "secretos")
	local S3 = J.nuevo("enUS", { clase = "MAGE", raza = "Gnome", faccion = "Alliance", nivel = 5 })
	S3.E.UnitXP = function() return S3.SEC end S3.E.UnitXPMax = S3.E.UnitXP S3.E.GetBindLocation = S3.E.UnitXP S3.E.UnitGUID = S3.E.UnitXP S3.E.GetPlayerFacing = S3.E.UnitXP S3.E.GetRealZoneText = S3.E.UnitXP
	S3.arranca() S3.LF.Asis.Guarda()
	for _, ev in ipairs({ "PLAYER_XP_UPDATE", "GOSSIP_SHOW", "MERCHANT_SHOW", "TRAINER_SHOW", "HEARTHSTONE_BOUND", "PLAYER_LEVEL_UP", "QUEST_TURNED_IN" }) do S3.evento(ev, S3.SEC, S3.SEC) end
	fl = S3.E.LeveOeverFlecha
	for _ = 1, 10 do S3.pasa(1) fl.guiones.OnUpdate(fl, 0.1) end
	S3.LF.Asis.Informe()
	sano(S3, "secretos 2")
end
-- 4. Los tres cambios de la maqueta y la memoria de misiones repetibles
do
	local S = J.nuevo("esMX", { clase = "MAGE", raza = "Gnome", faccion = "Alliance", nivel = 12 })
	arbol(S, "MAGE") S.arranca()
	local LF, E = S.LF, S.E
	LF.Asis.Guarda()
	local f = E.LeveOeverPanel
	-- fijar la piedra: el aviso sale arriba y la meta no se repite en la lista
	local meta = { tipo = "sethome", n = 295, a = 87, lo = "Goldshire" }
	LF.R.paso = { t = 1, metas = { meta } }
	LF.U.Pinta() sano(S, "aviso fijar")
	assert(f.piedra.visto and f.piedra.meta == meta and f.piedra.t.texto:find("piedra de hogar"), "sin aviso de fijar")
	for _, m in ipairs(S.marcos) do if m.meta == meta and m ~= f.piedra then assert(not m.visto, "meta repetida") end end
	-- usarla
	LF.R.paso = { t = 1, metas = { { tipo = "task", tt = 1 } } }
	LF.F.plan = { piedra = "usar", ahorro = 600, tramos = {} }
	LF.U.Pinta() assert(f.piedra.visto and f.piedra.t.texto:find("10 min"), "sin aviso de usar")
	LF.F.plan = nil LF.U.Pinta() assert(not f.piedra.visto, "el aviso no se quita")
	-- el panel: pequeño en reposo; botones y cierre solo con el ratón encima; plegado, una línea
	local function pasa() f.guiones.OnUpdate(f, 1) sano(S, "ratón") end
	pasa() assert(not f.barra.visto and not f.cierra.visto and f.w <= 240, "el panel se nota demasiado")
	f.raton = true pasa() assert(f.barra.visto and f.cierra.visto) f.cab.guiones.OnEnter(f.cab) f.raton = false pasa() assert(not f.barra.visto)
	LF.R.Refresca() local alto = f.h f.cab.guiones.OnMouseUp(f.cab, "LeftButton") assert(LF.char.plegado and f.h < alto and f.h <= 60, "no se pliega") f.cab.guiones.OnMouseUp(f.cab, "LeftButton")
	-- título largo en las demás ventanas: la cabecera crece
	f = E.LeveOeverAsistente
	local a = f:Titula("Corto") local b = f:Titula(("Un título larguísimo de una misión "):rep(3)) assert(b > a, "el título no baja de línea") f = E.LeveOeverPanel
	-- talentos al lado del panel
	local ancla
	rawset(f, "GetLeft", function() return 900 end)
	LF.Tal.Ventana() local t = E.LeveOeverTalentos
	rawset(t, "SetPoint", function(_, p, de, q, x) ancla = { p, de, q, x } end)
	LF.Tal.Ventana() LF.Tal.Ventana()
	assert(ancla[1] == "TOPRIGHT" and ancla[2] == f and ancla[3] == "TOPLEFT", "talentos encima del panel")
	rawset(f, "GetLeft", function() return 50 end)
	LF.Tal.Ventana() LF.Tal.Ventana() assert(ancla[1] == "TOPLEFT" and ancla[3] == "TOPRIGHT", "talentos fuera de la pantalla")
	-- repetibles: el juego no las recuerda, el addon sí, también tras recargar
	assert(not LF.C.Entregada(1655)) S.evento("QUEST_TURNED_IN", 1655, 100) assert(LF.C.Entregada(1655), "repetible olvidada")
	local S2 = J.nuevo("esMX", { clase = "MAGE", raza = "Gnome", faccion = "Alliance", nivel = 12 })
	rawset(S2.E, "LeveOeverChar", LF.char) rawset(S2.E, "LeveOeverDB", LF.db) S2.arranca()
	assert(S2.LF.C.Entregada(1655), "repetible olvidada al recargar")
	sano(S, "cambios de la maqueta") sano(S2, "recarga")
end
print("todo bien")
