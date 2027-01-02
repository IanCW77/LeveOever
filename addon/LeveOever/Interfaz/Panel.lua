-- El panel: paso actual, metas con su cuenta, consejo, experiencia por hora y piedra de hogar.
local _, LF = ...
local C, G, L, P, R, X = LF.C, LF.G, LF.L, LF.P, LF.R, LF.X
local U = {}
LF.U = U
local ANCHO = 240
local PUNTO = "Interface\\AddOns\\" .. LF.nombre .. "\\Medios\\punto"
local SUAVE = { 0.78, 0.77, 0.73 } -- texto secundario: se lee también sobre nieve
local REPOSO, ENCIMA = 0.45, 0.85 -- opacidad del fondo: sin tocarlo y con el ratón encima
local f
local filas = {}

local MANUAL = { ["goto"] = true, fly = true, talk = true, train = true, vendor = true, die = true, task = true, use = true, interact = true, kill = true, enter = true, getfp = true, sethome = true, buy = true, equip = true }

-- Todo lo que no cabe en una línea (con quién, a cuántas yardas, consejo) vive en la ayuda al pasar el ratón.
local function ayuda(b, titulo, lineas)
	GameTooltip:SetOwner(b, "ANCHOR_LEFT")
	GameTooltip:SetText(titulo or "", P.ORO[1], P.ORO[2], P.ORO[3], 1, true)
	for _, t in ipairs(lineas) do if t and t ~= "" then GameTooltip:AddLine(t, 0.85, 0.84, 0.8, true) end end
	GameTooltip:Show()
end
local function sinAyuda() GameTooltip:Hide() end
local function unaLinea(t) t:SetWordWrap(false) return t end

local function fila(i)
	local b = filas[i]
	if b then return b end
	b = CreateFrame("Button", nil, f)
	b:SetSize(ANCHO - 16, 16)
	b.punto = b:CreateTexture(nil, "ARTWORK")
	b.punto:SetTexture(PUNTO)
	b.punto:SetSize(5, 5)
	b.punto:SetPoint("LEFT", 1, 0)
	b.t = unaLinea(P.Texto(b, 11, P.CLARO, ANCHO - 28))
	b.t:SetPoint("LEFT", 11, 0)
	b.n = P.Texto(b, 11, P.ORO)
	b.n:SetPoint("RIGHT", 0, 0)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, cual)
		if b.abre then LF.char.abre[b.abre] = not LF.char.abre[b.abre] U.Pinta() return end
		if not b.meta then return end
		if b.meta.zona then
			if cual == "RightButton" then LF.Z.Quita(b.meta) else LF.Z.Elige(b.meta) LF.Mapa.Marca(b.meta) end
			return
		end
		if cual == "RightButton" and MANUAL[b.meta.tipo] and not b.meta.q then R.Marca(b.meta) return end
		LF.Mapa.Marca(b.meta)
	end)
	b:SetScript("OnEnter", function()
		b.t:SetTextColor(unpack(P.ORO))
		local m = b.meta
		ayuda(b, b.texto, { b.detalle, b.abre and L["Click to open or close"] or m and m.zona and L["Click: the arrow goes there. Right-click: do not suggest this quest again."]
			or m and MANUAL[m.tipo] and not m.q and L["Right-click to mark it as done"] or nil })
	end)
	b:SetScript("OnLeave", function() b.t:SetTextColor(unpack(b.color or P.CLARO)) sinAyuda() end)
	filas[i] = b
	return b
end

local function pon(i, y, meta, texto, detalle, cuenta, estado, abre)
	local b = fila(i)
	b.meta, b.texto, b.detalle, b.abre = meta, texto, detalle, abre
	b.color = estado == "apoyo" and SUAVE or P.CLARO
	b.n:SetText(cuenta or "")
	b.t:SetWidth(ANCHO - 28 - (cuenta and 42 or 0))
	b.t:SetText(texto)
	b.t:SetTextColor(unpack(b.color))
	b.punto:SetShown(abre == nil)
	b.punto:SetVertexColor(unpack(estado == "apoyo" and SUAVE or P.ORO))
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", f, "TOPLEFT", 8, y)
	b:Show()
	return y - 16
end

-- Aviso de la piedra de hogar: fijarla en una posada o usarla. Solo informa; la piedra la usas tú.
local function creaPiedra()
	local b = CreateFrame("Button", nil, f, "BackdropTemplate")
	b:SetWidth(ANCHO - 16)
	b:SetBackdrop({ bgFile = P.BLANCO })
	b:SetBackdropColor(P.ORO[1], P.ORO[2], P.ORO[3], 0.16)
	b.i = b:CreateTexture(nil, "ARTWORK")
	b.i:SetTexture("Interface\\Icons\\INV_Misc_Rune_01")
	b.i:SetSize(16, 16)
	b.i:SetPoint("LEFT", 4, 0)
	b.t = P.Texto(b, 11, P.ORO, ANCHO - 46)
	b.t:SetPoint("LEFT", 25, 0)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, cual)
		if not b.meta then return end
		if cual == "RightButton" then R.Marca(b.meta) else LF.Mapa.Marca(b.meta) end
	end)
	b:SetScript("OnEnter", function() ayuda(b, b.texto, { b.detalle, b.meta and L["Right-click to mark it as done"] or nil }) end)
	b:SetScript("OnLeave", sinAyuda)
	b:Hide()
	return b
end
local function ponPiedra(y, texto, detalle, meta)
	local b = f.piedra
	b.meta, b.texto, b.detalle = meta, texto, detalle
	b.t:SetText(texto)
	local alto = math.max(22, b.t:GetStringHeight() + 8)
	b:SetHeight(alto)
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", f, "TOPLEFT", 8, y - 1)
	b:Show()
	return y - alto - 4
end

local function pie()
	local t = {}
	local h = X.PorHora()
	if h then
		t[1] = L["XP/h: %s"]:format(X.Corto(h))
		local s = X.ParaSubir()
		if s then t[#t + 1] = L["level up in %s"]:format(s >= 3600 and ("%d h %d min"):format(s / 3600, (s % 3600) / 60) or L["%d min"]:format(math.max(1, s / 60))) end
		local m = X.PartMisiones()
		if m then t[#t + 1] = L["quests %d%%"]:format(m) end
	end
	local p
	local e = C.PiedraEspera()
	if e then
		p = e > 0 and L["Hearthstone ready in %d min"]:format(math.ceil(e / 60)) or L["Hearthstone ready"]
		local l = C.Hogar()
		if l then p = p .. ", " .. L["bound to %s"]:format(l) end
	end
	return table.concat(t, ", "), p
end

-- El fondo y los botones solo se notan con el ratón encima.
local function encima(si)
	if f.encima == si then return end
	f.encima = si
	f:SetBackdropColor(0.04, 0.04, 0.05, si and ENCIMA or REPOSO)
	f.barra:SetShown(si)
	f.cierra:SetShown(si)
	f.paso:SetShown(not si)
	if si then
		f.barra:ClearAllPoints()
		local b = C.Llama(f.GetBottom, f)
		if b and b < 30 then f.barra:SetPoint("BOTTOMLEFT", f, "TOPLEFT", 0, 0) else f.barra:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 0, 0) end
	end
end

local function crea()
	f = P.Ventana("LeveOeverPanel", ANCHO, 60, "", "panel")
	f:SetBackdrop({ bgFile = P.BLANCO })
	f:Coloca("TOPRIGHT", -40, -280)
	f.cab:SetHeight(22)
	f.titulo:ClearAllPoints()
	f.titulo:SetPoint("TOPLEFT", 8, -5)
	f.titulo:SetWidth(ANCHO - 60)
	local fuente = f.titulo:GetFont()
	f.titulo:SetFont(fuente, 12, "")
	unaLinea(f.titulo)
	function f:Titula(t) self.titulo:SetText(t or "") return 22 end
	f.cierra:ClearAllPoints()
	f.cierra:SetPoint("TOPRIGHT", -2, -1)
	f.paso = P.Texto(f.cab, 10, SUAVE)
	f.paso:SetPoint("TOPRIGHT", -8, -6)
	f.piedra = creaPiedra()
	f.aviso = P.Texto(f, 11, P.AVISO, ANCHO - 16)
	-- Clic en el título: pliega el panel a una sola línea.
	f.cab:SetScript("OnMouseUp", function(_, cual)
		if f.arrastra or cual == "RightButton" then return end
		LF.char.plegado = not LF.char.plegado
		U.Pinta()
	end)
	f.cab:SetScript("OnDragStart", function() f.arrastra = true f.Arrastra() end)
	f.cab:HookScript("OnDragStop", function() C_Timer.After(0.1, function() f.arrastra = false end) end)
	f.cab:SetScript("OnEnter", function()
		local xp, piedra = pie()
		ayuda(f.cab, f.entero, { f.donde, f.consejo, xp, piedra, L["Click the title to fold the panel. Drag it to move it."], LF.titulo })
	end)
	f.cab:SetScript("OnLeave", sinAyuda)
	-- Botones: cuelgan del panel, sin ocupar sitio cuando no se usan.
	local barra = CreateFrame("Frame", nil, f, "BackdropTemplate")
	barra:SetSize(ANCHO, 24)
	barra:SetBackdrop({ bgFile = P.BLANCO })
	barra:SetBackdropColor(0.04, 0.04, 0.05, ENCIMA)
	f.barra = barra
	f.b = {}
	local x = 8
	for _, d in ipairs({ { "Back", 38, function() R.Atras() end }, { "Skip", 40, function() R.Salta() end }, { "Class", 38, function() LF.Asis.Clase() end },
		{ "Talents", 52, function() LF.Tal.Ventana() end }, { "Setup", 44, function() LF.Asis.Abre() end } }) do
		local b = P.Boton(barra, L[d[1]], d[2], d[3])
		b:SetHeight(18)
		b.t:SetFont(fuente, 10, "")
		b:SetPoint("LEFT", x, 0)
		x = x + d[2] + 3
		f.b[#f.b + 1] = b
	end
	encima(false)
	local acum = 0
	f:SetScript("OnUpdate", function(_, dt)
		acum = acum + dt
		if acum < 0.1 then return end
		acum = 0
		encima(f:IsMouseOver() or f.barra:IsShown() and f.barra:IsMouseOver() or false)
	end)
	f.AlCerrar = function() LF.char.panel = false LF.Dice(LF.es and "Panel oculto. Escribe /leveo panel para mostrarlo." or "Panel hidden. Type /leveo panel to show it.") end
end

function U.Pinta()
	if not f or not f:IsShown() then return end
	for _, b in ipairs(filas) do b:Hide() end
	f.piedra:Hide()
	local y, i = -22, 0
	local aviso, nota
	local function cabeza(titulo, donde, paso)
		f:Titula(titulo)
		f.entero, f.donde = titulo, donde
		f.paso:SetText(paso or "")
	end
	local modo = LF.char.modo
	local plegado = LF.char.plegado
	if R.SinRuta() then
		local n = C.Nivel()
		cabeza(L["AoE test"], L["Pull 3 or more melee enemies, levels %d to %d."]:format(math.max(1, n - 4), math.max(1, n - 1)))
		local a, m = X.Compara()
		aviso = L["Your AoE: %s XP/h. Your quests: %s XP/h."]:format(a and X.Corto(a) or L["not measured yet"], m and X.Corto(m) or L["not measured yet"])
		if a and m then nota = a > m * 1.05 and L["AoE is winning: keep going."] or L["Quests are winning: go back to the route."]
		else nota = L["Keep going a few more minutes to compare."] end
	elseif not R.guia then
		cabeza(LF.titulo)
		aviso = L["There is no verified route for your race and faction. Talents and XP tracking still work."]
	elseif not R.paso then
		cabeza((LF.T(R.guia.t)))
		aviso = C.Nivel() >= 60 and L["Route finished. Congratulations on level 60!"] or L["Route finished. Do the quests you have left, or turn on group quests, to reach 60."]
	else
		local s = R.paso
		local r = LF.char.ruta
		local total = #G.Pasos(R.guia, LF.yo)
		cabeza((LF.T(s.t)) or (LF.T(R.guia.t)), (R.enClase and L["Class quest"] .. ": " or "") .. (LF.T(R.guia.t)) .. ". " .. L["Levels %d-%d"]:format(R.guia.min, R.guia.max)
			.. ". " .. L["Step %d of %d"]:format(r.paso, total), r.paso .. "/" .. total)
		local pl = LF.F.plan
		local fija
		if pl and pl.piedra == "usar" then
			y = ponPiedra(y, L["Use your hearthstone now: saves about %d min"]:format(math.floor(pl.ahorro / 60 + 0.5)), L["The addon never uses it for you: press the stone button."])
		else
			for _, m in ipairs(s.metas) do if m.tipo == "sethome" and R.Estado(m, s) == "falta" then fija = m break end end
			if fija then
				local t = R.Texto(fija)
				y = ponPiedra(y, t, fija.n and L["Talk to %s and confirm the change."]:format(LF.N("npc", fija.n)) or L["Talk to the innkeeper and confirm the change."], fija)
			end
		end
		if not R.enClase and C.Nivel() < R.guia.min - 1 then aviso = L["You are %d levels below this zone. Kill enemies near your quests until you catch up."]:format(R.guia.min - C.Nivel())
		elseif C.HuecosDiario() <= 1 then aviso = L["Your quest log is almost full."] end
		local matar = false
		-- Solo lo que falta: lo hecho desaparece.
		for _, m in ipairs(s.metas) do
			local e, bloquea, lleva, pide, por = R.Estado(m, s)
			if e == "falta" and m.tipo == "kill" then matar = true end
			if e == "falta" and m ~= fija and i < 8 and not plegado then
				local t, d = R.Texto(m)
				if por then d = d and d .. ", " .. por or por end
				i = i + 1
				y = pon(i, y, m, t, d, pide and pide > 1 and ("%d/%d"):format(lleva or 0, pide) or nil, not bloquea and "apoyo" or nil)
			end
		end
		-- Lo demás, una línea por grupo; un clic lo abre y se queda como lo dejes.
		local function grupo(clave, titulo, detalle, lista, tope)
			if #lista == 0 or plegado then return end
			local abierto = LF.char.abre[clave]
			i = i + 1
			y = pon(i, y, nil, (abierto and "- " or "+ ") .. titulo, detalle, tostring(#lista), "apoyo", clave)
			if not abierto then return end
			for k = 1, math.min(tope, #lista) do
				local m = lista[k]
				local _, _, lleva, pide = R.Estado(m, s)
				local t, d = R.Texto(m)
				if m.texto then d = d .. ", " .. L["%d yd"]:format(m.lejos) end
				i = i + 1
				y = pon(i, y, m, t, d, not m.texto and pide and pide > 1 and ("%d/%d"):format(lleva or 0, pide) or nil)
			end
		end
		LF.Z.Mira()
		grupo("paso", L["On the way"], nil, R.dePaso, 4)
		grupo("tomar", L["Quests nearby"], LF.Z.lleno and L["Quest log almost full: turn in or abandon some first"] or nil, LF.Z.tomar, 6)
		grupo("hacer", L["Also here"], nil, LF.Z.hacer, 5)
		grupo("entregar", L["Turn in nearby"], nil, LF.Z.entregar, 4)
		local n, ingles = LF.T(s.n)
		if n then nota = (ingles and "(" .. L["tip in English"] .. ") " or "") .. n end
		if modo == "mixto" and matar then nota = L["Pull the group together before you kill."] .. (nota and "\n" .. nota or "") end
		if pl and pl.piedra == "guardar" then nota = L["Keep the hearthstone: a longer trip is coming"] .. "." .. (nota and "\n" .. nota or "") end
	end
	f.consejo = nota
	f.aviso:SetText(aviso or "")
	if aviso then
		f.aviso:ClearAllPoints()
		f.aviso:SetPoint("TOPLEFT", f, "TOPLEFT", 8, y - 2)
		y = y - 4 - f.aviso:GetStringHeight()
	end
	f:SetHeight(-y + 4)
end

function U.Marco() return f end
function U.Ve() f:SetShown(LF.char.activo and LF.char.panel) end
function U.Muestra(si)
	if si and not LF.char.activo then return LF.Boton.Cambia(true) end
	LF.char.panel = si and true or false
	U.Ve()
	U.Pinta()
end
function U.Alterna() U.Muestra(not f:IsShown()) end

function U.Inicia()
	crea()
	U.Ve()
	LF.Cuando("RUTA", U.Pinta)
	-- El nombre de una misión llega un momento después de pedirlo.
	local pedido
	LF.Al("QUEST_DATA_LOAD_RESULT", function()
		if pedido then return end
		pedido = true
		C_Timer.After(0.5, function() pedido = false LF.Seguro(U.Pinta) end)
	end)
	C_Timer.NewTicker(5, function() LF.Seguro(U.Pinta) end)
end
