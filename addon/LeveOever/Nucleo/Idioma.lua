-- Textos propios en inglés y español, y nombres del juego por número.
local _, LF = ...
local C = LF.C

local cliente = GetLocale and GetLocale() or "enUS"
LF.cliente = cliente
LF.es = cliente == "esES" or cliente == "esMX"

local ES = {
	["Put your armor on first"] = "Ponte primero la armadura",
	["Renew your intellect"] = "Renueva tu intelecto",
	["Shield up, then gather them"] = "Ponte la barrera y júntalos",
	["Gather %d melee enemies"] = "Junta %d enemigos cuerpo a cuerpo",
	["Turn on enemy nameplates so I can count them"] = "Activa las placas de los enemigos para poder contarlos",
	["Nobody on you"] = "Nadie te persigue",
	["Keep it up; cut it when they reach you"] = "Sigue; córtala cuando te alcancen",
	["Keep channeling"] = "Sigue canalizando",
	["Too many: freeze and run"] = "Son demasiados: congela y corre",
	["Too many: get away"] = "Son demasiados: aléjate",
	["Just one: kill it normally"] = "Solo hay uno: mátalo normal",
	["Keep gathering: %d of %d"] = "Sigue juntando: %d de %d",
	["When they are all on top of you"] = "Cuando los tengas a todos encima",
	["Blink away from them"] = "Aléjate de ellos",
	["Run: they are frozen"] = "Corre: están congelados",
	["Finish them one by one"] = "Remátalos uno a uno",
	["They are low: finish them when they reach you"] = "Les queda poco: remátalos cuando lleguen",
	["On top of the frozen pack"] = "Encima del grupo congelado",
	["Freeze them again"] = "Congélalos otra vez",
	["Stay next to them"] = "Quédate pegado a ellos",
	["In front of them, on their path"] = "Delante de ellos, en su camino",
	["Again, further back"] = "Otra, más atrás",
	["When they get close, then step back"] = "Cuando se acerquen; luego retrocede",
	["No mana: only if they are far"] = "Sin maná: solo si están lejos",
	["No mana: get away"] = "Sin maná: aléjate",
	["No mana: use your wand or run"] = "Sin maná: usa la varita o corre",
	["Run and wait for Frost Nova"] = "Corre y espera la Nova",
	["max %d"] = "máx. %d",
	["safe"] = "seguros",
	["No verified rotation for your class"] = "Sin rotación comprobada para tu clase",
	["Elite: the count does not apply"] = "Hay un élite: la cuenta no vale",
	["One is casting: %s or break line of sight"] = "Uno lanza un hechizo: %s o córtale la vista",
	["Full health lasts about %d s if they all hit you"] = "Si te pegan todos, la vida llena dura unos %d s",
	["With %d you die"] = "Con %d mueres",
	["estimate"] = "estimado",
	["About %d Blizzards"] = "Unas %d Ventiscas",
	["mana for %d"] = "maná para %d",
	["Now: %s"] = "Ya: %s",
	["Potion and run"] = "Poción y corre",
	["Low mana: drink before you pull"] = "Poco maná: bebe antes de juntar",
	["AoE helper on. It shows in the AoE modes."] = "Aviso de área activado. Sale en los modos con área.",
	["AoE helper off."] = "Aviso de área apagado.",
	["On-screen AoE helper: spell to press and how many enemies you can take"] = "Aviso de área en pantalla: qué hechizo toca y cuántos enemigos aguantas",
	["Accept: %s"] = "Acepta: %s", ["Turn in: %s"] = "Entrega: %s", ["with %s"] = "con %s", ["not finished yet"] = "aún sin completar",
	["Kill %s"] = "Mata a %s", ["Collect %s"] = "Consigue %s", ["from %s"] = "de %s", ["Complete: %s"] = "Completa: %s", ["Use %s"] = "Usa %s",
	["Click %s"] = "Haz clic en %s", ["Talk to %s"] = "Habla con %s", ["Go to %s"] = "Ve a %s", ["the marked point"] = "el punto marcado",
	["Fly to %s"] = "Vuela a %s", ["Learn the flight path: %s"] = "Aprende la ruta de vuelo: %s", ["Set your hearthstone here: %s"] = "Cambia aquí tu piedra de hogar: %s",
	["Train your class: %s"] = "Entrena tu clase: %s", ["Train with %s"] = "Entrena con %s", ["Sell and repair"] = "Vende y repara", ["Buy %s"] = "Compra %s",
	["Reach level %s"] = "Sube a nivel %s", ["Enter %s"] = "Entra en %s", ["Equip %s"] = "Equipa %s", ["Abandon: %s"] = "Abandona: %s",
	["Die on purpose and resurrect at the spirit healer: %s"] = "Muere a propósito y resucita con el ángel de resurrección: %s",
	["with this item: %s"] = "con este objeto: %s", ["needs level %d"] = "pide nivel %d", ["elite, level %s"] = "élite, nivel %s", ["group of %s"] = "grupo de %s", ["dungeon"] = "mazmorra", ["escort"] = "escolta",
	["take %s first"] = "antes haz %s", ["time limit: %d min"] = "límite: %d min", ["your class trainer"] = "tu entrenador de clase",
	["On the way"] = "De paso", ["Step %d of %d"] = "Paso %d de %d", ["Class quest"] = "Misión de clase", ["Levels %d-%d"] = "Niveles %d-%d",
	["Skip"] = "Saltar", ["Back"] = "Atrás", ["Setup"] = "Ajustes", ["Talents"] = "Talentos", ["Class"] = "Clase",
	["%d min"] = "%d min", ["%d s"] = "%d s",
	["Walk to the flight master"] = "Ve al maestro de vuelo", ["Take the flight"] = "Toma el vuelo", ["Walk to the boat"] = "Ve al barco", ["Walk to the zeppelin"] = "Ve al zepelín",
	["Walk to the tram"] = "Ve al tranvía", ["Walk to the airship"] = "Ve a la nave aérea", ["Walk to the portal"] = "Ve al portal",
	["Use your hearthstone now: saves about %d min"] = "Usa ahora tu piedra de hogar: ahorras unos %d min",
	["Hearthstone ready in %d min"] = "Piedra de hogar lista en %d min", ["Hearthstone ready"] = "Piedra de hogar lista", ["bound to %s"] = "ligada a %s",
	["Keep the hearthstone: a longer trip is coming"] = "Guarda la piedra: pronto viene un viaje más largo", ["Use hearthstone"] = "Usar piedra de hogar",
	["Another zone or continent"] = "Otra zona o continente", ["No position for this step"] = "Este paso no tiene posición",
	["Route finished. Congratulations on level 60!"] = "Ruta terminada. ¡Felicidades por el nivel 60!",
	["Route finished. Do the quests you have left, or turn on group quests, to reach 60."] = "Ruta terminada. Para llegar al 60, haz las misiones que te queden o activa las de grupo.",
	["There is no verified route for your race and faction. Talents and XP tracking still work."] = "No hay una ruta comprobada para tu raza y facción. Los talentos y la medición de experiencia sí funcionan.",
	["You are %d levels below this zone. Kill enemies near your quests until you catch up."] = "Vas %d niveles por debajo de esta zona. Mata enemigos cerca de tus misiones hasta alcanzarla.",
	["Class quest first: %s"] = "Primero tu misión de clase: %s", ["Back to the route"] = "De vuelta a la ruta",
	["XP/h: %s"] = "Exp/h: %s", ["quests %d%%"] = "misiones %d%%", ["level up in %s"] = "subes en %s",
	["Welcome"] = "Bienvenido", ["This is what the game says about your character. Pick how you want to level."] = "Esto dice el juego de tu personaje. Elige cómo quieres levear.",
	["%s, %s, level %d"] = "%s, %s, nivel %d", ["Which talent tree?"] = "¿Qué rama de talentos?", ["recommended"] = "recomendada",
	["How do you want to level?"] = "¿Cómo quieres levear?", ["Quests"] = "Misiones", ["Quests and AoE"] = "Misiones y área", ["AoE only"] = "Solo área",
	["The full route, from 1 to 60."] = "La ruta completa, del 1 al 60.",
	["Follow the route and, on kill quests, group several enemies if your class can take it."] = "Sigue la ruta y, en las misiones de matar, junta varios enemigos si tu clase aguanta.",
	["There is no verified AoE route for your class: it measures your XP per hour and compares it with your questing."] = "No hay ruta de área comprobada para tu clase: mide tu experiencia por hora y la compara con la de tus misiones.",
	["Quests until level 21. From there, camps where you kill in groups, up to 60."] = "Misiones hasta el nivel 21. Desde ahí, campamentos donde matas en grupo, hasta el 60.",
	["Kill groups here until level %s"] = "Mata en grupo aquí hasta el nivel %s", ["%s XP"] = "%s de experiencia",
	["Accept and turn in route quests by itself"] = "Aceptar y entregar por ti las misiones recomendadas", ["Pick up every useful quest nearby, not only the route's"] = "Recoger todas las misiones útiles de la zona, no solo las de la ruta",
	["Quests to pick up nearby: %d"] = "Misiones para recoger cerca: %d", ["Quests nearby"] = "Misiones cerca", ["Click to open or close"] = "Clic para abrir o cerrar",
	["Click the title to fold the panel. Drag it to move it."] = "Clic en el título: pliega el panel. Arrástralo para moverlo.", ["and %d more"] = "y %d más", ["Next point"] = "Siguiente punto", ["Set your hearthstone here"] = "Cambia aquí tu piedra de hogar",
	["Also here"] = "También aquí", ["Turn in nearby"] = "Entrega cerca", ["for %s"] = "para %s",
	["and %d more: open the map"] = "y %d más: abre el mapa", ["quest level %d"] = "misión de nivel %d", ["Done in another zone"] = "Se hace en otra zona", ["Quest log almost full: turn in or abandon some first"] = "Diario casi lleno: antes entrega o abandona alguna",
	["In sight: %s"] = "A la vista: %s",
	["Click: the arrow goes there. Right-click: do not suggest this quest again."] = "Clic: la flecha va ahí. Clic derecho: no volver a proponer esta misión.",
	["Include group and elite quests"] = "Incluir misiones de grupo y élite",
	["Include optional class quests (gear, no abilities)"] = "Incluir misiones de clase opcionales (equipo, sin habilidades)", ["Show the arrow"] = "Mostrar la flecha",
	["The arrow follows the paths (uses more memory)"] = "La flecha sigue los caminos (usa más memoria)",
	["Start"] = "Empezar", ["Save"] = "Guardar", ["You can open this again with /leveo."] = "Puedes volver a abrir esto con /leveo.",
	["Next point: %s"] = "Siguiente punto: %s", ["Plan complete"] = "Plan completo", ["Points to spend: %d"] = "Puntos por gastar: %d",
	["%s, rank %d of %d"] = "%s, rango %d de %d", ["Open your talents: the gold ring marks the next one."] = "Abre tus talentos: el aro dorado marca el siguiente.",
	["Your points do not match this plan. The rest of the plan still applies."] = "Tus puntos no coinciden con este plan. El resto del plan sigue valiendo.",
	["Forever changed this talent tree: %d talents of the plan were not found."] = "Forever cambió este árbol: no encontré %d talentos del plan.",
	["Talents start at level 10."] = "Los talentos empiezan en el nivel 10.", ["The game has not loaded your talents yet."] = "El juego aún no cargó tus talentos.",
	["Leveo: point %d of the plan"] = "Leveo: punto %d del plan", ["Leveo: take this one now"] = "Leveo: toma este ahora",
	["You have a talent point: %s"] = "Tienes un punto de talento: %s", ["Tree"] = "Rama",
	["Class quests"] = "Misiones de clase", ["Needed"] = "Necesaria", ["Recommended"] = "Recomendada", ["Optional"] = "Opcional",
	["Do now"] = "Hacer ahora", ["Skip it"] = "Omitir", ["done"] = "hecha", ["at level %d"] = "en el nivel %d", ["skipped"] = "omitida", ["not available"] = "no disponible", ["in progress"] = "en curso", ["available"] = "disponible",
	["None for your character."] = "Ninguna para tu personaje.", ["optional: only gear or experience, no ability"] = "opcional: solo da equipo o experiencia, no una habilidad",
	["AoE test"] = "Prueba de área", ["Pull 3 or more melee enemies, levels %d to %d."] = "Junta 3 o más enemigos cuerpo a cuerpo, de nivel %d a %d.",
	["Your AoE: %s XP/h. Your quests: %s XP/h."] = "Tu área: %s exp/h. Tus misiones: %s exp/h.", ["AoE is winning: keep going."] = "El área va ganando: sigue así.",
	["Quests are winning: go back to the route."] = "Las misiones van ganando: vuelve a la ruta.", ["Keep going a few more minutes to compare."] = "Sigue unos minutos más para comparar.",
	["not measured yet"] = "sin medir aún", ["Pull the group together before you kill."] = "Junta el grupo antes de matar.",
	["Next hearthstone changes:"] = "Próximos cambios de piedra de hogar:", ["Marked on your map."] = "Marcado en tu mapa.", ["tip in English"] = "consejo en inglés",
	["Report copied below. Press Ctrl+C and send it."] = "Este es el informe. Pulsa Ctrl+C y envíalo.", ["LeveOever is on."] = "LeveOever está encendido.", ["LeveOever is off."] = "LeveOever está apagado.", ["Click: turn on or off"] = "Clic: encender o apagar", ["Right-click: setup"] = "Clic derecho: ajustes",
	["Drag to move it around the minimap"] = "Arrastra para moverlo por el minimapa",
	["Commands: /leveo, /leveo activar, /leveo panel, /leveo talentos, /leveo clase, /leveo piedra, /leveo saltar, /leveo atras, /leveo area, /leveo reiniciar, /leveo informe"] = "Comandos: /leveo, /leveo activar, /leveo panel, /leveo talentos, /leveo clase, /leveo piedra, /leveo saltar, /leveo atras, /leveo area, /leveo reiniciar, /leveo informe",
	["right-click %s in your bags"] = "clic derecho en %s, en tus bolsas", ["%d yd"] = "%d yd",
	["Right-click to mark it as done"] = "Clic derecho para darlo por hecho",
	["Talk to %s and confirm the change."] = "Habla con %s y confirma el cambio.", ["Talk to the innkeeper and confirm the change."] = "Habla con el tabernero y confirma el cambio.",
	["The addon never uses it for you: press the stone button."] = "El addon no la usa por ti: pulsa el botón de la piedra.", ["Close"] = "Cerrar", ["Show panel"] = "Mostrar panel", ["Your quest log is almost full."] = "Tu diario de misiones está casi lleno.", ["Route restarted from your level."] = "Ruta recalculada desde tu nivel.",
}
local L = setmetatable({}, { __index = function(_, k) return LF.es and ES[k] or k end })
LF.L = L
LF.TextosPropios = ES

---------------------------------------------------------------- Nombres por número
-- Primero lo que diga el juego en su idioma; si aún no lo sabe, la copia incluida; si no, el inglés.
local indices = {}
local function copia(idioma, tipo, id)
	local n = LF.Nombres and LF.Nombres[idioma] and LF.Nombres[idioma][tipo]
	if not n then return nil end
	if type(n) == "string" then
		local t = {}
		for i, v in n:gmatch("(%d+)=([^\n]*)") do t[tonumber(i)] = v end
		LF.Nombres[idioma][tipo] = t
		n = t
	end
	return n[id]
end
local function guardado(tipo, id)
	local t
	if cliente == "esMX" then t = copia("esMX", tipo, id) or copia("esES", tipo, id)
	elseif cliente == "esES" then t = copia("esES", tipo, id) or copia("esMX", tipo, id) end
	return t or copia("enUS", tipo, id)
end
local vivo = {
	quest = function(id) return C.TituloMision(id) end,
	item = function(id) return C.Llama(C_Item and C_Item.GetItemNameByID, id) end,
	spell = function(id) return C.Llama(C_Spell and C_Spell.GetSpellName, id) end,
	area = function(id) return C.NombreArea(id) end,
	zone = function(id) return C.NombreMapa(id) end,
}
local OFICIO = { -- profesiones por número de habilidad: inglés, español
	[40] = { "Poisons", "Venenos" }, [129] = { "First Aid", "Primeros auxilios" }, [164] = { "Blacksmithing", "Herrería" }, [165] = { "Leatherworking", "Peletería" },
	[171] = { "Alchemy", "Alquimia" }, [182] = { "Herbalism", "Herboristería" }, [185] = { "Cooking", "Cocina" }, [186] = { "Mining", "Minería" },
	[197] = { "Tailoring", "Sastrería" }, [202] = { "Engineering", "Ingeniería" }, [333] = { "Enchanting", "Encantamiento" }, [356] = { "Fishing", "Pesca" },
	[393] = { "Skinning", "Desuello" }, [633] = { "Lockpicking", "Forzar cerraduras" }, [762] = { "Riding", "Equitación" }, [773] = { "Inscription", "Inscripción" },
}
function LF.N(tipo, id)
	if not id then return "?" end
	if tipo == "skill" and OFICIO[id] then return OFICIO[id][LF.es and 2 or 1] end
	local t = vivo[tipo] and vivo[tipo](id)
	if type(t) == "string" and t ~= "" then return t end
	return guardado(tipo, id) or ("#" .. id)
end

-- Texto de la guía por número, en el idioma del cliente. Segundo valor: true si solo existe en inglés.
function LF.T(i)
	if not i then return nil end
	local en = LF.TextosEN[i]
	if not en then return nil end
	local t, soloIngles = en, false
	if LF.es then
		t = LF.TextosES[i]
		if not t then
			t = en
			soloIngles = en:gsub("{%w+:%d+}", ""):find("%a%a%a") ~= nil
		end
	end
	return (t:gsub("{(%w+):(%d+)}", function(tipo, id) return LF.N(tipo, tonumber(id)) end)), soloIngles
end

-- Suelta los idiomas que este cliente no usa.
function LF.LimpiaIdiomas()
	if LF.es then return end
	LF.TextosES = {}
	LF.Nombres.esMX, LF.Nombres.esES = nil, nil
end
