-- Farmeo en área: cuántos enemigos aguantas y qué hechizo toca. Solo aconseja; los hechizos los pulsas tú.
-- En combate Forever oculta a los addons tu vida, tu maná, la vida de los enemigos y el registro de combate.
-- Aquí solo se usa lo que sí deja leer: a cuántos enemigos tienes encima y su nivel, tus propios lanzamientos,
-- qué recargas están listas, tu vida máxima y, al acabar, el daño recibido según el medidor del propio juego.
local _, LF = ...
local C, L = LF.C, LF.L
local A = { n = 0, cerca = 0, elite = false, lanza = false }
LF.A = A

---------------------------------------------------------------- Datos del cliente 1.60.1.71619 (FUENTES.md, F28)
-- Por nivel, del 1 al 63: daño por segundo de un enemigo normal y su vida (tabla ExpectedStat).
local DPS = { 0.9, 1.4, 2.0, 2.7, 3.6, 4.8, 6.2, 7.2, 8.3, 9.1, 10.3, 11.8, 12.9, 14.2, 15.4, 16.3, 17.5, 18.3, 19.4, 20.5, 21.3, 22.3, 23.1, 24.1, 25.0, 25.8, 26.8, 27.6, 28.6, 29.6, 30.4, 31.3, 32.1, 33.0, 33.9, 34.7, 35.8, 36.8, 37.9, 39.1, 41.0, 43.5, 46.4, 50.3, 52.8, 53.9, 55.2, 56.3, 57.6, 59.0, 60.2, 61.7, 62.8, 64.3, 65.6, 66.9, 68.3, 69.6, 71.1, 72.5, 73.8, 75.3, 76.6 }
local VIDA = { 42, 55, 71, 86, 102, 120, 137, 156, 180, 208, 239, 272, 307, 345, 385, 427, 473, 521, 572, 629, 677, 731, 787, 846, 909, 975, 1040, 1109, 1177, 1242, 1308, 1374, 1443, 1512, 1586, 1660, 1737, 1814, 1897, 1981, 2061, 2146, 2231, 2317, 2402, 2495, 2587, 2681, 2779, 2909, 3040, 3174, 3317, 3458, 3602, 3755, 3909, 4105, 4234, 4365, 4496, 4629, 4763 }
local AFUERA = 1.2 -- los enemigos del mundo pegan un 20 % más desde el 1 de diciembre
-- Punto de partida, no un dato del juego: segundos en que cada enemigo llega a pegarte durante un grupo bien llevado.
-- Con 5 s, el cálculo cae en los 4 a 6 enemigos que recomiendan las guías de Forever. Tus combates lo corrigen.
local EXPUESTO, MARGEN = 5, 0.8

-- Hechizos por rango, del mejor al peor: { hechizo, daño a cada enemigo, maná }. En Ventisca, el daño de una oleada (son 8).
local H = {
	nova = { { 10230, 73, 145 }, { 6131, 53, 115 }, { 865, 34, 85 }, { 122, 20, 55 } },
	ventisca = { { 10187, 146, 1400 }, { 10186, 114, 1160 }, { 10185, 87, 935 }, { 8427, 62, 720 }, { 6141, 42, 520 }, { 10, 24, 320 } },
	cono = { { 10161, 340, 555 }, { 10160, 267, 465 }, { 10159, 204, 380 }, { 8492, 144, 290 }, { 120, 97, 210 } },
	arcana = { { 10202, 242, 390 }, { 10201, 183, 315 }, { 8439, 135, 250 }, { 8438, 94, 185 }, { 8437, 55, 120 }, { 1449, 32, 75 } },
	pira = { { 10216, 417, 990 }, { 10215, 325, 815 }, { 8423, 246, 650 }, { 8422, 173, 490 }, { 2121, 109, 330 }, { 2120, 60, 195 } },
	barrera = { { 13033 }, { 13032 }, { 13031 }, { 11426 } },
	escudo = { { 10193 }, { 10192 }, { 10191 }, { 8495 }, { 8494 }, { 1463 } },
	armadura = { { 10220 }, { 10219 }, { 7320 }, { 7302 }, { 7301 }, { 7300 }, { 168 } },
	intelecto = { { 10157 }, { 10156 }, { 1461 }, { 1460 }, { 1459 } },
	fuego = { { 10199 }, { 10197 }, { 8413 }, { 8412 }, { 2138 }, { 2137 }, { 2136 } },
	lanza = { { 1240047 }, { 1240046 }, { 1240045 }, { 1240044 }, { 400640 }, { 1312002 } },
	descarga = { { 25304 }, { 10181 }, { 10180 }, { 10179 }, { 8408 }, { 8407 }, { 8406 }, { 7322 }, { 837 }, { 205 }, { 116 } },
	trasl = { { 1953 } }, bloque = { { 11958 } }, frio = { { 12472 } }, evoca = { { 12051 } }, contra = { { 2139 } },
}
A.H = H
local familia = {} -- de cualquier rango a su familia
for k, v in pairs(H) do for _, r in ipairs(v) do familia[r[1]] = k end end

---------------------------------------------------------------- Lo que sabes lanzar
local sabe = {}
local function aprende()
	for k, v in pairs(H) do
		sabe[k] = nil
		for _, r in ipairs(v) do if C.Conoce(r[1]) then sabe[k] = r break end end
	end
end
A.Aprende = aprende
function A.Id(k) return sabe[k] and sabe[k][1] end
-- ¿Está listo? isActive e isOnGCD son los dos datos de la recarga que el juego nunca oculta.
function A.Listo(k)
	local id = A.Id(k)
	if not id then return false end
	local d = C.Llama(C_Spell and C_Spell.GetSpellCooldown, id)
	if type(d) ~= "table" then return true end
	return not C.Limpio(d.isActive) or C.Limpio(d.isOnGCD) == true
end
local function sinMana(k)
	local id = A.Id(k)
	if not id then return false end
	local _, falta = C.Llama(C_Spell and C_Spell.IsSpellUsable, id)
	return falta == true
end
local function puede(k) return A.Listo(k) and not sinMana(k) end

-- La tecla que tiene en las barras del propio juego; nil si no está o va en una macro.
local BARRA = { [6] = 1, [5] = 2, [3] = 3, [4] = 4, [13] = 5, [14] = 6, [15] = 7 }
function A.Tecla(k)
	local id = A.Id(k)
	local casillas = id and C.Llama(C_ActionBar and C_ActionBar.FindSpellActionButtons, id)
	if type(casillas) ~= "table" then return nil end
	for _, s in ipairs(casillas) do
		local hoja, i = math.ceil(s / 12), (s - 1) % 12 + 1
		local orden = hoja == 1 and "ACTIONBUTTON" .. i or BARRA[hoja] and ("MULTIACTIONBAR%dBUTTON%d"):format(BARRA[hoja], i)
		local t = orden and C.Llama(GetBindingKey, orden)
		if t then
			return (t:gsub("SHIFT%-", "S-"):gsub("CTRL%-", "C-"):gsub("ALT%-", "A-"):gsub("NUMPAD", "N"):gsub("MOUSEWHEELUP", "R+"):gsub("MOUSEWHEELDOWN", "R-"):gsub("BUTTON", "B"))
		end
	end
end

---------------------------------------------------------------- A cuántos tienes encima
local niveles = {}
local function tuyo(u)
	local ok, v = pcall(UnitThreatSituation, "player", u)
	if ok and not (issecretvalue and issecretvalue(v)) then return v ~= nil end
	return C.Llama(UnitAffectingCombat, u) == true
end
function A.Cuenta()
	local n, cerca = 0, 0
	A.elite, A.lanza = false, false
	local corto = A.Id("fuego")
	for i = 1, 40 do
		local u = "nameplate" .. i
		if C.Llama(UnitExists, u) and C.Llama(UnitCanAttack, "player", u) and not C.Llama(UnitIsPlayer, u) and not C.Llama(UnitIsDead, u) and tuyo(u) then
			n = n + 1
			local lv = C.Llama(UnitLevel, u)
			niveles[n] = type(lv) == "number" and lv > 0 and lv or C.Nivel() + 3 -- calavera
			local cl = C.Llama(UnitClassification, u)
			if cl and cl ~= "normal" and cl ~= "trivial" and cl ~= "minus" then A.elite = true end
			-- 20 yardas: el alcance de Explosión de fuego.
			if corto and C.Llama(C_Spell.IsSpellInRange, corto, u) then cerca = cerca + 1 end
			-- Qué lanza es secreto; que está lanzando algo, no.
			local ok, _, _, _, _, _, oficio = pcall(UnitCastingInfo, u)
			if ok and type(oficio) == "boolean" then A.lanza = true end
		end
	end
	for i = n + 1, #niveles do niveles[i] = nil end
	A.n, A.cerca = n, cerca
	return n
end
function A.PlacasApagadas()
	return C.Llama(C_CVar and C_CVar.GetCVarBool or GetCVarBool, "nameplateShowEnemies") == false
end

---------------------------------------------------------------- Cuántos aguantas
local armadura = 0
local function miraArmadura()
	local _, v = C.Llama(UnitArmor, "player")
	if type(v) == "number" then armadura = v end
end
-- Daño por segundo que te hace un enemigo de ese nivel, ya con tu armadura.
function A.Golpe(lv)
	lv = math.max(1, math.min(#DPS, lv))
	return DPS[lv] * AFUERA * (1 - math.min(0.75, armadura / (armadura + 400 + 85 * lv)))
end
local function corrige() local m = LF.char.aguante return m and m.k or 1 end
local function vidaMax()
	local v = C.Llama(UnitHealthMax, "player")
	return type(v) == "number" and v > 0 and v or nil
end
-- Nivel de referencia: la media de los que llevas encima; si no hay, tu objetivo; si no, el tuyo.
local function nivelRef()
	if A.n > 0 then local s = 0 for i = 1, A.n do s = s + niveles[i] end return math.floor(s / A.n + 0.5) end
	if C.Llama(UnitExists, "target") and C.Llama(UnitCanAttack, "player", "target") and not C.Llama(UnitIsPlayer, "target") then
		local lv = C.Llama(UnitLevel, "target")
		if type(lv) == "number" and lv > 0 then return lv end
	end
	return C.Nivel()
end
-- Devuelve: los que puedes llevar con margen, y con cuántos mueres aunque lo hagas bien. nil si no se sabe la vida.
function A.Aguante()
	local v = vidaMax()
	if not v then return nil end
	local uno = A.Golpe(nivelRef()) * EXPUESTO * corrige()
	local seguro = math.max(1, math.min(12, math.floor(v * MARGEN / uno)))
	-- Lo medido puede subir la cifra, pero solo de uno en uno sobre el mayor grupo que ya sobreviviste.
	local base = math.max(1, math.floor(v * MARGEN / (uno / corrige())))
	if seguro > base then seguro = math.max(base, math.min(seguro, (LF.char.aguante.mejor or 0) + 1)) end
	return seguro, math.max(seguro + 1, math.min(15, math.floor(v / uno) + 1)), (LF.char.aguante and LF.char.aguante.veces or 0) >= 3
end
-- Con la vida llena y todos pegando sin parar, los segundos que durarías.
function A.Segundos()
	local v, s = vidaMax(), 0
	for i = 1, A.n do s = s + A.Golpe(niveles[i]) end
	return v and s > 0 and v / s or nil
end
-- Ventiscas que hacen falta para un grupo de ese nivel, además de la Nova y el Cono, y para cuántas te llega el maná (nil si no se sabe). Sin contar tu poder con hechizos ni los críticos.
function A.Ventiscas()
	local b = sabe.ventisca
	if not b then return nil end
	local resto = VIDA[math.max(1, math.min(#VIDA, nivelRef()))] - (sabe.nova and sabe.nova[2] or 0) - (sabe.cono and sabe.cono[2] or 0)
	local n = math.max(1, math.ceil(resto / (b[2] * 8)))
	local m = C.Llama(UnitPowerMax, "player", 0)
	return n, type(m) == "number" and math.max(0, math.floor((m - (sabe.nova and sabe.nova[3] or 0) - (sabe.cono and sabe.cono[3] or 0)) / b[3])) or nil
end

---------------------------------------------------------------- Aprender de tus combates
local inicio, tope, esperado, murio
local function solo() return not C.Llama(IsInGroup) and not C.EnInstancia() end
local function anota(razon)
	local m = LF.char.aguante
	razon = math.max(0.3, math.min(3, razon))
	-- Lo malo se aprende deprisa y lo bueno, despacio.
	local peso = m.veces == 0 and 0.5 or razon > m.k and 0.4 or 0.2
	m.k, m.veces = m.k + (razon - m.k) * peso, m.veces + 1
end
-- Daño recibido en el combate que acaba de terminar, del medidor del juego. En combate es secreto; después, no.
local function recibido(dura)
	local M, T = C_DamageMeter, Enum and Enum.DamageMeterType
	if not (M and T and C.Llama(M.IsDamageMeterAvailable)) then return nil end
	local s = C.Llama(M.GetCombatSessionFromType, Enum.DamageMeterSessionType.Current, T.DamageTaken)
	if type(s) ~= "table" then return nil end
	local d = C.Limpio(s.durationSeconds)
	if type(d) ~= "number" or math.abs(d - dura) > 5 then return nil end -- es de otro combate
	local lista = C.Limpio(s.combatSources)
	if type(lista) ~= "table" then return nil end
	for _, x in ipairs(lista) do
		if C.Limpio(x.isLocalPlayer) then
			local n = C.Limpio(x.totalAmount)
			return type(n) == "number" and n or nil
		end
	end
end
function A.Empieza()
	inicio, tope, esperado, murio = GetTime(), 0, 0, false
	A.Cero()
end
function A.Acaba()
	if not inicio then return end
	local dura, n, esp, muerto = GetTime() - inicio, tope, esperado, murio
	inicio = nil
	A.n, A.cerca = 0, 0
	A.Cero()
	if n < 2 or esp <= 0 or not solo() or A.huboElite then A.huboElite = false return end
	local v = vidaMax()
	if muerto then
		-- Moriste con n: a partir de ahora n no puede salir como seguro.
		local m = LF.char.aguante
		if v then m.k = math.max(m.k, math.min(3, v * MARGEN / (esp / n * (n - 0.5)))) m.veces = m.veces + 1 end
		return
	end
	C_Timer.After(1.5, function()
		if inicio then return end -- ya hay otro combate
		local d = recibido(dura)
		if d and d > 0 then LF.Seguro(anota, d / esp) LF.char.aguante.mejor = math.max(LF.char.aguante.mejor or 0, n) end
	end)
end

---------------------------------------------------------------- Qué toca
-- Ciclo que repiten las guías de Forever: juntar, Nova, distancia, Ventisca en su camino, otra más lejos, Cono si llegan, Nova.
-- Desde el 13 de noviembre Ventisca rompe la Nova: por eso va delante de ellos y solo con distancia.
local e = {}
function A.Cero() e = { nova = nil, lejos = nil, canal = nil, ventiscas = 0, pira = nil, dano = 0, uso = false, nuevo = GetTime() } end
A.Cero()
local function lanzado(k)
	local t = GetTime()
	local d = sabe[k] and sabe[k][2] or 0
	if k == "nova" then e.nova, e.lejos, e.ventiscas, e.pira, e.uso, e.dano = t, nil, 0, nil, true, e.dano + d
	elseif k == "trasl" then e.lejos = t
	elseif k == "ventisca" then e.canal, e.ventiscas, e.uso, e.lejos = t, e.ventiscas + 1, true, e.lejos or t
	elseif k == "pira" then e.pira, e.uso, e.dano = t, true, e.dano + d
	elseif k == "cono" then e.cono, e.uso, e.dano = t, true, e.dano + d
	elseif k == "arcana" then e.uso, e.dano = true, e.dano + d end
end
local function cortaCanal()
	if not e.canal then return end
	e.dano = e.dano + math.floor(math.min(8, GetTime() - e.canal)) * (sabe.ventisca and sabe.ventisca[2] or 0)
	e.canal = nil
end
function A.Canal() return e.canal and math.max(0, 8 - (GetTime() - e.canal)) or nil end

-- Salida de emergencia, la mejor que tengas lista.
function A.Emergencia()
	for _, k in ipairs({ "bloque", "nova", "trasl", "barrera", "frio", "escudo" }) do if puede(k) then return k end end
end

-- Devuelve: hechizo (o nil), instrucción, tono ("ya", "espera", "peligro") y el que viene después.
function A.Toca()
	if not C.EnCombate() then
		local seguro = A.Aguante()
		if sabe.armadura and A.SinAura("armadura") then return "armadura", L["Put your armor on first"], "ya" end
		if sabe.intelecto and A.SinAura("intelecto") then return "intelecto", L["Renew your intellect"], "ya" end
		if puede("barrera") then return "barrera", L["Shield up, then gather them"], "ya", "nova" end
		return nil, L["Gather %d melee enemies"]:format(seguro or 3), "espera", "nova"
	end
	local n = A.n
	local seguro, muerte = A.Aguante()
	seguro, muerte = seguro or 3, muerte or 99
	if n == 0 then return nil, A.PlacasApagadas() and L["Turn on enemy nameplates so I can count them"] or L["Nobody on you"], "espera" end
	local t = GetTime()
	local vida = VIDA[math.max(1, math.min(#VIDA, nivelRef()))]
	if e.canal then
		if t - e.canal > 8.5 then cortaCanal()
		else
			local sig = puede("cono") and "cono" or puede("nova") and "nova" or "trasl"
			if A.cerca >= 1 and t - e.canal > 2 and A.Listo(sig) then return "ventisca", L["Keep it up; cut it when they reach you"], "ya", sig end
			return "ventisca", L["Keep channeling"], "ya", sig
		end
	end
	-- Aún no has empezado: juntar o congelar.
	if not e.uso then
		if n >= muerte then
			if puede("nova") then return "nova", L["Too many: freeze and run"], "peligro", "trasl" end
			if puede("trasl") then return "trasl", L["Too many: get away"], "peligro" end
		end
		if n <= 1 and seguro > 1 and t - e.nuevo > 8 then return A.Id("descarga") and "descarga" or "fuego", L["Just one: kill it normally"], "ya" end
		if n < seguro and t - e.nuevo <= 8 then return nil, L["Keep gathering: %d of %d"]:format(n, seguro), "espera", "nova" end
		if puede("nova") then return "nova", L["When they are all on top of you"], "ya", sabe.ventisca and "trasl" or sabe.pira and "pira" or "arcana" end
	end
	-- Congelados: ganar distancia antes de Ventisca.
	local helado = e.nova and t - e.nova < 8
	if helado and sabe.ventisca and e.ventiscas == 0 and n > 2 then
		if not e.lejos and A.cerca == 0 and t - e.nova > 1 then e.lejos = t end
		if not e.lejos and t - e.nova < 4 then
			if puede("trasl") then return "trasl", L["Blink away from them"], "ya", "ventisca" end
			return nil, L["Run: they are frozen"], "ya", "ventisca"
		end
	end
	-- Remate.
	if n <= 2 then
		if puede("lanza") and helado then return "lanza", L["Finish them one by one"], "ya" end
		if puede("fuego") then return "fuego", L["Finish them one by one"], "ya" end
		return A.Id("descarga") and "descarga" or "fuego", L["Finish them one by one"], "ya"
	end
	if sabe.arcana and e.dano >= vida * 0.85 and puede("arcana") then return "arcana", L["They are low: finish them when they reach you"], "ya" end
	if not sabe.ventisca then
		if helado and not e.pira and puede("pira") then return "pira", L["On top of the frozen pack"], "ya", "arcana" end
		if puede("nova") and e.nova then return "nova", L["Freeze them again"], "ya", "arcana" end
		if puede("arcana") then return "arcana", L["Stay next to them"], "ya" end
	else
		if e.ventiscas < 2 and puede("ventisca") then
			return "ventisca", e.ventiscas == 0 and L["In front of them, on their path"] or L["Again, further back"], "ya", puede("cono") and "cono" or "nova"
		end
		if puede("cono") and not helado then return "cono", L["When they get close, then step back"], "ya", "nova" end
		if puede("nova") then return "nova", L["Freeze them again"], "ya", "ventisca" end
		if puede("ventisca") then return "ventisca", L["Again, further back"], "ya", "nova" end
	end
	if sinMana("arcana") or sinMana("ventisca") then
		if A.cerca == 0 and puede("evoca") then return "evoca", L["No mana: only if they are far"], "ya" end
		if puede("trasl") then return "trasl", L["No mana: get away"], "peligro" end
		return nil, L["No mana: use your wand or run"], "peligro"
	end
	if puede("arcana") then return "arcana", L["Stay next to them"], "ya" end
	return nil, L["Run and wait for Frost Nova"], "espera", "nova"
end

-- true solo si el juego deja mirar tus beneficios y falta el de esa familia.
function A.SinAura(k)
	if C_Secrets and C.Llama(C_Secrets.ShouldAurasBeSecret) then return false end
	if not (C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID) then return false end
	for _, r in ipairs(H[k]) do
		local ok, a = pcall(C_UnitAuras.GetPlayerAuraBySpellID, r[1])
		if not ok or a ~= nil then return false end
	end
	-- Con Armadura de mago también vale.
	if k == "armadura" then for _, id in ipairs({ 22783, 22782, 6117 }) do if C.TieneAura(id) then return false end end end
	return true
end

-- ¿Se enseña? Mago con Deflagración Arcana (nivel 14) y en un modo que incluya área. Otras clases: solo la cuenta, en «Solo área».
function A.Activo()
	local c = LF.char
	if not c or not c.activo or c.aviso == false or C.EnVuelo() or C.Llama(UnitIsDeadOrGhost, "player") then return false end
	if LF.yo.clase == "MAGE" then return (c.modo == "area" or c.modo == "mixto") and sabe.arcana ~= nil end
	return c.modo == "area" and C.Nivel() >= 14
end
function A.ConRotacion() return LF.yo.clase == "MAGE" end

-- Cada décima de segundo en combate.
function A.Pulso()
	local antes = A.n
	local n = A.Cuenta()
	if inicio then
		if n > antes then e.nuevo = GetTime() end
		if A.elite then A.huboElite = true end
		if n > tope then
			tope, esperado = n, 0
			for i = 1, n do esperado = esperado + A.Golpe(niveles[i]) * EXPUESTO end
		end
	end
end

function A.Inicia()
	LF.char.aguante = LF.char.aguante or { k = 1, veces = 0 }
	aprende() miraArmadura()
	local function otra() aprende() miraArmadura() end
	LF.Al("SPELLS_CHANGED", otra)
	LF.Al("PLAYER_EQUIPMENT_CHANGED", function() if not C.EnCombate() then miraArmadura() end end)
	LF.Al("PLAYER_REGEN_DISABLED", function() miraArmadura() A.Empieza() end)
	LF.Al("PLAYER_REGEN_ENABLED", function() A.Acaba() miraArmadura() end)
	LF.Al("PLAYER_DEAD", function() murio = true end)
	LF.Al("UNIT_SPELLCAST_SUCCEEDED", function(_, u, _, id)
		if C.Limpio(u) ~= "player" then return end
		local k = familia[C.Limpio(id) or 0]
		if k then lanzado(k) end
	end)
	LF.Al("UNIT_SPELLCAST_CHANNEL_STOP", function(_, u) if C.Limpio(u) == "player" then cortaCanal() end end)
	if C.EnCombate() then A.Empieza() end
end
