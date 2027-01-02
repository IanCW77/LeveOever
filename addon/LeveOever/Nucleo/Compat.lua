-- LeveOever. Copyright (C) 2026. Licencia GPL-3.0. Ver LICENCIA.txt y CREDITOS.txt.
-- Lecturas del juego en un solo sitio. Forever usa la API moderna: algunos datos llegan como "valores secretos"
-- que un addon no puede comparar; aquí se convierten en nil para que nada se rompa.
local ADDON, LF = ...
_G.LeveOever = LF
LF.nombre = ADDON

local C = {}
LF.C = C
local pcall, type, select = pcall, type, select

local function limpio(v)
	if v ~= nil and issecretvalue and issecretvalue(v) then return nil end
	return v
end
C.Limpio = limpio

-- Llama a una función del juego sin propagar errores; los valores secretos vuelven como nil.
local function llama(fn, ...)
	if type(fn) ~= "function" then return nil end
	local ok, a, b, c, d, e = pcall(fn, ...)
	if not ok then return nil end
	return limpio(a), limpio(b), limpio(c), limpio(d), limpio(e)
end
C.Llama = llama

-- Nombre y versión, tal como se ven en ventanas y chat. La versión sale del .toc.
LF.version = llama(C_AddOns and C_AddOns.GetAddOnMetadata, ADDON, "Version") or "1.5.0"
LF.titulo = "LeveOever " .. LF.version

---------------------------------------------------------------- Eventos
-- Un fallo propio se guarda (para /leveo informe) y no corta el resto.
LF.errores = {}
local function falla(e)
	local t = tostring(e)
	if LF.errores[t] then LF.errores[t] = LF.errores[t] + 1 return end
	LF.errores[t] = 1
	LF.errores[#LF.errores + 1] = t .. "\n" .. (debugstack and debugstack(3, 6, 0) or "")
	if #LF.errores == 1 and LF.Dice then LF.Dice(LF.es and "Hubo un error. Escribe /leveo informe para copiarlo." or "There was an error. Type /leveo informe to copy it.") end
end
function LF.Seguro(fn, ...)
	local a = { ... }
	local n = select("#", ...)
	return xpcall(function() return fn(unpack(a, 1, n)) end, falla)
end

local marco = CreateFrame("Frame")
local oyentes = {}
marco:SetScript("OnEvent", function(_, ev, ...)
	for _, fn in ipairs(oyentes[ev]) do LF.Seguro(fn, ev, ...) end
end)
function LF.Al(ev, fn)
	if not oyentes[ev] then
		-- Un evento que esta versión no tenga no debe romper el addon.
		if not pcall(marco.RegisterEvent, marco, ev) then return end
		oyentes[ev] = {}
	end
	table.insert(oyentes[ev], fn)
end

local avisos = {}
function LF.Cuando(que, fn) avisos[que] = avisos[que] or {}; table.insert(avisos[que], fn) end
function LF.Avisa(que, ...) for _, fn in ipairs(avisos[que] or {}) do LF.Seguro(fn, ...) end end

-- Con "solo", el mensaje se calla si el addon está apagado.
function LF.Dice(texto, solo) if solo and LF.char and not LF.char.activo then return end print("|cffe8b84b" .. LF.titulo .. ":|r " .. tostring(texto)) end

---------------------------------------------------------------- Personaje
function C.Jugador()
	local _, clase = UnitClass("player")
	local _, raza = UnitRace("player")
	return { clase = limpio(clase), raza = limpio(raza), faccion = limpio((UnitFactionGroup("player"))), nivel = C.Nivel() }
end
function C.Nivel() return limpio(UnitLevel("player")) or 1 end
function C.NivelExacto()
	local n, xp, tope = C.Nivel(), limpio(UnitXP and UnitXP("player")), limpio(UnitXPMax and UnitXPMax("player"))
	if xp and tope and tope > 0 then return n + xp / tope end
	return n
end
function C.Dinero() return limpio(GetMoney and GetMoney()) or 0 end
function C.EnCombate() return InCombatLockdown and InCombatLockdown() or false end
function C.EnInstancia()
	local dentro = llama(IsInInstance)
	return dentro and true or false
end
function C.EnVuelo() return llama(UnitOnTaxi, "player") and true or false end
function C.Velocidad()
	local _, corre = llama(GetUnitSpeed, "player")
	if type(corre) ~= "number" or corre < 7 then return 7 end
	return corre > 14 and 14 or corre
end
function C.IdNpc(unidad)
	local guid = llama(UnitGUID, unidad)
	if type(guid) ~= "string" then return nil end
	local tipo, _, _, _, _, id = strsplit("-", guid)
	if tipo == "Creature" or tipo == "Vehicle" then return tonumber(id) end
end

---------------------------------------------------------------- Misiones
local QL = C_QuestLog
-- Las misiones repetibles no quedan marcadas en el juego: el addon guarda las que te vio entregar.
function C.Entregada(q)
	if not q then return false end
	return llama(QL.IsQuestFlaggedCompleted, q) and true or LF.char ~= nil and LF.char.hechas[q] == true
end
function C.EnDiario(q) return q and llama(QL.IsOnQuest, q) and true or false end
function C.Fallida(q) return q and llama(QL.IsFailed, q) and true or false end
function C.Objetivos(q)
	local lista = llama(QL.GetQuestObjectives, q)
	if type(lista) ~= "table" then return nil end
	local fuera = {}
	for i, o in ipairs(lista) do
		local hecho = limpio(o.finished) and true or false
		local lleva, pide = tonumber(limpio(o.numFulfilled)) or 0, tonumber(limpio(o.numRequired)) or 0
		if pide <= 0 then pide, lleva = 1, hecho and 1 or 0 end
		fuera[i] = { hecho = hecho, lleva = lleva, pide = pide, texto = limpio(o.text) }
	end
	return fuera
end
function C.Lista(q)
	if not C.EnDiario(q) then return false end
	if llama(QL.ReadyForTurnIn, q) or llama(QL.IsComplete, q) then return true end
	-- Las de "habla con" no tienen objetivos y el juego no siempre las da por completas.
	local obs = llama(QL.GetQuestObjectives, q)
	return type(obs) == "table" and #obs == 0 and not C.Fallida(q)
end
-- Números de las misiones que hay en el diario.
function C.Diario()
	local t = {}
	for i = 1, llama(QL.GetNumQuestLogEntries) or 0 do
		local d = llama(QL.GetInfo, i)
		if type(d) == "table" and not limpio(d.isHeader) and limpio(d.questID) then t[#t + 1] = d.questID end
	end
	return t
end
function C.TituloMision(q)
	local t = llama(QL.GetTitleForQuestID, q)
	if t and t ~= "" then return t end
	if QL.RequestLoadQuestByID then llama(QL.RequestLoadQuestByID, q) end
end
-- Una misión gris casi no da experiencia.
function C.Gris(nivelMision, nivel)
	if not nivelMision then return false end
	local rango = llama(QL.GetTrivialRange)
	if type(rango) == "number" then return nivel - nivelMision > rango end
	local tope
	if nivel <= 5 then tope = 0 elseif nivel <= 39 then tope = nivel - 5 - math.floor(nivel / 10)
	else tope = nivel - 1 - math.floor(nivel / 5) end
	return nivelMision <= tope
end
function C.HuecosDiario()
	local tope = llama(QL.GetMaxNumQuestsCanAccept) or llama(QL.GetMaxNumQuests) or 25
	local _, n = llama(QL.GetNumQuestLogEntries)
	return tope - (n or 0)
end

---------------------------------------------------------------- Objetos y hechizos
function C.Cuenta(item)
	local n = llama(C_Item and C_Item.GetItemCount or GetItemCount, item)
	return type(n) == "number" and n or 0
end
function C.Equipado(item) return llama(C_Item and C_Item.IsEquippedItem or IsEquippedItem, item) and true or false end
function C.Conoce(hechizo)
	if llama(IsPlayerSpell, hechizo) or llama(IsSpellKnown, hechizo) then return true end
	local B = C_SpellBook
	return B and (llama(B.IsSpellKnown, hechizo) or llama(B.IsSpellInSpellBook, hechizo)) and true or false
end
function C.TieneAura(hechizo)
	local A = C_UnitAuras
	return A and llama(A.GetPlayerAuraBySpellID, hechizo) and true or false
end
function C.Reputacion(id)
	local R = C_Reputation
	local d = R and llama(R.GetFactionDataByID, id)
	return type(d) == "table" and limpio(d.reaction) or nil
end
-- Rango de una profesión o arma por su número de habilidad; nil si el juego no lo dice.
function C.Habilidad(linea)
	if GetProfessions and GetProfessionInfo then
		local lista = { pcall(GetProfessions) }
		for i = 2, 7 do
			local p = lista[i]
			if type(p) == "number" then
				local ok, _, _, rango, _, _, _, id = pcall(GetProfessionInfo, p)
				if ok and limpio(id) == linea then return limpio(rango) end
			end
		end
	end
	local T = C_TradeSkillUI
	local d = T and llama(T.GetProfessionInfoBySkillLineID, linea)
	if type(d) == "table" then return limpio(d.skillLevel) end
end

---------------------------------------------------------------- Piedra de hogar
C.PIEDRA = 6948
function C.PiedraEspera()
	if C.Cuenta(C.PIEDRA) < 1 then return nil end
	local ini, dura = llama((C_Container and C_Container.GetItemCooldown) or (C_Item and C_Item.GetItemCooldown) or GetItemCooldown, C.PIEDRA)
	if type(ini) ~= "number" or type(dura) ~= "number" or ini == 0 or dura <= 2 then return 0 end
	local queda = ini + dura - GetTime()
	return queda > 0 and queda or 0
end
function C.Hogar()
	local l = llama(GetBindLocation)
	if l and l ~= "" then return l end
end

---------------------------------------------------------------- Mapa y posición
-- "norte" crece hacia el norte y "oeste" hacia el oeste, en yardas del mundo.
local function vec(x, y)
	if CreateVector2D then return CreateVector2D(x, y) end
	return { x = x, y = y, GetXY = function(s) return s.x, s.y end }
end
local function xy(p)
	if type(p) ~= "table" then return nil end
	if p.GetXY then return llama(p.GetXY, p) end
	return limpio(p.x), limpio(p.y)
end
function C.MapaAMundo(mapa, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos) then return nil end
	local cont, pos = llama(C_Map.GetWorldPosFromMapPos, mapa, vec(x / 100, y / 100))
	local n, o = xy(pos)
	if cont and n and o then return cont, n, o end
end
function C.MundoAMapa(cont, n, o, mapa)
	if not (C_Map and C_Map.GetMapPosFromWorldPos) then return nil end
	local m, pos = llama(C_Map.GetMapPosFromWorldPos, cont, vec(n, o), mapa)
	local x, y = xy(pos)
	if m == mapa and x and y then return x * 100, y * 100 end
end
function C.MapaJugador() return llama(C_Map and C_Map.GetBestMapForUnit, "player") end
function C.Donde()
	if C.EnInstancia() then return nil end
	local n, o, _, cont = llama(UnitPosition, "player")
	if type(n) == "number" and type(o) == "number" and cont then return cont, n, o end
	local mapa = C.MapaJugador()
	local x, y = xy(mapa and llama(C_Map.GetPlayerMapPosition, mapa, "player"))
	if x and y then return C.MapaAMundo(mapa, x * 100, y * 100) end
end
function C.Mira() return llama(GetPlayerFacing) end
function C.NombreArea(id)
	local t = id and C_Map and llama(C_Map.GetAreaInfo, id)
	if t and t ~= "" then return t end
end
function C.NombreMapa(id)
	local d = id and C_Map and llama(C_Map.GetMapInfo, id)
	if type(d) == "table" and limpio(d.name) and d.name ~= "" then return d.name end
end
function C.Zonas()
	return llama(GetRealZoneText), llama(GetZoneText), llama(GetSubZoneText), llama(GetMinimapZoneText)
end
