-- LeveOever. Licencia GPL-3.0. Ver LICENCIA.txt y CREDITOS.txt.
-- Botón de encendido y apagado del minimapa. Está hecho para que MinimapButtonButton (y parecidos) lo recojan solos:
-- es hijo del minimapa, su nombre acaba en "MinimapButton" y existe antes de que entres al mundo.
local _, LF = ...
local C, L, P = LF.C, LF.L, LF.P
local B = {}
LF.Boton = B
local b = CreateFrame("Button", "LeveOeverMinimapButton", Minimap)
b:SetSize(31, 31)
b:SetFrameStrata("MEDIUM")
b:SetFrameLevel(8)
b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
b:RegisterForDrag("LeftButton")
b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
b.fondo = b:CreateTexture(nil, "BACKGROUND")
b.fondo:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
b.fondo:SetSize(20, 20) b.fondo:SetPoint("TOPLEFT", 7, -5)
b.icon = b:CreateTexture(nil, "ARTWORK")
b.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
b.icon:SetSize(17, 17) b.icon:SetPoint("TOPLEFT", 7, -6)
b.aro = b:CreateTexture(nil, "OVERLAY")
b.aro:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
b.aro:SetSize(53, 53) b.aro:SetPoint("TOPLEFT")

-- Mientras esté en el minimapa se coloca en su borde. Si otro addon lo recogió, no se mueve.
local function coloca()
	if b:GetParent() ~= Minimap then return end
	local g = math.rad(LF.db and LF.db.angulo or 230)
	local r = (Minimap:GetWidth() or 140) / 2 + 5
	b:ClearAllPoints()
	b:SetPoint("CENTER", Minimap, "CENTER", math.cos(g) * r, math.sin(g) * r)
end
B.Coloca = coloca
coloca()

b:SetScript("OnDragStart", function()
	if b:GetParent() ~= Minimap then return end
	b:SetScript("OnUpdate", function()
		local mx, my = Minimap:GetCenter()
		local x, y = GetCursorPosition()
		local e = Minimap:GetEffectiveScale()
		if not (mx and x and e and e > 0) then return end
		if LF.db then LF.db.angulo = math.deg(math.atan2(y / e - my, x / e - mx)) % 360 end
		coloca()
	end)
end)
b:SetScript("OnDragStop", function() b:SetScript("OnUpdate", nil) end)

function B.Inicia() coloca() B.Pinta() end
function B.Pinta()
	local si = LF.char and LF.char.activo
	b.icon:SetDesaturated(not si)
	b.icon:SetAlpha(si and 1 or 0.6)
end
function B.Cambia(si)
	if not LF.char then return end
	if si == nil then si = not LF.char.activo end
	LF.char.activo = si
	if si then
		LF.F.Recalcula()
		LF.R.Refresca()
		LF.U.Muestra(true)
	else
		LF.U.Ve()
	end
	B.Pinta()
	LF.Mapa.Pinta() LF.Aviso.Pinta() LF.Tal.Dibuja()
	LF.Dice(si and L["LeveOever is on."] or L["LeveOever is off."])
end
local function ayuda(quien)
	local si = LF.char and LF.char.activo
	GameTooltip:SetOwner(quien, "ANCHOR_LEFT")
	GameTooltip:SetText("LeveOever", P.ORO[1], P.ORO[2], P.ORO[3], 1, true)
	GameTooltip:AddLine(si and L["LeveOever is on."] or L["LeveOever is off."], 0.85, 0.84, 0.8, true)
	GameTooltip:AddLine(L["Click: turn on or off"], 0.6, 0.6, 0.58, true)
	GameTooltip:AddLine(L["Right-click: setup"], 0.6, 0.6, 0.58, true)
	if b:GetParent() == Minimap then GameTooltip:AddLine(L["Drag to move it around the minimap"], 0.6, 0.6, 0.58, true) end
	GameTooltip:Show()
end
local function clic(cual)
	if not LF.char then return end
	if cual == "RightButton" then LF.Asis.Abre() else B.Cambia() end
end
b:SetScript("OnClick", function(_, cual) LF.Seguro(clic, cual) end)
b:SetScript("OnEnter", function() LF.Seguro(ayuda, b) end)
b:SetScript("OnLeave", function() GameTooltip:Hide() end)
-- También en el menú de addons del propio juego
function LeveOever_Compartimento(_, cual) LF.Seguro(clic, type(cual) == "string" and cual or "LeftButton") end
