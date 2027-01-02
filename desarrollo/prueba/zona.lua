-- luajit zona.lua esMX : misiones de la zona y flecha que recorre los puntos de aparición
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local idioma = arg[1] or "esMX"
local S = J.nuevo(idioma, { clase = "WARRIOR", raza = "Human", faccion = "Alliance", nivel = 5 }) S.arranca()
local E, LF = S.E, S.LF
local R, Z, C = LF.R, LF.Z, LF.C
LF.Asis.Guarda()
local cerrado
local function sin() assert(#LF.errores == 0, LF.errores[1]) end
local flecha = function() E.LeveOeverFlecha.guiones.OnUpdate(E.LeveOeverFlecha, 1) sin() end
local function repinta() S.pasa(4) Z.sucio = true R.Refresca() flecha() sin() end
local function filas() local t = {} for _, m in ipairs(S.marcos) do if m.tipo == "Button" and m.padre == E.LeveOeverPanel and m.visto and m.t and m.meta ~= nil then t[#t + 1] = m end end return t end

---- 1. Villa Dorada, nivel 7: todo lo que se puede tomar
S.nivel = 7 S.entregada[54] = true
local d = Z.Ficha(87) assert(d, "87") local p = Z.Sitios("n247")[1]
S.pos = { p.c, p.n, p.o } repinta()
assert(#Z.tomar >= 3, "pocas misiones cerca: " .. #Z.tomar)
print("cerca de Villa Dorada, nivel 7:") for _, m in ipairs(Z.tomar) do print("  ", R.Texto(m)) end
for _, b in ipairs(S.marcos) do if b.visto and b.abre == "tomar" then cerrado = b end end
assert(cerrado and #filas() <= 8, "el grupo no sale plegado") print("alto plegado", E.LeveOeverPanel.h) cerrado.guiones.OnEnter(cerrado) cerrado.guiones.OnClick(cerrado, "LeftButton") print("alto abierto", E.LeveOeverPanel.h)
local vistas = 0 for _, b in ipairs(filas()) do if b.meta.zona then vistas = vistas + 1 end end
assert(vistas >= 3, "el panel no las enseña")
for _, m in ipairs(Z.tomar) do
	local f = Z.Ficha(m.q)
	assert(f.ml <= 7 and not S.entregada[m.q] and m.lejos <= 500, "no se puede tomar")
	for _, x in ipairs(f.pa or {}) do assert(S.entregada[x], "falta una previa") end
end
-- Se toman una tras otra y ninguna se repite
local n, antes = 0, {}
for _ = 1, 40 do
	local dd, m = R.Destino()
	if not (m and m.zona and m.tipo == "accept") then break end
	assert(not antes[m.q], "repite " .. m.q) antes[m.q] = true n = n + 1
	assert(Z.Recomienda(m.q), "no la aceptaría sola")
	S.enDiario[m.q] = true S.obj[m.q] = {} for i in pairs(Z.Ficha(m.q).ob) do S.obj[m.q][i] = { n = 0, max = 8 } end
	S.pos = { dd.c, dd.n, dd.o } S.evento("QUEST_ACCEPTED", m.q) repinta()
end
print("recogidas de camino:", n) assert(n >= 3)
-- Diario casi lleno: se enseñan, la flecha no va
for i = 1, 30 do S.enDiario[900000 + i] = true S.obj[900000 + i] = {} end repinta()
assert(Z.lleno) local _, m = R.Destino() assert(not (m and m.zona and m.tipo == "accept"), "va con el diario lleno")
for i = 1, 30 do S.enDiario[900000 + i] = nil end repinta()
-- El dador no la ofrece: no se vuelve a proponer
S.enDiario, S.obj = {}, {} S.pos = { p.c, p.n, p.o } repinta()
local una for _, x in ipairs(Z.tomar) do if x.n then una = x break end end
S.npc = una.n E.C_GossipInfo = { GetAvailableQuests = function() return {} end, GetActiveQuests = function() return {} end } S.evento("GOSSIP_SHOW") repinta()
for _, x in ipairs(Z.tomar) do assert(x.q ~= una.q, "insiste") end
-- Clic lleva la flecha; clic derecho la descarta
local fila for _, b in ipairs(filas()) do if b.meta.zona and b.meta.tipo == "accept" then fila = b end end
local q = fila.meta.q
fila.guiones.OnClick(fila, "LeftButton") local _, m2 = R.Destino() assert(m2.q == q, "el clic no manda")
fila.guiones.OnEnter(fila) fila.guiones.OnClick(fila, "RightButton") repinta() assert(LF.char.saltadas[q])
for _, x in ipairs(Z.tomar) do assert(x.q ~= q) end
-- Apagado
LF.char.zona = false repinta() assert(#Z.tomar == 0 and #Z.hacer == 0) LF.char.zona = true

---- 2. La flecha en la zona de los enemigos: recorre puntos distintos en vez de quedarse en uno
local probadas, peor = 0, 99
for _, g in ipairs(LF.G.Cadena(LF.yo)) do for _, s in ipairs(LF.G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do
	if m.q and (m.tipo == "kill" or m.tipo == "collect") and probadas < 400 then
		local b = m.puntos and m.puntos[1] or m.pos
		local c, n1, o1 if b then c, n1, o1 = LF.G.Mundo(b) end
		if c then
			local t = Z.Campo(m)
			if #t >= 4 then
				probadas = probadas + 1
				local x, y, dist = n1, o1, {}
				local cuantos = 0
				for _ = 1, 8 do
					local q2 = Z.Busca(m, c, x, y) S.t = S.t + 1
					if q2 and not dist[q2] then dist[q2] = true cuantos = cuantos + 1 end
					if q2 then x, y = q2.n, q2.o end
				end
				peor = math.min(peor, cuantos)
				local todos = true for _, p in ipairs(t) do if p.c == c and not p.visto then todos = false end end
				assert(cuantos >= 4 or todos, "se queda clavada en " .. m.q) -- muy juntos: desde uno ya se recorren los demás
			end
		end
	end
end end end
print("objetivos recorridos:", probadas, "mínimo de puntos distintos en 8 pasos:", peor) assert(probadas > 100)

---- 3. La flecha real: al llegar cambia de punto, y si lo ves lo dice
S.enDiario, S.obj, S.entregada = {}, {}, {} LF.char.zona = false
local meta, paso for _, g in ipairs(LF.G.Cadena(LF.yo)) do for i, s in ipairs(LF.G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do
	if not meta and m.tipo == "kill" and m.q and m.oi and #Z.Campo(m) > 6 then meta, paso = m, i R.guia = g end end end end
S.enDiario[meta.q] = true S.obj[meta.q] = {} for i = 1, meta.oi do S.obj[meta.q][i] = { n = 0, max = 8 } end
LF.char.ruta.guia, LF.char.ruta.paso, LF.char.ruta.progreso = R.guia.id, paso, 0
local c, n1, o1 = LF.G.Mundo((meta.puntos or { meta.pos })[1]) S.pos = { c, n1, o1 } repinta()
assert(R.paso and R.Estado(meta, R.paso) == "falta")
local sitios, cuantos = {}, 0
for _ = 1, 6 do
	S.pasa(1.1) flecha() local a = R.Destino() local k = a.n .. "," .. a.o
	if not sitios[k] then sitios[k] = true cuantos = cuantos + 1 end
	S.pos = { a.c, a.n, a.o }
end
print("puntos distintos a los que apunta:", cuantos) assert(cuantos >= 4)
S.npc = meta.n S.pasa(1.1) flecha()
print("a la vista:", E.LeveOeverFlecha.dist.texto) assert(not E.LeveOeverFlecha.img.visto and E.LeveOeverFlecha.dist.texto:find(LF.N("npc", meta.n), 1, true))
S.npc = nil S.pasa(1.1) flecha() assert(E.LeveOeverFlecha.img.visto)
-- Aprende dónde sube la cuenta y lo olvida al entregar
S.evento("QUEST_LOG_UPDATE") S.obj[meta.q][meta.oi].n = 1 S.pos = { c, n1 + 60, o1 + 60 } S.evento("QUEST_LOG_UPDATE")
local k = meta.q .. ":" .. meta.oi assert(LF.char.vistos[k] and #LF.char.vistos[k] == 1, "no aprende")
S.evento("QUEST_TURNED_IN", meta.q, 1) assert(not LF.char.vistos[k])
-- Un desvío que no avanza se suelta
LF.char.zona = true S.enDiario, S.obj, S.nivel = {}, {}, 7 S.entregada = { [54] = true } S.pos = { p.c, p.n, p.o } LF.char.noofrece = {} repinta()
local _, m3 = R.Destino() assert(m3.zona and m3.tipo == "accept") S.pos = { m3.pos.c, m3.pos.n, m3.pos.o }
for _ = 1, 60 do S.pasa(0.5) R.Destino() end assert(LF.char.noofrece[m3.q], "no suelta el desvío")
-- Mapa abierto
E.WorldMapFrame.visto = true S.mapa = 1429 LF.Mapa.Pinta() local num, puntos = 0, 0
for _, b in ipairs(S.marcos) do if b.lineas and b.visto then b.guiones.OnEnter(b) if b.punto.visto then puntos = puntos + 1 else num = num + 1 end end end
print("mapa: números", num, "puntos", puntos) assert(puntos > 0 and puntos < 20, "no agrupa") sin()
local v = Z.EnMapa(1429) print("en el mapa de la zona:", #v) assert(#v >= 5)
-- Coste
local t = os.clock() for _ = 1, 200 do Z.sucio = true Z.Mira() end local ms = (os.clock() - t) * 5
print(("mirar alrededor: %.2f ms"):format(ms)) assert(ms < 5) sin()
print("zona bien", idioma)
