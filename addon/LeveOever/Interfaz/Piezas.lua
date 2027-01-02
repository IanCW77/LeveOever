-- Piezas visuales comunes: ventana, botón, opción y texto.
local _, LF = ...
local P = {}
LF.P = P
local BLANCO = "Interface\\Buttons\\WHITE8X8"
P.ORO = { 0.91, 0.72, 0.29 }
P.CLARO = { 0.93, 0.91, 0.86 }
P.TENUE = { 0.62, 0.61, 0.58 }
P.VERDE = { 0.49, 0.78, 0.45 }
P.AVISO = { 0.95, 0.55, 0.35 }

function P.Texto(padre, tam, color, ancho)
	local t = padre:CreateFontString(nil, "OVERLAY")
	local fuente = GameFontNormal and GameFontNormal:GetFont() or STANDARD_TEXT_FONT
	t:SetFont(fuente, tam or 12, "")
	t:SetShadowOffset(1, -1)
	t:SetShadowColor(0, 0, 0, 0.8)
	t:SetTextColor(unpack(color or P.CLARO))
	t:SetJustifyH("LEFT")
	t:SetJustifyV("TOP")
	if ancho then t:SetWidth(ancho) t:SetWordWrap(true) end
	return t
end

function P.Fondo(f, alfa)
	f:SetBackdrop({ bgFile = BLANCO, edgeFile = BLANCO, edgeSize = 1 })
	f:SetBackdropColor(0.07, 0.07, 0.08, alfa or 0.9)
	f:SetBackdropBorderColor(0.3, 0.27, 0.2, 1)
end

function P.Ventana(nombre, ancho, alto, titulo, clavePos)
	local f = CreateFrame("Frame", nombre, UIParent, "BackdropTemplate")
	f:SetSize(ancho, alto)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	P.Fondo(f)
	local cab = CreateFrame("Frame", nil, f)
	cab:SetPoint("TOPLEFT") cab:SetPoint("TOPRIGHT") cab:SetHeight(26)
	cab:EnableMouse(true)
	cab:RegisterForDrag("LeftButton")
	f.Arrastra = function() f:StartMoving() end
	cab:SetScript("OnDragStart", f.Arrastra)
	cab:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		local x, y = f:GetLeft(), f:GetTop()
		if clavePos and x and y then LF.db.pos[clavePos] = { x, y } end
	end)
	f.cab = cab
	f.titulo = P.Texto(cab, 13, P.ORO)
	f.titulo:SetPoint("TOPLEFT", 10, -6)
	f.titulo:SetWidth(ancho - 40)
	f.titulo:SetWordWrap(true)
	-- Un título largo pasa a otra línea y la cabecera crece con él. Devuelve su alto.
	function f:Titula(texto)
		self.titulo:SetText(texto or "")
		local alto = math.max(26, math.ceil(self.titulo:GetStringHeight()) + 12)
		cab:SetHeight(alto)
		return alto
	end
	f:Titula(titulo)
	local x = CreateFrame("Button", nil, cab)
	x:SetSize(20, 20)
	x:SetPoint("TOPRIGHT", -4, -3)
	x.t = P.Texto(x, 14, P.TENUE)
	x.t:SetPoint("CENTER")
	x.t:SetText("x")
	x:SetScript("OnEnter", function() x.t:SetTextColor(unpack(P.CLARO)) end)
	x:SetScript("OnLeave", function() x.t:SetTextColor(unpack(P.TENUE)) end)
	x:SetScript("OnClick", function() f:Hide() if f.AlCerrar then f:AlCerrar() end end)
	f.cierra = x
	-- Donde la dejaste; si nunca la moviste, junto a otra ventana (ancla = { ventana, punto, punto de ella, dx, dy }) o en su sitio.
	function f:Coloca(punto, dx, dy, ancla)
		self:ClearAllPoints()
		local p = clavePos and LF.db.pos[clavePos]
		if p then self:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", p[1], p[2])
		elseif ancla then self:SetPoint(ancla[2], ancla[1], ancla[3], ancla[4], ancla[5])
		else self:SetPoint(punto, UIParent, punto, dx, dy) end
	end
	return f
end

function P.Boton(padre, texto, ancho, fn)
	local b = CreateFrame("Button", nil, padre, "BackdropTemplate")
	b:SetSize(ancho, 22)
	b:SetBackdrop({ bgFile = BLANCO, edgeFile = BLANCO, edgeSize = 1 })
	b.t = P.Texto(b, 12, P.CLARO)
	b.t:SetPoint("CENTER")
	b.t:SetText(texto)
	local function pinta(encima)
		if b.fuerte then
			b:SetBackdropColor(P.ORO[1], P.ORO[2], P.ORO[3], encima and 1 or 0.85)
			b.t:SetTextColor(0.1, 0.08, 0.04) b.t:SetShadowColor(0, 0, 0, 0)
		else
			b:SetBackdropColor(0.18, 0.17, 0.16, encima and 1 or 0.85)
		end
		b:SetBackdropBorderColor(0.35, 0.31, 0.22, 1)
	end
	b.Pinta = pinta
	b:SetScript("OnEnter", function() pinta(true) end)
	b:SetScript("OnLeave", function() pinta(false) end)
	b:SetScript("OnClick", function() LF.Seguro(fn, b) end)
	pinta(false)
	return b
end

-- Opción con título y una línea debajo. tipo: "una" (redonda) o "casilla".
function P.Opcion(padre, ancho, titulo, detalle, fn)
	local b = CreateFrame("Button", nil, padre)
	b.caja = b:CreateTexture(nil, "ARTWORK")
	b.caja:SetTexture(BLANCO)
	b.caja:SetSize(14, 14)
	b.caja:SetPoint("TOPLEFT", 0, -2)
	b.caja:SetVertexColor(0.3, 0.27, 0.2)
	b.marca = b:CreateTexture(nil, "OVERLAY")
	b.marca:SetTexture(BLANCO)
	b.marca:SetSize(8, 8)
	b.marca:SetPoint("CENTER", b.caja, "CENTER")
	b.marca:SetVertexColor(unpack(P.ORO))
	b.t = P.Texto(b, 12, P.CLARO, ancho - 22)
	b.t:SetPoint("TOPLEFT", 22, -2)
	b.t:SetText(titulo)
	local alto = b.t:GetStringHeight() + 4
	if detalle then
		b.d = P.Texto(b, 11, P.TENUE, ancho - 22)
		b.d:SetPoint("TOPLEFT", b.t, "BOTTOMLEFT", 0, -1)
		b.d:SetText(detalle)
		alto = alto + b.d:GetStringHeight() + 2
	end
	b:SetSize(ancho, math.max(18, alto))
	function b:Pon(si) self.si = si and true or false self.marca:SetShown(self.si) end
	b:Pon(false)
	b:SetScript("OnClick", function() LF.Seguro(fn, b) end)
	return b
end
P.BLANCO = BLANCO
