-- Marcas en el mapa del mundo: las metas del paso actual (y la posada si toca cambiar la piedra) y los próximos puntos.
local _, LF = ...
local C, G, L, P, R = LF.C, LF.G, LF.L, LF.P, LF.R
local M = {}
LF.Mapa = M
local lienzo
local marcas = {}
local ICONO = { sethome = "Interface\\Icons\\INV_Misc_Rune_01", getfp = "Interface\\Icons\\Ability_Mount_Wyvern_01", train = "Interface\\Icons\\INV_Misc_Book_09",
	accept = "Interface\\GossipFrame\\AvailableQuestIcon", turnin = "Interface\\GossipFrame\\ActiveQuestIcon", vendor = "Interface\\Icons\\INV_Misc_Coin_01" }

local function marca(i)
	local b = marcas[i]
	if b then return b end
	b = CreateFrame("Frame", nil, lienzo)
	b:SetSize(22, 22)
	b:SetFrameStrata("HIGH")
	b.borde = b:CreateTexture(nil, "BACKGROUND")
	b.borde:SetTexture(P.BLANCO)
	b.borde:SetAllPoints()
	b.icono = b:CreateTexture(nil, "ARTWORK")
	b.icono:SetPoint("TOPLEFT", 2, -2)
	b.icono:SetPoint("BOTTOMRIGHT", -2, 2)
	b.t = P.Texto(b, 12, { 0.1, 0.08, 0.04 })
	b.t:SetShadowColor(0, 0, 0, 0)
	b.t:SetPoint("CENTER")
	b:EnableMouse(true)
	b:SetScript("OnEnter", function()
		if not b.texto then return end
		GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
		GameTooltip:SetText(b.texto, 1, 0.82, 0.3, 1, true)
		if b.detalle then GameTooltip:AddLine(b.detalle, 0.8, 0.8, 0.8, true) end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	marcas[i] = b
	return b
end

local function pon(i, x, y, icono, numero, texto, detalle)
	local b = marca(i)
	local esc = lienzo:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local s = esc > 0 and 1 / esc or 1
	b:SetScale(s)
	b:ClearAllPoints()
	b:SetPoint("CENTER", lienzo, "TOPLEFT", x / 100 * lienzo:GetWidth() / s, -y / 100 * lienzo:GetHeight() / s)
	b.icono:SetShown(icono ~= nil)
	if icono then b.icono:SetTexture(icono) end
	b.borde:SetVertexColor(P.ORO[1], P.ORO[2], P.ORO[3], numero and 0.75 or 1)
	b.t:SetText(numero or "")
	b.texto, b.detalle = texto, detalle
	b:Show()
end

function M.Pinta()
	if not lienzo then return end
	for _, b in ipairs(marcas) do b:Hide() end
	if not WorldMapFrame:IsShown() or not R.paso or R.SinRuta() then return end
	local mapa = WorldMapFrame:GetMapID()
	if not mapa then return end
	local i = 0
	local c, n, o = C.Donde()
	for _, m in ipairs(R.paso.metas) do
		if R.Estado(m, R.paso) == "falta" then
			local p
			if c then local _, q = R.Lejos(m, c, n, o) p = q end
			p = p or m.pos or (m.cand and m.cand[1])
			local x, y
			if p then x, y = G.EnMapa(p, mapa) end
			if x and x >= 0 and x <= 100 and y >= 0 and y <= 100 then
				i = i + 1
				pon(i, x, y, ICONO[m.tipo] or "Interface\\Icons\\Ability_Hunter_SniperShot", nil, R.Texto(m))
			end
		end
	end
	for _, m in ipairs(LF.Z.EnMapa(mapa)) do
		i = i + 1
		local t, d = R.Texto(m)
		pon(i, m.x, m.y, ICONO.accept, nil, t, (d and d .. ", " or "") .. L["quest level %d"]:format(m.lv) .. (m.fuera and "\n" .. L["Done in another zone"] or ""))
	end
	for k, p in ipairs(R.Proximos(6)) do
		local x, y = C.MundoAMapa(p.c, p.n, p.o, mapa)
		if x and x >= 0 and x <= 100 and y >= 0 and y <= 100 then
			i = i + 1
			pon(i, x, y, p.ligar and ICONO.sethome or nil, not p.ligar and tostring(k + 1) or nil, L["Next point: %s"]:format(k + 1))
		end
	end
end

-- Pone el punto de seguimiento del propio juego en una meta.
function M.Marca(m)
	local c, n, o = C.Donde()
	local p = m.pos
	if c then local _, q = R.Lejos(m, c, n, o) p = q or p end
	if not p or not (C_Map and C_Map.SetUserWaypoint and UiMapPoint) then return end
	local mapa = p.m or C.MapaJugador()
	local x, y = G.EnMapa(p, mapa)
	if x and (not C_Map.CanSetUserWaypointOnMap or C.Llama(C_Map.CanSetUserWaypointOnMap, mapa)) then
		C.Llama(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(mapa, x / 100, y / 100))
		LF.Dice(L["Marked on your map."])
	end
end

function M.Inicia()
	local W = WorldMapFrame
	if not (W and W.ScrollContainer and W.ScrollContainer.Child) then return end
	lienzo = W.ScrollContainer.Child
	local function pronto() C_Timer.After(0.05, function() LF.Seguro(M.Pinta) end) end
	W:HookScript("OnShow", pronto)
	if W.OnMapChanged then hooksecurefunc(W, "OnMapChanged", pronto) end
	if W.OnCanvasScaleChanged then hooksecurefunc(W, "OnCanvasScaleChanged", pronto) end
	LF.Cuando("RUTA", M.Pinta)
end
