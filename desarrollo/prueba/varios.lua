package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local function P(opc, nivel) local S = J.nuevo("esMX", { clase = "DRUID", raza = "NightElf", faccion = "Alliance", nivel = nivel or 1 }, opc) return S end
local S = P() S.arranca() S.LF.Asis.Guarda()
local E, LF, R = S.E, S.LF, S.LF.R
-- Aceptar y entregar solo
local hecho = {}
local q
E.GetQuestID = function() return q end
E.AcceptQuest = function() hecho[#hecho + 1] = "acepta " .. q end
E.CompleteQuest = function() hecho[#hecho + 1] = "sigue " .. q end
E.GetQuestReward = function(n) hecho[#hecho + 1] = "premio " .. q .. ":" .. n end
E.IsQuestCompletable = function() return true end
local n = 0 E.GetNumQuestChoices = function() return n end
local dinero = 0 E.GetQuestMoneyToGet = function() return dinero end
local ruta for _, m in ipairs(R.paso.metas) do if m.tipo == "accept" then ruta = m.q end end
print("paso 1", R.paso.metas[1].tipo, ruta)
q = ruta S.evento("QUEST_DETAIL") S.evento("QUEST_PROGRESS") S.evento("QUEST_COMPLETE")
n = 3 S.evento("QUEST_COMPLETE") n = 0
dinero = 5 S.evento("QUEST_COMPLETE") dinero = 0
q = 1 S.evento("QUEST_DETAIL") S.evento("QUEST_COMPLETE")
q = ruta E.IsShiftKeyDown = function() return true end S.evento("QUEST_DETAIL") E.IsShiftKeyDown = function() return false end
LF.char.auto = false S.evento("QUEST_DETAIL") LF.char.auto = true
E.C_GossipInfo = { GetActiveQuests = function() return {} end, GetAvailableQuests = function() return { { questID = 1 }, { questID = ruta } } end, SelectAvailableQuest = function(x) hecho[#hecho + 1] = "elige " .. x end, SelectActiveQuest = function() end }
S.evento("GOSSIP_SHOW")
print(table.concat(hecho, " | "))
assert(table.concat(hecho, "|") == ("acepta %d|sigue %d|premio %d:0|elige %d"):format(ruta, ruta, ruta, ruta))
-- Piedra: ligado en Darnassus, lejos y con el destino al lado de la posada
local V = LF.V
local A, B for _, p in ipairs(LF.Posadas) do if p.f ~= 2 and p.c == 1 then for _, x in ipairs(LF.Posadas) do if x.c == 1 and x.f ~= 2 and V.Dist(p.c, p.n, p.o, x.c, x.n, x.o) > 5000 then A, B = p, x end end end end
S.hogar = "Área " .. A.a S.pos = { B.c, B.n, B.o }
assert(V.Posada() == A, "posada")
local d = { c = A.c, n = A.n + 100, o = A.o, m = A.m }
local r = V.Hacia(d) print("lejos y lista:", r.piedra, math.floor(r.ahorro or 0) .. " s", r.tramos[1].modo)
assert(r.piedra)
S.piedra = S.t + 1800 r = V.Hacia(d) print("en espera:", r.piedra, r.tramos[1].modo) assert(not r.piedra)
S.piedra = 0 r = V.Hacia({ c = B.c, n = B.n + 600, o = B.o }) print("cerca:", r.piedra, r.tramos[1].modo) assert(not r.piedra)
S.items[6948] = 0 r = V.Hacia(d) print("sin piedra:", r.piedra) assert(not r.piedra)
-- Recargar la interfaz conserva la elección y el paso
LF.char.ruta.paso = LF.char.ruta.paso LF.char.rama = "balance"
local S2 = P() rawset(S2.E, "LeveOeverChar", LF.char) rawset(S2.E, "LeveOeverDB", LF.db)
S2.entregada, S2.enDiario = S.entregada, S.enDiario
S2.arranca()
assert(S2.LF.char.rama == "balance" and S2.LF.char.ruta.guia == LF.char.ruta.guia and not S2.E.LeveOeverAsistente, "recarga")
assert(#S2.LF.errores == 0 and #LF.errores == 0, LF.errores[1] or S2.LF.errores[1])
print("ok")
-- Tiempo de arranque y del refresco
local t = os.clock() local S3 = P() S3.arranca() print("arranque s", os.clock() - t) S3.LF.Asis.Guarda()
t = os.clock() for i = 1, 200 do S3.LF.R.Refresca() end print("refresco ms", (os.clock() - t) * 1000 / 200)
collectgarbage() print("memoria MB", collectgarbage("count") / 1024)
