-- Juego de mentira: solo lo que el addon llama. Estricto con métodos desconocidos.
local J = {}
-- La carpeta del addon: LEVEO_ADDON si está puesta; si no, la que acompaña a "desarrollo".
local AQUI = debug.getinfo(1, "S").source:match("^@(.*/)") or "./"
local RAIZ = os.getenv("LEVEO_ADDON") or (AQUI .. "../../addon/LeveOever/")
local MAPAS = dofile(AQUI .. "mapas.lua")
local METODOS = {}
for m in ([[SetPoint SetText SetScript Hide Show SetSize GetStringHeight SetShown SetTexture CreateTexture ClearAllPoints SetTextColor SetHeight IsShown GetHeight SetFrameStrata SetVertexColor EnableMouse SetWidth SetShadowColor SetOwner SetJustifyH HookScript StopMovingOrSizing StartMoving SetWordWrap SetScale SetMovable SetClampedToScreen SetAttribute SetAllPoints RegisterForDrag RegisterForClicks GetWidth IsMouseOver GetBottom GetTop GetLeft GetEffectiveScale AddLine SetSpellByID SetShadowOffset SetScrollChild SetRotation SetMultiLine SetJustifyV SetFrameLevel SetFontObject SetFont SetFocus SetAutoFocus HighlightText GetOwner GetFrameLevel GetFont CreateFontString RegisterEvent SetAlpha SetTexCoord SetStatusBarTexture SetStatusBarColor SetMinMaxValues SetValue GetParent SetParent GetCenter SetDesaturated SetHighlightTexture]]):gmatch("%S+") do METODOS[m] = true end
function J.nuevo(idioma, yo, opc)
	opc = opc or {}
	local S = { t = 1000, nivel = yo.nivel or 1, xp = 0, pos = { 1, 0, 0 }, enDiario = {}, entregada = {}, obj = {}, items = { [6948] = 1 }, hogar = nil, zona = "?", conoce = {}, equipo = {}, piedra = 0, combate = false, dinero = 1e7, salida = {}, timers = {} }
	local E = {}
	for _, k in ipairs({ "math", "string", "table", "pairs", "ipairs", "type", "tostring", "tonumber", "select", "unpack", "pcall", "xpcall", "error", "setmetatable", "getmetatable", "next", "rawget", "rawset", "loadstring" }) do E[k] = _G[k] end
	E._G = E
	local desconocidas = {}
	S.desconocidas = desconocidas
	setmetatable(E, { __index = function(_, k) desconocidas[k] = true return nil end })
	local SEC = setmetatable({}, { __eq = function() error("secreto") end, __lt = function() error("secreto") end, __tostring = function() error("secreto") end })
	E.issecretvalue = function(v) return rawequal(v, SEC) end
	S.SEC = SEC
	E.print = function(...) local t = {} for i = 1, select("#", ...) do t[i] = tostring((select(i, ...))) end S.salida[#S.salida + 1] = table.concat(t, " ") end
	E.strlower, E.strtrim = string.lower, function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
	E.strsplit = function(sep, s) local t = {} for x in (s .. sep):gmatch("(.-)%" .. sep) do t[#t + 1] = x end return unpack(t) end
	E.GetLocale = function() return idioma end
	E.debugstack = function() return debug.traceback("", 3) end
	E.GetTime = function() return S.t end
	E.C_Timer = { After = function(s, f) table.insert(S.timers, { S.t + s, f }) end, NewTicker = function(s, f) table.insert(S.timers, { S.t + s, f, s }) return {} end }
	S.marcos = {}
	local function objeto(tipo, nombre, padre, plantilla)
		local o = { visto = true, w = 100, h = 14, guiones = {}, tipo = tipo, padre = padre }
		local mt = { __index = function(self, k)
			if METODOS[k] then
				return function(s, ...)
					local a = { ... }
					if k == "SetText" then assert(s.tipo ~= "Frame", "SetText en Frame") s.texto = a[1] == nil and "" or tostring(a[1]) J.textos[s.texto] = true
					elseif k == "SetShown" then local antes = s.visto s.visto = a[1] and true or false if s.visto and not antes and s.guiones.OnShow then s.guiones.OnShow(s) end
					elseif k == "Show" then local antes = s.visto s.visto = true if not antes and s.guiones.OnShow then s.guiones.OnShow(s) end
					elseif k == "Hide" then s.visto = false
					elseif k == "IsShown" then return s.visto
					elseif k == "IsMouseOver" then return s.raton or false
					elseif k == "SetAlpha" then s.alfa = a[1]
					elseif k == "SetValue" then s.valor = a[1]
					elseif k == "GetParent" then return s.padre elseif k == "SetParent" then s.padre = a[1]
					elseif k == "GetCenter" then return 100, 100
					elseif k == "SetDesaturated" then s.gris = a[1]
					elseif k == "GetBottom" then return 200
					elseif k == "SetScript" then s.guiones[a[1]] = a[2]
					elseif k == "HookScript" then local v = s.guiones[a[1]] s.guiones[a[1]] = function(...) if v then v(...) end a[2](...) end
					elseif k == "RegisterEvent" then S.eventos = s return true
					elseif k == "CreateFontString" then return objeto("FontString", nil, s)
					elseif k == "CreateTexture" then return objeto("Texture", nil, s)
					elseif k == "GetStringHeight" then return 14 * math.max(1, math.ceil(#(s.texto or "") * 6 / math.max(s.w, 50)))
					elseif k == "SetWidth" then assert(type(a[1]) == "number") s.w = a[1]
					elseif k == "SetHeight" then assert(type(a[1]) == "number" and a[1] == a[1]) s.h = a[1]
					elseif k == "SetSize" then s.w, s.h = a[1], a[2] assert(a[2])
					elseif k == "GetWidth" then return s.w elseif k == "GetHeight" then return s.h
					elseif k == "GetLeft" or k == "GetTop" then return 10
					elseif k == "GetEffectiveScale" then return 1 elseif k == "GetFrameLevel" then return 1
					elseif k == "GetFont" then return "f", 12, ""
					elseif k == "SetOwner" then s.duenio = a[1] elseif k == "GetOwner" then return s.duenio
					elseif k == "SetTextColor" or k == "SetVertexColor" then assert(type(a[1]) == "number" and a[3])
					elseif k == "SetPoint" then assert(type(a[1]) == "string") for _, x in ipairs(a) do assert(x == x) end
					elseif k == "SetFont" then assert(a[1]) end
				end
			end
			if plantilla == "BackdropTemplate" and (k == "SetBackdrop" or k == "SetBackdropColor" or k == "SetBackdropBorderColor") then return function() end end
			if k:match("^Set") or k:match("^Get") then error("método desconocido " .. k .. " en " .. tipo, 2) end
		end }
		setmetatable(o, mt)
		if nombre then E[nombre] = o end
		S.marcos[#S.marcos + 1] = o
		return o
	end
	S.objeto = objeto
	E.CreateFrame = objeto
	E.UIParent = objeto("Frame") E.UIParent.w, E.UIParent.h = 1366, 768
	E.Minimap = objeto("Minimap") E.Minimap.w, E.Minimap.h = 140, 140
	E.GameTooltip = objeto("GameTooltip")
	E.GameFontNormal = objeto("Font")
	E.ChatFontNormal = objeto("Font")
	E.SlashCmdList = {}
	E.hooksecurefunc = function(t, k, f) local v = t[k] t[k] = function(...) v(...) f(...) end end
	E.WorldMapFrame = objeto("Map") E.WorldMapFrame.visto = opc.mapa or false
	E.WorldMapFrame.ScrollContainer = { Child = objeto("Canvas") }
	E.WorldMapFrame.GetMapID = function() return S.mapa or 1411 end
	E.WorldMapFrame.OnMapChanged = function() end
	-- Personaje
	E.UnitClass = function() return yo.clase, yo.clase end
	E.UnitRace = function() return yo.raza, yo.raza end
	E.UnitFactionGroup = function() return yo.faccion end
	E.UnitLevel = function() return S.nivel end
	E.UnitXP = function() return S.xp end E.UnitXPMax = function() return 1000 end
	E.UnitGUID = function() return S.npc and ("Creature-0-1-2-3-" .. S.npc .. "-000") or nil end
	E.UnitPosition = function() if opc.secreto then return SEC, SEC, SEC, SEC end return S.pos[2], S.pos[3], 0, S.pos[1] end
	E.GetPlayerFacing = function() return 0.5 end
	E.UnitOnTaxi = function() return false end
	E.GetUnitSpeed = function() return 0, 7, 7, 4 end
	E.InCombatLockdown = function() return S.combate end
	E.IsInInstance = function() return false, "none" end
	E.IsShiftKeyDown = function() return false end
	E.GetMoney = function() return S.dinero end
	E.GetBindLocation = function() return S.hogar end
	E.GetRealZoneText = function() return S.zona end
	E.GetZoneText, E.GetSubZoneText, E.GetMinimapZoneText = E.GetRealZoneText, E.GetRealZoneText, E.GetRealZoneText
	E.GetBuildInfo = function() return "1.60.1", "71619" end
	E.IsPlayerSpell = function(h) return S.conoce[h] or false end
	E.C_Container = { GetItemCooldown = function() if S.piedra > S.t then return S.piedra - 3600, 3600, 1 end return 0, 0, 1 end }
	E.C_Item = { GetItemCount = function(i) return S.items[i] or 0 end, IsEquippedItem = function(i) return S.equipo[i] or false end, GetItemNameByID = function() return nil end }
	E.C_Spell = { GetSpellName = function(h) return "H" .. h end, GetSpellTexture = function() return 1 end }
	E.C_AddOns = { GetAddOnMetadata = function(_, campo) for l in io.lines(RAIZ .. "LeveOever.toc") do local v = l:match("^## " .. campo .. ": (.+)") if v then return v end end end }
	E.C_QuestLog = {
		IsQuestFlaggedCompleted = function(q) return S.entregada[q] or false end,
		IsOnQuest = function(q) return S.enDiario[q] or false end,
		IsFailed = function() return false end,
		GetTitleForQuestID = function() return nil end,
		RequestLoadQuestByID = function() end,
		GetMaxNumQuestsCanAccept = function() return 25 end,
		GetNumQuestLogEntries = function() local n = 0 for _ in pairs(S.enDiario) do n = n + 1 end return n, n end,
		GetInfo = function(i) local n = 0 for q in pairs(S.enDiario) do n = n + 1 if n == i then return { questID = q, isHeader = false } end end end,
		ReadyForTurnIn = function(q) return S.lista(q) end,
		IsComplete = function(q) return S.lista(q) end,
		GetQuestObjectives = function(q)
			local t = {}
			for i, o in ipairs(S.obj[q] or {}) do t[i] = { text = "x", type = "monster", finished = o.n >= o.max, numFulfilled = o.n, numRequired = o.max } end
			return t
		end,
	}
	S.lista = function(q) if not S.enDiario[q] then return false end for _, o in ipairs(S.obj[q] or {}) do if o.n < o.max then return false end end return true end
	E.CreateVector2D = function(x, y) return { x = x, y = y, GetXY = function(s) return s.x, s.y end } end
	E.UiMapPoint = { CreateFromCoordinates = function(m, x, y) S.marca = { m, x, y } return S.marca end }
	E.C_Map = {
		GetWorldPosFromMapPos = function(m, v) local r = MAPAS[m] if r then return r[1], E.CreateVector2D(r[2] - v.y * (r[2] - r[3]), r[4] - v.x * (r[4] - r[5])) end local k = S.mapas[m] or { 1, 0, 0 } return k[1], E.CreateVector2D(k[2] + 2000 - v.y * 4000, k[3] + 3000 - v.x * 6000) end,
		GetMapPosFromWorldPos = function(c, v, m) local r = MAPAS[m] if r then if r[1] ~= c then return nil end return m, E.CreateVector2D((r[4] - v.y) / (r[4] - r[5]), (r[2] - v.x) / (r[2] - r[3])) end local k = S.mapas[m] or { 1, 0, 0 } if k[1] ~= c then return nil end return m, E.CreateVector2D((k[3] + 3000 - v.y) / 6000, (k[2] + 2000 - v.x) / 4000) end,
		GetBestMapForUnit = function() return S.mapa or 1411 end,
		GetAreaInfo = function(a) return idioma:sub(1, 2) == "es" and "Área " .. a or "Area " .. a end,
		GetMapInfo = function(m) return { name = "Mapa " .. m } end,
		SetUserWaypoint = function() end, CanSetUserWaypointOnMap = function() return true end,
	}
	S.E = E
	J.textos = {}
	-- Carga en el orden del .toc
	local LF = {}
	for l in io.lines(RAIZ .. "LeveOever.toc") do
		l = l:gsub("%s+$", "")
		if l ~= "" and l:sub(1, 1) ~= "#" then
			local fn = assert(loadfile(RAIZ .. l:gsub("\\", "/")))
			setfenv(fn, E)
			fn("LeveOever", LF)
		end
	end
	S.LF = LF
	local suma = {}
	local function m(c, n, o, id) if id and id > 0 then local s = suma[id] or { c, 0, 0, 0 } s[2], s[3], s[4] = s[2] + n, s[3] + o, s[4] + 1 suma[id] = s end end
	for _, v in ipairs(LF.Vuelos) do m(v[2], v[3], v[4], v[5]) end
	for _, v in ipairs(LF.Posadas) do m(v.c, v.n, v.o, v.m) end
	S.mapas = {}
	for id, s in pairs(suma) do S.mapas[id] = { s[1], s[2] / s[4], s[3] / s[4] } end
	function S.pasa(s)
		S.t = S.t + s
		local v = S.timers S.timers = {}
		for _, x in ipairs(v) do if x[1] <= S.t then x[2]() if x[3] then x[1] = S.t + x[3] table.insert(S.timers, x) end else table.insert(S.timers, x) end end
	end
	function S.evento(ev, ...) if S.eventos.guiones.OnEvent then pcall(S.eventos.guiones.OnEvent, S.eventos, ev, ...) end end
	function S.arranca() S.evento("PLAYER_LOGIN") S.pasa(2) end
	return S
end
return J
