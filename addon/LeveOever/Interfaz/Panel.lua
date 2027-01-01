-- El panel: paso actual, metas con su cuenta, consejo, experiencia por hora y piedra de hogar.
local _, LF = ...
local C, G, L, P, R, X = LF.C, LF.G, LF.L, LF.P, LF.R, LF.X
local U = {}
LF.U = U
local ANCHO = 330
local f
local filas = {}

local MANUAL = { ["goto"] = true, fly = true, talk = true, train = true, vendor = true, die = true, task = true, use = true, interact = true, kill = true, enter = true, getfp = true, sethome = true, buy = true, equip = true }

local function fila(i)
	local b = filas[i]
	if b then return b end
	b = CreateFrame("Button", nil, f)
	b:SetWidth(ANCHO - 20)
	b.punto = b:CreateTexture(nil, "ARTWORK")
	b.punto:SetTexture(P.BLANCO)
	b.punto:SetSize(8, 8)
	b.punto:SetPoint("TOPLEFT", 0, -4)
	b.t = P.Texto(b, 12, P.CLARO, ANCHO - 80)
	b.t:SetPoint("TOPLEFT", 16, -1)
	b.n = P.Texto(b, 12, P.ORO)
	b.n:SetPoint("TOPRIGHT", 0, -1)
	b.d = P.Texto(b, 11, P.TENUE, ANCHO - 40)
	b.d:SetPoint("TOPLEFT", b.t, "BOTTOMLEFT", 0, -1)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, cual)
		if not b.meta then return end
		if b.meta.zona then
			if cual == "RightButton" then LF.Z.Quita(b.meta) else LF.Z.Elige(b.meta) LF.Mapa.Marca(b.meta) end
			return
		end
		if cual == "RightButton" and MANUAL[b.meta.tipo] and not b.meta.q then R.Marca(b.meta) return end
		LF.Mapa.Marca(b.meta)
	end)
	b:SetScript("OnEnter", function()
		local zona = b.meta and b.meta.zona
		if not (zona or b.meta and MANUAL[b.meta.tipo] and not b.meta.q) then return end
		GameTooltip:SetOwner(b, "ANCHOR_LEFT")
		GameTooltip:SetText(zona and L["Click: the arrow goes there. Right-click: do not suggest this quest again."] or L["Right-click to mark it as done"])
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	filas[i] = b
	return b
end

local function pon(i, y, meta, texto, detalle, cuenta, estado)
	local b = fila(i)
	b.meta = meta
	b.t:SetText(texto)
	b.d:SetText(detalle or "")
	b.n:SetText(cuenta or "")
	local color = estado == "hecho" and P.VERDE or estado == "apoyo" and P.TENUE or P.CLARO
	b.t:SetTextColor(unpack(color))
	b.punto:SetVertexColor(unpack(estado == "hecho" and P.VERDE or estado == "apoyo" and P.TENUE or P.ORO))
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", f, "TOPLEFT", 10, y)
	local alto = b.t:GetStringHeight() + (detalle and b.d:GetStringHeight() + 1 or 0) + 5
	b:SetHeight(alto)
	b:Show()
	return y - alto
end

-- Aviso destacado de la piedra de hogar: fijarla en una posada o usarla. Solo informa; la piedra la usas tú.
local function creaPiedra()
	local b = CreateFrame("Button", nil, f, "BackdropTemplate")
	b:SetWidth(ANCHO - 20)
	b:SetBackdrop({ bgFile = P.BLANCO, edgeFile = P.BLANCO, edgeSize = 1 })
	b:SetBackdropColor(P.ORO[1], P.ORO[2], P.ORO[3], 0.13)
	b:SetBackdropBorderColor(P.ORO[1], P.ORO[2], P.ORO[3], 1)
	b.i = b:CreateTexture(nil, "ARTWORK")
	b.i:SetTexture("Interface\\Icons\\INV_Misc_Rune_01")
	b.i:SetSize(30, 30)
	b.i:SetPoint("LEFT", 8, 0)
	b.t = P.Texto(b, 12, P.ORO, ANCHO - 76)
	b.t:SetPoint("TOPLEFT", 47, -7)
	b.d = P.Texto(b, 11, P.TENUE, ANCHO - 76)
	b.d:SetPoint("TOPLEFT", b.t, "BOTTOMLEFT", 0, -1)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, cual)
		if not b.meta then return end
		if cual == "RightButton" then R.Marca(b.meta) else LF.Mapa.Marca(b.meta) end
	end)
	b:SetScript("OnEnter", function()
		if not b.meta then return end
		GameTooltip:SetOwner(b, "ANCHOR_LEFT")
		GameTooltip:SetText(L["Right-click to mark it as done"])
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b:Hide()
	return b
end
local function ponPiedra(y, texto, detalle, meta)
	local b = f.piedra
	b.meta = meta
	b.t:SetText(texto)
	b.d:SetText(detalle)
	local alto = math.max(44, b.t:GetStringHeight() + b.d:GetStringHeight() + 15)
	b:SetHeight(alto)
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", f, "TOPLEFT", 10, y - 4)
	b:Show()
	return y - alto - 10
end

local function crea()
	f = P.Ventana("LeveOeverPanel", ANCHO, 200, "", "panel")
	f:Coloca("RIGHT", -40, 60)
	f.piedra = creaPiedra()
	f.sub = P.Texto(f, 11, P.TENUE, ANCHO - 20)
	f.aviso = P.Texto(f, 12, P.AVISO, ANCHO - 20)
	f.nota = P.Texto(f, 11, P.TENUE, ANCHO - 20)
	f.pie = P.Texto(f, 11, P.TENUE, ANCHO - 20)
	local an = 58
	f.b = {
		P.Boton(f, L["Back"], an, function() R.Atras() end),
		P.Boton(f, L["Skip"], an, function() R.Salta() end),
		P.Boton(f, L["Class"], an, function() LF.Asis.Clase() end),
		P.Boton(f, L["Talents"], an + 8, function() LF.Tal.Ventana() end),
		P.Boton(f, L["Setup"], an - 4, function() LF.Asis.Abre() end),
	}
	f.AlCerrar = function() LF.char.panel = false LF.Dice(LF.es and "Panel oculto. Escribe /leveo panel para mostrarlo." or "Panel hidden. Type /leveo panel to show it.") end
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
	local e = C.PiedraEspera()
	if e then
		local s = e > 0 and L["Hearthstone ready in %d min"]:format(math.ceil(e / 60)) or L["Hearthstone ready"]
		local l = C.Hogar()
		if l then s = s .. ", " .. L["bound to %s"]:format(l) end
		t[#t + 1] = (#t > 0 and "\n" or "") .. s
	end
	local linea = table.concat(t, "  ·  "):gsub("  ·  \n", "\n")
	return (linea ~= "" and linea .. "\n" or "") .. LF.titulo
end

function U.Pinta()
	if not f or not f:IsShown() then return end
	for _, b in ipairs(filas) do b:Hide() end
	f.piedra:Hide()
	local y, i = -44, 0
	local aviso, nota
	-- Título (una línea o varias) y, debajo, la línea de situación.
	local function cabeza(titulo, sub)
		local alto = f:Titula(titulo)
		f.sub:ClearAllPoints()
		f.sub:SetPoint("TOPLEFT", 10, -alto)
		f.sub:SetText(sub or "")
		y = -alto - 6 - (sub and f.sub:GetStringHeight() or 0)
	end
	local modo = LF.char.modo
	if R.SinRuta() then
		local n = C.Nivel()
		cabeza(L["AoE test"], L["Pull 3 or more melee enemies, levels %d to %d."]:format(math.max(1, n - 4), math.max(1, n - 1)))
		local a, m = X.Compara()
		i = i + 1
		y = pon(i, y, nil, L["Your AoE: %s XP/h. Your quests: %s XP/h."]:format(a and X.Corto(a) or L["not measured yet"], m and X.Corto(m) or L["not measured yet"]))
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
		cabeza((LF.T(s.t)) or (LF.T(R.guia.t)), (R.enClase and L["Class quest"] .. ": " or "") .. (LF.T(R.guia.t)) .. "  ·  " .. L["Levels %d-%d"]:format(R.guia.min, R.guia.max)
			.. "  ·  " .. L["Step %d of %d"]:format(r.paso, #G.Pasos(R.guia, LF.yo)))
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
		for _, m in ipairs(s.metas) do
			local e, bloquea, lleva, pide, por = R.Estado(m, s)
			if e ~= "omite" and m ~= fija and i < 12 then
				local t, d = R.Texto(m)
				if por then d = d and d .. ", " .. por or por end
				i = i + 1
				y = pon(i, y, m, t, d, pide and pide > 1 and ("%d/%d"):format(lleva or 0, pide) or nil, e == "hecho" and "hecho" or not bloquea and "apoyo" or nil)
				if m.tipo == "kill" and e == "falta" then matar = true end
			end
		end
		if #R.dePaso > 0 then
			i = i + 1
			y = pon(i, y - 2, nil, L["On the way"], nil, nil, "apoyo")
			for k = 1, math.min(4, #R.dePaso) do
				local m = R.dePaso[k]
				local _, _, lleva, pide = R.Estado(m, s)
				i = i + 1
				local t, d = R.Texto(m)
				y = pon(i, y, m, t, (m.lejos or m.i and m.tipo == "accept") and d or nil, pide and ("%d/%d"):format(lleva or 0, pide) or nil)
			end
		end
		-- Lo que se puede tomar y hacer a la vez sin alejarse.
		LF.Z.Mira()
		local function grupo(titulo, lista, tope)
			if #lista == 0 then return end
			i = i + 1
			y = pon(i, y - 2, nil, titulo, nil, nil, "apoyo")
			for k = 1, math.min(tope, #lista) do
				local m = lista[k]
				local t, d = R.Texto(m)
				if m.texto then d = d .. ", " .. L["%d yd"]:format(m.lejos) end
				i = i + 1
				y = pon(i, y, m, t, d)
			end
			if #lista > tope then i = i + 1 y = pon(i, y, nil, L["and %d more: open the map"]:format(#lista - tope), nil, nil, "apoyo") end
		end
		grupo(L["Quests to pick up nearby: %d"]:format(#LF.Z.tomar) .. (LF.Z.lleno and ". " .. L["Quest log almost full: turn in or abandon some first"] or ""), LF.Z.tomar, 5)
		grupo(L["Also here"], LF.Z.hacer, 4)
		grupo(L["Turn in nearby"], LF.Z.entregar, 3)
		local n, ingles = LF.T(s.n)
		if n then nota = (ingles and "(" .. L["tip in English"] .. ") " or "") .. n end
		if modo == "mixto" and matar then nota = L["Pull the group together before you kill."] .. (nota and "\n" .. nota or "") end
		if pl and pl.piedra == "guardar" then nota = L["Keep the hearthstone: a longer trip is coming"] .. "." .. (nota and "\n" .. nota or "") end
	end
	local function bloque(t, texto)
		t:SetText(texto or "")
		if texto then
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", f, "TOPLEFT", 10, y - 4)
			y = y - 4 - t:GetStringHeight()
		end
	end
	bloque(f.aviso, aviso)
	bloque(f.nota, nota)
	y = y - 4
	local p = pie()
	bloque(f.pie, p ~= "" and p or nil)
	y = y - 8
	local x = 10
	for _, b in ipairs(f.b) do
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", f, "TOPLEFT", x, y)
		x = x + b:GetWidth() + 4
	end
	f:SetHeight(-y + 30)
end

function U.Marco() return f end
function U.Muestra(si)
	LF.char.panel = si and true or false
	f:SetShown(LF.char.panel)
	U.Pinta()
end
function U.Alterna() U.Muestra(not f:IsShown()) end

function U.Inicia()
	crea()
	f:SetShown(LF.char.panel ~= false)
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
