-- Marcas en el mapa del mundo: las metas del paso actual (y la posada si toca cambiar la piedra) y los próximos puntos.
local _, LF = ...
local C, G, L, P, R = LF.C, LF.G, LF.L, LF.P, LF.R
local M = {}
LF.Mapa = M
local lienzo
local marcas = {}
local PUNTO = "Interface\\AddOns\\" .. LF.nombre .. "\\Medios\\punto"
local JUNTO = 13 -- píxeles: lo que quede más cerca se junta en una sola marca

-- Un número (el orden de la ruta) o un punto pequeño (misiones para recoger). Sin cajas: el mapa se tiene que ver.
local function marca(i)
	local b = marcas[i]
	if b then return b end
	b = CreateFrame("Frame", nil, lienzo)
	b:SetSize(14, 14)
	b:SetFrameStrata("HIGH")
	b.borde = b:CreateTexture(nil, "BACKGROUND")
	b.borde:SetTexture(PUNTO)
	b.borde:SetPoint("CENTER")
	b.borde:SetVertexColor(0, 0, 0, 0.7)
	b.punto = b:CreateTexture(nil, "ARTWORK")
	b.punto:SetTexture(PUNTO)
	b.punto:SetPoint("CENTER")
	b.t = P.Texto(b, 12, P.ORO)
	b.t:SetPoint("CENTER")
	b:EnableMouse(true)
	b:SetScript("OnEnter", function()
		GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
		for k, v in ipairs(b.lineas) do
			if k > 8 then GameTooltip:AddLine(L["and %d more"]:format(#b.lineas - 8), 0.6, 0.6, 0.6) break end
			if k == 1 then GameTooltip:SetText(v[1], 1, 0.82, 0.3, 1, true) else GameTooltip:AddLine(v[1], 1, 0.82, 0.3, true) end
			if v[2] then GameTooltip:AddLine(v[2], 0.8, 0.8, 0.8, true) end
		end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	marcas[i] = b
	return b
end

local function pon(i, v)
	local b = marca(i)
	local esc = lienzo:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local s = esc > 0 and 1 / esc or 1
	b:SetScale(s)
	b:ClearAllPoints()
	b:SetPoint("CENTER", lienzo, "TOPLEFT", v.x / 100 * lienzo:GetWidth() / s, -v.y / 100 * lienzo:GetHeight() / s)
	b.lineas = v.lineas
	b.punto:SetShown(not v.numero)
	b.borde:SetShown(not v.numero)
	if v.numero then
		-- El paso de ahora, grande y dorado; los siguientes, más apagados.
		local fuente = b.t:GetFont()
		b.t:SetFont(fuente, v.numero == 1 and 15 or 12, "OUTLINE")
		local c = v.numero == 1 and P.ORO or P.CLARO
		b.t:SetTextColor(c[1], c[2], c[3], v.numero == 1 and 1 or math.max(0.55, 1 - v.numero * 0.07))
		b.t:SetText(tostring(v.numero))
	else
		local t = #v.lineas > 1 and 7 or 5
		b.punto:SetSize(t, t)
		b.borde:SetSize(t + 2, t + 2)
		b.punto:SetVertexColor(P.ORO[1], P.ORO[2], P.ORO[3], v.fuera and 0.4 or 0.9)
		b.t:SetText("")
	end
	b:Show()
end

function M.Pinta()
	if not lienzo then return end
	for _, b in ipairs(marcas) do b:Hide() end
	if not LF.char.activo or not WorldMapFrame:IsShown() or not R.paso or R.SinRuta() then return end
	local mapa = WorldMapFrame:GetMapID()
	if not mapa then return end
	local esc = lienzo:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local ancho, alto = lienzo:GetWidth() * esc / 100, lienzo:GetHeight() * esc / 100
	local lista = {}
	-- Los números entran primero, así que un punto pegado a un número se suma a él.
	local function mete(x, y, numero, texto, detalle, fuera)
		if not x or x < 0 or x > 100 or y < 0 or y > 100 then return end
		for _, v in ipairs(lista) do
			if ((v.x - x) * ancho) ^ 2 + ((v.y - y) * alto) ^ 2 < JUNTO * JUNTO then
				v.lineas[#v.lineas + 1] = { texto, detalle }
				v.fuera = v.fuera and fuera
				return
			end
		end
		lista[#lista + 1] = { x = x, y = y, numero = numero, fuera = fuera, lineas = { { texto, detalle } } }
	end
	local c, n, o = C.Donde()
	for _, m in ipairs(R.paso.metas) do
		if R.Estado(m, R.paso) == "falta" then
			local p
			if c then local _, q = R.Lejos(m, c, n, o) p = q end
			p = p or m.pos or (m.cand and m.cand[1])
			local x, y
			if p then x, y = G.EnMapa(p, mapa) end
			mete(x, y, 1, R.Texto(m))
		end
	end
	for k, p in ipairs(R.Proximos(6)) do
		local x, y = C.MundoAMapa(p.c, p.n, p.o, mapa)
		mete(x, y, k + 1, (k + 1) .. ". " .. (LF.T(p.t) or L["Next point"]), p.ligar and L["Set your hearthstone here"] or nil)
	end
	for _, m in ipairs(LF.Z.EnMapa(mapa)) do
		local t, d = R.Texto(m)
		mete(m.x, m.y, nil, t, (d and d .. ", " or "") .. L["quest level %d"]:format(m.lv) .. (m.fuera and ". " .. L["Done in another zone"] or ""), m.fuera)
	end
	for i, v in ipairs(lista) do pon(i, v) end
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
