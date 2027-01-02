-- El aviso de área: qué hechizo toca, cuántos llevas encima y cuántos aguantas. Pequeño, sin caja y solo cuando sirve.
-- Tu vida es un dato secreto: el addon nunca la conoce, pero el juego deja pintarla en una barra y usarla como opacidad.
local _, LF = ...
local C, L, P, A = LF.C, LF.L, LF.P, LF.A
local W = {}
LF.Aviso = W
local f
local ROJO = { 0.95, 0.32, 0.26 }
local TIRA = { "nova", "trasl", "cono", "barrera", "bloque", "frio" }

local function pinta(t, k)
	local id = A.Id(k)
	t:SetTexture(id and C.Llama(C_Spell and C_Spell.GetSpellTexture, id) or "Interface\\Icons\\INV_Misc_QuestionMark")
	t:SetTexCoord(0.08, 0.92, 0.08, 0.92)
end
local function icono(padre, tam)
	local b = CreateFrame("Frame", nil, padre)
	b:SetSize(tam, tam)
	b.borde = b:CreateTexture(nil, "BACKGROUND")
	b.borde:SetTexture(P.BLANCO)
	b.borde:SetPoint("TOPLEFT", -1, 1)
	b.borde:SetPoint("BOTTOMRIGHT", 1, -1)
	b.borde:SetVertexColor(0, 0, 0, 0.8)
	b.i = b:CreateTexture(nil, "ARTWORK")
	b.i:SetAllPoints()
	return b
end

-- Curva que el juego evalúa con tu porcentaje: 1 por debajo del corte y 0 por encima. El addon no ve el resultado.
local function curva(corte)
	if not (C_CurveUtil and C_CurveUtil.CreateCurve) then return nil end
	local c = C.Llama(C_CurveUtil.CreateCurve)
	if not c then return nil end
	local ok = pcall(function() c:AddPoint(0, 1) c:AddPoint(corte, 1) c:AddPoint(corte + 0.05, 0) c:AddPoint(1, 0) end)
	return ok and c or nil
end
local vidaBaja, manaBajo

local function crea()
	f = CreateFrame("Frame", "LeveOeverAviso", UIParent)
	f:SetSize(230, 132)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function() if IsShiftKeyDown() then f:StartMoving() end end)
	f:SetScript("OnDragStop", function() f:StopMovingOrSizing() LF.db.pos.aviso = { f:GetLeft(), f:GetTop() } end)
	local p = LF.db.pos.aviso
	if p then f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", p[1], p[2]) else f:SetPoint("CENTER", UIParent, "CENTER", 0, -170) end

	f.toca = icono(f, 50)
	f.toca:SetPoint("TOP", 0, -4)
	f.toca.tecla = P.Texto(f.toca, 13, P.CLARO)
	f.toca.tecla:SetPoint("TOPRIGHT", -2, -2)
	f.toca.s = P.Texto(f.toca, 18, P.CLARO)
	f.toca.s:SetPoint("CENTER")
	f.luego = icono(f, 26)
	f.luego:SetPoint("LEFT", f.toca, "RIGHT", 10, 0)
	f.luego:SetAlpha(0.65)
	-- Cuántos llevas y cuántos aguantas, a la izquierda del hechizo.
	f.n = P.Texto(f, 26, P.VERDE)
	f.n:SetPoint("RIGHT", f.toca, "LEFT", -12, 4)
	f.de = P.Texto(f, 10, P.CLARO)
	f.de:SetPoint("TOPRIGHT", f.n, "BOTTOMRIGHT", 0, -1)
	f.de:SetJustifyH("RIGHT")

	f.que = P.Texto(f, 13, P.CLARO, 230)
	f.que:SetPoint("TOP", f, "TOP", 0, -59)
	f.que:SetJustifyH("CENTER")
	f.vida = CreateFrame("StatusBar", nil, f)
	f.vida:SetSize(160, 5)
	f.vida:SetPoint("TOP", f, "TOP", 0, -92)
	f.vida:SetStatusBarTexture(P.BLANCO)
	f.vida:SetStatusBarColor(P.VERDE[1], P.VERDE[2], P.VERDE[3])
	f.vida.fondo = f.vida:CreateTexture(nil, "BACKGROUND")
	f.vida.fondo:SetTexture(P.BLANCO)
	f.vida.fondo:SetAllPoints()
	f.vida.fondo:SetVertexColor(0, 0, 0, 0.55)
	f.mas = P.Texto(f, 11, P.CLARO, 230)
	f.mas:SetPoint("TOP", f, "TOP", 0, -100)
	f.mas:SetJustifyH("CENTER")
	-- Defensas y control: brillan si están listas.
	f.tira = {}
	for i, k in ipairs(TIRA) do
		local b = icono(f, 18)
		b.k = k
		f.tira[i] = b
	end

	-- Peligro: aparece con poca vida. Su opacidad la pone el juego; el addon no sabe si se ve.
	f.sos = CreateFrame("Frame", nil, f)
	f.sos:SetSize(230, 24)
	f.sos:SetPoint("BOTTOM", f, "TOP", 0, 6)
	f.sos.i = icono(f.sos, 24)
	f.sos.i:SetPoint("LEFT", 20, 0)
	f.sos.t = P.Texto(f.sos, 15, ROJO)
	f.sos.t:SetPoint("LEFT", f.sos.i, "RIGHT", 8, 0)
	f.sos:SetAlpha(0)
	f.bebe = P.Texto(f, 12, P.AVISO, 230)
	f.bebe:SetPoint("BOTTOM", f, "TOP", 0, 6)
	f.bebe:SetJustifyH("CENTER")
	f.bebe:SetText(L["Low mana: drink before you pull"])
	f.bebe:SetAlpha(0)
	vidaBaja, manaBajo = curva(0.35), curva(0.6)
end

-- Un valor secreto se puede entregar a la interfaz, pero no mirar: por eso aquí no se pasa por C.Llama.
local function opacidad(marco, fn, c, ...)
	if not (fn and c) then marco:SetAlpha(0) return end
	local a = { ... }
	a[#a + 1] = c
	if not pcall(function() marco:SetAlpha(fn(unpack(a))) end) then marco:SetAlpha(0) end
end

function W.Pinta()
	if not f then return end
	local si = A.Activo()
	local lucha = C.EnCombate()
	if si and not lucha and C.Llama(IsResting) then si = false end
	f:SetShown(si)
	if not si then return end
	A.Pulso()
	local seguro, muerte, medido = A.Aguante()

	-- Cuenta
	f.n:SetText(lucha and tostring(A.n) or tostring(seguro or "?"))
	local color = (not lucha or not seguro or A.n <= seguro) and P.VERDE or A.n < muerte and P.ORO or ROJO
	f.n:SetTextColor(unpack(color))
	f.de:SetText(not seguro and "" or lucha and L["max %d"]:format(seguro) or L["safe"])

	-- Hechizo
	local k, que, tono, luego
	if A.ConRotacion() then k, que, tono, luego = A.Toca() else que, tono = lucha and "" or L["No verified rotation for your class"], "espera" end
	f.toca:SetShown(k ~= nil)
	if k then
		pinta(f.toca.i, k)
		f.toca.tecla:SetText(A.Tecla(k) or "")
		local c = tono == "peligro" and ROJO or P.ORO
		f.toca.borde:SetVertexColor(c[1], c[2], c[3], 1)
		local canal = k == "ventisca" and A.Canal()
		f.toca.s:SetText(canal and tostring(math.ceil(canal)) or "")
	end
	f.luego:SetShown(luego ~= nil and A.Id(luego) ~= nil)
	if luego and A.Id(luego) then pinta(f.luego.i, luego) end
	local nombre = k and C.Llama(C_Spell and C_Spell.GetSpellName, A.Id(k))
	f.que:SetText((nombre and "|cffe8b84a" .. nombre .. "|r\n" or "") .. (que or ""))
	f.que:SetTextColor(unpack(tono == "peligro" and ROJO or P.CLARO))

	-- Línea pequeña
	local mas
	if lucha then
		if A.elite then mas = L["Elite: the count does not apply"]
		elseif A.lanza and A.Listo("contra") then mas = L["One is casting: %s or break line of sight"]:format(C.Llama(C_Spell.GetSpellName, A.Id("contra")) or "")
		else
			local s = A.Segundos()
			if s then mas = L["Full health lasts about %d s if they all hit you"]:format(math.floor(s)) end
		end
	elseif muerte then
		local v, llega = A.Ventiscas()
		mas = L["With %d you die"]:format(muerte) .. (medido and "" or " (" .. L["estimate"] .. ")")
		if v then mas = mas .. ". " .. L["About %d Blizzards"]:format(v) .. (llega and llega < v and ", " .. L["mana for %d"]:format(llega) or "") end
	end
	f.mas:SetText(mas or "")

	-- Recargas
	local x = 0
	for _, b in ipairs(f.tira) do
		local hay = lucha and A.ConRotacion() and A.Id(b.k) ~= nil
		b:SetShown(hay)
		if hay then
			pinta(b.i, b.k)
			b:SetAlpha(A.Listo(b.k) and 1 or 0.25)
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", f, "TOPLEFT", 48 + x, -116)
			x = x + 23
		end
	end

	-- Vida: el juego la pinta, el addon no la lee.
	f.vida:SetShown(lucha)
	if lucha then pcall(function() f.vida:SetMinMaxValues(0, UnitHealthMax("player")) f.vida:SetValue(UnitHealth("player")) end) end
	local sos = lucha and A.ConRotacion() and A.Emergencia()
	if lucha then
		if sos then pinta(f.sos.i.i, sos) end
		f.sos.i:SetShown(sos and true or false)
		f.sos.t:SetText(sos and L["Now: %s"]:format(C.Llama(C_Spell.GetSpellName, A.Id(sos)) or "") or L["Potion and run"])
		opacidad(f.sos, UnitHealthPercent, vidaBaja, "player", true)
	else f.sos:SetAlpha(0) end
	if not lucha and A.ConRotacion() then opacidad(f.bebe, UnitPowerPercent, manaBajo, "player", 0, false) else f.bebe:SetAlpha(0) end
end

function W.Inicia()
	crea()
	f:Hide()
	local reloj = CreateFrame("Frame")
	local acum = 0
	reloj:SetScript("OnUpdate", function(_, dt)
		acum = acum + dt
		if acum < (C.EnCombate() and 0.1 or 0.5) then return end
		acum = 0
		LF.Seguro(W.Pinta)
	end)
	W.reloj = reloj
end
