-- Experiencia por hora: lo que dan las misiones y lo que dan los enemigos, medido en tu personaje.
local _, LF = ...
local C = LF.C
local X = { total = 0, mision = 0 }
LF.X = X

local anterior, topeAnterior, nivelAnterior
local muestras = {} -- { t, xp } de los últimos 20 min
local activo, ultimo = 0, nil

local function lee()
	return C.Limpio(UnitXP and UnitXP("player")), C.Limpio(UnitXPMax and UnitXPMax("player")), C.Nivel()
end

local function medida()
	local k = LF.char.modo == "area" and "area" or "mision"
	local m = LF.char.medidas[k]
	-- Solo cuentan los últimos niveles: al subir, la medida vieja deja de valer.
	if not m or m.nivel and C.Nivel() - m.nivel > 3 then m = { xp = 0, s = 0, nivel = C.Nivel() } LF.char.medidas[k] = m end
	return m
end

local function gana()
	local xp, tope, nivel = lee()
	if not (xp and tope) then return end
	if anterior then
		local d = xp - anterior
		if nivel > nivelAnterior or d < 0 then d = topeAnterior - anterior + xp end
		if d > 0 then
			local t = GetTime()
			X.total = X.total + d
			muestras[#muestras + 1] = { t, d }
			local m = medida()
			m.xp = m.xp + d
			-- Tiempo jugado de verdad: los descansos de más de 3 min no cuentan.
			if ultimo then
				local s = math.min(t - ultimo, 180)
				activo, m.s = activo + s, m.s + s
			end
			ultimo = t
		end
	end
	anterior, topeAnterior, nivelAnterior = xp, tope, nivel
end
LF.Al("PLAYER_XP_UPDATE", gana)
LF.Al("PLAYER_LEVEL_UP", function() C_Timer.After(0.2, gana) end)
LF.Al("PLAYER_ENTERING_WORLD", function() if not anterior then gana() end end)
LF.Al("QUEST_TURNED_IN", function(_, _, xp) X.mision = X.mision + (tonumber(C.Limpio(xp)) or 0) end)

-- Exp/h de los últimos 20 min de juego; nil si aún hay poco que medir.
function X.PorHora()
	local ahora = GetTime()
	while muestras[1] and ahora - muestras[1][1] > 1200 do table.remove(muestras, 1) end
	if #muestras < 2 then return nil end
	local s, suma = ahora - muestras[1][1], 0
	for i = 2, #muestras do suma = suma + muestras[i][2] end
	if s < 120 then return nil end
	return suma / s * 3600
end
function X.ParaSubir()
	local h = X.PorHora()
	local xp, tope = lee()
	if h and h > 0 and xp and tope then return (tope - xp) / h * 3600 end
end
function X.PartMisiones() return X.total > 0 and math.min(100, X.mision / X.total * 100) or nil end
-- Comparación entre área y misiones; hace falta un mínimo de 5 min en cada una.
function X.Compara()
	local a, m = LF.char.medidas.area, LF.char.medidas.mision
	local function v(t) return t and t.s >= 300 and t.xp / t.s * 3600 or nil end
	return v(a), v(m)
end
function X.Corto(n)
	if not n then return "?" end
	if n >= 1000000 then return ("%.1fM"):format(n / 1000000) end
	if n >= 1000 then return ("%.1fk"):format(n / 1000) end
	return ("%d"):format(n)
end
