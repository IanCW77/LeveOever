-- luajit camina.lua : un personaje simulado sigue la flecha por los caminos, a 7 yardas por segundo, y tiene que llegar.
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J, M = require("juego"), require("caminos")
local raiz = os.getenv("LEVEO_ADDONS") or "../../addon/"
local peor = 0
local function anda(titulo, yo, c, n0, o0, n1, o1)
	local S = J.nuevo("esMX", yo) S.arranca() S.LF.Asis.Guarda()
	local LF, E = S.LF, S.E
	local carga = M.prepara(E, raiz)
	E.C_AddOns.LoadAddOn = function(x) local v = E.CreateFrame E.CreateFrame = nil local ok = carga(x) E.CreateFrame = v return ok end
	S.pos = { c, n0, o0 }
	local d = { c = c, n = n1, o = o1 }
	local pasos, conCamino, andado, corte = 0, 0, 0, 0
	while LF.V.Dist(c, S.pos[2], S.pos[3], c, n1, o1) > 8 do
		pasos = pasos + 1
		if pasos > 6000 then break end
		S.pasa(0.25)
		local t = os.clock()
		local x, y, faltan = LF.K.Punto(c, S.pos[2], S.pos[3], d)
		if x and conCamino > 2 then peor = math.max(peor, os.clock() - t) end
		if x then
			conCamino = conCamino + 1
			-- ¿Cuánto se aparta el personaje del camino comprobado?
			local k, m = LF.K.Actual(), 1e9
			for i = 1, #k.p - 1 do
				local a, b = k.p[i], k.p[i + 1]
				local vx, vy = b.x - a.x, b.y - a.y
				local t = math.max(0, math.min(1, ((S.pos[2] - a.x) * vx + (S.pos[3] - a.y) * vy) / math.max(1e-9, vx * vx + vy * vy)))
				m = math.min(m, math.sqrt((a.x + vx * t - S.pos[2]) ^ 2 + (a.y + vy * t - S.pos[3]) ^ 2))
			end
			corte = math.max(corte, m)
		elseif conCamino == 0 then x, y = S.pos[2], S.pos[3] -- espera la ruta en el sitio
		else x, y = n1, o1 end
		local v = math.sqrt((x - S.pos[2]) ^ 2 + (y - S.pos[3]) ^ 2)
		if v > 0 then local a = math.min(1.75, v) S.pos[2], S.pos[3] = S.pos[2] + (x - S.pos[2]) / v * a, S.pos[3] + (y - S.pos[3]) / v * a andado = andado + a end
	end
	local fin = LF.V.Dist(c, S.pos[2], S.pos[3], c, n1, o1)
	print(("%-46s recta %5d  andado %5d  con camino %3d%%  se aparta %.1f yd  %s"):format(titulo, LF.V.Dist(c, n0, o0, c, n1, o1), andado, conCamino / pasos * 100, corte, fin <= 8 and "llega" or "NO LLEGA, a " .. math.floor(fin)))
	assert(#LF.errores == 0, LF.errores[1])
	return fin <= 8
end
local A, H = { clase = "MAGE", raza = "Human", faccion = "Alliance", nivel = 20 }, { clase = "MAGE", raza = "Troll", faccion = "Horde", nivel = 20 }
local bien = true
for _, r in ipairs({ { "Villadorada -> catedral de Ventormenta", A, 0, -9464, 62, -8516, 860 }, { "Kharanos -> Forjaz", A, 0, -5601, -530, -4840, -860 }, { "El Cruce -> Orgrimmar", H, 1, -441, -2596, 1634, -4440 },
	{ "Remol -> Entrañas", H, 0, 2270, 244, 1586, 240 }, { "Gadgetzan -> Bucaneros", H, 1, -7180, -3770, -8076, -5284 }, { "Isla Zephras", A, 2991, 2263.6, 771.9, 3505, 796 } }) do
	bien = anda(unpack(r)) and bien
end
-- Sin los mapas instalados, la flecha sigue en línea recta y no hay errores
local S = J.nuevo("esMX", A) S.arranca() S.LF.Asis.Guarda() S.E.C_AddOns.LoadAddOn = function() return false, "MISSING" end
assert(S.LF.K.Punto(0, -9464, 62, { c = 0, n = -8516, o = 860 }) == nil and #S.LF.errores == 0)
-- Apagada en las opciones
S.LF.char.caminos = false assert(S.LF.K.Punto(0, -9464, 62, { c = 0, n = -8516, o = 860 }) == nil)
print(("lo que más tarda la flecha en un cuadro: %.1f ms"):format(peor * 1000))
assert(bien, "alguna caminata no llega") print("caminata bien")
