-- luajit caminos.lua : carga los mapas de caminos fuera del juego (con zlib del sistema) y busca rutas a pie de verdad.
package.path = ((arg and arg[0] or ""):match("^(.*/)") or "./") .. "?.lua;" .. package.path
local ffi = require("ffi")
ffi.cdef [[ int uncompress(unsigned char *dest, unsigned long *destLen, const unsigned char *source, unsigned long sourceLen);
typedef struct { const unsigned char *next_in; unsigned avail_in; unsigned long total_in; unsigned char *next_out; unsigned avail_out; unsigned long total_out; const char *msg; void *state; void *a; void *b; void *c; int t; unsigned long ad; unsigned long r; } z_stream;
int inflateInit2_(z_stream *s, int bits, const char *v, int size); int inflate(z_stream *s, int f); int inflateEnd(z_stream *s); ]]
local z = ffi.load("z")
local M = {}
local function abre(datos)
	for _, bits in ipairs({ 15, -15 }) do
		local s = ffi.new("z_stream") s.next_in = ffi.cast("const unsigned char*", datos) s.avail_in = #datos
		if z.inflateInit2_(s, bits, "1.2.11", ffi.sizeof("z_stream")) == 0 then
			local buf, t, r = ffi.new("unsigned char[262144]"), {}, 0
			repeat s.next_out = buf s.avail_out = 262144 r = z.inflate(s, 0) t[#t + 1] = ffi.string(buf, 262144 - s.avail_out) until r ~= 0
			z.inflateEnd(s)
			if r == 1 then return table.concat(t) end
		end
	end
end
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local inv = {} for i = 1, 64 do inv[B64:byte(i)] = i - 1 end
local function de64(s) local t, v, n = {}, 0, 0 for i = 1, #s do local x = inv[s:byte(i)] if x then v = v * 64 + x n = n + 6 if n >= 8 then n = n - 8 local d = 2 ^ n t[#t + 1] = string.char(math.floor(v / d)) v = v % d end end end return table.concat(t) end
-- E: entorno (por defecto, el global); raiz: carpeta de los addons
function M.prepara(E, raiz)
	for _, k in ipairs({ "coroutine", "bit", "string", "table", "math", "pcall", "error", "assert", "select", "rawget", "rawset", "setmetatable", "getmetatable", "unpack", "next", "tostring", "tonumber" }) do if rawget(E, k) == nil then E[k] = _G[k] end end
	E.C_EncodingUtil = { DecompressString = abre, DecodeBase64 = de64 }
	E.Enum = E.Enum or {} E.Enum.CompressionMethod = E.Enum.CompressionMethod or { Deflate = 0, Zlib = 1, Gzip = 2 }
	E.debugprofilestop = function() return os.clock() * 1000 end
	E.geterrorhandler = E.geterrorhandler or function() return error end
	E.wipe = E.wipe or function(t) for k in pairs(t) do t[k] = nil end return t end
	local puesto = {}
	local function carga(nombre)
		if puesto[nombre] then return true end puesto[nombre] = true
		local ns, dir = {}, raiz .. nombre .. "/"
		local f = io.open(dir .. nombre .. ".toc") if not f then return false, "MISSING" end f:close()
		local lista = {}
		for l in io.lines(dir .. nombre .. ".toc") do l = l:gsub("\r", "") if l ~= "" and l:sub(1, 1) ~= "#" then
			l = l:gsub("\\", "/")
			if l:find("%.xml$") then local d = l:match("^(.*/)") or "" for x in io.lines(dir .. l) do local s = x:match('file="([^"]+)"') if s then lista[#lista + 1] = d .. s:gsub("\\", "/") end end else lista[#lista + 1] = l end
		end end
		for _, l in ipairs(lista) do local fn = assert(loadfile(dir .. l)) setfenv(fn, E) fn(nombre, ns) end
		return true
	end
	E.C_AddOns = E.C_AddOns or {} E.C_AddOns.LoadAddOn = carga
	E.C_AddOns.GetAddOnInfo = E.C_AddOns.GetAddOnInfo or function(n) return n end
	return carga
end
if arg and arg[0] and arg[0]:find("caminos%.lua$") then
	local raiz = os.getenv("LEVEO_ADDONS") or "../../addon/"
	local E = setmetatable({}, { __index = _G }) E._G = E
	local carga = M.prepara(E, raiz)
	local t = os.clock() carga("LeveOever_Caminos") print(("carga del motor %.2f s"):format(os.clock() - t))
	local P = assert(E.LeveOeverCaminos)
	for _, m in ipairs({ 0, 1, 2991 }) do assert(P.Available(m), "sin mapa " .. m) end
	local function largo(p) local s = 0 for i = 2, #p do s = s + math.sqrt((p[i].x - p[i - 1].x) ^ 2 + (p[i].y - p[i - 1].y) ^ 2) end return s end
	local mal = 0
	for _, r in ipairs({
		{ 0, "Villadorada -> catedral de Ventormenta", -9464, 62, -8516, 860, "Alliance" },
		{ 0, "Kharanos -> Forjaz", -5601, -530, -4840, -860, "Alliance" },
		{ 1, "El Cruce -> Orgrimmar", -441, -2596, 1634, -4440, "Horde" },
		{ 1, "Trinquete -> El Cruce", -956, -3755, -441, -2596, "Horde" },
		{ 1, "Poblado Pezuña de Sangre -> Cima del Trueno", -2350, -360, -1280, 128, "Horde" },
		{ 0, "Rémol -> Entrañas", 2270, 244, 1586, 240, "Horde" },
		{ 1, "Gadgetzan -> Bucaneros", -7180, -3770, -8076, -5284, "Horde" },
		{ 2991, "Isla Zephras", 2263.6, 771.9, 3505, 796, "Alliance" },
	}) do
		local t0, pts, coste = os.clock(), nil, nil
		local ok, a, b = pcall(P.FindSync, r[1], { x = r[3], y = r[4] }, { x = r[5], y = r[6] }, { profile = r[7] })
		local recta = math.sqrt((r[3] - r[5]) ^ 2 + (r[4] - r[6]) ^ 2)
		if ok and a then print(("%-46s recta %5d  camino %5d  puntos %3d  %.2f s"):format(r[2], recta, largo(a), #a, os.clock() - t0)) else mal = mal + 1 print(r[2], "sin ruta:", tostring(ok and b or a)) end
	end
	collectgarbage() print("memoria MB", math.floor(collectgarbage("count") / 1024))
	assert(mal == 0, mal .. " rutas sin resolver") print("caminos bien")
end
return M
