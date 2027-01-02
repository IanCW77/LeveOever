-- El aviso de área con un mago simulado. Vida, maná y vida de los enemigos son secretos, como en el juego:
-- si el addon intentara compararlos, la prueba se rompe. luajit rotacion.lua [idioma]
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local idioma = arg and arg[1] or "esMX"
local VIDA = { [14] = 330, [19] = 470, [22] = 566, [26] = 712, [30] = 878, [40] = 1353, [50] = 1928, [60] = 2603 }
local MANA = { [14] = 560, [19] = 830, [22] = 1050, [26] = 1445, [30] = 2000, [40] = 3000, [50] = 4200, [60] = 5500 }

local function mago(nivel, clase)
	local S = J.nuevo(idioma, { clase = clase or "MAGE", raza = "Gnome", faccion = "Alliance", nivel = nivel })
	local E, SEC = S.E, S.SEC
	S.mobs, S.cd, S.vidaMax, S.auras, S.seco = {}, {}, VIDA[nivel] or 1000, {}, false
	local function mob(u) return S.mobs[tonumber((u or ""):match("^nameplate(%d+)$"))] end
	E.UnitExists = function(u) return mob(u) ~= nil end
	E.UnitCanAttack = function(_, u) return mob(u) ~= nil end
	E.UnitIsPlayer, E.UnitIsDead, E.UnitIsDeadOrGhost = function() return false end, function() return false end, function() return S.muerto or false end
	E.UnitThreatSituation = function(_, u) local m = mob(u) return m and m.tuyo and 3 or nil end
	E.UnitLevel = function(u) local m = mob(u) return m and m.nivel or S.nivel end
	E.UnitClassification = function(u) local m = mob(u) return m and m.clase or "normal" end
	E.UnitCastingInfo = function(u) local m = mob(u) if m and m.lanza then return SEC, SEC, SEC, SEC, SEC, false, SEC end end
	E.UnitArmor = function() return 300, 300, 300, 0 end
	E.UnitHealthMax = function() return S.vidaMax end
	E.UnitHealth = function() return SEC end
	E.UnitPower = function() return SEC end
	E.UnitPowerMax = function() return MANA[nivel] or 1000 end
	E.UnitHealthPercent = function(_, _, c) assert(c) return SEC end
	E.UnitPowerPercent = function(_, _, _, c) assert(c) return SEC end
	E.C_CurveUtil = { CreateCurve = function() return { AddPoint = function() end } end }
	E.C_Secrets = { ShouldAurasBeSecret = function() return S.combate end }
	E.C_UnitAuras = { GetPlayerAuraBySpellID = function(i) return S.auras[i] end }
	E.C_Spell.GetSpellCooldown = function(i) local k = S.LF.A and S.fam(i) local a = S.cd[k] and S.cd[k] > S.t return { startTime = SEC, duration = SEC, isActive = a or false, isOnGCD = false } end
	E.C_Spell.IsSpellUsable = function() return not S.seco, S.seco end
	E.C_Spell.IsSpellInRange = function(_, u) return mob(u).d <= 20 end
	E.C_ActionBar = { FindSpellActionButtons = function(i) return i % 2 == 0 and { 62 } or { 3 } end }
	E.GetBindingKey = function(o) return o == "ACTIONBUTTON3" and "3" or o == "MULTIACTIONBAR1BUTTON2" and "SHIFT-2" or nil end
	E.C_CVar = { GetCVarBool = function() return S.placas ~= false end }
	E.IsInGroup, E.IsResting = function() return false end, function() return false end
	E.Enum = { DamageMeterType = { DamageTaken = 7 }, DamageMeterSessionType = { Current = 1 } }
	E.C_DamageMeter = { IsDamageMeterAvailable = function() return true end, GetCombatSessionFromType = function()
		if S.combate then return SEC end
		return { durationSeconds = S.dura, combatSources = { { isLocalPlayer = true, totalAmount = S.dano } } } end }
	-- Sabe todo lo de su nivel (niveles de SpellLevels del cliente).
	local NV = { [122] = 10, [865] = 26, [6131] = 40, [10230] = 54, [10] = 20, [6141] = 28, [8427] = 36, [10185] = 44, [10186] = 52, [10187] = 60, [120] = 26, [8492] = 34, [10159] = 42, [10160] = 50, [10161] = 58,
		[1449] = 14, [8437] = 22, [8438] = 30, [8439] = 38, [10201] = 46, [10202] = 54, [2120] = 16, [2121] = 24, [8422] = 32, [8423] = 40, [1953] = 20, [11426] = 40, [13031] = 46, [13032] = 52, [13033] = 58, [11958] = 29, [12472] = 39,
		[2136] = 6, [2137] = 14, [116] = 4, [205] = 8, [837] = 14, [2139] = 24, [1463] = 20, [12051] = 20, [168] = 1, [7302] = 30, [1459] = 1 }
	if (clase or "MAGE") == "MAGE" then for h, n in pairs(NV) do if n <= nivel then S.conoce[h] = true end end end
	S.fam = function(i) for k, v in pairs(S.LF.A.H) do for _, r in ipairs(v) do if r[1] == i then return k end end end end
	S.auras[168], S.auras[1459] = {}, {}
	S.arranca()
	S.LF.Asis.Guarda()
	S.LF.char.modo = "area"
	function S.tic(s) for _ = 1, math.floor(s * 10 + 0.5) do S.t = S.t + 0.1 S.LF.Aviso.reloj.guiones.OnUpdate(S.LF.Aviso.reloj, 0.6) end S.sano() end
	function S.sano() if #S.LF.errores > 0 then error(S.LF.errores[1]) end end
	function S.junta(n, nv, d) S.mobs = {} for i = 1, n do S.mobs[i] = { nivel = nv or S.nivel, tuyo = true, d = d or 5 } end end
	function S.entra() S.combate = true S.evento("PLAYER_REGEN_DISABLED") end
	function S.sale(dura, dano) S.combate, S.dura, S.dano, S.mobs = false, dura, dano, {} S.evento("PLAYER_REGEN_ENABLED") S.pasa(2) S.sano() end
	local CD = { nova = 21, trasl = 15, cono = 10, barrera = 30, bloque = 300, frio = 600, fuego = 8, lanza = 8 }
	function S.lanza(k) S.cd[k] = CD[k] and S.t + CD[k] or nil S.evento("UNIT_SPELLCAST_SUCCEEDED", "player", "g", S.LF.A.Id(k)) end
	return S
end

-- 1. Cuántos aguantas antes de medir nada: dentro de lo que dicen las guías (3 al principio, 4 a 6 después).
for _, nv in ipairs({ 14, 19, 22, 26, 30, 40, 50, 60 }) do
	local S = mago(nv)
	local a, b = S.LF.A.Aguante()
	local v, llega = S.LF.A.Ventiscas()
	print(("nivel %d: seguros %d, mueres con %d, Ventiscas %s%s"):format(nv, a, b, tostring(v), llega and " (maná para " .. llega .. ")" or ""))
	assert(a >= 2 and a <= 7 and b > a, "fuera de lo razonable")
end

-- 2. Un grupo entero siguiendo el aviso al pie de la letra.
local function combate(nv, n)
	local S = mago(nv)
	local A, orden = S.LF.A, {}
	S.tic(1)
	local k = A.Toca()
	if k == "barrera" then S.lanza(k) orden[#orden + 1] = k S.tic(1) end
	S.junta(1) S.entra() S.tic(1)
	k = A.Toca() assert(k == nil, "pide hechizo con uno solo mientras juntas")
	S.junta(n) S.tic(0.3)
	local fin = S.t + 45
	while S.t < fin do
		local que, texto = A.Toca()
		assert(texto and texto ~= "")
		if que then
			assert(A.Id(que), "pide un hechizo que no tienes: " .. que)
			assert(not (S.cd[que] and S.cd[que] > S.t), "pide algo en recarga: " .. que)
			S.lanza(que) orden[#orden + 1] = que
			if que == "trasl" or que == "ventisca" then for _, m in ipairs(S.mobs) do m.d = 25 end end
			if que == "ventisca" then S.tic(7.9) S.evento("UNIT_SPELLCAST_CHANNEL_STOP", "player", "g", A.Id(que)) for _, m in ipairs(S.mobs) do m.d = 8 end
			elseif que == "nova" then for _, m in ipairs(S.mobs) do m.d = 3 end end
			S.tic(1.5)
		else for _, m in ipairs(S.mobs) do m.d = m.d + 8 end S.tic(1) end
	end
	print(("nivel %d con %d: "):format(nv, n) .. table.concat(orden, " > "))
	return orden, S
end
local function donde(o, k, d) for i = d or 1, #o do if o[i] == k then return i end end end
local o = combate(18, 3)
assert(o[1] == "nova" and o[2] == "pira" and o[3] == "arcana" and not donde(o, "ventisca"), "orden de nivel 18")
for _, x in ipairs({ { 22, 4 }, { 30, 5 }, { 44, 5 }, { 60, 6 } }) do
	o = combate(x[1], x[2])
	local a, b, c = donde(o, "nova"), donde(o, "trasl"), donde(o, "ventisca")
	assert(a and b and c and a < b and b < c and o[c + 1] == "ventisca", "orden de nivel " .. x[1])
	if x[1] >= 26 then assert(o[c + 2] == "cono" or o[c + 2] == "arcana", "falta el cono: " .. tostring(o[c + 2])) end
end

-- 3. Avisos: demasiados, élite, alguien lanzando, sin maná, placas apagadas.
do
	local S = mago(40) local A, f = S.LF.A, S.E.LeveOeverAviso
	S.entra() S.junta(14) S.tic(0.2)
	local k, _, tono = A.Toca() assert(k == "nova" and tono == "peligro", "no avisa de que son demasiados")
	assert(f.n.texto == "14") assert(rawequal(f.sos.alfa, S.SEC), "el aviso de poca vida no lo maneja el juego") assert(rawequal(f.vida.valor, S.SEC))
	S.mobs[1].lanza = true S.tic(0.1) assert(A.lanza and f.mas.texto:find("H2139"), "no avisa del que lanza")
	S.mobs[1].clase = "elite" S.tic(0.1) assert(A.elite)
	S.seco = true S.junta(4) S.lanza("nova") S.tic(5) k, _, tono = A.Toca() assert(tono == "peligro" or k == "evoca", "sin maná")
	S.seco = false S.mobs = {} S.placas = false S.tic(0.2) assert(A.PlacasApagadas())
	assert(f.toca.tecla.texto ~= nil and A.Tecla("bloque") == "S-2" and A.Tecla("trasl") == "3", "teclas")
	S.muerto = true S.tic(0.1) assert(not f.visto) S.muerto = false
	S.LF.char.modo = "mision" S.tic(0.1) assert(not f.visto, "sale en modo misiones") S.LF.char.modo = "area"
	S.E.SlashCmdList.LEVEOEVER("area") S.tic(0.1) assert(not f.visto) S.E.SlashCmdList.LEVEOEVER("area") S.tic(0.1) assert(f.visto)
end

-- 4. Aprender: sube de uno en uno, baja deprisa y morir baja la cifra por debajo de los que te mataron.
do
	local S = mago(30) local A = S.LF.A
	local antes = A.Aguante()
	local function pelea(n, factor)
		S.entra() S.junta(n) S.tic(20)
		local d = n * A.Golpe(30) * 5 * factor
		S.sale(20, d)
	end
	for _ = 1, 6 do pelea(antes, 0.5) end
	local luego, _, medido = A.Aguante() assert(luego == antes + 1 and medido, "no sube de uno en uno: " .. luego)
	for _ = 1, 4 do pelea(antes, 2) end
	local peor = A.Aguante() assert(peor < antes, "no baja") print("aprende:", antes, luego, peor)
	local veces = S.LF.char.aguante.veces
	S.entra() S.junta(3) S.tic(5) S.sale(60, 1) assert(S.LF.char.aguante.veces == veces, "usó los datos de otro combate")
	local T = mago(30) T.entra() T.junta(5) T.tic(5) T.evento("PLAYER_DEAD") T.sale(5, 0) assert(T.LF.A.Aguante() < 5, "morir no baja la cifra")
end

-- 5. Otras clases: solo la cuenta. Y coste por pasada con 40 placas.
do
	local S = mago(30, "WARRIOR") S.entra() S.junta(4) S.tic(0.5)
	local f = S.E.LeveOeverAviso assert(f.visto and f.n.texto == "4" and not f.toca.visto)
	local M = mago(60) M.entra() M.junta(40) local t = os.clock() for _ = 1, 500 do M.LF.Aviso.Pinta() end
	local ms = (os.clock() - t) * 2 print(("coste: %.2f ms por pasada"):format(ms)) assert(ms < 3)
end
-- 6. Todos los textos del aviso tienen español.
if idioma ~= "enUS" then
	for _, nom in ipairs({ "Nucleo/Rotacion.lua", "Interfaz/Aviso.lua" }) do
		local RAIZ = os.getenv("LEVEO_ADDON") or ((debug.getinfo(1, "S").source:match("^@(.*/)") or "./") .. "../../addon/LeveOever/")
		local S = mago(20)
		for t in io.open(RAIZ .. nom):read("*a"):gmatch('L%["(.-)"%]') do assert(S.LF.L[t] ~= t, "sin traducir: " .. t) end
	end
end
print("rotación bien", idioma)
