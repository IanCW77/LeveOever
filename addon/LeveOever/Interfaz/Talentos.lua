-- Ventana del plan de talentos y marcas sobre el árbol del juego. Solo señala: los puntos los pones tú.
local _, LF = ...
local C, L, P, T = LF.C, LF.L, LF.P, LF.Tal
local f
local filas = {}
local ANCHO = 300

local function fila(i)
	local b = filas[i]
	if b then return b end
	b = CreateFrame("Frame", nil, f)
	b:SetSize(ANCHO - 20, 24)
	b.i = b:CreateTexture(nil, "ARTWORK")
	b.i:SetSize(20, 20)
	b.i:SetPoint("LEFT")
	b.t = P.Texto(b, 12, P.CLARO, ANCHO - 60)
	b.t:SetPoint("LEFT", 28, 0)
	b:EnableMouse(true)
	b:SetScript("OnEnter", function()
		if b.h and b.h > 0 then
			GameTooltip:SetOwner(b, "ANCHOR_LEFT")
			if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(b.h) end
			GameTooltip:Show()
		end
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	filas[i] = b
	return b
end

local function crea()
	f = P.Ventana("LeveOeverTalentos", ANCHO, 380, LF.titulo .. ": " .. L["Talents"], "talentos")
	f.res = P.Texto(f, 11, P.TENUE, ANCHO - 20)
	f.est = P.Texto(f, 12, P.AVISO, ANCHO - 20)
	f.cambia = P.Boton(f, L["Setup"], 80, function() LF.Asis.Abre() end)
	f.cambia:SetPoint("BOTTOMLEFT", 10, 8)
	f:Hide()
end

function T.Pinta()
	if not f or not f:IsShown() then return end
	for _, b in ipairs(filas) do b:Hide() end
	local e = T.Estado()
	if not e then return end
	local cab = f:Titula(L["Talents"] .. ": " .. T.NombreRama(e.plan))
	f.res:ClearAllPoints()
	f.res:SetPoint("TOPLEFT", 10, -cab - 2)
	f.res:SetText(T.Resumen(e.plan))
	local y = -cab - 6 - f.res:GetStringHeight()
	local av = {}
	if C.Nivel() < 10 then av[#av + 1] = L["Talents start at level 10."]
	elseif e.sinArbol then av[#av + 1] = L["The game has not loaded your talents yet."]
	else
		if e.libres > 0 then av[#av + 1] = L["Points to spend: %d"]:format(e.libres) .. ". " .. L["Open your talents: the gold ring marks the next one."] end
		if e.faltan > 0 then av[#av + 1] = L["Forever changed this talent tree: %d talents of the plan were not found."]:format(e.faltan) end
		if e.ajenos then av[#av + 1] = L["Your points do not match this plan. The rest of the plan still applies."] end
		if not e.siguiente then av[#av + 1] = L["Plan complete"] end
	end
	f.est:SetText(table.concat(av, "\n"))
	f.est:ClearAllPoints()
	f.est:SetPoint("TOPLEFT", 10, y)
	if #av > 0 then y = y - f.est:GetStringHeight() - 6 end
	-- Próximos talentos, juntando los rangos seguidos del mismo.
	local n, ant = 0, nil
	local function agrega(p, i)
		local nodo = e.mapa and e.mapa[p.k]
		if nodo and nodo.visto >= p.rango then return true end
		if e.mapa and not nodo then return true end
		if ant and ant.k == p.k then ant.hasta = p.rango return true end
		if n >= 9 then return false end
		n = n + 1
		ant = { k = p.k, desde = p.rango, hasta = p.rango, orden = i, b = fila(n), nodo = nodo }
		filas[n].dato = ant
		return true
	end
	for i, p in ipairs(e.lista) do if not agrega(p, i) then break end end
	local max = T.Datos().n
	for i = 1, n do
		local b = filas[i]
		local d = b.dato
		b.i:SetTexture(T.Icono(d.k, d.nodo))
		b.h = d.nodo and d.nodo.hechizo or max[d.k][2]
		b.t:SetText(("%s  %d/%d"):format(T.NombreTalento(d.k, d.nodo), d.hasta, d.nodo and d.nodo.max or max[d.k][6]))
		b.t:SetTextColor(unpack(e.siguiente and e.siguiente.k == d.k and (e.libres or 0) > 0 and P.ORO or P.CLARO))
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 10, y)
		b:Show()
		y = y - 25
	end
	f:SetHeight(-y + 40)
end
function T.Ventana()
	if not f then crea() end
	if not f:IsShown() then
		-- Al lado del panel, sin taparlo: a su izquierda y, si ahí no cabe, a su derecha.
		local p = LF.U.Marco()
		local ancla
		if p and p:IsShown() then
			ancla = (p:GetLeft() or 0) >= ANCHO + 8 and { p, "TOPRIGHT", "TOPLEFT", -8, 0 } or { p, "TOPLEFT", "TOPRIGHT", 8, 0 }
		end
		f:Coloca("CENTER", 360, 0, ancla)
	end
	f:SetShown(not f:IsShown())
	T.Pinta()
end

---------------------------------------------------------------- Marcas en el árbol del juego
local aros = {}
local puesto, pendiente = false, false
local tocados = setmetatable({}, { __mode = "k" })

local function arbol() return PlayerSpellsFrame and PlayerSpellsFrame.TalentsFrame end
local function aro(boton)
	local a = aros[boton]
	if a then return a end
	a = CreateFrame("Frame", nil, boton, "BackdropTemplate")
	a:SetPoint("TOPLEFT", -6, 6)
	a:SetPoint("BOTTOMRIGHT", 6, -6)
	a:SetFrameLevel(boton:GetFrameLevel() + 5)
	a.f = CreateFrame("Frame", nil, a, "BackdropTemplate")
	a.f:SetSize(22, 15)
	a.f:SetPoint("TOPRIGHT", 4, 4)
	a.f:SetBackdrop({ bgFile = P.BLANCO })
	a.f:SetBackdropColor(0.05, 0.05, 0.06, 0.9)
	a.t = P.Texto(a.f, 11, P.ORO)
	a.t:SetPoint("CENTER")
	aros[boton] = a
	return a
end
local dibujado
local function alEntrar(boton)
	local id = LF.char.activo and dibujado and boton.GetNodeID and boton:GetNodeID()
	local orden = id and dibujado.orden[id]
	if not orden or not GameTooltip or GameTooltip:GetOwner() ~= boton then return end
	local sig = dibujado.siguiente and dibujado.siguiente.nodo and dibujado.siguiente.nodo.id == id and dibujado.libres > 0
	GameTooltip:AddLine(sig and L["Leveo: take this one now"] or L["Leveo: point %d of the plan"]:format(orden), P.ORO[1], P.ORO[2], P.ORO[3])
	GameTooltip:Show()
end
function T.Dibuja()
	local a = arbol()
	if not a then return end
	for _, m in pairs(aros) do m:Hide() end
	if C.EnCombate() then pendiente = true return end
	pendiente = false
	if not LF.char.activo or not a:IsShown() or not a.EnumerateAllTalentButtons then return end
	if a.IsInspecting and a:IsInspecting() then return end
	local e = T.Estado()
	if not e or e.sinArbol then return end
	dibujado = e
	for boton in a:EnumerateAllTalentButtons() do
		local id = boton.GetNodeID and boton:GetNodeID()
		local orden = id and e.orden[id]
		if not tocados[boton] and boton.HookScript then
			tocados[boton] = true
			boton:HookScript("OnEnter", function(b) LF.Seguro(alEntrar, b) end)
		end
		if orden then
			local m = aro(boton)
			local sig = e.siguiente and e.siguiente.nodo and e.siguiente.nodo.id == id and e.libres > 0
			if sig then
				m:SetBackdrop({ edgeFile = P.BLANCO, edgeSize = 3 })
				m:SetBackdropBorderColor(P.ORO[1], P.ORO[2], P.ORO[3], 1)
			else
				m:SetBackdrop(nil)
			end
			m.t:SetText(orden)
			m:Show()
		end
	end
end
local function engancha()
	local a = arbol()
	if puesto or not a then return end
	puesto = true
	local function pronto() C_Timer.After(0.05, function() LF.Seguro(T.Dibuja) end) end
	a:HookScript("OnShow", pronto)
	if EventRegistry and EventRegistry.RegisterCallback then
		EventRegistry:RegisterCallback("TalentFrameBase.ButtonsUpdated", pronto, T)
		EventRegistry:RegisterCallback("TalentFrameBase.ConfigUpdated", pronto, T)
	end
	pronto()
end
LF.Al("ADDON_LOADED", function(_, n) if n == "Blizzard_PlayerSpells" then engancha() end end)
LF.Al("PLAYER_REGEN_ENABLED", function() if pendiente then T.Dibuja() end end)
LF.Cuando("TALENTOS", function() T.Pinta() T.Dibuja() end)
LF.Cuando("LISTO", engancha)
