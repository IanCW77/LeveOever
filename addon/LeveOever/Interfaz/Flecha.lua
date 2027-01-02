-- La flecha: apunta al siguiente sitio y dice cómo llegar. El botón de la piedra de hogar es del juego (seguro) y lo pulsas tú.
local _, LF = ...
local C, L, P, V = LF.C, LF.L, LF.P, LF.V
local F = {}
LF.F = F

local f, boton
local plan, destino, meta, siguientePlan = nil, nil, nil, 0
local vista -- uno de los que buscas está en pantalla

local function minutos(s)
	if s >= 60 then return L["%d min"]:format(math.floor(s / 60 + 0.5)) end
	return L["%d s"]:format(math.floor(s))
end

local function crea()
	f = CreateFrame("Frame", "LeveOeverFlecha", UIParent)
	f:SetSize(260, 120)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function() if IsShiftKeyDown() then f:StartMoving() end end)
	f:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		LF.db.pos.flecha = { f:GetLeft(), f:GetTop() }
	end)
	local p = LF.db.pos.flecha
	if p then f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", p[1], p[2]) else f:SetPoint("TOP", UIParent, "TOP", 0, -110) end
	f.img = f:CreateTexture(nil, "ARTWORK")
	f.img:SetTexture("Interface\\AddOns\\" .. LF.nombre .. "\\Medios\\flecha")
	f.img:SetSize(56, 56)
	f.img:SetPoint("TOP")
	f.dist = P.Texto(f, 13, P.CLARO, 260)
	f.dist:SetPoint("TOP", f.img, "BOTTOM", 0, -2)
	f.dist:SetJustifyH("CENTER")
	f.que = P.Texto(f, 12, P.ORO, 260)
	f.que:SetPoint("TOP", f.dist, "BOTTOM", 0, -2)
	f.que:SetJustifyH("CENTER")

	-- Botón seguro: usar la piedra de hogar solo ocurre con tu clic. Va suelto para no bloquear otras ventanas en combate.
	boton = CreateFrame("Button", "LeveOeverPiedra", UIParent, "SecureActionButtonTemplate")
	boton:SetSize(40, 40)
	boton:SetPoint("TOP", UIParent, "TOP", 0, -240)
	boton:RegisterForClicks("AnyUp", "AnyDown")
	boton:SetAttribute("type", "item")
	boton:SetAttribute("item", "item:" .. C.PIEDRA)
	boton.icono = boton:CreateTexture(nil, "ARTWORK")
	boton.icono:SetAllPoints()
	boton.icono:SetTexture("Interface\\Icons\\INV_Misc_Rune_01")
	boton.t = P.Texto(boton, 11, P.ORO)
	boton.t:SetPoint("TOP", boton, "BOTTOM", 0, -2)
	boton.t:SetText(L["Use hearthstone"])
	boton:Hide()
end

local MUELLE = { boat = "Walk to the boat", zeppelin = "Walk to the zeppelin", tram = "Walk to the tram", airship = "Walk to the airship", portal = "Walk to the portal" }

local function calcula()
	destino, meta = LF.R.Destino()
	plan = destino and V.Hacia(destino) or nil
	local antes = F.plan and F.plan.piedra
	F.plan = plan
	if antes ~= (plan and plan.piedra) then LF.U.Pinta() end
	-- Buscando enemigos u objetos se mira más a menudo: al llegar a un punto la flecha pasa al siguiente.
	local campo = meta and LF.Z.EsCampo(meta)
	vista = campo and LF.Z.ALaVista(meta) or nil
	siguientePlan = GetTime() + (campo and 1 or 3)
end

-- Primer tramo que toca ahora, con su texto.
local function ahora()
	if not (plan and plan.tramos) then return nil end
	local t = plan.tramos
	local a, sig = t[1], t[2]
	if a.modo == "piedra" then return a, L["Use your hearthstone now: saves about %d min"]:format(math.floor(plan.ahorro / 60 + 0.5)) end
	local c, n, o = C.Donde()
	if a.modo == "andar" and sig and c and V.Dist(c, n, o, a.c, a.n, a.o) < 12 and sig.modo ~= "andar" then a = sig sig = t[3] end
	if a.modo == "andar" then
		if not sig then return a, meta and (LF.R.Texto(meta)) or "" end
		if sig.modo == "vuelo" then return a, L["Walk to the flight master"] end
		return a, L[MUELLE[sig.modo] or "Another zone or continent"]
	end
	if a.modo == "vuelo" then
		local fin = a
		for _, x in ipairs(t) do if x.modo == "vuelo" then fin = x elseif fin ~= a then break end end
		return a, L["Take the flight"] .. ": " .. (C.NombreMapa(fin.m) or "")
	end
	return a, (a.area and a.area > 0 and C.NombreArea(a.area) or C.NombreMapa(a.m) or "")
end

function F.Piedra(ver)
	if not boton or C.EnCombate() then return end
	boton:SetShown(ver and true or false)
end

local acum = 0
local function pinta(_, dt)
	acum = acum + dt
	if acum < 0.04 then return end
	acum = 0
	if GetTime() >= siguientePlan then calcula() end
	local quiere = LF.char.activo and LF.char.flecha ~= false and destino and not C.EnVuelo()
	if not quiere then
		f.img:Hide() f.dist:SetText("") f.que:SetText("")
		F.Piedra(false)
		return
	end
	local a, texto = ahora()
	if not a then
		f.img:Hide()
		f.dist:SetText("")
		f.que:SetText(L["Another zone or continent"])
		F.Piedra(false)
		return
	end
	F.Piedra(a.modo == "piedra")
	f.que:SetText(texto or "")
	if vista then
		-- El juego no dice dónde está, solo que lo ves: mejor sin flecha que con una que mira a otro lado.
		f.img:Hide()
		f.dist:SetText(L["In sight: %s"]:format(LF.N("npc", vista)))
		return
	end
	local c, n, o = C.Donde()
	if a.modo == "piedra" or not c or c ~= a.c then
		f.img:Hide()
		f.dist:SetText("")
		return
	end
	local d, rodeo = V.Dist(c, n, o, a.c, a.n, a.o), 1.3
	local hn, ho = a.n, a.o
	if a.modo == "andar" then
		local x, y, faltan = LF.K.Punto(c, n, o, a)
		if x then hn, ho, d, rodeo = x, y, faltan, 1 end
	end
	local mira = C.Mira()
	if mira then
		local giro = math.atan2(ho - o, hn - n) - mira
		f.img:Show()
		f.img:SetRotation(giro)
		local bien = (1 + math.cos(giro)) / 2
		f.img:SetVertexColor(0.95 - 0.5 * bien, 0.35 + 0.45 * bien, 0.25)
	else
		f.img:Hide()
	end
	f.dist:SetText(L["%d yd"]:format(d) .. "  " .. minutos(d * rodeo / C.Velocidad()))
end

function F.Recalcula() siguientePlan = 0 end
function F.Inicia()
	crea()
	local err
	f:SetScript("OnUpdate", function(s, dt)
		if err and GetTime() < err then return end
		local ok = LF.Seguro(pinta, s, dt)
		err = not ok and GetTime() + 5 or nil
	end)
	LF.Cuando("RUTA", function() siguientePlan = 0 end)
	LF.Al("PLAYER_REGEN_ENABLED", function() siguientePlan = 0 end)
end
