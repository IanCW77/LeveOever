-- La ventana que pregunta al empezar: muestra lo que el juego ya sabe del personaje y pide la rama y la forma de levear.
-- Se guarda por personaje y se vuelve a abrir con /leveo. Aquí también está la lista de misiones de clase.
local _, LF = ...
local C, G, L, P, R, T = LF.C, LF.G, LF.L, LF.P, LF.R, LF.Tal
local A = {}
LF.Asis = A
local ANCHO = 440
local f, elegido


local function crea()
	f = P.Ventana("LeveOeverAsistente", ANCHO, 500, LF.titulo, nil)
	f:SetFrameStrata("DIALOG")
	f:Coloca("CENTER", 0, 40)
	local yo = LF.yo
	local y = -34
	local function texto(t, tam, color, aire)
		local x = P.Texto(f, tam, color, ANCHO - 32)
		x:SetPoint("TOPLEFT", 16, y)
		x:SetText(t)
		y = y - x:GetStringHeight() - (aire or 6)
		return x
	end
	f.quien = texto("", 15, P.ORO, 3)
	texto(L["This is what the game says about your character. Pick how you want to level."], 12, P.TENUE, 12)
	texto(L["Which talent tree?"], 13, P.CLARO)
	f.ramas, f.modos = {}, {}
	local d = T.Datos()
	for _, p in ipairs(T.Planes()) do
		local o
		o = P.Opcion(f, ANCHO - 32, T.NombreRama(p) .. (d.mejor == p.k and "  (" .. L["recommended"] .. ")" or ""), T.Resumen(p), function()
			elegido.rama = p.k
			for _, x in ipairs(f.ramas) do x:Pon(x == o) end
		end)
		o.k = p.k
		o:SetPoint("TOPLEFT", 16, y)
		y = y - o:GetHeight() - 5
		f.ramas[#f.ramas + 1] = o
	end
	y = y - 8
	texto(L["How do you want to level?"], 13, P.CLARO)
	for _, m in ipairs({ { "mision", L["Quests"] .. "  (" .. (LF.es and "recomendado" or L["recommended"]) .. ")", L["The full route, from 1 to 60."] },
		{ "mixto", L["Quests and AoE"], L["Follow the route and, on kill quests, group several enemies if your class can take it."] },
		{ "area", L["AoE only"], #LF.G.DeArea(yo) > 0 and L["Quests until level 21. From there, camps where you kill in groups, up to 60."] or L["There is no verified AoE route for your class: it measures your XP per hour and compares it with your questing."] } }) do
		local o
		o = P.Opcion(f, ANCHO - 32, m[2], m[3], function()
			elegido.modo = m[1]
			for _, x in ipairs(f.modos) do x:Pon(x == o) end
		end)
		o.k = m[1]
		o:SetPoint("TOPLEFT", 16, y)
		y = y - o:GetHeight() - 5
		f.modos[#f.modos + 1] = o
	end
	y = y - 8
	f.casillas = {}
	for _, m in ipairs({ { "auto", L["Accept and turn in route quests by itself"] }, { "zona", L["Pick up every useful quest nearby, not only the route's"] }, { "grupo", L["Include group and elite quests"] },
		{ "opcionales", L["Include optional class quests (gear, no abilities)"] }, { "flecha", L["Show the arrow"] }, { "aviso", L["On-screen AoE helper: spell to press and how many enemies you can take"] }, { "caminos", L["The arrow follows the paths (uses more memory)"] } }) do
		local o = P.Opcion(f, ANCHO - 32, m[2], nil, function(b) elegido[m[1]] = not elegido[m[1]] b:Pon(elegido[m[1]]) end)
		o.k = m[1]
		o:SetPoint("TOPLEFT", 16, y)
		y = y - o:GetHeight() - 3
		f.casillas[#f.casillas + 1] = o
	end
	y = y - 10
	f.ok = P.Boton(f, L["Start"], 120, function() A.Guarda() end)
	f.ok.fuerte = true
	f.ok.Pinta(false)
	f.ok:SetPoint("TOPLEFT", 16, y)
	local pie = P.Texto(f, 11, P.TENUE, ANCHO - 170)
	pie:SetPoint("LEFT", f.ok, "RIGHT", 12, 0)
	pie:SetText(L["You can open this again with /leveo."])
	f:SetHeight(-y + 36)
	-- En pantallas pequeñas la ventana se encoge para caber entera.
	local alto = UIParent:GetHeight()
	if f:GetHeight() > alto * 0.92 then f:SetScale(alto * 0.92 / f:GetHeight()) end
end

function A.Abre()
	if not f then crea() end
	local yo, c = LF.yo, LF.char
	yo.nivel = C.Nivel()
	local plan = T.Plan()
	elegido = { rama = c.rama or (plan and plan.k), modo = c.modo or "mision", auto = c.auto ~= false, zona = c.zona ~= false, grupo = c.grupo == true, opcionales = c.opcionales == true, flecha = c.flecha ~= false, caminos = c.caminos ~= false, aviso = c.aviso ~= false }
	local clase, raza = UnitClass("player"), UnitRace("player")
	f.quien:SetText(L["%s, %s, level %d"]:format(C.Limpio(clase) or yo.clase or "?", C.Limpio(raza) or yo.raza or "?", yo.nivel))
	for _, o in ipairs(f.ramas) do o:Pon(o.k == elegido.rama) end
	for _, o in ipairs(f.modos) do o:Pon(o.k == elegido.modo) end
	for _, o in ipairs(f.casillas) do o:Pon(elegido[o.k]) end
	f.ok.t:SetText(c.listo and L["Save"] or L["Start"])
	f:Show()
end
function A.Guarda()
	local c = LF.char
	local antes = c.modo
	for k, v in pairs(elegido) do c[k] = v end
	c.listo = true
	if antes ~= c.modo and #LF.G.DeArea(LF.yo) > 0 and (antes == "area" or c.modo == "area") then R.Reinicia() end
	f:Hide()
	R.MiraClase()
	LF.Avisa("RUTA_SUCIA")
	R.Refresca()
	if c.activo then LF.U.Muestra(true) end
	LF.Avisa("TALENTOS")
end

---------------------------------------------------------------- Misiones de clase
local cl
local filas = {}
local REL = { "Needed", "Recommended", "Optional" }
local function fila(i)
	local b = filas[i]
	if b then return b end
	b = CreateFrame("Frame", nil, cl)
	b:SetWidth(440)
	b.t = P.Texto(b, 12, P.CLARO, 270)
	b.t:SetPoint("TOPLEFT")
	b.d = P.Texto(b, 11, P.TENUE, 270)
	b.d:SetPoint("TOPLEFT", b.t, "BOTTOMLEFT", 0, -1)
	b.si = P.Boton(b, L["Do now"], 84, function() cl:Hide() R.EntraClase(b.g) end)
	b.si:SetPoint("TOPRIGHT", -74, 0)
	b.no = P.Boton(b, L["Skip it"], 68, function() R.OmiteClase(b.g.id) A.Clase(true) end)
	b.no:SetPoint("TOPRIGHT")
	filas[i] = b
	return b
end
local pagina = 1
function A.Clase(repinta)
	if not cl then
		cl = P.Ventana("LeveOeverClase", 460, 300, LF.titulo .. ": " .. L["Class quests"], "clase")
		cl:SetFrameStrata("DIALOG")
		cl:Coloca("CENTER", 0, 0)
		cl.nada = P.Texto(cl, 12, P.TENUE, 440)
		cl.nada:SetPoint("TOPLEFT", 10, -34)
		cl.mas = P.Boton(cl, ">", 40, function() pagina = pagina + 1 A.Clase(true) end)
		cl.mas:SetPoint("BOTTOMRIGHT", -10, 8)
		cl.menos = P.Boton(cl, "<", 40, function() pagina = math.max(1, pagina - 1) A.Clase(true) end)
		cl.menos:SetPoint("RIGHT", cl.mas, "LEFT", -4, 0)
		cl:Hide()
	end
	if not repinta then
		if cl:IsShown() then cl:Hide() return end
		pagina = 1
		cl:Show()
	end
	for _, b in ipairs(filas) do b:Hide() end
	local lista = G.DeClase(LF.yo)
	table.sort(lista, function(a, b)
		if a.rel ~= b.rel then return a.rel < b.rel end
		if a.min ~= b.min then return a.min < b.min end
		return a.id < b.id
	end)
	local POR = 6
	local paginas = math.max(1, math.ceil(#lista / POR))
	pagina = math.min(pagina, paginas)
	cl.nada:SetText(#lista == 0 and L["None for your character."] or "")
	cl.mas:SetShown(pagina < paginas)
	cl.menos:SetShown(pagina > 1)
	local y = -34
	for i = 1, POR do
		local g = lista[(pagina - 1) * POR + i]
		if g then
			local b = fila(i)
			b.g = g
			local e, n = R.EstadoClase(g)
			local est = e == "hecha" and L["done"] or e == "omitida" and L["skipped"] or e == "cerrada" and L["not available"] or e == "nivel" and L["at level %d"]:format(n) or L["available"]
			if R.enClase and R.guia == g then est = L["in progress"] end
			b.t:SetText(("%s  (%s, %s)"):format((LF.T(g.t)), L[REL[g.rel]], est))
			b.t:SetTextColor(unpack(e == "hecha" and P.VERDE or g.rel == 1 and P.CLARO or P.TENUE))
			b.d:SetText((LF.T(g.why) or "") .. (g.rel == 3 and " (" .. L["optional: only gear or experience, no ability"] .. ")" or ""))
			b.si:SetShown(e == "disponible" and not (R.enClase and R.guia == g))
			b.no:SetShown(e == "disponible" or e == "nivel")
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", 10, y)
			local alto = math.max(24, b.t:GetStringHeight() + b.d:GetStringHeight() + 3)
			b:SetHeight(alto)
			b:Show()
			y = y - alto - 8
		end
	end
	cl:SetHeight(-y + 40)
end

---------------------------------------------------------------- Informe para copiar
local inf
function A.Informe()
	if not inf then
		inf = P.Ventana("LeveOeverInforme", 480, 320, LF.titulo, nil)
		inf:SetFrameStrata("DIALOG")
		inf:Coloca("CENTER", 0, 0)
		inf.t = P.Texto(inf, 12, P.CLARO, 460)
		inf.t:SetPoint("TOPLEFT", 10, -30)
		inf.t:SetText(L["Report copied below. Press Ctrl+C and send it."])
		local s = CreateFrame("ScrollFrame", nil, inf, "UIPanelScrollFrameTemplate")
		s:SetPoint("TOPLEFT", 10, -50)
		s:SetPoint("BOTTOMRIGHT", -30, 10)
		local e = CreateFrame("EditBox", nil, s)
		e:SetMultiLine(true)
		e:SetAutoFocus(false)
		e:SetFontObject(ChatFontNormal)
		e:SetWidth(430)
		e:SetScript("OnEscapePressed", function() inf:Hide() end)
		s:SetScrollChild(e)
		inf.e = e
	end
	local function txt(x) return tostring(x) end -- acepta también "nada"
	local v, b = GetBuildInfo()
	local c, n, o = C.Donde()
	local r = LF.char.ruta
	local t = { LF.titulo .. " | " .. txt(v) .. "." .. txt(b) .. " " .. LF.cliente,
		("%s %s %s nivel %d | rama %s | modo %s"):format(txt(LF.yo.clase), txt(LF.yo.raza), txt(LF.yo.faccion), C.Nivel(), txt(LF.char.rama), txt(LF.char.modo)),
		("guía %s paso %s | mapa %s | pos %s %.0f %.0f"):format(txt(r.guia), txt(r.paso), txt(C.MapaJugador()), txt(c), n or 0, o or 0),
		("piedra %s | espera %s | posada %s"):format(txt(C.Hogar()), txt(C.PiedraEspera()), LF.V.Posada() and "reconocida" or "no reconocida") }
	if R.paso then
		for _, m in ipairs(R.paso.metas) do
			local e, bl, ll, pi, por = R.Estado(m, R.paso)
			t[#t + 1] = ("- %s q%s n%s i%s: %s %s %s/%s %s"):format(m.tipo, txt(m.q), txt(m.n), txt(m.i), e, bl and "bloquea" or "", txt(ll), txt(pi), por or "")
		end
	end
	local e = C.Nivel() >= 10 and T.Estado()
	if e then t[#t + 1] = ("talentos: %d/%d, faltan %d, libres %s%s"):format(e.hechos, e.total, e.faltan, txt(e.libres), e.sinArbol and ", sin árbol" or "") end
	t[#t + 1] = "errores: " .. #LF.errores
	for i = 1, math.min(8, #LF.errores) do t[#t + 1] = LF.errores[i] end
	inf.e:SetText(table.concat(t, "\n"))
	inf:Show()
	inf.e:SetFocus()
	inf.e:HighlightText()
end
