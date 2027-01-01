-- Acepta y entrega las misiones de la ruta y las que el panel recomienda en la zona, si el jugador lo activó. Con Mayús pulsado no hace nada.
-- Nunca elige una recompensa entre varias ni toca misiones que piden dinero.
local _, LF = ...
local C, G = LF.C, LF.G
local A = {}
LF.A = A

local function activo() return LF.char and LF.char.auto and not IsShiftKeyDown() end

-- Misiones que la ruta toma: las de la guía actual, las de paso y las de la guía a la que se vuelve.
local cache, de = {}, nil
local function deRuta(q)
	local R = LF.R
	if not (q and R.guia) or LF.char.saltadas[q] then return false end
	if de ~= R.guia then
		cache, de = {}, R.guia
		local lista = { R.guia }
		local v = LF.char.ruta.vuelta
		if v then lista[2] = G.todas[v.guia] end
		for _, g in ipairs(lista) do
			for _, s in ipairs(G.Pasos(g, LF.yo)) do for _, m in ipairs(s.metas) do if m.q then cache[m.q] = cache[m.q] or m end end end
		end
	end
	return cache[q] ~= nil
end
A.DeRuta = deRuta
local function acepta(q)
	if not deRuta(q) then return LF.Z.Recomienda(q) end
	-- Una misión de grupo que el jugador no pidió no se toma sola.
	for _, s in ipairs(G.Pasos(LF.R.guia, LF.yo)) do
		for _, x in ipairs(s.metas) do if x.q == q and x.tipo == "accept" and not LF.R.Permite(x) then return false end end
	end
	return true
end
local function entrega(q) return LF.char.saltadas[q] == nil and (deRuta(q) or LF.Z.Conoce(q)) end

LF.Al("QUEST_DETAIL", function()
	if not activo() then return end
	local q = C.Llama(GetQuestID)
	if not acepta(q) then return end
	if C.Llama(QuestGetAutoAccept) then C.Llama(AcknowledgeAutoAcceptQuest) else AcceptQuest() end
end)
LF.Al("QUEST_PROGRESS", function()
	if not activo() or not entrega(C.Llama(GetQuestID)) then return end
	if (C.Llama(GetQuestMoneyToGet) or 0) > 0 then return end
	if C.Llama(IsQuestCompletable) then CompleteQuest() end
end)
LF.Al("QUEST_COMPLETE", function()
	if not activo() or not entrega(C.Llama(GetQuestID)) then return end
	if (C.Llama(GetQuestMoneyToGet) or 0) > 0 then return end
	local n = C.Llama(GetNumQuestChoices) or 0
	if n <= 1 then GetQuestReward(n) end
end)
LF.Al("GOSSIP_SHOW", function()
	local I = C_GossipInfo
	if not activo() or not I then return end
	for _, q in ipairs(C.Llama(I.GetActiveQuests) or {}) do
		if q.questID and q.isComplete and entrega(q.questID) then I.SelectActiveQuest(q.questID) return end
	end
	for _, q in ipairs(C.Llama(I.GetAvailableQuests) or {}) do
		if q.questID and acepta(q.questID) then I.SelectAvailableQuest(q.questID) return end
	end
end)
LF.Al("QUEST_GREETING", function()
	if not activo() then return end
	for i = 1, C.Llama(GetNumActiveQuests) or 0 do
		local q = C.Llama(GetActiveQuestID, i)
		if q and C.Lista(q) and entrega(q) then SelectActiveQuest(i) return end
	end
	for i = 1, C.Llama(GetNumAvailableQuests) or 0 do
		local _, _, _, _, q = C.Llama(GetAvailableQuestInfo, i)
		if q and acepta(q) then SelectAvailableQuest(i) return end
	end
end)
