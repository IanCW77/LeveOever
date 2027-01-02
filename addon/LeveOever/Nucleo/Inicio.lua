-- Arranque, datos guardados y comandos.
local _, LF = ...
local C, G, L, R = LF.C, LF.G, LF.L, LF.R

local function completa(t, base)
	for k, v in pairs(base) do
		if t[k] == nil then t[k] = type(v) == "table" and completa({}, v) or v end
	end
	return t
end

local function arranca()
	LeveOeverDB = completa(LeveOeverDB or {}, { pos = {} })
	LeveOeverChar = completa(LeveOeverChar or {}, {
		modo = "mision", activo = true, auto = true, grupo = false, opcionales = false, flecha = true, caminos = true, panel = true, zona = true, aviso = true, plegado = false, abre = {}, noofrece = {}, vistos = {},
		ruta = { paso = 1, hechos = {} }, saltadas = {}, hechas = {}, vuelos = {}, medidas = {}, clase = { hecha = {}, no = {}, espera = {} },
	})
	LF.db, LF.char = LeveOeverDB, LeveOeverChar
	LF.yo = C.Jugador()
	LF.LimpiaIdiomas()
	-- Libera las guías que este personaje nunca usará.
	for _, g in ipairs(G.orden) do if not G.EsMia(g, LF.yo) then g.d = "" end end
	LF.F.Inicia()
	LF.U.Inicia()
	LF.Mapa.Inicia()
	LF.A.Inicia()
	LF.Aviso.Inicia()
	R.Inicia()
	LF.Boton.Inicia()
	C_Timer.NewTicker(0.5, function() if not LF.char.activo then return end LF.Seguro(R.Pulso) LF.Seguro(LF.Z.Pulso) end)
	LF.Avisa("LISTO")
	if not LF.char.listo then LF.Asis.Abre() end
end

LF.Al("PLAYER_LOGIN", function()
	-- El primer segundo el juego aún puede no saber qué misiones están hechas.
	C_Timer.After(1.5, function() LF.Seguro(arranca) end)
end)

local ORDENES = {
	[""] = function() LF.Asis.Abre() end,
	panel = function() LF.U.Alterna() end,
	activar = function() LF.Boton.Cambia() end,
	talentos = function() LF.Tal.Ventana() end,
	clase = function() LF.Asis.Clase() end,
	saltar = function() R.Salta() end,
	atras = function() R.Atras() end,
	reiniciar = function() R.Reinicia() LF.Dice(L["Route restarted from your level."]) end,
	area = function()
		LF.char.aviso = LF.char.aviso == false
		LF.Dice(LF.char.aviso and L["AoE helper on. It shows in the AoE modes."] or L["AoE helper off."])
		LF.Aviso.Pinta()
	end,
	informe = function() LF.Asis.Informe() end,
	piedra = function()
		LF.Dice(L["Next hearthstone changes:"])
		for _, x in ipairs(R.ProximasPosadas(6)) do
			print("  - " .. LF.N("area", x.m.a) .. " (" .. LF.N("npc", x.m.n) .. "), " .. L["Levels %d-%d"]:format(x.g.min, x.g.max))
		end
	end,
}
ORDENES.aoe, ORDENES.toggle = ORDENES.area, ORDENES.activar
ORDENES.talents, ORDENES.class, ORDENES.skip, ORDENES.back, ORDENES.reset, ORDENES.report, ORDENES.hearth =
	ORDENES.talentos, ORDENES.clase, ORDENES.saltar, ORDENES.atras, ORDENES.reiniciar, ORDENES.informe, ORDENES.piedra
SLASH_LEVEOEVER1 = "/leveo"
SlashCmdList.LEVEOEVER = function(t)
	if not LF.char then return end
	local fn = ORDENES[strlower(strtrim(t or ""))]
	if fn then LF.Seguro(fn) else LF.Dice(L["Commands: /leveo, /leveo activar, /leveo panel, /leveo talentos, /leveo clase, /leveo piedra, /leveo saltar, /leveo atras, /leveo area, /leveo reiniciar, /leveo informe"]) end
end
