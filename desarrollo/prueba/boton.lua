-- Botón de encendido y apagado: se deja recoger por MinimapButtonButton, apaga todo y se acuerda.
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local idioma = arg[1] or "esMX"
local MAGO = { clase = "MAGE", raza = "Human", faccion = "Alliance", nivel = 1 }
local S = J.nuevo(idioma, MAGO, { mapa = true })
local E, LF = S.E, S.LF
local b = assert(E.LeveOeverMinimapButton, "el botón no existe antes de entrar")
assert(b.padre == E.Minimap and b.tipo == "Button")
b.guiones.OnClick(b, "LeftButton") b.guiones.OnEnter(b) -- antes de cargar los datos no hace nada malo
local acepta = 0
E.AcceptQuest = function() acepta = acepta + 1 end
S.arranca()
LF.Asis.Guarda() E.LeveOeverAsistente:Hide() S.pasa(1)
local panel, flecha = LF.U.Marco(), E.LeveOeverFlecha
local function tic() flecha.guiones.OnUpdate(flecha, 1) S.pasa(0.6) end
local function marcas() LF.Mapa.Pinta() local n = 0 for _, o in ipairs(S.marcos) do if o.padre == E.WorldMapFrame.ScrollContainer.Child and o.tipo == "Frame" and o.visto then n = n + 1 end end return n end
S.mapa = LF.R.paso.metas[1].pos and LF.R.paso.metas[1].pos.m or S.mapa
tic()
local function quest() local q for _, s in ipairs(LF.G.Pasos(LF.R.guia, LF.yo)) do for _, m in ipairs(s.metas) do if m.tipo == "accept" and not q and LF.R.Permite(m) then q = m.q end end end return q end
local q = assert(quest()) E.GetQuestID = function() return q end
local texto = flecha.que.texto
assert(panel.visto and texto ~= "" and LF.char.activo and not b.icon.gris and marcas() > 0, "encendido")
S.evento("QUEST_DETAIL") assert(acepta == 1, "encendido acepta")
-- Lo que hace MinimapButtonButton al recogerlo: le cambia el padre y anula su colocación.
local caja, movido = E.CreateFrame("Frame", nil, E.UIParent), false
b:SetParent(caja)
b.SetPoint = function() movido = true end b.ClearAllPoints = b.SetPoint
LF.Boton.Coloca() b.guiones.OnDragStart(b) assert(not movido and not b.guiones.OnUpdate, "recogido, no se mueve")
-- Apagado
local errores = #LF.errores
b.guiones.OnClick(b, "LeftButton") tic()
assert(not LF.char.activo and not panel.visto and flecha.que.texto == "" and not flecha.img.visto and marcas() == 0 and b.icon.gris == true, "apagado lo oculta todo")
S.evento("QUEST_DETAIL") assert(acepta == 1, "apagado no acepta misiones")
local antes = #S.salida S.nivel = 11 S.evento("PLAYER_LEVEL_UP") S.pasa(3) tic() assert(#S.salida == antes, "apagado habla: " .. tostring(S.salida[#S.salida]))
LF.Avisa("RUTA") LF.U.Pinta() assert(not panel.visto)
b.guiones.OnClick(b, "RightButton") assert(E.LeveOeverAsistente.visto, "clic derecho abre los ajustes")
LF.Asis.Guarda() assert(not LF.char.activo and not panel.visto, "guardar ajustes no lo enciende")
-- Encendido otra vez, también con el menú del juego y con las órdenes
b.guiones.OnClick(b, "LeftButton") tic() assert(panel.visto and flecha.que.texto ~= "" and marcas() > 0 and not b.icon.gris, "vuelve")
E.LeveOever_Compartimento("LeveOever", "LeftButton") assert(not LF.char.activo and not panel.visto)
E.SlashCmdList.LEVEOEVER("activar") assert(LF.char.activo and panel.visto)
E.SlashCmdList.LEVEOEVER("activar") E.SlashCmdList.LEVEOEVER("panel") assert(LF.char.activo and panel.visto, "/leveo panel lo enciende")
b.guiones.OnEnter(b) b.guiones.OnLeave(b)
assert(#LF.errores == errores and errores == 0, LF.errores[1])
-- Apagado se queda apagado al volver a entrar
LF.char.activo = false
local T = J.nuevo(idioma, MAGO) T.E.LeveOeverChar, T.E.LeveOeverDB = LF.char, LF.db T.arranca()
assert(not T.LF.char.activo and not T.LF.U.Marco().visto and T.E.LeveOeverMinimapButton.icon.gris == true and #T.LF.errores == 0, "no recuerda que estaba apagado")
-- Quien viene de la 1.4.0 no tiene el dato: queda encendido.
LF.char.activo = nil
T = J.nuevo(idioma, MAGO) T.E.LeveOeverChar, T.E.LeveOeverDB = LF.char, LF.db T.arranca() assert(T.LF.char.activo and T.LF.U.Marco().visto)
if idioma ~= "enUS" then
	for t in io.open((os.getenv("LEVEO_ADDON") or ((arg[0]:match("^(.*/)") or "./") .. "../../addon/LeveOever/")) .. "Interfaz/Boton.lua"):read("*a"):gmatch('L%["(.-)"%]') do assert(LF.L[t] ~= t, "sin traducir: " .. t) end
end
print("botón bien", idioma)
