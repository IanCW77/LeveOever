-- luajit unaclase.lua fac raza clase guia nivel : estado de cada meta de aceptar/entregar, con su motivo, en un personaje limpio
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local J = require("juego")
local S = J.nuevo("enUS", { clase = arg[3], raza = arg[2], faccion = arg[1], nivel = tonumber(arg[5]) })
S.arranca()
local LF = S.LF
local g = LF.G.todas[arg[4]]
for i, s in ipairs(LF.G.Pasos(g, LF.yo)) do
	local w = {} for _, c in ipairs(s.cuando or {}) do w[#w + 1] = (c.no and "!" or "") .. c.k .. "=" .. c.v end
	print("#" .. i, table.concat(w, "|"), s.sk and "sk" or "", s.l or "", (LF.T(s.n) or ""):sub(1, 160))
	for _, m in ipairs(s.metas) do
		local e, b, _, _, por = LF.R.Estado(m, s)
		print("    ", (LF.R.Texto(m)), "q" .. tostring(m.q), "ml" .. tostring(m.ml), "pr " .. table.concat(m.pr or {}, ","), "pa " .. table.concat(m.pa or {}, ","), "cl " .. table.concat(m.cl or {}, ","), m.g or "", m.op and "op" or "", m.lv or "", e, por or "")
	end
end
