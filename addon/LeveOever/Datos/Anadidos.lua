-- Misiones añadidas en la versión 1.1: cadenas de clase que faltaban, objetos que inician misión y sus nombres.
-- Datos de forever-db (GPL-3.0) y las páginas anotadas en FUENTES.md. Lo escribe desarrollo/tools/anadidos.py. Ver CREDITOS.txt.
local _, LF = ...

local function texto(k, en, es) LF.TextosEN[k], LF.TextosES[k] = en, es end
texto("pv1", "She waits in Stormwind's cathedral. This chain opens after the cloak chain. Its last part is inside the Scarlet Monastery Cathedral: you need a group and the Scarlet Key.", "Está en la catedral de Ventormenta. Esta cadena se abre al terminar la de la capa. Su última parte está dentro de la Catedral del Monasterio Escarlata: necesitas grupo y la Llave Escarlata.")
texto("pv2", "{object:423703}", "{object:423703}")
texto("pv3", "The hammer lies in the Mannoroc Coven, in the south of {zone:1443}, among level 38-39 Burning Blade demonists.", "El martillo está en el Aquelarre Mannoroc, al sur de {zone:1443}, entre brujos Filo Ardiente de nivel 38 a 39.")
texto("pv4", "{npc:4668}", "{npc:4668}")
texto("pv5", "The Torn Letter is a rare drop, so this can take a while.", "La carta rota cae pocas veces: esto puede tardar.")
texto("pv6", "{npc:3179}", "{npc:3179}")
texto("pv7", "He is the fishing trainer of Menethil Harbor, in {zone:1437}. The quest does not point you to him.", "Es el instructor de pesca del Puerto de Menethil, en {zone:1437}. La misión no te dice que vayas con él.")
texto("pv8", "Newman's Landing", "Newman's Landing")
texto("pv9", "Use the Old Dinghy near the docks. It takes you to Newman's Landing.\nCareful: when you search the body, a level 40 elite assassin attacks you. Arrive with full health and mana.", "Usa el bote viejo que hay cerca de los muelles: te lleva a la costa donde está el cuerpo.\nCuidado: al registrar el cuerpo te ataca una asesina élite de nivel 40. Llega con la vida y el maná llenos.")
texto("pv10", "the Old Dinghy", "el bote viejo")
texto("pv11", "{npc:218908}", "{npc:218908}")
texto("pv12", "She drops the Orders from the Grand Crusader: right-click them to start the next quest.", "Suelta las órdenes del Gran Cruzado: haz clic derecho en ellas para empezar la misión siguiente.")
texto("pv13", "{npc:217996}", "{npc:217996}")
texto("pv14", "He is in the Cathedral wing, in the room behind High Inquisitor Whitemane. Heal him to finish the quest.", "Está en el ala de la Catedral, en la sala detrás de la Alta Inquisidora Melenablanca. Cúralo para completar la misión.")
texto("pv15", "{npc:218160}", "{npc:218160}")
texto("pv16", "He meets you beside Katherine in the cathedral and gives you the shoulders.", "Te espera junto a Katherine en la catedral y te da las hombreras.")
texto("kat", "{npc:5492}", "{npc:5492}")
texto("pv0", "Pauldrons of Vindication", "Hombreras de vindicación")
texto("pv0w", "Plate shoulders with 10 Strength, 10 Stamina and 0.7% critical strike. You also get six quests worth 2,350 XP each.", "Hombreras de placas con 10 de fuerza, 10 de aguante y 0.7 % de golpe crítico. Además, seis misiones de 2 350 de experiencia cada una.")
texto("wh1", "{npc:218160}", "{npc:218160}")
texto("wh2", "This chain opens after the shoulders. The two of them stand side by side.", "Esta cadena se abre después de las hombreras. Los dos están uno al lado del otro.")
texto("wh3", "{npc:221575}", "{npc:221575}")
texto("wh4", "He is in the Theramore inn. Careful: the meeting is a trap and you have to fight him. Loot the Bloody Missive from his body. If you miss it, Bartender Lillian sells it in the same inn.", "Está en la posada de Theramore. Cuidado: la cita es una trampa y tienes que pelear con él. Saquea de su cuerpo la carta ensangrentada. Si no la consigues, Lillian la vende en la misma posada.")
texto("wh5", "{npc:221587}", "{npc:221587}")
texto("wh6", "First search the Silver Hand Charger at the Emerald Sanctuary, in the south of {zone:1448}. Then ride north to Bloodvenom Falls and climb the rope.", "Primero registra el destrero de la Mano de Plata en el Santuario Esmeralda, al sur de {zone:1448}. Luego sube al norte, a las Cascadas del Veneno, y trepa por la cuerda.")
texto("wh7", "{npc:221636}", "{npc:221636}")
texto("wh8", "He asks for four materials. None of them drops before you take this quest. Two are inside dungeons: Maraudon and Blackrock Depths.", "Te pide cuatro materiales. Ninguno cae antes de tomar esta misión. Dos están en mazmorras: Maraudon y las Profundidades de Roca Negra.")
texto("wh9", "{npc:7136}", "{npc:7136}")
texto("wh10", "Three cores from the elite infernals of level 52-54 in northern {zone:1448}: bring help.", "Tres núcleos de los infernales élite de nivel 52 a 54 del norte de {zone:1448}: lleva ayuda.")
texto("wh11", "{npc:214529}", "{npc:214529}")
texto("wh12", "Talk to him for the Symbol of Faith. He stands in the mountains between {zone:1424} and {zone:1416}.", "Habla con él para conseguir el símbolo de fe. Está en las montañas, entre {zone:1424} y {zone:1416}.")
texto("wh13", "Maraudon and Blackrock Depths", "Maraudon y Profundidades de Roca Negra")
texto("wh14", "The Shimmering Grave Dust is in the grave mound at Zaetar's grave, in the last part of Maraudon. The Triple-Brewed Molten Lager is sold by Plugger Spazzring at the bar of Blackrock Depths.", "El polvo de tumba está en el montículo de la tumba de Zaetar, en la última parte de Maraudon. La cerveza la vende Plugger Aropatoso en el bar de las Profundidades de Roca Negra.")
texto("wh0", "Whisper", "Whisper")
texto("wh0w", "A two-hand mace with 45.7 damage per second and 23 Strength. The first five quests need no dungeon and give about 21,500 XP.", "Una maza de dos manos con 45.7 de daño por segundo y 23 de fuerza. Las cinco primeras misiones no piden mazmorra y dan unos 21 500 de experiencia.")
texto("or1", "{npc:228620}", "{npc:228620}")
texto("or2", "Kill Slack-Jawed Ghouls north of Darrowshire. The ghost of Orthas appears near {area:2264} and gives you the quest. There is no exclamation mark to lead you there.", "Mata necrófagos de mandíbula floja al norte de Darrowshire. El fantasma de Orthas aparece cerca de {area:2264} y te da la misión. No hay ningún signo de exclamación que te lleve hasta él.")
texto("or3", "Ornate Warhammer", "Martillo de guerra ornamentado")
texto("or4", "The hammer is upstairs in a house in {area:2264}. Careful: Fallen Heroes (58-59, elite) walk through the town.", "El martillo está en el piso de arriba de una casa de {area:2264}. Cuidado: hay Héroes caídos élite de nivel 58 a 59 en el pueblo.")
texto("or5", "Plaguewood", "Bosque de la Plaga")
texto("or6", "His armor is in the corpse of an abomination in the Plaguewood. Careful: Ziggurat Protectors and other elites of level 58 guard the ziggurats.", "Su armadura está en el cuerpo de una abominación, en el Bosque de la Plaga. Cuidado: hay élites de nivel 58 alrededor de los zigurats.")
texto("or7", "{npc:228619}", "{npc:228619}")
texto("or8", "The next quest needs Stratholme: only if you have a group.", "La misión siguiente pide Stratholme: solo si tienes grupo.")
texto("or9", "{npc:229018}", "{npc:229018}")
texto("or10", "The corpse lies outside the Undercroft. A level 60 spirit appears: fight it and then open the chest.", "El cuerpo está fuera de la cripta del suroeste. Aparece un espíritu de nivel 60: vence y luego abre el cofre.")
texto("Stratholme", "Stratholme", "Stratholme")
texto("or0", "Hammer of the Fallen Thane", "Martillo del thane caído")
texto("or0w", "Two quests worth 12,200 XP that need no dungeon, next to your route. With Stratholme you also get a one-hand mace for healing.", "Dos misiones que dan 12 200 de experiencia sin mazmorra y al lado de tu ruta. Con Stratholme consigues además una maza de una mano para sanar.")
texto("sm1", "{npc:276110}", "{npc:276110}")
texto("sm2", "He stands in the west of {zone:1420}. The quest opens at 50, but the dungeon is for levels 55-60: take it only if you have a group.", "Está al oeste de {zone:1420}. La misión se abre al 50, pero la mazmorra es para niveles 55 a 60: tómala solo si tienes grupo.")
texto("sm3", "Blackmaw Hold ({zone:1447})", "Bastión Fauce Negra ({zone:1447})")
texto("sm4", "The relic drops from Elder Shaman Bloodmane, and only if you have the quest. Every paladin in the group can take one.", "La reliquia la suelta el anciano chamán Sangremelena, y solo si llevas la misión. Cada paladín del grupo puede llevarse una.")
texto("sm0", "Sword of Mourning", "Espada del luto")
texto("sm0w", "A two-hand sword with 49.7 damage per second, 22 Strength and 1% critical strike.", "Una espada de dos manos con 49.7 de daño por segundo, 22 de fuerza y 1 % de golpe crítico.")
texto("li1", "{npc:211033}", "{npc:211033}")
texto("li2", "The librarian of Stormwind, in the Mage Quarter.", "El bibliotecario de Ventormenta, en el Barrio de los Magos.")
texto("li3", "{npc:211022}", "{npc:211022}")
texto("li4", "The librarian of the Undercity, in the Magic Quarter.", "El bibliotecario de Entrañas, en el Barrio de la Magia.")
texto("li5", "Zukk'ash Resin", "Resina Zukk'ash")
texto("li6", "The Zukk'ash insects (44-46) of the Writhing Deep, in {zone:1444}. Careful: some of them are elite.", "Los insectos Zukk'ash (44 a 46) de Las Profundidades Reptantes, en {zone:1444}. Cuidado: algunos son élite.")
texto("li7", "Pristine Owlbeast Quill", "Pluma de lechubestia impecable")
texto("li8", "Any owlbeast of {zone:1425} can drop it: they go from level 42 to 47.", "La puede soltar cualquier lechubestia de {zone:1425}: van del nivel 42 al 47.")
texto("li9", "The Farraki zombies of this dungeon drop the papyrus.", "Los zombis Farraki de esta mazmorra sueltan el papiro.")
texto("zf", "Zul'Farrak", "Zul'Farrak")
texto("li0", "A Lesson in Literacy", "Una lección de lectura")
texto("li0w", "An off-hand book with 16 spell damage and 9 Intellect, plus 3,900 XP. It needs Zul'Farrak.", "Un libro para la mano izquierda con 16 de daño con hechizos y 9 de intelecto, y 3 900 de experiencia. Pide Zul'Farrak.")
texto("wg1", "{npc:221985}", "{npc:221985}")
texto("wg2", "He asks you to pass a test at three shrines: {zone:1444}, {zone:1425} and {zone:1447}. It is a long trip: do each shrine when your route takes you to that zone.", "Te pide superar una prueba en tres santuarios: {zone:1444}, {zone:1425} y {zone:1447}. Es un viaje largo: haz cada santuario cuando la ruta te lleve a esa zona.")
texto("wg3", "{npc:221935}", "{npc:221935}")
texto("wg4", "Let a Gordunni Warlock curse you with Shrink and remove it with {spell:2782}. Then let a Zukk'ash Wasp poison you and remove it with {spell:2893} ({spell:8946} does not count). Then go to the shrine and kill the avatar.\nCareful: some players report that the avatar does not always appear.", "Deja que un brujo Gordunni te maldiga con Encoger y quítatela con {spell:2782}. Luego deja que una avispa Zukk'ash te envenene y quítatelo con {spell:2893} ({spell:8946} no cuenta). Después ve al santuario y mata al avatar.\nCuidado: algunos jugadores dicen que el avatar no siempre aparece.")
texto("wg5", "{npc:221933}", "{npc:221933}")
texto("wg6", "Beside the shrine, cast {spell:740} and then {spell:16914}. Kill the avatar that appears.", "Junto al santuario, lanza {spell:740} y después {spell:16914}. Mata al avatar que aparece.")
texto("wg7", "{npc:221928}", "{npc:221928}")
texto("wg8", "Kill a Child of Apa'ro in melee (players say it is immune to spells). Take its Sacred Stag Heart to the shrine and kill the avatar.", "Mata cuerpo a cuerpo a un hijo de Apa'ro (los jugadores dicen que es inmune a los hechizos). Lleva su corazón al santuario y mata al avatar.")
texto("wg0", "Wisdom of the Guardians", "La sabiduría de los guardianes")
texto("wg0w", "5,900 XP and an item for druids, with no dungeon. You have to visit three zones.", "5 900 de experiencia y un objeto para druidas, sin mazmorra. Hay que visitar tres zonas.")
texto("st1", "{npc:205729}", "{npc:205729}")
texto("st2", "He hides in stealth on the main mesa, south of the pool: walk to the arrow until you see him. He gives you the Venture Co. disguise.", "Está oculto en sigilo en la meseta principal, al sur del estanque: ve hasta la flecha y aparecerá. Te da el disfraz de Ventura y Cía.")
texto("st3", "The Venture Co. Mine", "La mina de Ventura y Cía.")
texto("st4", "Put on the disguise and open the carts of Blasting Supplies, inside the mine and on the slope outside. Stay on the upper levels.", "Ponte el disfraz y abre los carros de suministros explosivos, dentro de la mina y en la ladera de fuera. Quédate en los niveles de arriba.")
texto("st5", "Windfury Cones", "Piñas de Viento Furioso")
texto("st6", "The cones lie on the ground under the trees, north-west of Thunder Bluff. With eight of them, use the Mortar and Pestle. Careful: the harpies (9-11) stand close together.", "Las piñas están en el suelo, bajo los árboles, al noroeste de Cima del Trueno. Cuando tengas ocho, usa el mortero. Cuidado: las arpías (9 a 11) están muy juntas.")
texto("st7", "{item:6291}", "{item:6291}")
texto("st8", "Buy one at the Auction House or fish it in the pool of the mesa. Then use the Knife Set.", "Compra uno en la casa de subastas o péscalo en el estanque de la meseta. Luego usa el juego de cuchillos.")
texto("st9", "You choose a one-hand blade or a one-hand mace.", "Eliges un arma de filo o una maza, de una mano.")
texto("st0", "Boarton's three tests", "Las tres pruebas de Boarton")
texto("st0w", "2,150 XP and a one-hand weapon at level 11, for a Tauren of any class.", "2 150 de experiencia y un arma de una mano al nivel 11, para tauren de cualquier clase.")
texto("dw1", "Challenge of the Desert Wolf", "El desafío del lobo del desierto")
texto("dw2", "Clear the enemies along one side of the giant skeleton first. Then take the quest, use {spell:2645} and run along the bones to the second totem. If you move away from the skeleton or run out of time, it fails.", "Limpia antes los enemigos de un lado del esqueleto gigante. Luego toma la misión, usa {spell:2645} y corre junto a los huesos hasta el segundo tótem. Si te alejas del esqueleto o se acaba el tiempo, falla.")
texto("ha1", "{npc:12248}", "{npc:12248}")
texto("ha2", "The scroll in the crypt asks for his key. He walks through Zul'Mashar at level 60: if you cannot beat him alone, press Skip.", "El pergamino de la cripta pide su llave. Está en Zul'Mashar y es de nivel 60: si no puedes con él, pulsa Saltar.")
texto("ha3", "The scroll lies here, by the crypt: take it now and hand it in when you come back.", "El pergamino está aquí, junto a la cripta: tómalo ahora y entrégalo cuando vuelvas.")

local function nombres(idioma, tipo, lista)
	local n = LF.Nombres and LF.Nombres[idioma]
	if n then n[tipo] = (n[tipo] or "") .. "\n" .. lista end
end
nombres("enUS", "npc", [==[
2378=Kundric Zanden
3179=Harold Riggs
5353=Itharius
5811=Kamari
6826=Talvash del Kissel
9560=Marshal Maxwell
10438=Maleki the Pallid
11811=Narain Soothfancy
11832=Keeper Remulos
12248=Infiltrator Hameya
14347=Highlord Demitrian
14450=Orphan Matron Nightingale
14628=Evonice Sootsmoker
14875=Molthor
15991=Lady Dena Kennedy
16113=Father Inigo Montoy
205729=Boarton Shadetotem
211033=Garion Wendell
214529=Brave Stonetorch
217957=Slain Scarlet Crusader
217996=Aeonas
218160=Aeonas the Vindicated
218908=Scarlet Crusade Assassin
221575=Elrick
221587=Aeonas the Vindicated
221636=Gregory
221832=Silver Hand Charger
221928=Hippogryph Avatar
221933=Moonkin Avatar
221935=Treant Avatar
221985=Tyrisius
222580=Child of Apa'ro
222856=Odd Totem
222857=Odd Totem
228619=Orthas
228620=Slack-Jawed Ghoul
229018=Rotting Dwarf Corpse
247209=Elder Shaman Bloodmane
256388=Jornah
256391=Elaine Compton
259250=Alphonse Dumas
276110=Knight of Mourning
]==])
nombres("enUS", "object", [==[
35=Captain's Footlocker
1599=Shallow Grave
177667=Torn Scroll
177675=Mound of Dirt
403041=Blasting Supplies
423703=Broken Warhammer
462236=Mysterious Chest
]==])
nombres("enUS", "quest", [==[
123=The Collector
136=Captain Sander's Hidden Treasure
178=Theocritus' Retrieval
460=Resting in Pieces
770=The Demon Scarred Cloak
897=The Harvester
927=The Moss-twined Heart
2198=The Shattered Necklace
3374=The Essence of Eranikus
3513=The Runed Scroll
4903=Warlord's Command
5089=General Drakkisath's Command
5262=The Truth Comes Crashing Down
6024=Hameya's Plea
6522=An Unholy Alliance
6981=The Glowing Shard
7490=Victory for the Horde
7495=Victory for the Alliance
7632=The Ancient Leaf
7704=Look at the Size of It!
7781=The Lord of Blackrock
7783=The Lord of Blackrock
7787=Rise, Thunderfury!
8183=The Heart of Hakkar
8446=Shrouded in Nightmare
8575=Azuregos's Magical Ledger
9120=The Fall of Kel'Thuzad
76156=Stalk With The Earthmother
76160=Stalk With The Earthmother
76240=Stalk With The Earthmother
78823=Terror of the Desert Skies
79731=The Troll Scroll
79939=The Broken Hammer
79940=A Lost Brother
79945=Orders from the Grand Crusader
79946=A Brother In Need
79963=By The Light's Grace
79970=Aeonas the Vindicated
81762=Some Good News
81764=The Mysterious Merchant
81765=Elrick, Paladin of the Silver Hand
81766=The Bloody Missive
81790=Materials of Significance
81885=The Ritual
81924=Wisdom of the Guardians
82084=A Lesson in Literacy
82135=The Price of Hope
84318=Oi!
84319=Oh No Ye Don't!
84330=A Wee Bit O' Necromancy
84332=A Thane's Gratitude
84414=Send Me On Me Way
91746=Elmpaw's Head
92415=Remember That I Love You
92707=The Giant in the Den
93030=The Knight of Mourning
94926=Drop the Hammer
94980=Krol'dok Moulding
95189=Crest of Lordaeron
95195=Bloodied Insignia
95328=Whispering Horror Residue
95534=Strahnbrad Mystery
95664=Elder Knowledge
95753=Challenge of the Desert Wolf
95816=Sign Me Up!
95819=Sign Me Up!
95935=Hail the Dragonslayer
95936=Hail the Dragonslayer
96137=Ira's Dagger
96438=Battle at the Mannoroc Coven
96449=Aeonas's Secret Refuge
96476=In Search of Aeonas
96876=Ukor's Lost Pack
96877=Halikor's Hoof
98028=Baron Marinous
98424=Fizsprocket's Notes
99187=The Reliquary of Tyr
]==])
nombres("enUS", "item", [==[
1307=Gold Pickup Schedule
1357=Captain Sander's Treasure Map
1962=Glowing Shadowhide Pendant
2874=An Unsent Letter
3317=A Talking Head
4854=Demon Scarred Cloak
5138=Harvester's Head
5179=Moss-twined Heart
6291=Raw Brilliant Smallfish
6766=Flayed Demon Skin (old2)
7666=Shattered Necklace
10589=Oathstone of Ysera's Dragonflight
10621=Runed Scroll
12563=Warlord Goretooth's Command
12780=General Drakkisath's Command
13250=Head of Balnazzar
15767=Hameya's Key
17008=Small Scroll
18422=Head of Onyxia
18423=Head of Onyxia
18703=Ancient Petrified Leaf
18950=Chambermaid Pillaclencher's Pillow
19002=Head of Nefarian
19003=Head of Nefarian
19018=Dormant Wind Kissed Blade
19802=Heart of Hakkar
20460=Brann Bronzebeard's Lost Letter
20644=Nightmare Engulfed Object
20949=Magical Ledger
22520=The Phylactery of Kel'Thuzad
206157=Seaforium Mining Charge
206170=Windfury Cone
206176=Mortar and Pestle
206344=Knife Set
211269=Primitive Drawing
213421=Singed Note
215468=Orders from the Grand Crusader
216880=Deciphered Troll Scroll
216956=Torn Letter
219930=Bloody Missive
220166=Fiery Infernal Core
220167=Shimmering Grave Dust
220168=Triple-Brewed Molten Lager
220169=Symbol of Faith
221326=Sacred Stag Heart
221359=Pristine Owlbeast Quill
221360=Farraki Papyrus
221361=Zukk'ash Resin
227686=Ornate Warhammer
227689=Partially-Digested Plate Armor
227690=Necrotic Runestone
247862=Elmpaw's Head
251270=Blood-Stained Parchment
251520=Last Scrawlings of Edward Heartweaver
253711=Goliath's Wristguards
266889=Komuk's Warmaul
267138=Krol'dok Moulding
268535=Bloodied Insignia
268579=Crest of Lordaeron
268812=Whispering Horror Residue
270866=Titan Relic
270887=Advertising License Application
270888=Advertising License Application
271612=Head of Scaldaron
271613=Head of Scaldaron
275521=Crest of Lordaeron
275722=Ukor's Lost Pack
275723=Halikor's Hoof
279275=Clouded Water Globe
281031=Mulgore Expansion Plans
281143=Ira's Dagger
286415=Reliquary of Tyr
]==])
nombres("esES", "npc", [==[
9560=Mariscal Maxwell
10438=Maleki el Pálido
11811=Narain Sabelotodo
11832=Guardián Rémulos
12248=Infiltrado Hameya
14347=Alto Señor Demitrian
14450=Supervisora de huérfanos Ruiseñor
14628=Evonis Fumollín
16113=Padre Íñigo Montoya
205729=Boarton Sombratótem
276110=Caballero Doliente
]==])
nombres("esES", "object", [==[
35=Baúl del Capitán
1599=Tumba poco profunda
177667=Pergamino roto
177675=Túmulo de porquería
]==])
nombres("esES", "quest", [==[
123=El Coleccionista
136=El tesoro escondido del capitán Sanders
178=Theocritus recupera el colgante
460=Descansar en piezas
770=La capa del demonio marcado
897=El Cosechador
927=El corazón musgoso
2198=El collar hecho añicos
3374=La esencia de Eranikus
3513=El pergamino rúnico
4903=La orden del Señor de la Guerra
5089=Orden del general Drakkisath
5262=La verdad cae del cielo
6024=La súplica de Hameya
6522=Una alianza nefasta
6981=El fragmento brillante
7490=Victoria para la Horda
7495=Victoria para la Alianza
7632=La hoja antigua
7704=¡Mira el tamaño de esto!
7781=Señor de Roca Negra
7783=Señor de Roca Negra
7787=¡Arriba, Trueno Furioso!
8183=El corazón de Hakkar
8446=Inundación de Pesadilla
8575=El libro de contabilidad mágico de Azuregos
9120=La caída de Kel'Thuzad
76240=Al acecho con la Madre Tierra
91746=La cabeza de Zarpaolmo
92415=Recuerda el amor que te tengo
95189=El blasón de Lordaeron
95195=La insignia ensangrentada
95328=Residuo de horror susurrante
96137=Daga de Ira
96876=Bolsa perdida de Ukor
96877=Pezuña de Halikor
98028=Barón Marinous
]==])
nombres("esES", "item", [==[
1307=Planificación de recogida de oro
1357=Mapa del tesoro del capitán Sander
1962=Colgante de Pellejo Negro resplandeciente
2874=Una carta sin enviar
3317=Una cabeza que habla
4854=Capa con marca de demonio
5138=Cabeza de cosechador
5179=Corazón musgoso
6291=Pececito luminoso crudo
7666=Collar destrozado
10589=Piedra de juramento del Vuelo de Ysera
10621=Rollo con runas
12563=Pedido del señor de la guerra Dientegore
12780=Orden del general Drakkisath
13250=Cabeza de Balnazzar
15767=Llave de Hameya
17008=Pergamino pequeño
18422=Cabeza de Onyxia
18423=Cabeza de Onyxia
18703=Hoja petrificada vieja
18950=Almohada de la ayudante de cámara Pilaprieta
19002=Cabeza de Nefarian
19003=Cabeza de Nefarian
19018=Hoja besada por el viento durmiente
19802=Corazón de Hakkar
20460=Carta perdida de Brann Barbabronce
20644=Objeto envuelto en pesadillas
20949=Libro de contabilidad mágico
22520=La filacteria de Kel'Thuzad
206157=Carga de seforio de minería
206170=Bellota Viento Furioso
206176=Mortero y majadero
206344=Juego de cuchillos
211269=Dibujo primitivo
213421=Nota chamuscada
215468=Órdenes del Gran Cruzado
216880=Pergamino trol descifrado
216956=Carta rota
219930=Misiva sangrienta
220166=Núcleo infernal ígneo
220167=Polvo de sepultura fulgurante
220168=Cerveza fundida de triple elaboración
220169=Símbolo de fe
221326=Corazón de venado sacro
221359=Pluma de lechubestia prístina
221360=Papiro farraki
221361=Resina de Zukk'ash
227686=Martillo de guerra ornamentado
227689=Armadura de placas parcialmente digerida
227690=Piedra rúnica necrótica
247862=Cabeza de Zarpaolmo
251270=Papiro manchado de sangre
251520=Últimas líneas de Edward Tejecorazón
253711=Guardamuñecas de goliat
266889=Mazo de guerra de Komuk
267138=Moldura Krol'Dok
268535=Insignia ensangrentada
268579=Blasón de Lordaeron
268812=Residuo de horror susurrante
270866=Reliquia titánica
270887=Solicitud de licencia publicitaria
270888=Solicitud de licencia publicitaria
271612=Cabeza de Escaldaron
271613=Cabeza de Escaldaron
275521=Blasón de Lordaeron
275722=Bolsa perdida de Ukor
275723=Pezuña de Halikor
279275=Globo de agua turbia
281031=Planes de expansión en Mulgore
281143=Daga de Ira
286415=Relicario de Tyr
]==])
nombres("esMX", "npc", [==[
9560=Mariscal Maxwell
10438=Maleki el Pálido
11811=Narain Sabelotodo
11832=Guardián Remulos
12248=Infiltrado Hameya
14347=Alto señor Demitrian
14450=Supervisora de huérfanos Ruiseñor
14628=Evonis Fumollín
16113=Padre Íñigo Montoya
205729=Boarton Totemsombrío
214529=Valiente Petroantorcha
217957=Cruzado Escarlata asesinado
218160=Aeonas, el Vindicado
218908=Asesina de la Cruzada Escarlata
221587=Aeonas, el Vindicado
221832=Destrero de la Mano de plata
221928=Avatar de hipogrifo
221933=Avatar de lechúcico lunar
221935=Avatar de antárbol
222580=Hijo de Apa'ro
222856=Tótem raro
222857=Tótem raro
228619=Lorthas
228620=Necrófago de mandíbula floja
229018=Cadáver de enano en descomposición
247209=Anciano chamán Sangremelena
276110=Caballero del luto
]==])
nombres("esMX", "object", [==[
35=Baúl del Capitán
1599=Tumba poco profunda
177667=Pergamino roto
177675=Túmulo de barro
]==])
nombres("esMX", "quest", [==[
123=El Coleccionista
136=El tesoro escondido del capitán Sanders
178=Theocritus recupera el colgante
460=Descansar en piezas
770=La capa del demonio marcado
897=El Cosechador
927=El corazón musgoso
2198=El collar hecho añicos
3374=La esencia de Eranikus
3513=El pergamino rúnico
4903=La orden del Señor de la Guerra
5089=Orden del general Drakkisath
5262=La verdad cae del cielo
6024=La súplica de Hameya
6522=Una alianza impía
6981=El fragmento resplandeciente
7490=Victoria para la Horda
7495=Victoria para la Alianza
7632=La hoja antigua
7704=¡Mira el tamaño de esto!
7781=Señor de Roca Negra
7783=Señor de Roca Negra
7787=¡Arriba, Trueno Furioso!
8183=El corazón de Hakkar
8446=Inundación de Pesadilla
8575=El libro de contabilidad mágico de Azuregos
9120=La caída de Kel'Thuzad
76240=Acechanzas con la Madre Tierra
96876=La mochila perdida de Ukor
]==])
nombres("esMX", "item", [==[
1307=Planificación de recogida de oro
1357=Mapa del tesoro del capitán Sander
1962=Colgante de Pielsombra resplandeciente
2874=Una carta sin enviar
3317=Una cabeza que habla
4854=Capa con marca de demonio
5138=Cabeza de cosechador
5179=Corazón musgoso
6291=Pececito luminoso crudo
7666=Collar destrozado
10589=Piedra de juramento del Vuelo de Ysera
10621=Pergamino rúnico
12563=Orden del señor de la guerra Dientegore
12780=Orden del general Drakkisath
13250=Cabeza de Balnazzar
15767=Llave de Hameya
17008=Pergamino pequeño
18422=Cabeza de Onyxia
18423=Cabeza de Onyxia
18703=Hoja petrificada vieja
18950=Almohada de la ayudante de cámara Pilaprieta
19002=Cabeza de Nefarian
19003=Cabeza de Nefarian
19018=Hoja besada por el viento durmiente
19802=Corazón de Hakkar
20460=Carta perdida de Brann Barbabronce
20644=Objeto envuelto en pesadillas
20949=Libro de contabilidad mágico
22520=La filacteria de Kel'Thuzad
206157=Carga minera de seforio
206170=Cono de viento furioso
206176=Mortero y majadero
206344=Conjunto de cuchillos
211269=Ilustración primitiva
213421=Nota incinerada
215468=Órdenes del Gran Cruzado
216880=Pergamino trol descifrado
216956=Carta rota
219930=Misiva sangrienta
220166=Núcleo infernal ardiente
220167=Polvo de sepultura resplandeciente
220168=Cerveza fundida de triple filtrado
220169=Símbolo de fe
221326=Corazón de venado sagrado
221359=Pluma de lechubestia prístina
221360=Papiro farraki
221361=Resina de Zukk'ash
227686=Martillo de guerra ornamentado
227689=Armadura de placas parcialmente digerida
227690=Piedra rúnica necrótica
247862=Cabeza de Patolmo
251270=Papiro manchado con sangre
251520=Últimos garabatos de Edward Tejecorazones
253711=Guardamuñecas de Goliat
266889=Mazo de guerra de Komuk
267138=Moldeado de Krol'dok
268535=Insignia ensangrentada
268579=Blasón de Lordaeron
268812=Residuo de horror susurrante
270866=Reliquia de titán
270887=Solicitud de licencia publicitaria
270888=Solicitud de licencia publicitaria
271612=Cabeza de Escaldaron
271613=Cabeza de Escaldaron
275521=Blasón de Lordaeron
275722=Mochila perdida de Ukor
275723=Pezuña de Halikor
279275=Globo de agua turbia
281031=Planes de expansión de Mulgore
281143=Daga de Ira
286415=Relicario de Tyr
]==])

LF.Guia{id="class/paladin/pauldrons-of-vindication",t="pv0",min=37,max=44,f="Alliance",c={"PALADIN"},z=1453,rel=3,why="pv0w",d=[==[
S	t=kat	n=pv1
Gaccept	q=96438	n=5492	ql=40	ml=35	pr=78093	m=1453	p=48.5,49.1
S	t=pv2	n=pv3
Glevel	lv=37
Gturnin	q=96438	b=423703	m=1443	p=52.7,84.8
Gaccept	q=79939	b=423703	ql=40	ml=35	pr=96438	m=1443	p=52.7,84.8
S	t=pv4	n=pv5
Gcollect	q=79939	i=216956	fk=n4668	c=1	kl=38	m=1443	w=1,-2003,1918	sp=w1,-2003,1918;1,-1984.5,660.5;1,-1966,541.5;1,-1959,551;1,-1958,553;1,-1953,1844;1,-1897,1828.5;1,-1881.5,615.5
S	t=kat
Gturnin	q=79939	n=5492	m=1453	p=48.5,49.1
Gaccept	q=79940	n=5492	ql=40	ml=35	pr=79939	m=1453	p=48.5,49.1
Gturnin	q=79940	n=5492	m=1453	p=48.5,49.1
S	t=pv6	n=pv7
Gaccept	q=96449	n=3179	ql=40	ml=35	pr=79940	m=1437	p=8.1,58.6
S	t=pv8	n=pv9
Ggoto	r=15	tt=pv10	m=1437	p=9.7,62.2
Gturnin	q=96449	n=217957	m=1426	p=11.4,75.7
S	t=pv11	n=pv12
Gkill	n=218908	kl=40	g=e40	op=1	m=1426	p=11.4,75.7
Gaccept	q=79945	i=215468	ql=40	ml=35	pr=96449
S	t=kat
Gturnin	q=79945	n=5492	m=1453	p=48.5,49.1
Gaccept	q=79946	n=5492	g=d	ql=40	ml=35	pr=79945	m=1453	p=48.5,49.1
S	t=pv13	n=pv14
Gturnin	q=79946	n=217996	g=d	m=1420	p=82.6,33.8
Gaccept	q=79963	n=217996	g=d	ql=40	ml=35	pr=79946	m=1420	p=82.6,33.8
Gturnin	q=79963	n=217996	g=d	m=1420	p=82.6,33.8
Gaccept	q=79970	n=217996	g=d	ql=40	ml=35	pr=79963	m=1420	p=82.6,33.8
S	t=pv15	n=pv16
Gturnin	q=79970	n=218160	m=1453	p=48.6,49.1
]==]}
LF.Guia{id="class/paladin/whisper",t="wh0",min=47,max=56,f="Alliance",c={"PALADIN"},z=1453,rel=3,why="wh0w",d=[==[
S	t=wh1	n=wh2
Gaccept	q=81762	n=218160	ql=50	ml=45	pr=79970	m=1453	p=48.6,49.1
Gturnin	q=81762	n=5492	m=1453	p=48.5,49.1
Gaccept	q=81764	n=5492	ql=50	ml=45	pr=81762	m=1453	p=48.5,49.1
S	t=wh3	n=wh4
Gturnin	q=81764	n=221575	m=1445	p=66.5,45.4
Gaccept	q=81765	n=221575	ql=50	ml=45	pr=81764	m=1445	p=66.5,45.4
Gturnin	q=81765	n=6272	m=1445	p=66.6,45.2
Gaccept	q=81766	i=219930	ql=50	ml=45	pr=81764	m=1445	p=66.6,45.2
S	t=kat
Gturnin	q=81766	n=5492	m=1453	p=48.5,49.1
Gaccept	q=96476	n=5492	ql=53	ml=45	pr=81766	m=1453	p=48.5,49.1
S	t=wh5	n=wh6
Glevel	lv=50
Gtalk	q=96476	n=221832	oi=1	m=1448	p=51.1,81.8
Gcomplete	q=96476	m=1448	p=43.1,57.1
Gturnin	q=96476	n=221587	m=1448	p=45.1,52.1
S	t=wh7	n=wh8
Gaccept	q=81790	n=221636	g=d	ql=53	ml=45	pr=96476	m=1448	p=44.7,52
S	t=wh9	n=wh10
Gcollect	q=81790	i=220166	fk=n7136	c=3	oi=1	g=e54	m=1448	p=42.8,40.3	sp=w1,5510.5,-966;1,5552,-917;1,5612.5,-699.5;1,5693,-726
S	t=wh11	n=wh12
Gcollect	q=81790	i=220169	fk=n214529	c=1	oi=4	m=1416	p=67,75.8
S	t=wh13	n=wh14
Gcollect	q=81790	i=220167	c=1	oi=2	g=d
Gcollect	q=81790	i=220168	c=1	oi=3	g=d
S	t=wh5
Gturnin	q=81790	n=221636	m=1448	p=44.7,52
Gaccept	q=81885	n=221587	ql=53	ml=45	pr=81790	m=1448	p=45.1,52.1
Gtalk	q=81885	n=221636	m=1448	p=44.7,52
Gturnin	q=81885	n=221587	m=1448	p=45.1,52.1
Gaccept	q=82135	n=221587	ql=53	ml=44	pr=81885	m=1448	p=45.1,52.1
S	t=kat
Gturnin	q=82135	n=5492	m=1453	p=48.5,49.1
]==]}
LF.Guia{id="class/paladin/hammer-of-the-fallen-thane",t="or0",min=55,max=60,f="Alliance",c={"PALADIN"},z=1423,rel=2,why="or0w",d=[==[
S	t=or1	n=or2
Glevel	lv=55
Gaccept	q=84318	n=228619	ql=57	ml=54	m=1423	p=53.5,58.5
Gkill	n=228620	kl=56	op=1	m=1423	w=0,1575.5,-3612.5	sp=w0,1575.5,-3612.5;0,1628,-3600;0,1657.5,-3833.5;0,1690,-3301;0,1735.5,-3570;0,1770.5,-3373.5;0,1802,-3276.5;0,1840,-3912.5
S	t=or3	n=or4
Gcollect	q=84318	i=227686	c=1	m=1423	p=53.5,58.6
Gturnin	q=84318	n=228619	m=1423	p=53.5,58.5
Gaccept	q=84319	n=228619	ql=58	ml=54	pr=84318	m=1423	p=53.5,58.5
S	t=or5	n=or6
Gcollect	q=84319	i=227689	c=1	m=1423	p=28,22.3
S	t=or7	n=or8
Gturnin	q=84319	n=228619	m=1423	p=53.5,58.5
Gaccept	q=84330	n=228619	g=d	ql=59	ml=54	pr=84319	m=1423	p=53.5,58.5
S	t=Stratholme
Gcollect	q=84330	i=227690	fk=n10438	c=1	oi=1	g=d
S	t=or9	n=or10
Gturnin	q=84330	n=229018	m=1423	p=23.1,73.5
Gaccept	q=84414	n=229018	ql=59	ml=54	pr=84330	m=1423	p=23.1,73.5
Gturnin	q=84414	b=462236	m=1423	p=23.1,73.5
Gaccept	q=84332	b=462236	ql=59	ml=54	pr=84414	m=1423	p=23.1,73.5
Gturnin	q=84332	b=462236	m=1423	p=23.1,73.5
]==]}
LF.Guia{id="class/paladin/sword-of-mourning",t="sm0",min=54,max=60,f="Horde",r={"Scourge"},c={"PALADIN"},z=1420,rel=3,why="sm0w",d=[==[
S	t=sm1	n=sm2
Gaccept	q=93030	n=276110	ql=58	ml=50	m=1420	p=17.6,67.6
Gturnin	q=93030	n=276110	m=1420	p=17.6,67.6
Gaccept	q=99187	n=276110	g=d	ql=58	ml=50	pr=93030	m=1420	p=17.6,67.6
S	t=sm3	n=sm4
Gcollect	q=99187	i=286415	fk=n247209	c=1	oi=1	g=d
S	t=sm1
Gturnin	q=99187	n=276110	g=d	m=1420	p=17.6,67.6
]==]}
LF.Guia{id="class/mage/a-lesson-in-literacy",t="li0",min=46,max=52,c={"MAGE"},z=1444,rel=3,why="li0w",d=[==[
S	t=li1	n=li2	on=f:Alliance
Gaccept	q=82084	n=211033	g=d	ql=45	ml=42	m=1453	p=48.9,86.6
S	t=li3	n=li4	on=f:Horde
Gaccept	q=82084	n=211022	g=d	ql=45	ml=42	m=1458	p=73.4,33
S	t=li5	n=li6
Glevel	lv=45
Gcollect	q=82084	i=221361	fk=n5246	c=5	oi=2	kl=45	m=1444	p=75.4,63.2	sp=w1,-5293,107;1,-5237.5,221.5;1,-5215.5,314;1,-5215.5,381.5;1,-5188.5,339.5;1,-5184.5,282;1,-5148.5,173.5;1,-5145.5,257.5
S	t=li7	n=li8
Gcollect	q=82084	i=221359	fk=n2929	c=1	oi=1	kl=46	m=1425	p=59.8,50.7	sp=w0,-145,-3561.5;0,29.5,-3638.5;0,65.5,-3554;0,111.5,-3608;0,168,-4070;0,198.5,-3962;0,291,-3969.5;0,368,-3923.5
S	t=zf	n=li9
Gcollect	q=82084	i=221360	c=8	oi=3	g=d	m=1446	p=38.7,20.1
S	t=li1	on=f:Alliance
Gturnin	q=82084	n=211033	m=1453	p=48.9,86.6
S	t=li3	on=f:Horde
Gturnin	q=82084	n=211022	m=1458	p=73.4,33
]==]}
LF.Guia{id="class/druid/wisdom-of-the-guardians",t="wg0",min=47,max=55,c={"DRUID"},z=1444,rel=3,why="wg0w",d=[==[
S	t=wg1	n=wg2
Gaccept	q=81924	n=221985	ql=50	ml=40	m=1444	p=57.2,68.9
S	t=wg3	n=wg4
Gkill	q=81924	n=221935	c=1	oi=1	kl=50	m=1444	p=58.4,52.1
S	t=wg5	n=wg6
Gkill	q=81924	n=221933	c=1	oi=2	kl=50	m=1425	p=66.1,53.5
S	t=wg7	n=wg8
Gcollect	i=221326	fk=n222580	c=1	kl=50	op=1	m=1447	w=1,4097.5,-5424	sp=w1,4097.5,-5424;1,4142.5,-5431.5;1,4167.5,-5488;1,4196.5,-5425.5;1,4242,-5501.5;1,4268,-5469.5;1,4295,-5523;1,4353.5,-5501.5
Gkill	q=81924	n=221928	c=1	oi=3	kl=50	m=1447	p=34.6,49
S	t=wg1
Gturnin	q=81924	n=221985	m=1444	p=57.2,68.9
]==]}
LF.Guia{id="race/tauren/stalk-with-the-earthmother",t="st0",min=10,max=14,f="Horde",r={"Tauren"},z=1456,rel=3,why="st0w",d=[==[
S	t=st1	n=st2
Gaccept	q=76156	n=205729	ql=10	ml=4	m=1456	p=39.4,65.8
S	t=st3	n=st4
Gcollect	q=76156	i=206157	fk=o403041	c=5	oi=1	m=1412	p=58.5,47.7	sp=p57.7,42.4;58.5,47.7;60.2,50
S	t=st1
Gturnin	q=76156	n=205729	m=1456	p=39.4,65.8
Gaccept	q=76160	n=205729	ql=11	ml=4	pr=76156	m=1456	p=39.4,65.8
S	t=st5	n=st6
Gcollect	i=206170	c=8	op=1	m=1412	p=31.9,32
Guse	q=76160	i=206176	oi=1	m=1412	p=31.9,32
S	t=st1
Gturnin	q=76160	n=205729	m=1456	p=39.4,65.8
Gaccept	q=76240	n=205729	ql=11	ml=4	pr=76160	m=1456	p=39.4,65.8
S	t=st7	n=st8
Gcollect	i=6291	c=1	op=1	m=1456	p=40.4,51.8
Guse	q=76240	i=206344	oi=1	m=1456	p=41.7,59.9
S	t=st1	n=st9
Gturnin	q=76240	n=205729	m=1456	p=39.4,65.8
]==]}

-- Objetos que inician misión: q misión, i objetos, ml nivel mínimo, ql nivel, f facción (1 Alianza, 2 Horda), cl clases; se entrega a npc u obj en c, n, o (mapa m).
LF.Hallazgos = {
{q=2,i={16305},ml=20,ql=30,f=2,npc=12696,c=1,n=2310.5,o=-2554.5,m=1440},
{q=23,i={16303},ml=20,ql=24,f=2,npc=12696,c=1,n=2310.5,o=-2554.5,m=1440},
{q=24,i={16304},ml=20,ql=27,f=2,npc=12696,c=1,n=2310.5,o=-2554.5,m=1440},
{q=123,i={1307},ml=7,ql=10,f=1,npc=240,c=0,n=-9465.5,o=74,m=1429},
{q=136,i={1357},ml=10,ql=16,obj=35,c=0,n=-10514,o=2110,m=1436},
{q=178,i={1962},ml=15,ql=23,f=1,npc=313,c=0,n=-9553,o=-728.5,m=1429},
{q=184,i={1972},ml=8,ql=9,f=1,npc=237,c=0,n=-9851.5,o=918.5,m=1429},
{q=337,i={2794},ml=20,ql=25,f=1,npc=1440,c=0,n=-8346,o=384,m=1453},
{q=351,i={8623},ml=43,ql=48,npc=7784,c=1,n=-8852,o=-4374.5,m=1446},
{q=361,i={2839},ml=4,ql=7,f=2,npc=1560,c=0,n=2253,o=250.5,m=1422},
{q=373,i={2874},ml=16,ql=22,f=1,npc=1646,c=0,n=-8550,o=719.5,m=1453},
{q=460,i={3317},ml=12,ql=17,f=2,obj=1599,c=0,n=971,o=599.5,m=1416},
{q=485,i={8704},ml=43,ql=48,npc=7806,c=0,n=500,o=-3475,m=1425},
{q=522,i={3668},ml=30,ql=38,f=1,npc=2276,c=0,n=-861,o=-474,m=1424},
{q=551,i={3706},ml=30,ql=40,f=1,npc=2277,c=0,n=-818,o=-551.5,m=1424},
{q=594,i={4098},ml=45,ql=45,npc=2634,c=0,n=-14597,o=-238,m=1434},
{q=624,i={4056},ml=35,ql=43,obj=2553,c=0,n=-10357.5,o=-2747.5,m=1435},
{q=635,i={4614},ml=30,ql=35,obj=138492,c=0,n=-943,o=-3116.5,m=1417},
{q=637,i={4433},ml=25,ql=30,f=1,npc=2695,c=0,n=-4924.5,o=-1215.5,m=1455},
{q=654,i={8524},ml=38,ql=46,f=2,npc=7407,c=1,n=-7186.5,o=-3838.5,m=1446},
{q=770,i={4854},ml=6,ql=12,f=2,npc=3052,c=1,n=-2335.5,o=-353.5,m=1412},
{q=781,i={4851},ml=1,ql=4,f=2,npc=2981,c=1,n=-2878,o=-222,m=1412},
{q=819,i={4926},ml=11,ql=15,f=2,npc=3292,c=1,n=-981,o=-3686,m=1411},
{q=830,i={4881},ml=1,ql=7,f=2,npc=3139,c=1,n=275,o=-4709.5,m=1411},
{q=832,i={4903},ml=4,ql=12,f=2,npc=3216,c=1,n=1800.5,o=-4374.5,m=1454},
{q=883,i={5099},ml=10,ql=22,f=2,npc=3387,c=1,n=-2383,o=-1923,m=1445},
{q=884,i={5102},ml=10,ql=24,f=2,npc=3387,c=1,n=-2383,o=-1923,m=1445},
{q=885,i={5103},ml=10,ql=25,f=2,npc=3387,c=1,n=-2383,o=-1923,m=1445},
{q=897,i={5138},ml=10,ql=24,f=2,npc=3387,c=1,n=-2383,o=-1923,m=1445},
{q=927,i={5179},ml=5,ql=12,f=1,npc=2080,c=1,n=9507,o=714,m=1438},
{q=939,i={11668},ml=49,ql=54,f=1,npc=9116,c=1,n=4009,o=-1311,m=2482},
{q=968,i={5352},ml=10,ql=18,f=1,npc=2786,c=0,n=-4599,o=-1115.5,m=1455},
{q=1100,i={5791},ml=29,ql=34,f=1,npc=4048,c=1,n=-4524.5,o=-788.5,m=1441},
{q=1148,i={5877},ml=28,ql=35,f=2,npc=3428,c=1,n=-389.5,o=-2552,m=1411},
{q=1392,i={6196},ml=29,ql=39,npc=1776,c=0,n=-10101,o=-2819,m=1435},
{q=1480,i={6766,20310},ml=25,ql=33,f=2,npc=4498,c=1,n=-1150,o=1884.5,m=1443},
{q=1649,i={6776},ml=20,ql=20,f=1,cl={"PALADIN"},npc=6171,c=0,n=-8546,o=846,m=1453},
{q=1918,i={16408},ml=23,ql=27,f=2,npc=12737,c=1,n=2366.5,o=-2548.5,m=1440},
{q=2198,i={7666},ml=37,ql=41,f=1,npc=6826,c=0,n=-4588.5,o=-1001,m=1455},
{q=2766,i={8705},ml=40,ql=45,npc=7807,c=1,n=-4947.5,o=1734,m=1444},
{q=2876,i={9250},ml=40,ql=45,npc=7882,c=1,n=-6974,o=-4846,m=1446},
{q=2978,i={9370},ml=38,ql=43,f=2,npc=7777,c=1,n=-4386,o=173.5,m=1444},
{q=3181,i={10000},ml=40,ql=48,f=1,npc=3836,c=0,n=-6033,o=-2495,m=1418},
{q=3374,i={10589},ml=48,ql=55,npc=5353,c=0,n=-10717.5,o=-2536.5,m=1435},
{q=3513,i={10621},ml=15,ql=25,f=2,npc=8582,c=1,n=1246.5,o=-2253,m=1411},
{q=3884,i={11116},ml=48,ql=50,npc=9270,c=1,n=-6143,o=-1093,m=1449},
{q=4281,i={11463},ml=40,ql=44,f=1,npc=4048,c=1,n=-4524.5,o=-788.5,m=1441},
{q=4451,i={11818},ml=43,ql=47,obj=173265,c=0,n=-7025,o=-1786.5,m=1427},
{q=4881,i={12564},ml=23,ql=28,f=2,npc=10638,c=1,n=-4907,o=-1368.5,m=1441},
{q=4882,i={12558},ml=52,ql=59,f=2,npc=10306,c=1,n=5109.5,o=-355.5,m=1448},
{q=4903,i={12563},ml=55,ql=60,f=2,npc=9077,c=0,n=-6677.5,o=-2223.5,m=1427},
{q=5083,i={12771},ml=52,ql=56,npc=9298,c=1,n=6396,o=-2537,m=1448},
{q=5089,i={12780},ml=55,ql=60,f=1,npc=9560,c=0,n=-8378.5,o=-2749,m=1428},
{q=5123,i={12842},ml=52,ql=59,npc=9298,c=1,n=6396,o=-2537,m=1448},
{q=5202,i={13140},ml=49,ql=55,npc=11016,c=1,n=5007,o=-440.5,m=1448},
{q=5262,i={13250},ml=55,ql=60,npc=11039,c=0,n=2256,o=-5338,m=1423},
{q=6522,i={17008},ml=28,ql=36,f=2,npc=2425,c=0,n=1288,o=333.5,m=1458},
{q=6564,i={16790},ml=17,ql=22,f=2,npc=12736,c=1,n=3355,o=1033.5,m=1448},
{q=6681,i={17126},ml=24,ql=24,cl={"ROGUE"},npc=6707,c=0,n=0.5,o=-1581.5,m=1416},
{q=6922,i={16782},ml=21,ql=30,f=2,npc=12736,c=1,n=3355,o=1033.5,m=1448},
{q=6981,i={10441},ml=15,ql=26,npc=8418,c=1,n=-602,o=-2259.5,m=1411},
{q=7490,i={18422},ml=60,ql=60,f=2,npc=4949,c=1,n=1920,o=-4125.5,m=1454},
{q=7495,i={18423},ml=60,ql=60,f=1,npc=1748,c=0,n=-8440,o=329.5,m=1453},
{q=7632,i={18703},ml=60,ql=60,cl={"HUNTER"},npc=14524,c=1,n=6210.5,o=-1105.5,m=2482},
{q=7704,i={18950},ml=45,ql=50,npc=14628,c=0,n=-6512.5,o=-1178.5,m=1427},
{q=7781,i={19003},ml=60,ql=60,f=1,npc=1748,c=0,n=-8440,o=329.5,m=1453},
{q=7783,i={19002},ml=60,ql=60,f=2,npc=4949,c=1,n=1920,o=-4125.5,m=1454},
{q=7787,i={19018},ml=60,ql=60,npc=14347,c=1,n=-6157.5,o=1781.5,m=1451},
{q=8183,i={19802},ml=58,ql=60,npc=14875,c=0,n=-11812.5,o=1261,m=1434},
{q=8308,i={20460,20461},ml=58,ql=60,npc=15170,c=1,n=-8013,o=1099.5,m=1451},
{q=8446,i={20644},ml=60,ql=60,npc=11832,c=1,n=7848.5,o=-2216.5,m=1450},
{q=8470,i={20741},ml=45,ql=55,npc=11558,c=1,n=6998.5,o=-2124.5,m=1450},
{q=8471,i={20742},ml=50,ql=56,npc=11558,c=1,n=6998.5,o=-2124.5,m=1450},
{q=8575,i={20949},ml=60,ql=60,npc=11811,c=1,n=-6729.5,o=-4720.5,m=1441},
{q=9120,i={22520},ml=60,ql=60,npc=16113,c=0,n=2299,o=-5339,m=1423},
{q=78823,i={211269},ml=26,ql=40,npc=715,c=0,n=-11628.5,o=-54.5,m=1436},
{q=79362,i={281147},ml=18,ql=25,f=1,npc=268,c=0,n=-10574,o=-1127.5,m=1430},
{q=79363,i={281145},ml=18,ql=27,f=1,npc=268,c=0,n=-10574,o=-1127.5,m=1430},
{q=79731,i={216880},ml=1,ql=35,cl={"PRIEST"},npc=715,c=0,n=-11628.5,o=-54.5,m=1436},
{q=86613,i={278049},ml=13,ql=18,f=1,npc=1344,c=0,n=-5694.5,o=-3812.5,m=1432},
{q=87494,i={280459},ml=1,ql=55,npc=9619,c=1,n=-7840.5,o=-2117.5,m=1449},
{q=91740,i={247826},ml=7,ql=11,f=1,npc=248277,c=0,n=-9775,o=-1406,m=1431},
{q=91746,i={247862},ml=7,ql=12,f=1,npc=6306,c=0,n=-9380,o=-69.5,m=1429},
{q=92415,i={251270,251520},ml=15,ql=22,f=1,npc=14450,c=0,n=-8621,o=744.5,m=1453},
{q=92707,i={253711},ml=30,ql=33,f=2,npc=2771,c=0,n=-947.5,o=-3539.5,m=1417},
{q=92910,i={255155},ml=8,ql=15,f=1,npc=253395,c=0,n=-10154,o=1213,m=1429},
{q=94490,i={265476},ml=9,ql=12,npc=257944,c=2991,n=3505,o=796,m=2665},
{q=94885,i={266427},ml=36,ql=40,f=1,npc=257558,c=0,n=-9086,o=-5125,m=2548},
{q=94926,i={266889},ml=38,ql=45,f=1,npc=257558,c=0,n=-9086,o=-5125,m=2548},
{q=94980,i={267138},ml=38,ql=41,f=1,npc=259250,c=0,n=-9119,o=-5018,m=2548},
{q=95189,i={268579},ml=15,ql=22,f=1,npc=15991,c=0,n=-8330.5,o=541.5,m=1453},
{q=95195,i={268535},ml=15,ql=22,f=1,npc=466,c=0,n=-8954,o=521,m=1453},
{q=95204,i={275521},ml=15,ql=22,f=2,npc=7825,c=0,n=1667.5,o=172.5,m=1458},
{q=95328,i={268812},ml=7,ql=13,f=2,npc=4607,c=0,n=1784.5,o=402,m=1458},
{q=95534,i={213421},ml=25,ql=36,npc=2378,c=0,n=-859,o=-490,m=1424},
{q=95664,i={270866},ml=24,ql=31,f=2,npc=9087,c=1,n=-1088,o=-225,m=1456},
{q=95810,i={270865},ml=24,ql=31,f=1,npc=1077,c=0,n=-3592,o=-1994.5,m=1437},
{q=95816,i={270888},ml=1,ql=60,f=1,npc=256391,c=0,n=-9600.5,o=-1902.5,m=1433},
{q=95819,i={270887},ml=1,ql=60,f=2,npc=256388,c=1,n=-371,o=-2434.5,m=1411},
{q=95935,i={271612},ml=36,ql=43,f=1,npc=259353,c=0,n=-8881,o=-3811,m=1433},
{q=95936,i={271613},ml=36,ql=43,f=2,npc=256418,c=0,n=-7942,o=-4772,m=2548},
{q=96137,i={281143},ml=18,ql=25,f=1,npc=268,c=0,n=-10574,o=-1127.5,m=1430},
{q=96138,i={281142},ml=18,ql=30,f=1,npc=268,c=0,n=-10574,o=-1127.5,m=1430},
{q=96391,i={274268},ml=9,ql=15,f=1,npc=264936,c=0,n=-5797,o=-1393,m=1426},
{q=96876,i={275722},ml=5,ql=8,f=2,npc=6786,c=1,n=-599.5,o=-4715,m=1411},
{q=96877,i={275723},ml=6,ql=12,f=2,npc=5811,c=1,n=1855.5,o=-4568,m=1454},
{q=97236,i={277190},ml=1,ql=5,f=1,npc=2082,c=1,n=10418,o=871,m=1438},
{q=97281,i={277661},ml=7,ql=11,f=2,npc=3293,c=1,n=999.5,o=-4414.5,m=1411},
{q=97288,i={280438},ml=15,ql=21,f=2,npc=2055,c=0,n=1434.5,o=405,m=1458},
{q=98028,i={279275},ml=17,ql=21,f=1,npc=3616,c=1,n=5002,o=89,m=1448},
{q=98423,i={281030},ml=9,ql=16,f=1,npc=2784,c=0,n=-4866,o=-1022.5,m=1455},
{q=98424,i={281031},ml=5,ql=10,f=2,npc=2988,c=1,n=-2369.5,o=-891,m=1412},
}
