-- Ruta de área para mago, del nivel 21 al 60. Orden y posiciones: Azeroth Pilot Reloaded (GPL-3.0). Misiones, objetivos y enemigos: forever-db (GPL-3.0).
-- Lo escribe desarrollo/tools/area.py. Ver CREDITOS.txt.
local _, LF = ...
local function texto(k, en, es) LF.TextosEN[k], LF.TextosES[k] = en, es end
local function nombres(idioma, tipo, lista)
	local n = LF.Nombres and LF.Nombres[idioma]
	if n then n[tipo] = (n[tipo] or "") .. "\n" .. lista end
end
texto("artr3561", "Train in {zone:1453}", "Entrena en {zone:1453}")
texto("artn3561", "{spell:3561} takes you there. Buy the rune before you leave the city.", "{spell:3561} te lleva hasta allí. Compra la runa antes de salir de la ciudad.")
texto("artr3562", "Train in {zone:1455}", "Entrena en {zone:1455}")
texto("artn3562", "{spell:3562} takes you there. Buy the rune before you leave the city.", "{spell:3562} te lleva hasta allí. Compra la runa antes de salir de la ciudad.")
texto("artr3567", "Train in {zone:1454}", "Entrena en {zone:1454}")
texto("artn3567", "{spell:3567} takes you there. Buy the rune before you leave the city.", "{spell:3567} te lleva hasta allí. Compra la runa antes de salir de la ciudad.")
texto("artr3563", "Train in {zone:1458}", "Entrena en {zone:1458}")
texto("artn3563", "{spell:3563} takes you there. Buy the rune before you leave the city.", "{spell:3563} te lleva hasta allí. Compra la runa antes de salir de la ciudad.")
texto("arva", "On the way", "De camino")
texto("arn2409", "{npc:2409}", "{npc:2409}")
texto("arn276", "{npc:276}", "{npc:276}")
texto("an68", "Inside the building.", "Dentro del edificio.")
texto("arn633", "{npc:633}", "{npc:633}")
texto("an55", "Go inside.", "Entra.")
texto("arn265", "{npc:265}", "{npc:265}")
texto("arn272", "{npc:272}", "{npc:272}")
texto("arn264", "{npc:264}", "{npc:264}")
texto("an43", "It is an escort: skip it if the character is not there.", "Es una escolta: sáltala si el personaje no está.")
texto("arn888", "{npc:888}", "{npc:888}")
texto("arn288", "{npc:288}", "{npc:288}")
texto("arn311", "{npc:311}", "{npc:311}")
texto("arn289", "{npc:289}", "{npc:289}")
texto("arq90", "{quest:90}", "{quest:90}")
texto("arq226", "{quest:226}", "{quest:226}")
texto("arn893", "{npc:893}", "{npc:893}")
texto("arq245", "{quest:245}", "{quest:245}")
texto("arn234", "{npc:234}", "{npc:234}")
texto("an133_61", "Upstairs. Go through the green portal of the mage tower.", "En el piso de arriba. Pasa por el portal verde de la torre de los magos.")
texto("arn1444", "{npc:1444}", "{npc:1444}")
texto("arn5413", "{npc:5413}", "{npc:5413}")
texto("arn1440", "{npc:1440}", "{npc:1440}")
texto("an133", "Upstairs.", "En el piso de arriba.")
texto("arn332", "{npc:332}", "{npc:332}")
texto("arq344", "{quest:344}", "{quest:344}")
texto("arn951", "{npc:951}", "{npc:951}")
texto("arn344", "{npc:344}", "{npc:344}")
texto("arn341", "{npc:341}", "{npc:341}")
texto("an57_16", "Go into the cave and pull the dredgers in groups: they drop the ore. Careful: the dredgers attack fast and the bashers stun.", "Entra en la cueva y junta a los dragadores en grupos: sueltan la mena. Cuidado: los dragadores atacan rápido y los machacadores aturden.")
texto("arq347", "{quest:347}", "{quest:347}")
texto("an121", "Split the group with an AoE spell and bring them back to the part you cleared.", "Separa el grupo con un hechizo de área y llévalos a la parte que ya limpiaste.")
texto("arq126", "{quest:126}", "{quest:126}")
texto("arn415", "{npc:415}", "{npc:415}")
texto("arq93", "{quest:93}", "{quest:93}")
texto("arn263", "{npc:263}", "{npc:263}")
texto("an4_19", "Avoid fights you do not need here. Look for the chest near the house and the outhouse.", "Evita aquí los combates que no necesites. Busca el cofre cerca de la casa y de la letrina.")
texto("arn302", "{npc:302}", "{npc:302}")
texto("arq175", "{quest:175}", "{quest:175}")
texto("an108", "Remove Curse of Blood and keep the enemy slowed and far away.", "Quítate la maldición de sangre y mantén al enemigo lento y lejos.")
texto("arq177", "{quest:177}", "{quest:177}")
texto("arq56", "{quest:56}", "{quest:56}")
texto("arn48", "{npc:48}", "{npc:48}")
texto("an127_118", "Your talents should be in Frost by now: AoE depends on it. The city class trainer can reset them. Save money for your spells.", "Ya deberías tener los talentos en Escarcha: el daño en área depende de ellos. El instructor de clase de la ciudad puede reiniciarlos. Guarda dinero para tus hechizos.")
texto("an109", "Outside the building.", "Fuera del edificio.")
texto("arq968", "{quest:968}", "{quest:968}")
texto("arn2786", "{npc:2786}", "{npc:2786}")
texto("arz1431", "AoE: {zone:1431}", "Área: {zone:1431}")
texto("arn1242", "{npc:1242}", "{npc:1242}")
texto("arn2094", "{npc:2094}", "{npc:2094}")
texto("arn1239", "{npc:1239}", "{npc:1239}")
texto("arn2911", "{npc:2911}", "{npc:2911}")
texto("arn1464", "{npc:1464}", "{npc:1464}")
texto("arn2111", "{npc:2111}", "{npc:2111}")
texto("arn2096", "{npc:2096}", "{npc:2096}")
texto("arn1078", "{npc:1078}", "{npc:1078}")
texto("an58", "Go into the cave, but do not loot the fossil yet.", "Entra en la cueva, pero no saquees todavía el fósil.")
texto("arn1076", "{npc:1076}", "{npc:1076}")
texto("arn2093", "{npc:2093}", "{npc:2093}")
texto("arn1244", "{npc:1244}", "{npc:1244}")
texto("an117", "Go round the four main camps.", "Ve rotando entre los cuatro campamentos principales.")
texto("arq276", "{quest:276}", "{quest:276}")
texto("arn1007", "{npc:1007}", "{npc:1007}")
texto("arq484", "{quest:484}", "{quest:484}")
texto("arq288", "{quest:288}", "{quest:288}")
texto("arn2104", "{npc:2104}", "{npc:2104}")
texto("an38_30", "They resist frost: save {spell:12472} for the big pulls. If they resist {spell:122} and {spell:12472} is not ready, use {spell:1449}.", "Resisten la escarcha: guarda {spell:12472} para los grupos grandes. Si resisten {spell:122} y no tienes listo {spell:12472}, usa {spell:1449}.")
texto("arq279", "{quest:279}", "{quest:279}")
texto("an129", "The trappers throw nets, the runners flee and the brutes hit hard.", "Los tramperos lanzan redes, los corredores huyen y los brutos pegan fuerte.")
texto("ari2611", "{item:2611}", "{item:2611}")
texto("an124", "Start with small groups of fenrunners, beside the trees to the north.", "Empieza con grupos pequeños de correciénagas, junto a los árboles del norte.")
texto("arq277", "{quest:277}", "{quest:277}")
texto("aro261", "{object:261}", "{object:261}")
texto("an24", "Opening the barrel takes 5 seconds.", "Abrir el barril tarda 5 segundos.")
texto("aro142151", "{object:142151}", "{object:142151}")
texto("aro259", "{object:259}", "{object:259}")
texto("arq289", "{quest:289}", "{quest:289}")
texto("an10", "Careful: they slow you with Tendon Rip.", "Cuidado: te frenan con desgarros de tendón.")
texto("arq471", "{quest:471}", "{quest:471}")
texto("arq294", "{quest:294}", "{quest:294}")
texto("an64", "Go into the cave.", "Entra en la cueva.")
texto("arn1077", "{npc:1077}", "{npc:1077}")
texto("arq943", "{quest:943}", "{quest:943}")
texto("arq295", "{quest:295}", "{quest:295}")
texto("an95", "The relics are inside the excavation site.", "Las reliquias están dentro de la excavación.")
texto("arq299", "{quest:299}", "{quest:299}")
texto("an85", "Slow Sarltooth and lead it toward Ormer while you kill it.", "Ralentiza a Sarltooth y llévalo hacia Ormer mientras lo matas.")
texto("an53", "In the south-east of the site, up the mountain.", "En el sureste de la excavación, subiendo la montaña.")
texto("arq296", "{quest:296}", "{quest:296}")
texto("an135", "Good place for your AoE spells.", "Buen sitio para tus hechizos de área.")
texto("arq470", "{quest:470}", "{quest:470}")
texto("an125", "It is stealthed.", "Está en sigilo.")
texto("arq275", "{quest:275}", "{quest:275}")
texto("an15", "Careful: they attack fast, throw nets and resist fire.", "Cuidado: atacan rápido, lanzan redes y resisten el fuego.")
texto("arq464", "{quest:464}", "{quest:464}")
texto("an118", "Save money for your spells.", "Guarda dinero para tus hechizos.")
texto("arq98221", "{quest:98221}", "{quest:98221}")
texto("arn1157", "{npc:1157}", "{npc:1157}")
texto("arn5497", "{npc:5497}", "{npc:5497}")
texto("an61_87", "Go through the green portal of the mage tower. On the left.", "Pasa por el portal verde de la torre de los magos. A la izquierda.")
texto("arn5694", "{npc:5694}", "{npc:5694}")
texto("arz1437", "AoE: {zone:1437}", "Área: {zone:1437}")
texto("aro47", "{object:47}", "{object:47}")
texto("arn900", "{npc:900}", "{npc:900}")
texto("an49", "Use {spell:10} to split the group.", "Usa {spell:10} para separar el grupo.")
texto("arq180", "{quest:180}", "{quest:180}")
texto("arq91", "{quest:91}", "{quest:91}")
texto("an105_99_48", "At the top of the tower. Do not pull Morganth. Careful: his servants resist arcane. Careful: do not let your health drop low, they finish you off.", "En lo alto de la torre. No ataques a Morganth. Cuidado: sus sirvientes resisten lo arcano. Cuidado: no dejes que tu vida baje mucho, porque te rematan.")
texto("arq1938", "{quest:1938}", "{quest:1938}")
texto("an62", "Go through the green portal and turn left.", "Pasa por el portal verde y gira a la izquierda.")
texto("an70", "Inside the house.", "Dentro de la casa.")
texto("arn663", "{npc:663}", "{npc:663}")
texto("arn6790", "{npc:6790}", "{npc:6790}")
texto("arn267", "{npc:267}", "{npc:267}")
texto("an17", "Careful: there are stealthed enemies around. Slow the ones that run away.", "Cuidado: hay enemigos en sigilo. Ralentiza a los que huyan.")
texto("aro59", "{object:59}", "{object:59}")
texto("arq101", "{quest:101}", "{quest:101}")
texto("an77", "If An Old History Book drops, right-click it: it starts a quest.", "Si te cae un viejo libro de historia, haz clic derecho en él: inicia una misión.")
texto("arq337", "{quest:337}", "{quest:337}")
texto("an88", "The lockbox is inside the schoolhouse.", "La caja está dentro de la escuela.")
texto("aro3643", "{object:3643}", "{object:3643}")
texto("arq262", "{quest:262}", "{quest:262}")
texto("arn273", "{npc:273}", "{npc:273}")
texto("an81_i281143", "Kill them one at a time. Use {item:281143}.", "Mátalos de uno en uno. Usa {item:281143}.")
texto("arq173", "{quest:173}", "{quest:173}")
texto("ani281143", "Use {item:281143}.", "Usa {item:281143}.")
texto("arq96137", "{quest:96137}", "{quest:96137}")
texto("an47_i281147", "Fight nearby enemies while you wait. Use {item:281147}.", "Pelea con los enemigos cercanos mientras esperas. Usa {item:281147}.")
texto("arq156", "{quest:156}", "{quest:156}")
texto("ani281147", "Use {item:281147}.", "Usa {item:281147}.")
texto("arq79362", "{quest:79362}", "{quest:79362}")
texto("an82_18", "The healers are outside and the warders are inside the crypt. Careful: the warders make themselves immune to fire or frost.", "Los sanadores están fuera y los celadores, dentro de la cripta. Cuidado: los celadores se hacen inmunes al fuego o a la escarcha.")
texto("arq323", "{quest:323}", "{quest:323}")
texto("arn1110", "{npc:1110}", "{npc:1110}")
texto("aro61", "{object:61}", "{object:61}")
texto("an71", "Inside the inn.", "Dentro de la posada.")
texto("arn295", "{npc:295}", "{npc:295}")
texto("arq70", "{quest:70}", "{quest:70}")
texto("an61_68_22", "Go through the green portal of the mage tower. Inside the building. Choose the blouse as your reward.", "Pasa por el portal verde de la torre de los magos. Dentro del edificio. Elige la blusa como recompensa.")
texto("arn1309", "{npc:1309}", "{npc:1309}")
texto("arn297", "{npc:297}", "{npc:297}")
texto("an110", "It walks around the area.", "Se mueve por la zona.")
texto("arn4982", "{npc:4982}", "{npc:4982}")
texto("an65", "In the cathedral of Stormwind.", "En la catedral de Ventormenta.")
texto("arn1212", "{npc:1212}", "{npc:1212}")
texto("an66", "In Stormwind Keep.", "En el Castillo de Ventormenta.")
texto("arn4960", "{npc:4960}", "{npc:4960}")
texto("an44", "Leave the building.", "Sal del edificio.")
texto("arn4959", "{npc:4959}", "{npc:4959}")
texto("an59", "In the cheese shop.", "En la tienda de quesos.")
texto("arn482", "{npc:482}", "{npc:482}")
texto("an102", "The character walks along the road.", "El personaje camina por la carretera.")
texto("arn840", "{npc:840}", "{npc:840}")
texto("arn294", "{npc:294}", "{npc:294}")
texto("an133_84", "Upstairs. Lead the enemy to the quest giver while you slow it.", "En el piso de arriba. Lleva al enemigo hasta quien da la misión mientras lo ralentizas.")
texto("arq75", "{quest:75}", "{quest:75}")
texto("an116", "In the room on the left.", "En la sala de la izquierda.")
texto("arn268", "{npc:268}", "{npc:268}")
texto("an39", "They run faster than usual and hit hard.", "Corren más de lo normal y pegan fuerte.")
texto("arq221", "{quest:221}", "{quest:221}")
texto("an50", "Careful: the Brain Eaters give a disease that cuts your mana regeneration.", "Cuidado: los comecerebros contagian una enfermedad que baja tu regeneración de maná.")
texto("arq133", "{quest:133}", "{quest:133}")
texto("an21_i281145", "The chest is inside the building. Use {item:281145}.", "El cofre está dentro del edificio. Usa {item:281145}.")
texto("arq1244", "{quest:1244}", "{quest:1244}")
texto("ani281145", "Use {item:281145}.", "Usa {item:281145}.")
texto("arq79363", "{quest:79363}", "{quest:79363}")
texto("an96_i281142", "Loot the wooden box outside the cave. Use {item:281142}.", "Saquea la caja de madera que hay fuera de la cueva. Usa {item:281142}.")
texto("arq134", "{quest:134}", "{quest:134}")
texto("ani281142", "Use {item:281142}.", "Usa {item:281142}.")
texto("arq96138", "{quest:96138}", "{quest:96138}")
texto("arq181", "{quest:181}", "{quest:181}")
texto("an7", "Careful: they hit very hard in melee.", "Cuidado: pegan muy fuerte cuerpo a cuerpo.")
texto("arq98", "{quest:98}", "{quest:98}")
texto("arq222", "{quest:222}", "{quest:222}")
texto("arn221172", "{npc:221172}", "{npc:221172}")
texto("arn661", "{npc:661}", "{npc:661}")
texto("an12", "At the bottom of the mage tower.", "En la parte baja de la torre de los magos.")
texto("arn2708", "{npc:2708}", "{npc:2708}")
texto("ari17056", "{item:17056}", "{item:17056}")
texto("an131", "Turning it in starts a fight against three enemies: have {spell:122} ready.", "Al entregarla empieza una pelea contra tres enemigos: ten lista {spell:122}.")
texto("arn4961", "{npc:4961}", "{npc:4961}")
texto("arq1447", "{quest:1447}", "{quest:1447}")
texto("arn1217", "{npc:1217}", "{npc:1217}")
texto("an104", "The character runs outside after you turn in: follow at once.", "El personaje sale corriendo al entregar: síguelo enseguida.")
texto("arn4963", "{npc:4963}", "{npc:4963}")
texto("an34", "Control the companion with {spell:122} or {spell:118} and kill the target fast.", "Controla al acompañante con {spell:122} o {spell:118} y mata rápido al objetivo.")
texto("arq1249", "{quest:1249}", "{quest:1249}")
texto("an144", "Wait until the character stops talking.", "Espera a que el personaje termine de hablar.")
texto("arn4962", "{npc:4962}", "{npc:4962}")
texto("aro2734", "{object:2734}", "{object:2734}")
texto("an37_97", "They throw nets: pull them one by one. It drops rarely.", "Lanzan redes: atráelos de uno en uno. Cae pocas veces.")
texto("arq324", "{quest:324}", "{quest:324}")
texto("arn2097", "{npc:2097}", "{npc:2097}")
texto("an98", "Do not cast at the target while it has the green shield: it reflects spells.", "No lances hechizos al objetivo mientras tenga el escudo verde: los refleja.")
texto("arq290", "{quest:290}", "{quest:290}")
texto("an126", "The strongbox is in the ship on the north side.", "La caja está en el barco del lado norte.")
texto("aro112948", "{object:112948}", "{object:112948}")
texto("aro1609", "{object:1609}", "{object:1609}")
texto("arn1071", "{npc:1071}", "{npc:1071}")
texto("arn1075", "{npc:1075}", "{npc:1075}")
texto("an60_143", "Go through the doorway and over the bridge without fighting. At the very bottom.", "Pasa por la puerta y por el puente sin pelear. En la parte más baja.")
texto("aro2652", "{object:2652}", "{object:2652}")
texto("an142_45_147", "Use {spell:130} to jump across the broken bridge. If you fail the jump, skip the quest. You have 15 minutes.", "Usa {spell:130} para saltar el puente roto. Si fallas el salto, salta la misión. Tienes 15 minutos.")
texto("arn2696", "{npc:2696}", "{npc:2696}")
texto("ari4433", "{item:4433}", "{item:4433}")
texto("arq637", "{quest:637}", "{quest:637}")
texto("an134", "Up the ramp.", "Subiendo la rampa.")
texto("arq633", "{quest:633}", "{quest:633}")
texto("arn2700", "{npc:2700}", "{npc:2700}")
texto("arn2789", "{npc:2789}", "{npc:2789}")
texto("arn2835", "{npc:2835}", "{npc:2835}")
texto("an46", "If you run out of time, abandon the quest and press Skip.", "Si se acaba el tiempo, abandona la misión y pulsa Saltar.")
texto("arn2705", "{npc:2705}", "{npc:2705}")
texto("arn2430", "{npc:2430}", "{npc:2430}")
texto("arn2711", "{npc:2711}", "{npc:2711}")
texto("arn2263", "{npc:2263}", "{npc:2263}")
texto("arn2276", "{npc:2276}", "{npc:2276}")
texto("arn2277", "{npc:2277}", "{npc:2277}")
texto("arn2381", "{npc:2381}", "{npc:2381}")
texto("arn2432", "{npc:2432}", "{npc:2432}")
texto("arn1284", "{npc:1284}", "{npc:1284}")
texto("arn1416", "{npc:1416}", "{npc:1416}")
texto("an23_122_141", "Clear the house, then use Morbent's Bane on him. Split the group around Morbent, in the upstairs room, with {spell:10}. Fight them one by one here.", "Limpia la casa y luego usa la Ruina de Morbent con él. Separa con {spell:10} el grupo que rodea a Morbent, en la sala de arriba. Pelea aquí de uno en uno.")
texto("arq55", "{quest:55}", "{quest:55}")
texto("an86", "Slow it with {spell:116} and kill it from a distance.", "Ralentízalo con {spell:116} y mátalo a distancia.")
texto("arq228", "{quest:228}", "{quest:228}")
texto("an75_79", "Fight Eliza from behind Abercrombie's shack and kill her fast. Keep {spell:6143} active.", "Pelea con Eliza desde detrás de la cabaña de Abercrombie y mátala rápido. Mantén activo el {spell:6143}.")
texto("aro51708", "{object:51708}", "{object:51708}")
texto("arq253", "{quest:253}", "{quest:253}")
texto("arn576", "{npc:576}", "{npc:576}")
texto("arn2695", "{npc:2695}", "{npc:2695}")
texto("arn2784", "{npc:2784}", "{npc:2784}")
texto("arn2790", "{npc:2790}", "{npc:2790}")
texto("arn2352", "{npc:2352}", "{npc:2352}")
texto("arn2382", "{npc:2382}", "{npc:2382}")
texto("arn12596", "{npc:12596}", "{npc:12596}")
texto("an1", "Leave the level 36 enemies alone: they resist too many spells.", "Deja en paz a los enemigos de nivel 36: resisten demasiados hechizos.")
texto("arq500", "{quest:500}", "{quest:500}")
texto("an113", "The object is on the table.", "El objeto está en la mesa.")
texto("aro1740", "{object:1740}", "{object:1740}")
texto("an14", "If the camps are empty, fight the ogres to the north while you wait.", "Si los campamentos están vacíos, pelea con los ogros del norte mientras esperas.")
texto("arq505", "{quest:505}", "{quest:505}")
texto("an94", "Loot the lighter granite shards against the wall.", "Recoge los fragmentos de granito más claros que hay junto a la pared.")
texto("arq689", "{quest:689}", "{quest:689}")
texto("an111", "Go for the quest objectives first.", "Haz primero los objetivos de la misión.")
texto("arq564", "{quest:564}", "{quest:564}")
texto("an136", "Damage the turtles with AoE while you keep moving.", "Haz daño en área a las tortugas sin dejar de moverte.")
texto("ari3712", "{item:3712}", "{item:3712}")
texto("arq555", "{quest:555}", "{quest:555}")
texto("an5", "He is at the back of the inn.", "Está al fondo de la posada.")
texto("an33", "Conjure water before you start.", "Crea agua antes de empezar.")
texto("arn1356", "{npc:1356}", "{npc:1356}")
texto("arz1424", "AoE: {zone:1424}", "Área: {zone:1424}")
texto("arn2712", "{npc:2712}", "{npc:2712}")
texto("an20", "Check the troll camps outside and look for Nimar the Slayer.", "Revisa los campamentos trol de fuera y busca a Nimar el Destripador.")
texto("an20_43", "Check the troll camps outside and look for Nimar the Slayer. It is an escort: skip it if the character is not there.", "Revisa los campamentos trol de fuera y busca a Nimar el Destripador. Es una escolta: sáltala si el personaje no está.")
texto("an115", "Repair before you go.", "Repara antes de ir.")
texto("arn2618", "{npc:2618}", "{npc:2618}")
texto("arn2713", "{npc:2713}", "{npc:2713}")
texto("arq660", "{quest:660}", "{quest:660}")
texto("arq658", "{quest:658}", "{quest:658}")
texto("arz1417", "AoE: {zone:1417}", "Área: {zone:1417}")
texto("arn4321", "{npc:4321}", "{npc:4321}")
texto("arn4897", "{npc:4897}", "{npc:4897}")
texto("arn4921", "{npc:4921}", "{npc:4921}")
texto("arn4794", "{npc:4794}", "{npc:4794}")
texto("arn6272", "{npc:6272}", "{npc:6272}")
texto("arn4964", "{npc:4964}", "{npc:4964}")
texto("arn4944", "{npc:4944}", "{npc:4944}")
texto("an145", "Wait until the character gives you the buff.", "Espera a que el personaje te dé el beneficio.")
texto("arq1265", "{quest:1265}", "{quest:1265}")
texto("arn4967", "{npc:4967}", "{npc:4967}")
texto("an101_100", "Accepting it starts a fight against three enemies. Freeze the others with {spell:122} and attack Private Hendel.", "Al aceptarla empieza una pelea contra tres enemigos. Congela a los demás con {spell:122} y ataca al soldado Hendel.")
texto("arn4966", "{npc:4966}", "{npc:4966}")
texto("arq1324", "{quest:1324}", "{quest:1324}")
texto("arn4792", "{npc:4792}", "{npc:4792}")
texto("arq1218", "{quest:1218}", "{quest:1218}")
texto("aro20985", "{object:20985}", "{object:20985}")
texto("arn4359", "{npc:4359}", "{npc:4359}")
texto("arn4947", "{npc:4947}", "{npc:4947}")
texto("arq1204", "{quest:1204}", "{quest:1204}")
texto("arz1445", "AoE: {zone:1445}", "Área: {zone:1445}")
texto("arn7733", "{npc:7733}", "{npc:7733}")
texto("arn7408", "{npc:7408}", "{npc:7408}")
texto("aro150075", "{object:150075}", "{object:150075}")
texto("arn15165", "{npc:15165}", "{npc:15165}")
texto("arn7882", "{npc:7882}", "{npc:7882}")
texto("an13", "The enemies near the tents can reset: pull them away first.", "Los enemigos junto a las tiendas pueden reiniciarse: aléjalos antes de pelear.")
texto("arq1707", "{quest:1707}", "{quest:1707}")
texto("arq2876", "{quest:2876}", "{quest:2876}")
texto("an140", "If keys drop, use them on the chest on the second deck of the eastern ship.", "Si te caen llaves, úsalas en el cofre de la segunda cubierta del barco del este.")
texto("arn7857", "{npc:7857}", "{npc:7857}")
texto("arq8365", "{quest:8365}", "{quest:8365}")
texto("arq2875", "{quest:2875}", "{quest:2875}")
texto("arq8366", "{quest:8366}", "{quest:8366}")
texto("an132", "Two stealthed enemies go with your target.", "Dos enemigos en sigilo acompañan a tu objetivo.")
texto("arq2781", "{quest:2781}", "{quest:2781}")
texto("arn7407", "{npc:7407}", "{npc:7407}")
texto("arn7724", "{npc:7724}", "{npc:7724}")
texto("arz1446", "AoE: {zone:1446}", "Área: {zone:1446}")
texto("arn10838", "{npc:10838}", "{npc:10838}")
texto("arn10840", "{npc:10840}", "{npc:10840}")
texto("an42_76", "Equip the Argent Dawn Commission to collect scourgestones. Keep your distance: they can hit several times in a row.", "Equípate la comisión del Alba Argenta para juntar piedras de la Plaga. Mantén la distancia: pueden pegar varias veces seguidas.")
texto("arq5092", "{quest:5092}", "{quest:5092}")
texto("arn11053", "{npc:11053}", "{npc:11053}")
texto("an139", "Use the item beside the entrance: you do not have to fight the elite.", "Usa el objeto junto a la entrada: no hace falta pelear con el élite.")
texto("arq5097", "{quest:5097}", "{quest:5097}")
texto("arq5216", "{quest:5216}", "{quest:5216}")
texto("aro176361", "{object:176361}", "{object:176361}")
texto("arn10778", "{npc:10778}", "{npc:10778}")
texto("an67", "Inside the barn. Avoid the enemies outside.", "Dentro del granero. Evita a los enemigos de fuera.")
texto("aro175894", "{object:175894}", "{object:175894}")
texto("arq5219", "{quest:5219}", "{quest:5219}")
texto("aro177289", "{object:177289}", "{object:177289}")
texto("aro175926", "{object:175926}", "{object:175926}")
texto("an28", "Click the outhouse: your target appears.", "Haz clic en la letrina: aparece tu objetivo.")
texto("aro175925", "{object:175925}", "{object:175925}")
texto("ari12739", "{item:12739}", "{item:12739}")
texto("arq5060", "{quest:5060}", "{quest:5060}")
texto("an70_133_72", "Inside the house. Upstairs. Click the cabinet.", "Dentro de la casa. En el piso de arriba. Haz clic en el armario.")
texto("aro175924", "{object:175924}", "{object:175924}")
texto("arn4475", "{npc:4475}", "{npc:4475}")
texto("arq5222", "{quest:5222}", "{quest:5222}")
texto("aro176393", "{object:176393}", "{object:176393}")
texto("an33_3", "Conjure water before you start. Avoid the Scarlet enemies and this one: {npc:4475}.", "Crea agua antes de empezar. Evita a los enemigos Escarlata y a este: {npc:4475}.")
texto("arn4474", "{npc:4474}", "{npc:4474}")
texto("arz1422", "AoE: {zone:1422}", "Área: {zone:1422}")
texto("an138", "Use the elevator.", "Usa el elevador.")
texto("arn4551", "{npc:4551}", "{npc:4551}")
texto("ari17031", "{item:17031}", "{item:17031}")
texto("arn1937", "{npc:1937}", "{npc:1937}")
texto("arn8385", "{npc:8385}", "{npc:8385}")
texto("aro24776", "{object:24776}", "{object:24776}")
texto("arn2054", "{npc:2054}", "{npc:2054}")
texto("arn2214", "{npc:2214}", "{npc:2214}")
texto("arn2215", "{npc:2215}", "{npc:2215}")
texto("aro2008", "{object:2008}", "{object:2008}")
texto("arn2388", "{npc:2388}", "{npc:2388}")
texto("arn2216", "{npc:2216}", "{npc:2216}")
texto("arn2389", "{npc:2389}", "{npc:2389}")
texto("arn2360", "{npc:2360}", "{npc:2360}")
texto("an51", "Search the house and the grapevine.", "Busca en la casa y en la vid.")
texto("arq527", "{quest:527}", "{quest:527}")
texto("an146", "Watch for Farmer Ray and Farmer Getz: they walk around the farm.", "Vigila a los granjeros Ray y Getz: caminan por la granja.")
texto("arq567", "{quest:567}", "{quest:567}")
texto("arn2418", "{npc:2418}", "{npc:2418}")
texto("arq501", "{quest:501}", "{quest:501}")
texto("arn2274", "{npc:2274}", "{npc:2274}")
texto("arn2267", "{npc:2267}", "{npc:2267}")
texto("arq528", "{quest:528}", "{quest:528}")
texto("arn2268", "{npc:2268}", "{npc:2268}")
texto("arq529", "{quest:529}", "{quest:529}")
texto("an40", "They use {spell:116} and {spell:122}.", "Usan {spell:116} y {spell:122}.")
texto("arq532", "{quest:532}", "{quest:532}")
texto("an81", "Kill them one at a time.", "Mátalos de uno en uno.")
texto("an90_0", "Loot the big blue mushrooms of the area. Pull the gnolls in groups. Careful: the shamans cast Lightning Bolt.", "Recoge las setas azules grandes de la zona. Junta a los gnolls en grupos. Cuidado: los chamanes lanzan descargas de relámpagos.")
texto("arq509", "{quest:509}", "{quest:509}")
texto("arn2269", "{npc:2269}", "{npc:2269}")
texto("an73", "Inside the mine.", "Dentro de la mina.")
texto("arq539", "{quest:539}", "{quest:539}")
texto("an9", "Careful: they stun.", "Cuidado: aturden.")
texto("an54", "You find them all over the mine.", "Están por toda la mina.")
texto("arn4486", "{npc:4486}", "{npc:4486}")
texto("arn2770", "{npc:2770}", "{npc:2770}")
texto("arn2410", "{npc:2410}", "{npc:2410}")
texto("arn2229", "{npc:2229}", "{npc:2229}")
texto("arn2429", "{npc:2429}", "{npc:2429}")
texto("arn9501", "{npc:9501}", "{npc:9501}")
texto("arn2851", "{npc:2851}", "{npc:2851}")
texto("arn2792", "{npc:2792}", "{npc:2792}")
texto("arn2706", "{npc:2706}", "{npc:2706}")
texto("arn2582", "{npc:2582}", "{npc:2582}")
texto("arq1164", "{quest:1164}", "{quest:1164}")
texto("arn2055", "{npc:2055}", "{npc:2055}")
texto("arq672", "{quest:672}", "{quest:672}")
texto("an56", "Go around the cave and start with groups of ogres.", "Recorre la cueva y empieza con grupos de ogros.")
texto("arq676", "{quest:676}", "{quest:676}")
texto("an2", "Avoid the pathstalkers, and watch for stealthed enemies before you use AoE.", "Evita a los acechasendas y busca enemigos en sigilo antes de usar área.")
texto("arq671", "{quest:671}", "{quest:671}")
texto("arn2771", "{npc:2771}", "{npc:2771}")
texto("arq533", "{quest:533}", "{quest:533}")
texto("arn2252", "{npc:2252}", "{npc:2252}")
texto("an69", "Inside the cave.", "Dentro de la cueva.")
texto("arq552", "{quest:552}", "{quest:552}")
texto("arq544", "{quest:544}", "{quest:544}")
texto("an68_133", "Inside the building. Upstairs.", "Dentro del edificio. En el piso de arriba.")
texto("arq556", "{quest:556}", "{quest:556}")
texto("arn2437", "{npc:2437}", "{npc:2437}")
texto("arq503", "{quest:503}", "{quest:503}")
texto("arn2316", "{npc:2316}", "{npc:2316}")
texto("arq545", "{quest:545}", "{quest:545}")
texto("arn7714", "{npc:7714}", "{npc:7714}")
texto("aro21015", "{object:21015}", "{object:21015}")
texto("an148", "Go up the wooden plank.", "Sube por la tabla de madera.")
texto("aro21042", "{object:21042}", "{object:21042}")
texto("an120", "The shield hangs above the fireplace.", "El escudo cuelga sobre la chimenea.")
texto("aro20992", "{object:20992}", "{object:20992}")
texto("arn4503", "{npc:4503}", "{npc:4503}")
texto("arn11899", "{npc:11899}", "{npc:11899}")
texto("arn4926", "{npc:4926}", "{npc:4926}")
texto("arn5087", "{npc:5087}", "{npc:5087}")
texto("arn4791", "{npc:4791}", "{npc:4791}")
texto("an119", "Look for the stealthed infiltrators: AoE reveals them.", "Busca a los infiltrados en sigilo: el daño en área los descubre.")
texto("arq1201", "{quest:1201}", "{quest:1201}")
texto("arq1177", "{quest:1177}", "{quest:1177}")
texto("arq1206", "{quest:1206}", "{quest:1206}")
texto("arn4317", "{npc:4317}", "{npc:4317}")
texto("arn10839", "{npc:10839}", "{npc:10839}")
texto("arn10837", "{npc:10837}", "{npc:10837}")
texto("an91", "Loot the crate next to the fire.", "Saquea la caja que hay junto al fuego.")
texto("ari12814", "{item:12814}", "{item:12814}")
texto("an8_26", "Careful: they call each other, so a pull can become too big. Click the command tent to place the banner.", "Cuidado: se llaman entre sí y puedes juntar demasiados. Haz clic en la tienda de mando para colocar el estandarte.")
texto("arq5096", "{quest:5096}", "{quest:5096}")
texto("arn11055", "{npc:11055}", "{npc:11055}")
texto("arq5229", "{quest:5229}", "{quest:5229}")
texto("an29", "Click the package in the barn.", "Haz clic en el paquete del granero.")
texto("arq5231", "{quest:5231}", "{quest:5231}")
texto("arq5098", "{quest:5098}", "{quest:5098}")
texto("arn11615", "{npc:11615}", "{npc:11615}")
texto("arq5233", "{quest:5233}", "{quest:5233}")
texto("arn10739", "{npc:10739}", "{npc:10739}")
texto("arn10781", "{npc:10781}", "{npc:10781}")
texto("an123", "On the staircase.", "En la escalera.")
texto("arq5051", "{quest:5051}", "{quest:5051}")
texto("an83", "Kill the spiders too, so that more wolves appear.", "Mata también las arañas para que aparezcan más lobos.")
texto("arq4984", "{quest:4984}", "{quest:4984}")
texto("arq5235", "{quest:5235}", "{quest:5235}")
texto("aro176392", "{object:176392}", "{object:176392}")
texto("arq4985", "{quest:4985}", "{quest:4985}")
texto("arn1855", "{npc:1855}", "{npc:1855}")
texto("arn10926", "{npc:10926}", "{npc:10926}")
texto("arq5149", "{quest:5149}", "{quest:5149}")
texto("an6", "Careful: they cast fear.", "Cuidado: lanzan miedo.")
texto("arq5543", "{quest:5543}", "{quest:5543}")
texto("arq5542", "{quest:5542}", "{quest:5542}")
texto("arn16256", "{npc:16256}", "{npc:16256}")
texto("arn16131", "{npc:16131}", "{npc:16131}")
texto("arn12636", "{npc:12636}", "{npc:12636}")
texto("arn11063", "{npc:11063}", "{npc:11063}")
texto("arn11038", "{npc:11038}", "{npc:11038}")
texto("an89", "Look for the termite mounds all over the Plaguewood.", "Busca los montículos de termitas por todo el Bosque de la Plaga.")
texto("arq5901", "{quest:5901}", "{quest:5901}")
texto("arn11140", "{npc:11140}", "{npc:11140}")
texto("arq5544", "{quest:5544}", "{quest:5544}")
texto("arq5742", "{quest:5742}", "{quest:5742}")
texto("an36", "Downstairs.", "En el piso de abajo.")
texto("arq6021", "{quest:6021}", "{quest:6021}")
texto("an25", "Click the big torn scroll on the ground inside the crypt.", "Haz clic en el pergamino roto grande que hay en el suelo, dentro de la cripta.")
texto("aro177667", "{object:177667}", "{object:177667}")
texto("an27_135", "Click the dirt pile: your target appears with three enemies. Good place for your AoE spells.", "Haz clic en el montón de tierra: aparece tu objetivo con tres enemigos. Buen sitio para tus hechizos de área.")
texto("arq5781", "{quest:5781}", "{quest:5781}")
texto("arn10927", "{npc:10927}", "{npc:10927}")
texto("an92", "Click the gravestone just outside the house.", "Haz clic en la lápida que hay justo fuera de la casa.")
texto("arq5153", "{quest:5153}", "{quest:5153}")
texto("an63", "Go to the inn and avoid the enemies on the way.", "Ve a la posada y evita a los enemigos del camino.")
texto("arn10667", "{npc:10667}", "{npc:10667}")
texto("an35_106", "The right book has pages in a lighter grey. Open the trapped books too, so that new ones appear.", "El libro correcto tiene las páginas de un gris más claro. Abre también los libros con trampa para que aparezcan otros.")
texto("arq5154", "{quest:5154}", "{quest:5154}")
texto("arq5845", "{quest:5845}", "{quest:5845}")
texto("an128", "Your target walks among the shallow graves.", "Tu objetivo camina entre las tumbas poco profundas.")
texto("arq6024", "{quest:6024}", "{quest:6024}")
texto("arq5181", "{quest:5181}", "{quest:5181}")
texto("an80", "When you kill a ghoul, talk to the Darrowshire spirit that appears.", "Al matar un necrófago, habla con el espíritu de Darrowshire que aparece.")
texto("arq5211", "{quest:5211}", "{quest:5211}")
texto("aro177675", "{object:177675}", "{object:177675}")
texto("an109_112", "Outside the building. The object is on the ground.", "Fuera del edificio. El objeto está en el suelo.")
texto("arq5168", "{quest:5168}", "{quest:5168}")
texto("arn11936", "{npc:11936}", "{npc:11936}")
texto("aro177491", "{object:177491}", "{object:177491}")
texto("arn11610", "{npc:11610}", "{npc:11610}")
texto("arq6004", "{quest:6004}", "{quest:6004}")
texto("arq6023", "{quest:6023}", "{quest:6023}")
texto("an103_52", "The character walks around the tower. An elite walks in the tower: wait below until it moves away.", "El personaje camina por la torre. Hay un élite en la torre: espera abajo hasta que se aleje.")
texto("arq6025", "{quest:6025}", "{quest:6025}")
texto("an93_114", "The book is inside the town hall. Kill the enemies little by little. This quest is risky: skip it if you cannot afford to die.", "El libro está dentro del ayuntamiento. Mata a los enemigos poco a poco. Esta misión es arriesgada: sáltala si no puedes permitirte morir.")
texto("arn1883", "{npc:1883}", "{npc:1883}")
texto("arz1423", "AoE: {zone:1423}", "Área: {zone:1423}")
nombres("enUS", "npc", [==[
3=Flesh Eater
217=Venom Web Spider
314=Eliza
429=Shadowhide Darkweaver
576=Watcher Ladimore
580=Redridge Drudger
628=Black Ravager
923=Young Black Ravager
930=Black Widow Hatchling
1009=Mosshide Mistweaver
1027=Bluegill Warrior
1030=Black Slime
1031=Crimson Ooze
1785=Skeletal Terror
1883=Scarlet Worker
2053=Haggard Refugee
2054=Sickly Refugee
2252=Crushridge Ogre
2253=Crushridge Brute
2268=Hillsbrad Footman
2408=Snapjaw
2503=Hillsbrad Foreman
2565=Giant Plains Creeper
2581=Dabyrie Militia
2582=Dabyrie Laborer
2587=Syndicate Pathstalker
2618=Hammerfall Peon
2619=Hammerfall Grunt
2911=Archaeologist Flagongut
3825=Ghostpaw Alpha
4359=Mirefin Murloc
4378=Darkmist Recluse
4396=Mudrock Tortoise
4474=Rotting Cadaver
4475=Blighted Zombie
4921=Guard Byron
5145=Juli Stormkettle
5432=Giant Surf Glider
5848=Malgin Barleybrew
8385=Mura Runetotem
15685=Southsea Kidnapper
16131=Rohan the Assassin
16256=Jessica Chambers
221171=Nightmare Runner
221172=Nightmare Weaver
]==])
nombres("enUS", "object", [==[
1609=Dragonmaw Catapult
1740=Syndicate Documents
9630=Flagongut's Fossil
51708=Eliza's Grave Dirt
150075=Wanted Poster
]==])
nombres("enUS", "quest", [==[
55=Morbent Fel
90=Seasoned Wolf Kabobs
143=Messenger to Westfall
144=Messenger to Westfall
145=Messenger to Darkshire
228=Mor'Ladim
229=The Daughter Who Lived
253=Bride of the Embalmer
254=Digging Through the Dirt
325=Armed and Ready
942=The Absent Minded Prospector
943=The Absent Minded Prospector
1282=They Call Him Smiling Jim
3301=Mura Runetotem
9126=Bonescythe Digs
]==])
nombres("enUS", "item", [==[
1015=Lean Wolf Flank
2382=The Embalmer's Heart
2665=Stormwind Seasoning Herbs
3514=Mor'Ladim's Skull
5233=Stone of Relu
5234=Flagongut's Fossil
12723=Good Luck Charm
17056=Light Feather
]==])
nombres("esES", "npc", [==[
3=Comecarnes
217=Telarácnida venenosa
429=Tejeoscuro Pielsombra
576=Vigía Ladimor
580=Esclavo de Crestagrana
628=Devastador negro
923=Nicroyermo joven
930=Prole de viuda negra
1009=Tejebruma Pellejomusgo
1027=Guerrero Branquiazul
1030=Babosa negra
1031=Moco Carmesí
1785=Terror esquelético
1883=Trabajador Escarlata
2053=Refugiado Haggard
2054=Refugiado enfermo
2252=Ogro Aplastacresta
2253=Tosco Aplastacresta
2268=Lacayo de Trabalomas
2408=Quijaforte
2503=Supervisor de Trabalomas
2565=Trepador de las llanuras gigante
2581=Miliciano Dabyrie
2582=Obrero Dabyrie
2587=Acechacaminos del Sindicato
2618=Peón Sentencia
2619=Bruto Sentencia
2911=Arqueólogo Gargavino
3825=Alfa Fangarra
4359=Múrloc Ancalodo
4378=Ermitaña Niebla Negra
4396=Tortuga Fangorroca
4474=Cadáver en podredumbre
4475=Zombi contagiado
4921=Guardia Byron
5145=Juli Tormentacaldera
5432=Planoleador gigante
5848=Malgin Cebadiz
8385=Mura Runatótem
15685=Secuestrador de los Mares del Sur
16131=Rohan el Asesino
]==])
nombres("esES", "object", [==[
1609=Catapulta Faucedraco
1740=Documentos del Sindicato
9630=Fósil de Gargavino
51708=Tierra de la tumba de Eliza
150075=Cartel de Se busca
]==])
nombres("esES", "quest", [==[
55=Morbent Vil
90=Kebab de lobo salpimentado
143=Mensajero a Páramos de Poniente
144=Mensajero a Villa Oscura
145=Mensajero a Villa Oscura
229=La hija superviviente
253=La novia del embalsamador
254=Escavar la tierra
325=Armado y listo
942=El prospector despistado
943=El prospector despistado
1282=Lo llaman Jim Sonrisas
3301=Mura Runatótem
9126=Excavaciones para la armadura Segahuesos
]==])
nombres("esES", "item", [==[
1015=Costillar de lobo magro
2382=El corazón del embalsamador
2665=Hierbas aromáticas de Ventormenta
3514=Calavera de Mor'Ladim
5233=Piedra de Relu
5234=Fósil de Gargavino
12723=Talismán de buena suerte
17056=Pluma ligera
]==])
nombres("esMX", "npc", [==[
3=Comecarnes
217=Telarácnida venenosa
429=Tejeoscuro Pielsombra
576=Vigía Ladimor
580=Esclavo de Crestagrana
628=Devastador negro
923=Devastador negro joven
930=Prole de viuda negra
1009=Tejebruma Pellejomusgo
1027=Guerrero Branquiazul
1030=Babosa negra
1031=Moco Carmesí
1785=Terror esquelético
1883=Trabajador Escarlata
2053=Refugiado Haggard
2054=Refugiado enfermo
2252=Ogro Aplastacresta
2253=Tosco Aplastacresta
2268=Lacayo de Trabalomas
2408=Quijaforte
2503=Supervisor de Trabalomas
2565=Trepador de las llanuras gigante
2581=Miliciano Dabyrie
2582=Obrero Dabyrie
2587=Acechacaminos de la Hermandad
2618=Peón Sentencia
2619=Bruto Sentencia
2911=Arqueólogo Gargavino
3825=Alfa Fangarra
4359=Múrloc Ancalodo
4378=Ermitaña Niebla Negra
4396=Tortuga Fangorroca
4474=Cadáver en podredumbre
4475=Zombi contagiado
4921=Guardia Byron
5145=Juli Tormentacaldera
5432=Planoleador gigante
5848=Malgin Cebadiz
8385=Mura Tótem de Runa
15685=Secuestrador de los Mares del Sur
16131=Rohan el Asesino
16256=Jessica Cuevas
221171=Corredor de pesadillas
221172=Tejedor de pesadillas
]==])
nombres("esMX", "object", [==[
1609=Catapulta Faucedraco
1740=Documentos de la Hermandad
9630=Fósil de Gargavino
51708=Tierra de la tumba de Eliza
150075=Cartel de Se busca
]==])
nombres("esMX", "quest", [==[
55=Morbent Vil
90=Kebab de lobo sazonado
143=Mensajero a los Páramos de Poniente
144=Mensajero a los Páramos de Poniente
145=Mensajero a Villa Oscura
229=La hija superviviente
253=La novia del embalsamador
254=Excavar la tierra
325=Armado y listo
942=El prospector despistado
943=El prospector despistado
1282=Le llaman Jim Sonrisas
3301=Mura Tótem de Runa
9126=Excavaciones para la armadura Segahuesos
]==])
nombres("esMX", "item", [==[
1015=Costillar de lobo magro
2382=El corazón del embalsamador
2665=Hierbas aromáticas de Ventormenta
3514=Calavera de Mor'Ladim
5233=Piedra de Relu
5234=Fósil de Gargavino
12723=Talismán de buena suerte
17056=Pluma ligera
]==])
LF.Guia{id="area/mage/alliance/1-duskwood",t="arz1431",min=21,max=23,f="Alliance",c={"MAGE"},area=1,z=1431,d=[==[
S	t=arva	w=!turnedin=174	via=1
Ggoto	r=20	m=1431	p=81.82,19.77
S	t=arn2409
Ggetfp	n=2409	a=42	nd=12	lo=Darkshire	m=1431	p=77.48,44.29
S	w=!has=4371/1|!turnedin=174
Gbuy	i=4371	c=1	m=1431	p=78,48.34
S	t=arn276
Gaccept	q=174	n=276	ql=25	ml=20	m=1431	p=79.8,48.03
Gturnin	q=174	n=276	m=1431	p=79.8,48.03
Gaccept	q=175	n=276	ql=25	ml=20	pr=174	m=1431	p=79.8,48.03
S	t=arn633	n=an68
Gaccept	q=163	n=633	ql=20	ml=17	cl=5	m=1431	p=75.34,48.74
Gaccept	q=164	n=633	ql=23	ml=17	cl=95	m=1431	p=75.34,48.74
Gaccept	q=165	n=633	ql=25	ml=17	cl=148	m=1431	p=75.34,48.74
S	t=arn265	n=an55
Gaccept	q=101	n=265	ql=25	ml=18	m=1431	p=75.8,45.35
S	t=arn272
Gaccept	q=90	n=272	ql=25	ml=18	m=1431	p=73.83,44.05
S	t=arn264
Gaccept	q=56	n=264	ql=24	ml=18	m=1431	p=73.57,46.85
S	t=arn888	n=an43
Gaccept	q=245	n=888	ql=21	ml=17	m=1431	p=45.12,67.03
S	t=arn288
Gturnin	q=163	n=288	m=1431	p=18.22,56.22
Gaccept	q=5	n=288	ql=20	ml=17	m=1431	p=18.22,56.22
S	t=arn311
Gturnin	q=164	n=311	m=1431	p=7.8,34.05
Gaccept	q=95	n=311	ql=25	ml=20	m=1431	p=7.8,34.05
Gaccept	q=226	n=893	ql=21	ml=19	m=1431	p=7.8,34.05
S	t=arn289
Gturnin	q=165	n=289	m=1431	p=28.1,31.47
Gaccept	q=148	n=289	ql=24	ml=20	m=1431	p=28.1,31.47
S	t=arq90
Gcollect	q=90	i=1015	c=10	fk=n923	oi=1	m=1431	p=54.66,14.53	sp=w0,-10148.5,-951.5;0,-10221.5,-981
Gkill	q=245	n=539	c=15	kl=18	oi=1	op=1
Gcollect	q=93	i=2251	c=6	fk=n2565	oi=1	op=1
S	t=arq226
Gkill	q=226	n=213	c=12	kl=19	oi=1	m=1431	p=54.66,14.53	sp=w0,-10021,-753.5;0,-10018.5,-423.5;0,-10024.5,-893;0,-10083,-353;0,-10052.5,-313;0,-10053,-252;0,-10061,-247.5
Gkill	q=226	n=565	c=8	kl=20	oi=2	m=1431	p=54.66,14.53	sp=w0,-10048,-647;0,-10067,-826.5;0,-10041.5,-949.5;0,-10078.5,-984.5;0,-10123.5,-977;0,-10113.5,-249.5
Gkill	q=245	n=539	c=15	kl=18	oi=1	op=1
Gcollect	q=90	i=1015	c=10	fk=n3825	oi=1	op=1
Gcollect	q=93	i=2251	c=6	fk=n2565	oi=1	op=1
S	t=arn893
Gturnin	q=226	n=893	m=1431	p=7.72,33.21
S	t=arq245
Gkill	q=245	n=539	c=15	kl=18	oi=1	m=1431	p=10.68,59.08	sp=w0,-10782,510;0,-10746,579;0,-10844.5,519.5;0,-10907,559.5;0,-10639,509.5;0,-10951.5,517.5;0,-10550.5,591;0,-10522.5,619
Gcollect	q=93	i=2251	c=6	fk=n930	oi=1	m=1431	p=10.68,59.08
Gcollect	q=90	i=1015	c=10	fk=n3825	oi=1	op=1
S	t=arn234
Gturnin	q=132	n=234	m=1436	p=56.33,47.52
Gaccept	q=135	n=234	ql=18	ml=14	pr=132	m=1436	p=56.33,47.52
Gturnin	q=143	n=234	m=1436	p=56.33,47.52
Gaccept	q=144	n=234	ql=14	ml=14	pr=143	m=1436	p=56.33,47.52
S	t=arva	n=an133_61	w=!turnedin=1338	via=1
Ggoto	r=20	m=1453	p=39.04,81.88
S	t=artr3561	w=!turnedin=1338
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
S	t=arn1444
Gaccept	q=343	n=1444	ql=24	ml=20	m=1453	p=45.7,38.42
S	t=arn5413
Gturnin	q=1338	n=5413	m=1453	p=58.09,16.53
S	t=arva	w=!turnedin=343	via=1
Ggoto	r=20	m=1453	p=69.55,28.1
S	t=arn1440
Gturnin	q=343	n=1440	m=1453	p=74.18,7.47
Gaccept	q=344	n=1440	ql=24	ml=20	pr=343	m=1453	p=74.18,7.47
S	t=arn332	n=an133
Gturnin	q=135	n=332	m=1453	p=75.78,59.85
S	t=arva	w=!turnedin=344	via=1
Ggoto	r=20	m=1453	p=58.65,52.98
S	w=!has=2665/1|!turnedin=344
Gbuy	i=2665	c=1	m=1453	p=64.19,60.6
S	t=arva	w=!turnedin=344	via=1
Ggoto	r=20	m=1429	p=32.19,49.27
S	t=arva	n=an68	w=!turnedin=344	via=1
Ggoto	r=20	m=1429	p=45.5,48.25
S	t=arq344
Gcomplete	q=344	oi=1
S	t=arn951	n=an68
Gturnin	q=344	n=951	m=1429	p=49.6,40.41
Gaccept	q=345	n=951	ql=24	ml=20	pr=344	m=1429	p=49.6,40.41
S	t=arn344	n=an68
Gturnin	q=144	n=344	m=1433	p=29.99,44.45
Gaccept	q=145	n=344	ql=18	ml=18	pr=144	m=1433	p=29.99,44.45
S	t=arn341
Gturnin	q=345	n=341	m=1433	p=32.14,48.64
Gaccept	q=347	n=341	ql=24	ml=20	pr=345	m=1433	p=32.14,48.64
S	t=arva	w=!complete=347|onquest=347|!turnedin=347	via=1
Ggoto	r=20	m=1433	w=0,-9012,-2011
S	t=arq347	n=an57_16
Gcollect	q=347	i=2798	c=5	fk=n580	oi=1	m=1433	p=19.295,27.745	sp=w0,-8917,-2040.5;0,-8973,-2004;0,-8872.5,-2056;0,-8927,-1979.5;0,-8880,-2011;0,-8826.5,-2032.5;0,-8814.5,-2054;0,-8881.5,-1915.5
S	t=arva	w=onquest=347|!turnedin=347	via=1
Ggoto	r=20	m=1433	w=0,-9012,-2011
S	t=arq126	n=an121
Gcollect	q=126	i=3614	c=1	fk=n518	oi=1	m=1433	p=23.565,26.895
S	t=arn415
Gturnin	q=126	n=415	m=1433	p=30.98,47.28
S	w=!has=4371/1|!turnedin=174
Gbuy	i=4371	c=1	m=1431	p=78,48.34
S	t=arn276
Gaccept	q=174	n=276	ql=25	ml=20	m=1431	p=79.8,48.03
Gturnin	q=174	n=276	m=1431	p=79.8,48.03
Gaccept	q=175	n=276	ql=25	ml=20	pr=174	m=1431	p=79.8,48.03
S	t=arn265	n=an68
Gturnin	q=148	n=265	m=1431	p=75.8,45.31
Gaccept	q=149	n=265	ql=24	ml=20	pr=148	m=1431	p=75.8,45.31
S	t=arn272
Gturnin	q=5	n=272	m=1431	p=73.84,43.21
Gaccept	q=93	n=272	ql=20	ml=17	pr=5	m=1431	p=73.84,43.21
S	t=arq90
Gcollect	q=90	i=1015	c=10	fk=n923	oi=1	m=1431	p=54.66,14.53	sp=w0,-10148.5,-951.5;0,-10221.5,-981
S	t=arq93
Gcollect	q=93	i=2251	c=6	fk=n2565	oi=1
S	t=arn272
Gturnin	q=90	n=272	m=1431	p=73.84,43.21
Gturnin	q=93	n=272	m=1431	p=73.84,43.21
Gaccept	q=240	n=272	ql=20	ml=17	pr=93	m=1431	p=73.84,43.21
S	t=arn263
Gturnin	q=145	n=263	m=1431	p=71.93,46.42
S	t=arn302	n=an4_19	w=onquest=174|!turnedin=174
Gturnin	q=149	n=302	m=1431	p=81.77,59.38
S	t=arn302	n=an4_19
Gaccept	q=154	n=302	ql=24	ml=20	pr=149	m=1431	p=81.77,59.38
S	t=arq175	w=onquest=174|!turnedin=174
Gcomplete	q=175	oi=1
S	t=arn302	n=an4_19	w=onquest=174|!turnedin=174
Gturnin	q=175	n=302	m=1431	p=81.77,59.38
S	t=arn302	n=an4_19
Gaccept	q=177	n=302	ql=25	ml=20	pr=175	m=1431	p=81.77,59.38
Gturnin	q=149	n=302	m=1431	p=81.77,59.37
Gaccept	q=154	n=302	ql=24	ml=20	pr=149	m=1431	p=81.77,59.37
S	t=arq177	n=an108
Gcollect	q=177	i=1946	c=1	fk=n511	oi=1	m=1431	p=80.87,71.58
S	t=arq56
Gkill	q=56	n=48	c=8	kl=21	oi=1	m=1431	p=79.22,70.97	sp=w0,-10992,-1289.5;0,-10971,-1298.5;0,-11013,-1336;0,-10980.5,-1342;0,-11030.5,-1320;0,-10954,-1320.5;0,-11008.5,-1264;0,-10964.5,-1354.5
Gkill	q=56	n=203	c=6	kl=22	oi=2	m=1431	p=79.22,70.97	sp=w0,-10999,-1314;0,-11010,-1295.5;0,-10964.5,-1319;0,-11031,-1288.5;0,-11026,-1352;0,-10944,-1279.5;0,-11057,-1315.5;0,-10981,-1381
S	t=arn276
Gturnin	q=177	n=276	m=1431	p=79.8,48.01
Gaccept	q=181	n=276	ql=30	ml=20	pr=177	m=1431	p=79.8,48.01
S	t=arn265
Gturnin	q=154	n=265	m=1431	p=75.8,45.32
Gaccept	q=157	n=265	ql=24	ml=20	pr=154	m=1431	p=75.8,45.32
S	t=arn264
Gturnin	q=56	n=264	m=1431	p=73.58,46.91
Gaccept	q=57	n=264	ql=26	ml=18	pr=56	m=1431	p=73.58,46.91
S	t=arn48	w=!turnedin=347
Glevel	lv=22	farm=1	en=48,203,272291	m=1431	p=79.22,70.97
S	t=artr3561	n=an127_118	w=!turnedin=347|knows=3561
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
Gbuy	i=17031	c=2	op=1
S	t=arva	w=!turnedin=347	via=1
Ggoto	r=20	m=1453	p=56.47,73.42
S	t=arva	w=!turnedin=347	via=1
Ggoto	r=20	m=1429	p=32.19,49.27
S	t=arva	w=!turnedin=347	via=1
Ggoto	r=20	m=1429	p=45.5,48.25
S	t=arn951	n=an68
Gturnin	q=347	n=951	m=1429	p=49.6,40.41
Gaccept	q=346	n=951	ql=24	ml=20	pr=347	m=1429	p=49.6,40.41
S	t=arn1444	n=an109
Gturnin	q=346	n=1444	m=1453	p=45.69,38.41
S	t=arq968	w=onquest=968
Gcomplete	q=968	oi=1
S	t=arn2786	n=an68	w=onquest=968
Gturnin	q=968	n=2786	m=1455	p=50.84,5.64
]==]}
LF.Guia{id="area/mage/alliance/2-wetlands",t="arz1437",min=22,max=26,f="Alliance",c={"MAGE"},area=2,z=1437,d=[==[
S	t=arn1242
Gaccept	q=279	n=1242	ql=22	ml=20	m=1437	p=8.32,58.57
S	t=arn2094
Gaccept	q=484	n=2094	ql=22	ml=18	m=1437	p=8.55,55.73
S	t=arn1239
Gaccept	q=463	n=1239	ql=21	ml=20	cl=276	m=1437	p=10.91,59.64
S	t=arn2911	w=turnedin=741
Gturnin	q=942	n=2911	m=1437	p=10.84,60.44
Gaccept	q=943	n=2911	ql=24	ml=15	pr=942	m=1437	p=10.84,60.44
S	t=arn1464
Gsethome	a=2104	n=1464	m=1437	p=10.7,60.95
S	t=arn2111
Gaccept	q=470	n=2111	ql=24	ml=19	m=1437	p=11.8,57.99
S	t=arn2096
Gaccept	q=305	n=2096	ql=24	ml=21	m=1437	p=11.5,52.13
S	t=arva	w=!turnedin=294	via=1
Ggoto	r=20	m=1437	p=34.51,41.7
S	t=arva	w=!turnedin=294	via=1
Ggoto	r=20	m=1437	p=37.02,43.82
S	t=arva	w=!turnedin=294	via=1
Ggoto	r=20	m=1437	p=37.17,48.09
S	t=arn1078
Gaccept	q=294	n=1078	ql=24	ml=22	m=1437	p=38.19,50.9
S	t=arn1076	n=an58
Gturnin	q=305	n=1076	m=1437	p=38.81,52.39
Gaccept	q=306	n=1076	ql=24	ml=21	pr=305	m=1437	p=38.81,52.39
S	t=arva	w=!turnedin=469	via=1
Ggoto	r=20	m=1437	p=34.51,41.7
S	t=arn2093
Gaccept	q=469	n=2093	ql=21	ml=18	cl=484	m=1437	p=49.92,39.37
S	t=arn1244
Gturnin	q=463	n=1244	m=1437	p=56.32,40.41
Gaccept	q=276	n=1244	ql=21	ml=20	m=1437	p=56.32,40.41
S	t=arq276	n=an117
Gkill	q=276	n=1007	c=15	kl=20	oi=1	m=1437	p=59.915,69.145	sp=w0,-4117,-2883;0,-4049.5,-2969.5;0,-4072,-2991;0,-4052,-3002;0,-4214.5,-2979.5;0,-3913.5,-3045.5;0,-4225.5,-2692.5;0,-4226,-2671
Gkill	q=276	n=1008	c=10	kl=21	oi=2	m=1437	p=59.915,69.145	sp=w0,-4019,-2923.5;0,-4142,-2938.5;0,-4033,-2986.5;0,-3902,-3028.5;0,-4209,-2694.5;0,-3816,-3021.5;0,-3798.5,-3017;0,-3746,-2948
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
S	t=arn1007	w=!turnedin=276
Glevel	lv=24	farm=1	en=1007,1008,1030	m=1437	p=59.915,69.145
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
S	t=arn1244
Gturnin	q=276	n=1244	m=1437	p=56.32,40.41
Gaccept	q=277	n=1244	ql=23	ml=20	pr=276	m=1437	p=56.32,40.41
S	t=arq484
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	m=1437	w=0,-4223.5,-3041.5	sp=w0,-4223.5,-3041.5;0,-3847.5,-2910.5;0,-3656,-941.5;0,-3510.5,-2846.5;0,-3406,-2668.5;0,-3282,-1484;0,-3142,-2057.5;0,-3042.5,-1492.5
S	t=artr3562	n=artn3562	w=!turnedin=288|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arn1464	w=!turnedin=288|!has=2594/1
Gbuy	i=2594	c=1	n=1464	m=1437	p=10.6,60.8
S	t=arq288
Gcollect	q=288	i=2594	c=1	fk=n5848	oi=1	m=1437	p=10.69,60.95
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
S	t=arn1239
Gaccept	q=288	n=1239	ql=27	ml=22	m=1437	p=10.9,59.63
S	t=arn1464	w=!turnedin=288|!has=2594/1
Gbuy	i=2594	c=1	n=1464	m=1437	p=10.69,60.95
S	t=arq288
Gcollect	q=288	i=2594	c=1	fk=n5848	oi=1	m=1437	p=10.69,60.95
S	t=arn1239
Gturnin	q=288	n=1239	m=1437	p=10.9,59.63
Gaccept	q=289	n=1239	ql=29	ml=22	pr=288	m=1437	p=10.9,59.63
S	t=arn2104	n=an68
Gaccept	q=464	n=2104	ql=28	ml=23	m=1437	p=9.86,57.49
S	t=arn2096
Gturnin	q=306	n=2096	m=1437	p=11.5,52.13
S	t=arq279	n=an38_30
Gkill	q=279	n=1024	c=12	kl=20	oi=1	m=1437	p=17.745,40.135	sp=w0,-3274,-1125;0,-3280.5,-1173;0,-3272,-1041;0,-3245.5,-1020.5;0,-3238.5,-1005.5;0,-3270.5,-968;0,-3282,-937;0,-3224.5,-894.5
Gcollect	q=279	i=3618	c=1	fk=n1259	oi=2	m=1437	p=17.745,40.135	sp=w0,-3246,-1137;0,-3290.5,-1018.5
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
S	t=ari2611	n=an129	w=!turnedin=277
Gcollect	i=2611	c=5	m=1437	p=45.98,34.17
S	t=arn1007	n=an117	w=!turnedin=277
Glevel	lv=25	farm=1	en=1007,1008,1030	m=1437	p=59.915,69.145
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
Gcollect	q=277	i=2611	c=9	fk=n1009	oi=1	op=1
S	t=ari2611	n=an129	w=!turnedin=277
Gcollect	i=2611	c=9	m=1437	p=45.98,34.17
S	t=arq277	n=an124
Gcollect	q=277	i=2611	c=9	fk=n1009	oi=1	m=1437	p=64.69,55.48	sp=w0,-3753.5,-2920.5;0,-3764.5,-2917.5;0,-4058,-2981.5
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	op=1
S	t=arn1244
Gturnin	q=277	n=1244	m=1437	p=56.36,40.48
Gaccept	q=275	n=1244	ql=26	ml=20	pr=277	m=1437	p=56.36,40.48
S	t=arn1242
Gturnin	q=279	n=1242	m=1437	p=8.33,58.58
Gaccept	q=281	n=1242	ql=25	ml=20	pr=279	m=1437	p=8.33,58.58
S	t=arq484
Gcollect	q=484	i=3397	c=6	fk=n1417	oi=1	m=1437	w=0,-4223.5,-3041.5	sp=w0,-4223.5,-3041.5;0,-3847.5,-2910.5;0,-3656,-941.5;0,-3510.5,-2846.5;0,-3406,-2668.5;0,-3282,-1484;0,-3142,-2057.5;0,-3042.5,-1492.5
S	t=arn2094
Gturnin	q=484	n=2094	m=1437	p=8.55,55.73
Gaccept	q=471	n=2094	ql=26	ml=18	pr=484	m=1437	p=8.55,55.73
S	t=aro261
Gturnin	q=281	b=261	m=1437	p=13.51,41.39
Gaccept	q=284	b=261	ql=25	ml=20	pr=281	m=1437	p=13.51,41.39
S	t=aro142151	n=an24
Gturnin	q=284	b=142151	m=1437	p=13.62,38.2
Gaccept	q=285	b=142151	ql=25	ml=20	pr=284	m=1437	p=13.62,38.2
S	t=aro259
Gturnin	q=285	b=259	m=1437	p=13.94,34.8
Gaccept	q=286	b=259	ql=25	ml=20	pr=285	m=1437	p=13.94,34.8
S	t=arq289
Gkill	q=289	n=1157	c=13	kl=26	oi=1	m=1437	p=14.34,26.85	sp=w0,-2944.5,-970;0,-2954.5,-964;0,-2969.5,-952.5;0,-2802.5,-1011;0,-2980,-968;0,-2983.5,-948.5;0,-2991.5,-974;0,-2995.5,-962
Gkill	q=289	n=1158	c=5	kl=27	oi=2	m=1437	p=14.34,26.85	sp=w0,-2938,-964.5;0,-2947,-973;0,-2827,-1002;0,-2817,-1003;0,-2808.5,-979;0,-2808.5,-1013;0,-2964.5,-940.5;0,-2811.5,-1030.5
S	t=arq289
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	m=1437	p=13.82,30.18
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq471	n=an10
Gcollect	q=471	i=3348	c=6	fk=n2089	oi=1	m=1437	p=21.135,23.945	sp=w0,-2814,-1240.5;0,-2780.5,-1184.5;0,-2831,-1176.5;0,-2723,-1316.5;0,-2699.5,-1288;0,-2893,-1149.5;0,-2796.5,-1113;0,-2888,-1092
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq294
Gkill	q=294	n=1020	c=10	kl=22	oi=1	m=1437	p=26.155,50.395	sp=w0,-3519.5,-1432.5;0,-3538,-1386.5;0,-3436.5,-1515;0,-3558.5,-1355;0,-3528.5,-1339;0,-3639.5,-1350.5;0,-3420,-1616.5;0,-3578.5,-1273.5
Gkill	q=294	n=1021	c=10	kl=24	oi=2	m=1437	p=26.155,50.395	sp=w0,-3502.5,-1472.5;0,-3486.5,-1470;0,-3591.5,-1379;0,-3545.5,-1331;0,-3679,-1342.5;0,-3394,-1620.5;0,-3705,-1339.5;0,-3362.5,-1638.5
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arn1078
Gturnin	q=294	n=1078	m=1437	p=38.17,50.89
Gaccept	q=295	n=1078	ql=27	ml=22	pr=294	m=1437	p=38.17,50.89
S	t=arn1077	n=an64	w=onquest=943
Gaccept	q=299	n=1077	ql=27	ml=22	m=1437	p=38.81,52.39
S	t=arq943	n=an64	w=onquest=943
Gcollect	q=943	i=5234	c=1	fk=o9630	oi=2	m=1437	p=38.81,52.39
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arn1077	n=an64
Gaccept	q=299	n=1077	ql=27	ml=22	m=1437	p=38.81,52.39
S	t=arq295
Gkill	q=295	n=1022	c=10	kl=25	oi=1	m=1437	p=33.715,47.375	sp=w0,-3409,-1814;0,-3378,-1779.5;0,-3440.5,-1706.5;0,-3512,-1849.5;0,-3481,-1880.5;0,-3551,-1814;0,-3484.5,-1685;0,-3351.5,-1813.5
Gkill	q=295	n=1023	c=10	kl=26	oi=2	m=1437	p=33.715,47.375	sp=w0,-3442,-1767;0,-3478.5,-1789.5;0,-3421,-1780;0,-3446,-1823.5;0,-3478,-1749;0,-3513.5,-1809.5;0,-3521.5,-1783.5;0,-3423,-1844.5
Gcollect	q=299	i=2658	c=1	fk=o35252	oi=1	op=1
Gcollect	q=299	i=2659	c=1	fk=o334	oi=2	op=1
Gcollect	q=299	i=2660	c=1	fk=o333	oi=3	op=1
Gcollect	q=299	i=2661	c=1	fk=o331	oi=4	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
S	t=arq299	n=an95
Gcollect	q=299	i=2658	c=1	fk=o35252	oi=1	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arq299	n=an95
Gcollect	q=299	i=2659	c=1	fk=o334	oi=2	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arq299	n=an95
Gcollect	q=299	i=2660	c=1	fk=o333	oi=3	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arq299	n=an95
Gcollect	q=299	i=2661	c=1	fk=o331	oi=4	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arn1078	n=an85
Gturnin	q=295	n=1078	m=1437	p=38.18,50.89
Gaccept	q=296	n=1078	ql=29	ml=22	pr=295	m=1437	p=38.18,50.89
S	t=arq296	n=an53
Gcollect	q=296	i=3638	c=1	fk=n1353	oi=1	m=1437	p=33.11,51.4
Gcollect	q=299	i=2658	c=1	fk=o35252	oi=1	op=1
Gcollect	q=299	i=2659	c=1	fk=o334	oi=2	op=1
Gcollect	q=299	i=2660	c=1	fk=o333	oi=3	op=1
Gcollect	q=299	i=2661	c=1	fk=o331	oi=4	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
S	t=arn1078
Gturnin	q=296	n=1078	m=1437	p=38.18,50.89
S	t=arq299	n=an95
Gcollect	q=299	i=2658	c=1	fk=o35252	oi=1	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=299	i=2659	c=1	fk=o334	oi=2	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=299	i=2660	c=1	fk=o333	oi=3	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=299	i=2661	c=1	fk=o331	oi=4	m=1437	w=0,-3575.38,-1808.86	sp=w0,-3595,-1824.5;0,-3567.5,-1771;0,-3495.5,-1845;0,-3548,-1721;0,-3468,-1862;0,-3443.5,-1833;0,-3416,-1857.5;0,-3371.5,-1812
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
S	t=arn1077	n=an64
Gturnin	q=299	n=1077	m=1437	p=38.81,52.39
S	t=arq943	w=onquest=943
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	m=1437	w=0,-3586.9,-1996.52	sp=w0,-3312,-1922.5;0,-3308.5,-1692.5;0,-3420,-1616.5
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq470	n=an135	w=onquest=943
Gcollect	q=470	i=3349	c=1	fk=n1031	oi=1	m=1437	p=44.07,26.67	sp=w0,-2849,-2218.5;0,-2843.5,-2201.5;0,-2847.5,-2239.5;0,-2828.5,-2222;0,-2830.5,-2235;0,-2814.5,-2209;0,-2814.5,-2233
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq470	n=an135
Gcollect	q=470	i=3349	c=1	fk=n1031	oi=1	m=1437	p=44.07,26.67	sp=w0,-2849,-2218.5;0,-2843.5,-2201.5;0,-2847.5,-2239.5;0,-2828.5,-2222;0,-2830.5,-2235;0,-2814.5,-2209;0,-2814.5,-2233
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq275	n=an125
Gkill	q=275	n=1040	c=12	kl=24	oi=1	m=1437	w=0,-3173.24,-1530.96	sp=w0,-3171,-1522;0,-3227,-1512.5;0,-3127,-1437;0,-3026.5,-1458.5;0,-3030,-1364.5;0,-2975,-1319;0,-3070,-1860;0,-2929.5,-1249.5
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
S	t=arq464	n=an15
Gcollect	q=464	i=3337	c=8	fk=n1034	oi=1	m=1437	p=43.71,43.98	sp=w0,-3336,-2214;0,-3376.5,-2133;0,-3426,-2235;0,-3404,-2108.5;0,-3457,-2271;0,-3386.5,-2361.5;0,-3442.5,-2022;0,-3452.5,-2503.5
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gkill	q=275	n=1040	c=12	kl=24	oi=1	op=1
S	t=arq275	n=an125
Gkill	q=275	n=1040	c=12	kl=24	oi=1	m=1437	w=0,-3173.24,-1530.96	sp=w0,-3171,-1522;0,-3227,-1512.5;0,-3127,-1437;0,-3026.5,-1458.5;0,-3030,-1364.5;0,-2975,-1319;0,-3070,-1860;0,-2929.5,-1249.5
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	op=1
S	t=arn1244
Gturnin	q=275	n=1244	m=1437	p=56.36,40.48
S	t=arq943	w=onquest=943
Gcollect	q=943	i=5233	c=1	fk=n1020	oi=1	m=1437	w=0,-3586.9,-1996.52	sp=w0,-3312,-1922.5;0,-3308.5,-1692.5;0,-3420,-1616.5
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	op=1
S	t=arn2911	n=an133	w=onquest=943
Gturnin	q=943	n=2911	m=1437	p=10.84,60.43
S	t=arq289
Gcollect	q=289	i=3619	c=1	fk=n1159	oi=3	m=1437	p=13.82,30.18
S	t=arn1239
Gturnin	q=289	n=1239	m=1437	p=10.91,59.63
Gaccept	q=290	n=1239	ql=30	ml=22	pr=289	m=1437	p=10.91,59.63
S	t=arn2111
Gturnin	q=470	n=2111	m=1437	p=11.8,57.99
S	t=arn2104	n=an68
Gturnin	q=464	n=2104	m=1437	p=9.86,57.49
S	t=arn2104	n=an68	w=!onquest=465|!turnedin=465
Gaccept	q=98221	n=2104	ql=28	ml=23	m=1437	p=9.86,57.49
S	t=arq98221	w=!onquest=465|!turnedin=465
Ginteract	q=98221	b=671481	oi=1	m=1437	w=0,-3322,-2275
S	t=arq98221	w=!onquest=465|!turnedin=465
Ginteract	q=98221	b=671483	oi=3	m=1437	w=0,-3408.2,-2267.7
S	t=arq98221	w=!onquest=465|!turnedin=465
Ginteract	q=98221	b=671486	oi=2	m=1437	w=0,-3438.2,-2434.9
S	t=arq98221	w=!onquest=465|!turnedin=465
Ginteract	q=98221	b=671487	oi=4	m=1437	w=0,-3416.2,-1979.9
S	t=arn2104	n=an68	w=!onquest=465|!turnedin=465
Gturnin	q=98221	n=2104	m=1437	p=9.86,57.49
S	t=arn2104	n=an68
Gaccept	q=465	n=2104	ql=31	ml=23	pr=98221	pa=464,98221	m=1437	p=9.86,57.49
S	t=arn2094
Gturnin	q=471	n=2094	m=1437	p=8.57,55.73
S	t=arn1242
Gturnin	q=286	n=1242	m=1437	p=8.32,58.58
S	t=arn1157	w=!turnedin=1939
Glevel	lv=26	farm=1	en=1157,1027,1158	m=1437	p=13.82,30.18
S	t=arn5497
Gaccept	q=1939	n=5497	ql=26	ml=26	cl=1938	m=1453	p=38.62,79.3
S	t=artr3561	n=artn3561	w=!turnedin=1939|knows=3561
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
Gbuy	i=17031	c=2	op=1
S	t=arn5694	n=an61_87
Gturnin	q=1939	n=5694	m=1453	p=37.53,81.65
Gaccept	q=1938	n=5694	ql=28	ml=26	m=1453	p=37.53,81.65
]==]}
LF.Guia{id="area/mage/alliance/3-duskwood",t="arz1431",min=26,max=31,f="Alliance",c={"MAGE"},area=3,z=1431,d=[==[
S	t=aro47
Gaccept	q=180	b=47	ql=26	ml=15	m=1433	p=26.76,46.4
S	t=arn900
Gaccept	q=91	n=900	ql=23	ml=17	m=1433	p=29.72,44.27
S	t=arq180	n=an49
Gcollect	q=180	i=3632	c=1	fk=n703	oi=1	m=1433	p=80.17,37.08
Gcollect	q=91	i=1075	c=10	fk=n429	oi=1	op=1
S	t=arq91
Gcollect	q=91	i=1075	c=10	fk=n429	oi=1	m=1433	w=0,-9413.5,-3381.5	sp=w0,-9413.5,-3381.5;0,-9373.5,-3317;0,-9361,-3313.5;0,-9347.5,-3360;0,-9337.5,-3411.5;0,-9291.5,-3313.5;0,-9282,-3297;0,-9271,-3426
S	t=arq1938	n=an105_99_48
Gcollect	q=1938	i=7266	c=1	fk=o103628	oi=1	m=1433	p=78.88,47.66
Gcollect	q=91	i=1075	c=10	fk=n429	oi=1	op=1
S	t=arn5694	n=an62
Gturnin	q=1938	n=5694	m=1453	p=37.53,81.66
Gaccept	q=1940	n=5694	ql=26	ml=26	pr=1938	m=1453	p=37.53,81.66
S	t=arn265	n=an70
Gaccept	q=66	n=265	ql=28	ml=22	m=1431	p=75.79,45.3
S	t=arn663
Gaccept	q=173	n=663	ql=28	ml=23	m=1431	p=75.3,48.04
S	t=arn6790
Gsethome	a=42	n=6790	m=1431	p=73.87,44.41
S	t=arn267
Gturnin	q=66	n=267	m=1431	p=72.53,46.85
Gaccept	q=67	n=267	ql=28	ml=22	pr=66	m=1431	p=72.53,46.85
S	t=aro59	n=an17
Gturnin	q=95	b=59	m=1431	p=49.86,77.72
Gaccept	q=230	b=59	ql=25	ml=20	pr=95	m=1431	p=49.86,77.72
S	t=arq245	w=onquest=245
Gkill	q=245	n=539	c=15	kl=18	oi=1	m=1431	w=0,-10983,477.5	sp=w0,-10983,477.5;0,-10907,559.5;0,-10782,510;0,-10684.5,576;0,-10550.5,591;0,-10451,621;0,-10214,56;0,-10099.5,-169.5
S	t=arn888	n=an43	w=onquest=245
Gturnin	q=245	n=888	m=1431	p=45.12,67.03
S	t=arq101
Gcollect	q=101	i=1130	c=5	fk=n217	oi=2	m=1431	p=31.7,41.98	sp=w0,-10195,-27.5;0,-10224,237;0,-10208,324.5
Gcollect	q=1940	i=7267	c=8	fk=n930	oi=1	m=1431	p=31.7,41.98	sp=w0,-10480.5,-19;0,-10521,74.5;0,-10451,85.5;0,-10587.5,20.5;0,-10562.5,121;0,-10299,-112;0,-10702,-42;0,-10722,-131
S	t=arn289
Gturnin	q=157	n=289	m=1431	p=28.11,31.46
Gaccept	q=158	n=289	ql=24	ml=20	pr=157	m=1431	p=28.11,31.46
S	t=arn311
Gturnin	q=230	n=311	m=1431	p=7.81,34.06
Gaccept	q=262	n=311	ql=25	ml=20	pr=230	m=1431	p=7.81,34.06
S	t=arq337	n=an77
Gaccept	q=337	i=2794	ql=25	ml=20
S	t=arn288
Gturnin	q=240	n=288	m=1431	p=18.14,56.47
S	t=aro3643	n=an88
Gturnin	q=67	b=3643	m=1436	p=41.51,66.72
Gaccept	q=68	b=3643	ql=28	ml=22	pr=67	m=1436	p=41.51,66.72
S	t=arq262
Gcomplete	q=262	oi=1
S	t=arn265
Gturnin	q=262	n=265	m=1431	p=75.81,45.32
Gaccept	q=265	n=265	ql=25	ml=20	pr=262	m=1431	p=75.81,45.32
S	t=arn264	w=complete=57|onquest=57
Gturnin	q=57	n=264	m=1431	p=73.56,46.88
S	t=arn264
Gaccept	q=58	n=264	ql=30	ml=18	pr=57	m=1431	p=73.56,46.88
S	t=arn267
Gturnin	q=68	n=267	m=1431	p=72.52,46.85
Gaccept	q=69	n=267	ql=28	ml=22	pr=68	m=1431	p=72.52,46.85
Gturnin	q=265	n=267	m=1431	p=72.52,46.85
Gaccept	q=266	n=267	ql=25	ml=20	pr=265	m=1431	p=72.52,46.85
S	t=arn273
Gturnin	q=266	n=273	m=1431	p=73.78,44.49
Gaccept	q=453	n=273	ql=25	ml=20	pr=266	m=1431	p=73.78,44.49
Gturnin	q=158	n=273	m=1431	p=73.78,44.49
Gaccept	q=156	n=273	ql=24	ml=20	pr=158	m=1431	p=73.78,44.49
S	t=arq337	n=an77
Gaccept	q=337	i=2794	ql=25	ml=20
S	t=arq173	n=an81_i281143
Gkill	q=173	n=533	c=6	kl=27	oi=1	m=1431	p=61.4,72.19	sp=w0,-11020,-854;0,-11015.5,-789;0,-10981.5,-876;0,-11066.5,-921.5;0,-10936,-901;0,-10961,-934.5;0,-10907.5,-903.5;0,-10990.5,-984.5
Gaccept	q=96137	i=281143	ql=25	ml=18	op=1
S	t=arq96137	n=ani281143	w=!onquest=96137|has=281143/1
Gaccept	q=96137	i=281143	ql=25	ml=18
S	t=arq96137	w=!complete=96137|onquest=96137
Gkill	q=96137	n=923	c=10	kl=23	oi=1	m=1431	w=0,-10857.9,-646.27	sp=w0,-10900,-665;0,-10834.5,-691;0,-10870.5,-549;0,-10783.5,-813;0,-11051,-626.5;0,-10856.5,-431.5;0,-10981.5,-456;0,-11047,-458
Gkill	q=96137	n=628	c=7	kl=24	oi=2	m=1431	w=0,-10857.9,-646.27	sp=w0,-10853.5,-590.5;0,-10776,-768.5;0,-10757,-779;0,-10824.5,-477.5
S	t=arq245	w=onquest=245
Gkill	q=245	n=539	c=15	kl=18	oi=1	m=1431	w=0,-10983,477.5	sp=w0,-10983,477.5;0,-10907,559.5;0,-10782,510;0,-10684.5,576;0,-10550.5,591;0,-10451,621;0,-10214,56;0,-10099.5,-169.5
S	t=arn888	w=onquest=245
Gturnin	q=245	n=888	m=1431	p=45.12,67.03
S	t=arn288
Gturnin	q=453	n=288	m=1431	p=18.14,56.47
Gaccept	q=268	n=288	ql=25	ml=20	pr=453	m=1431	p=18.14,56.47
S	t=arn311
Gturnin	q=268	n=311	m=1431	p=7.79,34.06
Gaccept	q=323	n=311	ql=28	ml=20	pr=268	m=1431	p=7.79,34.06
S	t=arq156	n=an47_i281147
Gcollect	q=156	i=1598	c=8	fk=n202	oi=1	m=1431	p=19.7,40.865	sp=w0,-10489.5,259.5;0,-10536.5,393.5;0,-10565,357;0,-10579,278;0,-10496,180;0,-10470.5,169.5;0,-10578.5,353;0,-10573.5,231.5
Gcollect	q=101	i=2378	c=10	fk=n202	oi=3	m=1431	p=19.7,40.865	sp=w0,-10489.5,259.5;0,-10536.5,393.5;0,-10565,357;0,-10579,278;0,-10496,180;0,-10470.5,169.5;0,-10578.5,353;0,-10573.5,231.5
Gkill	q=57	n=531	c=15	kl=24	oi=1	m=1431	p=19.7,40.865	sp=w0,-10478.5,233;0,-10445.5,222;0,-10491.5,229;0,-10499,214;0,-10487,395;0,-10552,276;0,-10484.5,203;0,-10508.5,191.5
Gkill	q=57	n=202	c=15	kl=23	oi=2	m=1431	p=19.7,40.865	sp=w0,-10489.5,259.5;0,-10536.5,393.5;0,-10565,357;0,-10579,278;0,-10496,180;0,-10470.5,169.5;0,-10578.5,353;0,-10573.5,231.5
Gkill	q=323	n=1110	c=15	kl=27	oi=1	op=1
Gaccept	q=79362	i=281147	ql=25	ml=18	op=1
S	t=arq79362	n=ani281147	w=!onquest=79362|has=281147/1
Gaccept	q=79362	i=281147	ql=25	ml=18
S	t=arq79362	w=!complete=79362|onquest=79362
Gcollect	q=79362	i=281146	c=1	oi=1	m=1431	w=0,-10563.9,260.66
S	t=arq323	n=an82_18
Gkill	q=323	n=1110	c=15	kl=27	oi=1	m=1431	p=15.67,38.68	sp=w0,-10401,407.5;0,-10422.5,418.5;0,-10406,423;0,-10427,398;0,-10410.5,391.5;0,-10380,424.5;0,-10368.5,445.5;0,-10382.5,359
Gkill	q=323	n=787	c=3	kl=26	oi=2	m=1431	p=15.67,38.68	sp=w0,-10396,383.5;0,-10422,374;0,-10445,429.5;0,-10455.5,405;0,-10444,378;0,-10390.5,365.5;0,-10372,456.5;0,-10370,468.5
Gkill	q=323	n=785	c=3	kl=28	oi=3	m=1431	p=15.67,38.68	sp=w0,-10414,403.5;0,-10392.5,378.5;0,-10367.5,462.5;0,-10355.5,363.5;0,-10358.5,340;0,-10305.5,394;0,-10303,454;0,-10259,379.5
S	t=arn1110	w=!turnedin=323
Glevel	lv=28	farm=1	en=1110,785,787	m=1431	p=15.67,38.68
S	t=aro61
Gaccept	q=225	b=61	ql=35	ml=28	m=1431	p=17.73,29.06
S	t=arn311
Gturnin	q=323	n=311	m=1431	p=7.78,34.06
Gaccept	q=269	n=311	ql=29	ml=20	pr=323	m=1431	p=7.78,34.06
S	t=arn295	n=an71
Gturnin	q=69	n=295	m=1429	p=43.77,65.8
Gaccept	q=70	n=295	ql=28	ml=22	pr=69	m=1429	p=43.77,65.8
S	t=arq70	n=an133
Gcollect	q=70	i=910	c=1	fk=o1560	oi=1	m=1429	p=44.3,65.83
S	t=artr3561	n=artn3561	w=!turnedin=1940|knows=3561
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
Gbuy	i=17031	c=2	op=1
S	t=arn1309	n=an61_68_22
Gturnin	q=1940	n=1309	m=1453	p=41.56,76.32
Gturnin	q=1942	n=1309	m=1453	p=41.56,76.32
S	t=arn297
Gturnin	q=70	n=297	m=1453	p=29.46,61.55
Gaccept	q=72	n=297	ql=28	ml=22	pr=70	m=1453	p=29.46,61.55
Gturnin	q=72	b=1561	m=1453	p=29.46,61.55
Gaccept	q=74	b=1561	ql=28	ml=22	pr=72	m=1453	p=29.46,61.55
S	t=arn4982	n=an110
Gaccept	q=1274	n=4982	ql=28	ml=28	m=1453	w=0,-8510.92,860.47
S	t=arva	w=!turnedin=269	via=1
Ggoto	r=20	m=1453	p=42.62,33.59
S	t=arn1212	n=an65
Gturnin	q=269	n=1212	m=1453	p=39.11,27.87
Gaccept	q=270	n=1212	ql=29	ml=20	pr=269	m=1453	p=39.11,27.87
S	t=arva	w=!turnedin=1274	via=1
Ggoto	r=20	m=1453	p=69.49,28.14
S	t=arn4960	n=an66
Gturnin	q=1274	n=4960	m=1453	p=78.28,25.39
Gaccept	q=1241	n=4960	ql=28	ml=28	pr=1274	m=1453	p=78.28,25.39
S	t=arq337	n=an77
Gcomplete	q=337	oi=1
S	t=arn1440
Gturnin	q=337	n=1440	m=1453	p=74.19,7.44
Gaccept	q=538	n=1440	ql=38	ml=20	pr=337	m=1453	p=74.19,7.44
S	t=arva	w=!turnedin=1241	via=1
Ggoto	r=20	m=1453	p=69.49,28.14
S	t=arn4959	n=an44
Gturnin	q=1241	n=4959	m=1453	p=73.17,78.42
Gaccept	q=1242	n=4959	ql=28	ml=28	pr=1241	m=1453	p=73.17,78.42
S	t=arn482	n=an59
Gturnin	q=1242	n=482	m=1453	p=59.91,64.18
Gaccept	q=1243	n=482	ql=28	ml=28	pr=1242	m=1453	p=59.91,64.18
S	t=arn273
Gturnin	q=156	n=273	m=1431	p=73.78,44.48
Gaccept	q=159	n=273	ql=24	ml=20	pr=156	m=1431	p=73.78,44.48
S	t=arva	w=!turnedin=1243	via=1
Ggoto	r=20	m=1431	p=72.18,37.09
S	t=arva	w=!turnedin=1243	via=1
Ggoto	r=20	m=1431	p=74.58,41.38
S	t=arva	w=!turnedin=1243	via=1
Ggoto	r=20	m=1431	p=72.18,37.09
S	t=arn840	n=an102
Gturnin	q=1243	n=840	m=1431	p=73.47,31.84
Gaccept	q=1244	n=840	ql=30	ml=28	pr=1243	m=1431	p=73.47,31.84
S	t=arn294
Gturnin	q=74	n=294	m=1429	p=84.6,69.37
Gaccept	q=75	n=294	ql=28	ml=22	pr=74	m=1429	p=84.6,69.37
S	t=arq75	n=an133_84
Gcollect	q=75	i=921	c=1	fk=o1562	oi=1	m=1429	p=85.7,69.54
S	t=arn294
Gturnin	q=75	n=294	m=1429	p=84.6,69.38
Gaccept	q=78	n=294	ql=28	ml=22	pr=75	m=1429	p=84.6,69.38
S	t=arq91
Gcollect	q=91	i=1075	c=10	fk=n429	oi=1
S	t=arn900
Gturnin	q=91	n=900	m=1433	p=29.72,44.27
Gturnin	q=180	n=344	m=1433	p=29.72,44.27
S	t=arn663
Gturnin	q=173	n=663	m=1431	p=75.75,47.57
Gaccept	q=221	n=663	ql=29	ml=23	pr=173	m=1431	p=75.75,47.57
S	t=arn273	n=an71
Gturnin	q=78	n=273	m=1431	p=73.78,44.49
Gaccept	q=79	n=273	ql=28	ml=22	pr=78	m=1431	p=73.78,44.49
S	t=arn264
Gturnin	q=79	n=264	m=1431	p=73.56,46.88
Gaccept	q=80	n=264	ql=28	ml=22	pr=79	m=1431	p=73.56,46.88
Gturnin	q=57	n=264	m=1431	p=73.56,46.88
Gaccept	q=58	n=264	ql=30	ml=18	pr=57	m=1431	p=73.56,46.88
S	t=arn267
Gturnin	q=80	n=267	m=1431	p=72.53,46.86
Gaccept	q=97	n=267	ql=28	ml=22	pr=80	m=1431	p=72.53,46.86
S	t=arn268	n=an116
Gturnin	q=225	n=268	m=1431	p=72.64,47.59
S	t=arn268	w=complete=96137|onquest=96137
Gturnin	q=96137	n=268	m=1431	w=0,-10573.6,-1127.95
S	t=arn268	w=complete=79362|onquest=79362
Gturnin	q=79362	n=268	m=1431	w=0,-10573.6,-1127.95
S	t=arn268	n=an116
Gaccept	q=227	n=268	ql=35	ml=28	pr=225	m=1431	p=72.64,47.59
S	t=arn264
Gturnin	q=97	n=264	m=1431	p=73.56,46.91
Gaccept	q=98	n=264	ql=35	ml=22	pr=97	m=1431	p=73.56,46.91
Gturnin	q=227	n=264	m=1431	p=73.56,46.91
Gaccept	q=228	n=264	ql=35	ml=28	pr=227	m=1431	p=73.56,46.91
S	t=arq221	n=an39
Gkill	q=221	n=205	c=12	kl=28	oi=1	m=1431	p=62.395,46.035	sp=w0,-10486,-844.5;0,-10613.5,-894;0,-10524,-957;0,-10453,-789;0,-10650.5,-912.5;0,-10542,-991.5;0,-10904.5,-917;0,-10962.5,-910.5
S	t=arn289
Gturnin	q=159	n=289	m=1431	p=28.11,31.46
Gaccept	q=133	n=289	ql=27	ml=20	pr=159	m=1431	p=28.11,31.46
S	t=arq133	n=an50
Gcollect	q=133	i=884	c=7	fk=n3	oi=1	m=1431	p=24.605,32.155	sp=w0,-10337,139.5;0,-10304,238.5;0,-10365.5,148.5;0,-10382,234;0,-10404.5,156.5;0,-10419,148.5;0,-10422.5,190.5;0,-10420.5,217.5
Gcollect	q=101	i=1129	c=10	fk=n3	oi=1	m=1431	p=24.605,32.155	sp=w0,-10337,139.5;0,-10304,238.5;0,-10365.5,148.5;0,-10382,234;0,-10404.5,156.5;0,-10419,148.5;0,-10422.5,190.5;0,-10420.5,217.5
Gkill	q=58	n=604	c=20	kl=27	oi=1	m=1431	p=24.605,32.155	sp=w0,-10306,142.5;0,-10322.5,140;0,-10342,173;0,-10347.5,183.5;0,-10347,201.5;0,-10365.5,181.5;0,-10212,182.5;0,-10378,196
S	t=arn289
Gturnin	q=133	n=289	m=1431	p=28.11,31.47
Gaccept	q=134	n=289	ql=30	ml=20	pr=133	m=1431	p=28.11,31.47
S	t=arq1244	n=an21_i281145
Gcollect	q=1244	i=5947	c=1	fk=o21052	oi=1	m=1431	p=23.92,72.08
Gaccept	q=79363	i=281145	ql=27	ml=18	op=1
S	t=arq79363	n=ani281145	w=!onquest=79363|has=281145/1
Gaccept	q=79363	i=281145	ql=27	ml=18
S	t=arq79363	w=!complete=79363|onquest=79363
Gkill	q=79363	n=909	c=7	kl=25	oi=1	m=1431	w=0,-10975,245.27	sp=w0,-11011.5,244.5;0,-11005.5,224;0,-10990.5,295;0,-11030.5,249.5;0,-11024.5,279.5;0,-11036.5,249.5;0,-11001.5,188;0,-11014.5,184.5
Gkill	q=79363	n=910	c=2	kl=26	oi=2	m=1431	w=0,-10975,245.27	sp=w0,-11012,259;0,-11031,253.5;0,-11012,195;0,-11037,257
S	t=arq134	n=an96_i281142
Gcollect	q=134	i=1349	c=1	fk=o119	oi=1	m=1431	p=33.42,76.37
Gaccept	q=96138	i=281142	ql=30	ml=18	op=1
S	t=arq96138	n=ani281142	w=!onquest=96138|has=281142/1
Gaccept	q=96138	i=281142	ql=30	ml=18
S	t=arq181	n=an64
Gcollect	q=181	i=1968	c=1	oi=1	m=1431	p=36.82,83.78
S	t=arq96138	n=ani281142	w=!onquest=96138|has=281142/1
Gaccept	q=96138	i=281142	ql=30	ml=18
S	t=arq96138	w=!complete=96138|onquest=96138
Gkill	q=96138	n=212	c=8	kl=29	oi=1	m=1431	w=0,-11082,-85.9	sp=w0,-11085,-76;0,-11078.5,-103;0,-11070.5,-60;0,-11145,-120;0,-11110,-156;0,-11135.5,-159;0,-10996.5,-54.5;0,-11157,-154
Gkill	q=96138	n=892	c=4	kl=27	oi=2	m=1431	w=0,-11082,-85.9	sp=w0,-11020.5,-154;0,-10985.5,-80.5;0,-10944.5,-78;0,-11066.5,-233.5
S	t=arn289
Gturnin	q=134	n=289	m=1431	p=28.11,31.47
Gaccept	q=160	n=289	ql=30	ml=20	pr=134	m=1431	p=28.11,31.47
S	t=arva	w=!turnedin=1244	via=1
Ggoto	r=20	m=1431	p=74.58,41.38
S	t=arva	w=!turnedin=1244	via=1
Ggoto	r=20	m=1431	p=72.18,37.09
S	t=arva	w=!turnedin=1244	via=1
Ggoto	r=20	m=1431	p=74.58,41.38
S	t=arva	w=!turnedin=1244	via=1
Ggoto	r=20	m=1431	p=72.18,37.09
S	t=arn840	n=an102
Gturnin	q=1244	n=840	m=1431	p=73.47,31.84
Gaccept	q=1245	n=840	ql=30	ml=28	pr=1244	m=1431	p=73.47,31.84
S	t=arq98	n=an7
Gcollect	q=98	i=3629	c=1	fk=n315	oi=1	m=1431	p=77.35,36.19
S	t=arn276
Gturnin	q=181	n=276	m=1431	p=79.81,48.02
S	t=arn265
Gturnin	q=98	n=265	m=1431	p=75.78,45.31
Gturnin	q=101	n=265	m=1431	p=75.78,45.31
S	t=arn663
Gturnin	q=221	n=663	m=1431	p=75.68,47.66
Gaccept	q=222	n=663	ql=31	ml=23	pr=221	m=1431	p=75.68,47.66
S	t=arn264
Gturnin	q=58	n=264	m=1431	p=73.58,46.89
S	t=arn268	w=complete=96138|onquest=96138
Gturnin	q=96138	n=268	m=1431	w=0,-10573.6,-1127.95
S	t=arn268	w=complete=79363|onquest=79363
Gturnin	q=79363	n=268	m=1431	w=0,-10573.6,-1127.95
S	t=arn263	n=an68
Gturnin	q=160	n=263	m=1431	p=71.93,46.42
Gaccept	q=251	n=263	ql=30	ml=20	pr=160	m=1431	p=71.93,46.42
S	t=arn268
Gturnin	q=251	n=268	m=1431	p=72.64,47.61
Gaccept	q=401	n=268	ql=30	ml=20	pr=251	m=1431	p=72.64,47.61
Gturnin	q=401	n=268	m=1431	p=72.64,47.61
Gaccept	q=252	n=268	ql=30	ml=20	pr=401	m=1431	p=72.64,47.61
S	t=arn263
Gturnin	q=252	n=263	m=1431	p=71.93,46.43
Gaccept	q=253	n=263	ql=30	ml=20	pr=252	m=1431	p=71.93,46.43
S	t=arq337
Gaccept	q=337	i=2794	ql=25	ml=20
S	t=arq222
Gkill	q=222	n=206	c=8	kl=29	oi=1	m=1431	p=66.995,66.26	sp=w0,-11003.5,-1085.5;0,-10948,-1119;0,-10969,-1123;0,-11018,-1109;0,-10950.5,-1151;0,-11014.5,-1136;0,-11025.5,-1138;0,-11061.5,-1111.5
Gkill	q=222	n=920	c=8	kl=30	oi=2	m=1431	p=66.995,66.26	sp=w0,-11076,-1141;0,-11102.5,-1151;0,-11106.5,-1162;0,-11163,-871.5;0,-11138,-1154;0,-11176.5,-850.5;0,-11133.5,-1167.5;0,-11149.5,-1166.5
S	t=arn221172	w=!turnedin=222
Glevel	lv=31	xp=40000	farm=1	en=221172,221171,533	m=1431	p=66.995,66.26
S	t=arq337
Gcomplete	q=337	oi=1
S	t=arn663
Gturnin	q=222	n=663	m=1431	p=75.3,48.04
Gaccept	q=223	n=663	ql=31	ml=23	pr=222	m=1431	p=75.3,48.04
S	t=arn661	n=an55
Gturnin	q=223	n=661	m=1431	p=75.32,49.02
S	t=artr3561	n=artn3561	w=!turnedin=1245|knows=3561
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
Gbuy	i=17031	c=2	op=1
S	t=arn2708	n=an12
Gaccept	q=690	n=2708	ql=32	ml=30	cl=691	m=1453	p=39.83,81.46
S	t=ari17056	w=!turnedin=1245
Gcollect	i=17056	c=1	m=1453	p=56.47,73.41
S	t=arn482	n=an133
Gturnin	q=1245	n=482	m=1453	p=59.91,64.18
Gaccept	q=1246	n=482	ql=31	ml=28	pr=1245	m=1453	p=59.91,64.18
S	t=arn4961	n=an131
Gturnin	q=1246	n=4961	m=1453	p=70.55,44.89
Gaccept	q=1447	n=4961	ql=31	ml=28	pr=1246	m=1453	p=70.55,44.89
S	t=arq1447
Gkill	q=1447	n=4961	kl=26	oi=1	m=1453	p=70.55,44.89
Gcomplete	q=337	oi=1	op=1
S	t=arn4961
Gturnin	q=1447	n=4961	m=1453	p=70.55,44.89
Gaccept	q=1247	n=4961	ql=31	ml=28	pr=1447	m=1453	p=70.55,44.89
S	t=arn482
Gturnin	q=1247	n=482	m=1453	p=59.91,64.18
Gaccept	q=1248	n=482	ql=33	ml=28	pr=1247	m=1453	p=59.91,64.18
S	t=arq337	w=onquest=337
Gcomplete	q=337	oi=1
S	t=arn1440	w=onquest=337
Gturnin	q=337	n=1440	m=1453	p=74.19,7.44
S	t=arn1440
Gaccept	q=538	n=1440	ql=38	ml=20	pr=337	m=1453	p=74.19,7.44
S	t=artr3562	n=artn3562	w=!turnedin=270|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
]==]}
LF.Guia{id="area/mage/alliance/4-hillsbrad",t="arz1424",min=31,max=33,f="Alliance",c={"MAGE"},area=4,z=1424,d=[==[
S	t=arn1217	n=an71
Gturnin	q=270	n=1217	m=1437	p=10.58,60.59
Gaccept	q=321	n=1217	ql=29	ml=20	pr=270	m=1437	p=10.58,60.59
S	t=arn4963	n=an104
Gturnin	q=1248	n=4963	m=1437	p=10.6,60.77
Gaccept	q=1249	n=4963	ql=33	ml=28	pr=1248	m=1437	p=10.6,60.77
S	t=arq1249	n=an34
Gkill	q=1249	n=4962	kl=34	oi=1	m=1437	p=10.5,59.3
S	t=arn4963	n=an144
Gturnin	q=1249	n=4963	m=1437	p=10.6,60.77
S	t=arn4962
Gaccept	q=1250	n=4962	ql=33	ml=28	pr=1249	m=1437	p=10.55,60.26
S	t=arn4963
Gturnin	q=1250	n=4963	m=1437	p=10.6,60.77
Gaccept	q=1264	n=4963	ql=33	ml=28	pr=1250	m=1437	p=10.6,60.77
S	t=aro2734
Gturnin	q=321	b=2734	m=1437	p=12.11,64.2
Gaccept	q=324	b=2734	ql=29	ml=20	pr=321	m=1437	p=12.11,64.2
S	t=arq324	n=an37_97
Gcollect	q=324	i=2702	c=5	fk=n1418	oi=1	m=1437	p=11.445,68.04	sp=w0,-3982,-901.5;0,-3975.5,-812;0,-4018.5,-783.5;0,-4088.5,-810.5;0,-3947.5,-915.5;0,-4121,-846;0,-3922.5,-876;0,-4049.5,-747
S	t=arn2097
Gaccept	q=472	n=2097	ql=30	ml=25	cl=304	m=1437	p=10.85,55.9
S	t=arq290	n=an98
Gcollect	q=290	i=2629	c=1	fk=n1160	oi=1	m=1437	p=15.705,23.325
S	t=aro112948	n=an126
Gturnin	q=290	b=112948	m=1437	p=14.36,24.04
Gaccept	q=292	b=112948	ql=30	ml=22	pr=290	m=1437	p=14.36,24.04
S	t=aro1609
Gturnin	q=465	b=1609	m=1437	p=47.49,46.92
S	t=arn1071
Gturnin	q=472	n=1071	m=1437	p=49.8,18.26
Gaccept	q=631	n=1075	ql=31	ml=26	m=1437	p=49.9,18.23
S	t=aro2652	n=an60_143
Gturnin	q=631	b=2652	m=1437	p=51.28,7.96
Gaccept	q=632	b=2652	ql=31	ml=26	pr=631	m=1437	p=51.28,7.96
S	t=arn1075
Gturnin	q=632	n=1075	m=1437	p=49.9,18.23
Gaccept	q=633	n=1075	ql=31	ml=26	pr=632	m=1437	p=49.9,18.23
S	t=arva	n=an142_45_147	w=!turnedin=647	via=1
Ggoto	r=20	m=1417	p=43.99,88.24
S	t=arn2696	n=an142_45_147
Gaccept	q=647	n=2696	ql=30	ml=28	m=1417	p=43.24,92.64
S	t=ari4433
Gcollect	i=4433	c=1	m=1417	p=44.29,92.89
S	t=arq637
Gaccept	q=637	i=4433	ql=30	ml=25	m=1417	p=44.29,92.89
S	t=arva	n=an134	w=!turnedin=633	via=1
Ggoto	r=20	m=1417	p=52.5,90.4
S	t=arq633
Ginteract	q=633	b=2704	oi=1	m=1417	p=48.87,88.14
S	t=arva	w=!turnedin=633	via=1
Ggoto	r=20	m=1417	p=46.25,88.14
S	t=arva	w=complete=633|onquest=633|!turnedin=633	via=1
Ggoto	r=20	m=1437	p=51.08,11.7
S	t=arn1075
Gturnin	q=633	n=1075	m=1437	p=49.92,18.2
Gaccept	q=634	n=1075	ql=31	ml=28	pr=633	m=1437	p=49.92,18.2
S	t=arva	w=onquest=634|!turnedin=634	via=1
Ggoto	r=20	m=1437	p=51.08,11.7
S	t=arva	w=onquest=634|!turnedin=634	via=1
Ggoto	r=20	m=1417	p=45.46,89.18
S	t=arn2700
Gturnin	q=634	n=2700	m=1417	p=45.83,47.56
S	t=arn2789
Gturnin	q=690	n=2789	m=1417	p=46.65,47.01
S	t=arn2835
Ggetfp	n=2835	a=320	nd=16	lo=Refuge Pointe	m=1417	p=45.73,46.1
S	t=arva	w=!turnedin=647	via=1
Ggoto	r=20	m=1417	p=19.72,29.04
S	t=arn2705	n=an46
Gturnin	q=647	n=2705	m=1424	p=52.09,58.7
S	t=arn2430	n=an133
Gaccept	q=555	n=2430	ql=31	ml=28	cl=7321	m=1424	p=51.89,58.68
S	t=arn2711	n=an44
Gaccept	q=659	n=2711	ql=33	ml=30	m=1424	p=50.34,59.05
S	t=arn2263
Gaccept	q=500	n=2263	ql=36	ml=30	m=1424	p=49.47,58.73
S	t=arn2276
Gaccept	q=505	n=2276	ql=33	ml=26	m=1424	p=48.14,59.1
S	t=arn2277
Gturnin	q=538	n=2277	m=1424	p=50.56,57.1
S	t=arn2381	w=!has=3713/4|!turnedin=324
Gbuy	i=3713	c=4	n=2381	m=1424	p=48.93,55.02
S	t=arn2432
Ggetfp	n=2432	a=271	nd=14	lo=Southshore	m=1424	p=49.34,52.27
S	t=arn1217	n=an71
Gturnin	q=324	n=1217	m=1437	p=10.59,60.59
Gaccept	q=322	n=1217	ql=29	ml=20	pr=324	pa=526	m=1437	p=10.59,60.59
Gturnin	q=292	n=1217	m=1437	p=10.59,60.59
Gaccept	q=293	n=1217	ql=30	ml=22	pr=292	m=1437	p=10.59,60.59
S	t=arva	w=!turnedin=293	via=1
Ggoto	r=20	m=1453	p=42.62,33.59
S	t=arn1284	n=an65
Gturnin	q=293	n=1284	m=1453	p=39.59,27.2
S	t=arn1416
Gturnin	q=322	n=1416	m=1453	p=51.76,12.08
Gaccept	q=325	n=1416	ql=29	ml=20	pr=322	m=1453	p=51.76,12.08
S	t=arn311
Gturnin	q=325	n=311	m=1431	p=7.78,34.06
Gaccept	q=55	n=311	ql=32	ml=20	pr=325	m=1431	p=7.78,34.06
S	t=arq55	n=an23_122_141
Gkill	q=55	n=1200	c=1	kl=32	oi=1	g=e32	m=1431	p=17.255,33.41
S	t=arq228	n=an86
Gcollect	q=228	i=3514	c=1	fk=n522	oi=1	m=1431	p=21.66,40.73
S	t=aro51708	n=an75_79
Gturnin	q=254	b=51708	m=1431	p=28.85,30.72
S	t=arq253	n=an75_79
Gcollect	q=253	i=2382	c=1	fk=n314	oi=1	m=1431	p=28.85,30.72
S	t=arn311
Gturnin	q=55	n=311	m=1431	p=7.79,34.07
S	t=arn264
Gturnin	q=228	n=264	m=1431	p=73.57,46.88
Gaccept	q=229	n=264	ql=35	ml=28	pr=228	m=1431	p=73.57,46.88
S	t=arn263	n=an68
Gturnin	q=253	n=263	m=1431	p=71.93,46.42
S	t=arn576	n=an110
Gturnin	q=229	n=576	m=1431	p=75.02,45.51
S	t=arq637
Gcomplete	q=637	oi=1
S	t=arn2695	n=an144
Gturnin	q=637	n=2695	m=1455	p=63.79,67.78
Gaccept	q=683	n=2695	ql=30	ml=25	pr=637	m=1455	p=63.79,67.78
S	t=arn2784
Gturnin	q=683	n=2784	m=1455	p=39.1,56.19
Gaccept	q=686	n=2784	ql=30	ml=25	pr=683	m=1455	p=39.1,56.19
S	t=arn2790
Gturnin	q=686	n=2790	m=1455	p=38.75,87.04
Gaccept	q=689	n=2790	ql=31	ml=25	pr=686	m=1455	p=38.75,87.04
S	t=arn2352	n=an71
Gsethome	a=271	n=2352	m=1424	p=51.17,58.92
S	t=arn2382
Gaccept	q=564	n=2382	ql=34	ml=30	m=1424	p=52.42,55.96
S	t=arva	w=!turnedin=555	via=1
Ggoto	r=20	m=1424	p=55.57,55.82
S	t=arn12596
Ggetfp	n=12596	a=3197	nd=66	lo=Chillwind Camp	m=1416	p=79.01,30.63
S	t=arq500	n=an1
Gcollect	q=500	i=2843	c=9	fk=n2252	oi=1	m=1416	p=49.99,57.225	sp=w0,447.5,-644.5;0,378.5,-549.5;0,518,-686.5;0,355,-488.5;0,321,-511;0,652.5,-665.5;0,747.5,-647.5;0,787.5,-686
S	t=arva	w=!turnedin=510	via=1
Ggoto	r=20	m=1416	p=67.28,47.3
S	t=aro1740	n=an113
Gaccept	q=510	b=1740	ql=34	ml=26	m=1416	p=58.32,67.92
Gaccept	q=511	b=1740	ql=34	ml=30	m=1416	p=58.32,67.92
S	t=arq505	n=an14
Gkill	q=505	n=2240	c=12	kl=31	oi=1	m=1416	p=53.02,75	sp=w0,20.5,-571.5;0,221,-831;0,-15.5,-554.5;0,237.5,-832.5;0,199.5,-866;0,-29,-552.5;0,-37.5,-555.5;0,-29,-539.5
Gkill	q=505	n=2241	c=8	kl=33	oi=2	m=1416	p=53.02,75	sp=w0,20.5,-571.5;0,220.5,-829.5;0,195,-853.5;0,222.5,-845.5;0,-49,-581.5;0,203.5,-865.5;0,-37.5,-555.5;0,236,-850.5
Gkill	q=564	n=2406	c=8	kl=32	oi=1	op=1
Gkill	q=564	n=2407	c=10	kl=33	oi=2	op=1
S	t=arq689	n=an94
Gcollect	q=689	i=4521	c=5	fk=o2714	oi=1	m=1424	p=43.95,29.05	sp=w0,-244,-326.5;0,-243.5,-325.5;0,-197,-314.5;0,-204.5,-378.5;0,-269.5,-336.5;0,-301.5,-311.5;0,-137,-378.5;0,-137.5,-380
S	t=arq564	n=an111
Gkill	q=564	n=2406	c=8	kl=32	oi=1	m=1424	p=35.25,23.37	sp=w0,-116,-48.5;0,-148.5,-72;0,-66,-158.5;0,26.5,-73;0,60,-55;0,-112,-253;0,-155.5,-267;0,-216,-286.5
Gkill	q=564	n=2407	c=10	kl=33	oi=2	m=1424	p=35.25,23.37	sp=w0,-82,-82.5;0,-178,-255;0,-181.5,-256;0,-81,-331.5;0,-223.5,-324.5;0,-223,-325.5;0,-7,-440.5;0,69.5,-453.5
S	t=ari3712	n=an136
Gcollect	i=3712	c=10	m=1416	p=27.63,35.72
S	t=arq555
Gcollect	q=555	i=3712	c=10	fk=n2408	oi=1	m=1416	p=83.14,52.75	sp=w0,520,-1540;0,543,-1592;0,457.5,-1482;0,588.5,-1651.5;0,392.5,-1445;0,623.5,-1716;0,634.5,-1759;0,643.5,-1759.5
S	t=arn2430	n=an5
Gturnin	q=555	n=2430	m=1424	p=51.89,58.68
S	t=arn2263
Gturnin	q=500	n=2263	m=1424	p=49.47,58.73
S	t=arn2276	n=an68
Gturnin	q=505	n=2276	m=1424	p=48.14,59.11
Gturnin	q=510	n=2276	m=1424	p=48.14,59.11
S	t=arn2277
Gturnin	q=511	n=2277	m=1424	p=50.57,57.1
Gaccept	q=514	n=2277	ql=34	ml=30	pr=511	m=1424	p=50.57,57.1
S	t=arn2382
Gturnin	q=564	n=2382	m=1424	p=52.42,55.97
S	t=arn2790	n=an33
Gturnin	q=689	n=2790	m=1455	p=39.02,88.08
Gaccept	q=700	n=2790	ql=31	ml=25	pr=689	m=1455	p=39.02,88.08
S	t=arn2784
Gturnin	q=700	n=2784	m=1455	p=39.07,56.23
S	t=arn1356
Gturnin	q=514	n=1356	m=1455	p=74.64,11.74
Gaccept	q=525	n=1356	ql=34	ml=30	pr=514	m=1455	p=74.64,11.74
]==]}
LF.Guia{id="area/mage/alliance/5-arathi",t="arz1417",min=33,max=37,f="Alliance",c={"MAGE"},area=5,z=1417,d=[==[
S	t=arn2712
Gturnin	q=659	n=2712	m=1417	p=60.18,53.85
Gaccept	q=658	n=2712	ql=36	ml=30	pr=659	m=1417	p=60.18,53.85
S	t=arva	n=an20	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=66.34,64.29
S	t=arva	n=an20	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=63.49,67.77
S	t=arva	n=an20	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=61.25,72.37
S	t=arva	n=an20	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=64.77,73.22
S	t=arva	n=an20	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=70.5,69.58
S	t=arva	n=an20_43	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=73.2,64.88
S	t=arn2618	n=an115	w=!turnedin=658
Glevel	lv=36	farm=1	en=2618,2619	m=1417	p=61.89,58.12
Gcollect	q=658	i=4482	c=1	fk=n2714	oi=1	op=1
S	t=arn2712	w=complete=658
Gturnin	q=658	n=2712	m=1417	p=60.19,53.85
S	t=arn2712
Gaccept	q=657	n=2712	ql=36	ml=30	pr=658
S	t=arn2713	w=turnedin=658
Gturnin	q=657	n=2713
S	t=arn2713
Gaccept	q=660	n=2713	ql=37	ml=30	pr=657
S	t=arq660	w=turnedin=658
Gcomplete	q=660	oi=1
Gcollect	q=658	i=4482	c=1	fk=n2714	oi=1	op=1
S	t=arn2712	w=turnedin=658
Gturnin	q=660	n=2712	m=1417	p=60.19,53.85
S	t=arn2712
Gaccept	q=661	n=2712	ql=37	ml=30	pr=660	m=1417	p=60.19,53.85
S	t=artr3562	n=artn3562	w=!turnedin=661|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arn2711
Gturnin	q=661	n=2711	m=1424	p=50.34,59.04
S	t=arn2276
Gturnin	q=525	n=2276	m=1424	p=48.14,59.11
S	t=arva	w=!turnedin=658	via=1
Ggoto	r=20	m=1417	p=45.98,47.72
S	t=arn2618	w=!turnedin=658
Glevel	lv=37	farm=1	en=2618,2619	m=1417	p=61.89,58.12
Gcollect	q=658	i=4482	c=1	fk=n2714	oi=1	op=1
S	t=arq658
Gcollect	q=658	i=4482	c=1	fk=n2714	oi=1	m=1417	w=0,-1610,-2755.5
S	t=arn2712
Gturnin	q=658	n=2712	m=1417	p=60.19,53.85
S	t=arn2712
Gaccept	q=657	n=2712	ql=36	ml=30	pr=658
S	t=arn2713
Gturnin	q=657	n=2713
S	t=arn2713
Gaccept	q=660	n=2713	ql=37	ml=30	pr=657
S	t=arq660
Gcomplete	q=660	oi=1
Gcollect	q=658	i=4482	c=1	fk=n2714	oi=1	op=1
S	t=arn2712
Gturnin	q=660	n=2712	m=1417	p=60.19,53.85
Gaccept	q=661	n=2712	ql=37	ml=30	pr=660	m=1417	p=60.19,53.85
S	t=arn2711	w=onquest=661
Gturnin	q=661	n=2711	m=1424	p=50.34,59.04
]==]}
LF.Guia{id="area/mage/alliance/6-dustwallow",t="arz1445",min=37,max=42,f="Alliance",c={"MAGE"},area=6,z=1445,d=[==[
S	t=arn4321
Ggetfp	n=4321	nd=32	lo=Theramore	m=1445	p=67.47,51.3
S	t=arn4897	w=!has=3713/3|!turnedin=1264
Gbuy	i=3713	c=3	n=4897	m=1445	p=66.44,51.46
S	t=arn4921
Gaccept	q=1282	n=4921	ql=35	ml=30	m=1445	p=66.15,46.07
S	t=arn4794	n=an71
Gaccept	q=1204	n=4794	ql=38	ml=33	m=1445	p=66.33,45.47
S	t=arn6272
Gsethome	a=513	n=6272	m=1445	p=66.59,45.22
S	t=arn4964	n=an133
Gturnin	q=1264	n=4964	m=1445	p=68.02,48.71
Gaccept	q=1265	n=4964	ql=35	ml=28	pr=1264	m=1445	p=68.02,48.71
Gturnin	q=1282	n=4944	m=1445	p=68.21,48.62
S	t=arq1265	n=an145
Gcomplete	q=1265	oi=1	m=1445	p=59.72,41.17
S	t=arn4967	n=an145
Gturnin	q=1265	n=4967	m=1445	p=59.72,41.17
Gaccept	q=1266	n=4967	ql=36	ml=28	pr=1265	m=1445	p=59.72,41.17
S	t=arn4966	n=an101_100
Gturnin	q=1266	n=4966	m=1445	p=45.2,24.58
Gaccept	q=1324	n=4966	ql=38	ml=28	pr=1266	m=1445	p=45.2,24.58
S	t=arq1324	n=an101_100
Gkill	q=1324	n=4966	kl=35	oi=1	m=1445	p=45.2,24.58
S	t=arn4967
Gturnin	q=1324	n=4967	m=1445	p=45.19,24.27
Gturnin	q=1267	n=4968	m=1445	p=45.19,24.27
S	t=arn4792
Gaccept	q=1218	n=4792	ql=35	ml=30	m=1445	p=55.44,26.27
S	t=arq1218
Gcollect	q=1218	i=3713	c=3	oi=1
S	t=arn4792
Gturnin	q=1218	n=4792	m=1445	p=55.44,26.27
S	t=aro20985
Gaccept	q=1219	b=20985	ql=35	ml=30	m=1445	p=55.44,25.92
S	t=arn4359	w=!turnedin=1219
Glevel	lv=38	farm=1	en=4359,4362	m=1445	p=55.885,18.075
S	t=artr3562	n=artn3562	w=!turnedin=1219|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arn4947
Gturnin	q=1219	n=4947	m=1445	p=65.07,47.12
Gaccept	q=1220	n=4947	ql=35	ml=30	pr=1219	m=1445	p=65.07,47.12
S	t=arn4944	n=an133
Gturnin	q=1220	n=4944	m=1445	p=68.21,48.62
S	t=arn4359	w=!turnedin=1204
Glevel	lv=40	farm=1	en=4359,4362	m=1445	p=55.885,18.075
Gcollect	q=1204	i=5883	c=8	fk=n4396	oi=1	op=1
S	t=arq1204
Gcollect	q=1204	i=5883	c=8	fk=n4396	oi=1	m=1445	p=64.8,40.43	sp=w1,-3433.5,-4366.5;1,-3524.5,-4366.5;1,-3363.5,-4303.5;1,-3272.5,-4282.5;1,-3202.5,-4251;1,-3097.5,-4398;1,-3097.5,-4198.5
S	t=artr3562	n=artn3562	on=r:Gnome	w=!turnedin=1204|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=2393	n=2394	w=level=>=40	on=r:Human
Gaccept	q=97170	n=4732	ql=40	ml=40	cl=97018,97074,97188,97194,97200,97203,97204,97205	op=1	t=2391	m=1429	p=84.21,65.01
Gtrain	n=4732	op=1	m=1429	p=84.21,65.01
Gvendor	n=384	op=1	t=2392	m=1429	p=84.06,65.48
S	t=2395	n=2396	w=level=>=40|complete=97170	on=r:Human
Gturnin	q=97170	n=384	m=1429	p=84.06,65.48
S	t=2393	n=2562	w=level=>=40	on=r:Gnome
Gaccept	q=97188	n=7954	ql=40	ml=40	cl=97018,97074,97170,97194,97200,97203,97204,97205	op=1	t=2560	m=1426	p=49.11,48.12
Gtrain	n=7954	op=1	m=1426	p=49.11,48.12
Gvendor	n=7955	op=1	t=2561	m=1426	p=49.09,48
S	t=2563	n=2564	w=level=>=40|complete=97188	on=r:Gnome
Gturnin	q=97188	n=7955	m=1426	p=49.09,48
S	t=artr3561	n=artn3561	on=r:Human	w=!turnedin=1204|knows=3561
Gtrain	k=1
C5497			1453	w0,-8989.5,862
C5498			1453	w0,-9006,885.5
Gbuy	i=17031	c=2	op=1
S	t=arva	on=r:Human	w=!turnedin=1204	via=1
Ggoto	r=20	m=1453	p=66.27,62.13
S	t=arn4794
Gturnin	q=1204	n=4794	m=1445	p=66.33,45.47
S	t=arn4359	w=!turnedin=1707
Glevel	lv=42	xp=80000	farm=1	en=4359,4362	m=1445	p=55.885,18.075
S	t=artr3562	n=artn3562	w=!turnedin=1707|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
]==]}
LF.Guia{id="area/mage/alliance/7-tanaris",t="arz1446",min=42,max=52,f="Alliance",c={"MAGE"},area=7,z=1446,d=[==[
S	t=arn7733
Gsethome	a=976	n=7733	m=1446	p=52.51,27.91
S	t=arn7408
Gaccept	q=1707	n=7408	ql=44	ml=40	m=1446	p=52.48,28.45
Gaccept	q=1690	n=7407	ql=43	ml=40	m=1446	p=52.48,28.45
S	t=aro150075
Gaccept	q=2781	b=150075	ql=46	ml=39	m=1446	p=51.84,27.02
Gaccept	q=2875	b=150075	ql=45	ml=40	m=1446	p=51.84,27.02
S	t=arn15165
Gaccept	q=8365	n=15165	ql=45	ml=40	m=1446	p=66.56,22.27
S	t=arn7882
Gaccept	q=8366	n=7882	ql=45	ml=40	m=1446	p=67.06,23.89
S	t=arq1707	n=an13
Gcollect	q=1707	i=8483	c=5	fk=n5615	oi=1	m=1446	p=63.67,31.29	sp=w1,-7351,-4421;1,-7486,-4485.5;1,-7577.5,-4714;1,-7581,-4746.5;1,-7651.5,-4614.5;1,-7578.5,-4364.5;1,-7688,-4645;1,-7717.5,-4594
Gkill	q=1690	n=5618	c=10	kl=41	oi=1	m=1446	p=63.67,31.29	sp=w1,-7311.5,-4628;1,-7245,-4620.5;1,-7275.5,-4542.5;1,-7225,-4594;1,-7216,-4617.5;1,-7410,-4548.5;1,-7378.5,-4712.5;1,-7444,-4606.5
Gkill	q=1690	n=5616	c=10	kl=40	oi=2	m=1446	p=63.67,31.29	sp=w1,-7319.5,-4618;1,-7291.5,-4554.5;1,-7236.5,-4631.5;1,-7258,-4544.5;1,-7411.5,-4616;1,-7213,-4630;1,-7386.5,-4729.5;1,-6949.5,-4383.5
S	t=arn7408
Gturnin	q=1707	n=7408	m=1446	p=52.48,28.45
Gturnin	q=1690	n=7407	m=1446	p=52.48,28.45
S	t=arva	w=!turnedin=8365	via=1
Ggoto	r=20	m=1446	p=68.73,41.49
S	t=arq2876
Gaccept	q=2876	i=9250	ql=45	ml=40
S	t=arn7857	n=an140	w=!turnedin=8365
Glevel	lv=44	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=arq8365
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	m=1446	w=1,-8076.5,-5284.5	sp=w1,-8076.5,-5284.5;1,-8063.5,-5313;1,-8057,-5258.5
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
Gcomplete	q=2876	oi=1	op=1
S	t=arq2875
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	m=1446	w=1,-8043.5,-5281.5
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
Gcomplete	q=2876	oi=1	op=1
S	t=arq8366
Gkill	q=8366	n=7855	c=10	kl=44	oi=1	m=1446	w=1,-8100.5,-5300	sp=w1,-8100.5,-5300;1,-8093.5,-5194.5;1,-8080.5,-5237;1,-8017,-5322;1,-8013.5,-5346;1,-7987.5,-5316.5;1,-7982.5,-5288;1,-7982.5,-5133.5
Gkill	q=8366	n=7856	c=10	kl=44	oi=2	m=1446	w=1,-8110.5,-5213.5	sp=w1,-8110.5,-5213.5;1,-8052,-5111;1,-8048,-5257;1,-8046.5,-5302.5;1,-8015.5,-5282.5;1,-7971,-5147.5;1,-7964,-5471;1,-7953.5,-5182.5
Gkill	q=8366	n=7857	c=10	kl=44	oi=3	m=1446	w=1,-8096,-5362.5	sp=w1,-8096,-5362.5;1,-8091,-5309;1,-8079.5,-5287.5;1,-8079,-5337;1,-8075,-5251.5;1,-8073,-5383.5;1,-8069.5,-5353.5;1,-8056,-5361.5
Gkill	q=8366	n=7858	c=10	kl=44	oi=4	m=1446	w=1,-8077,-5276	sp=w1,-8077,-5276;1,-8075.5,-5237;1,-8034,-5215;1,-8022.5,-5382;1,-8021,-5199;1,-7996.5,-5390.5;1,-7976.5,-5413;1,-7976.5,-5371.5
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=artr3562	n=artn3562	w=!turnedin=8365|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arq8365
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	m=1446	w=1,-8076.5,-5284.5	sp=w1,-8076.5,-5284.5;1,-8063.5,-5313;1,-8057,-5258.5
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
Gcomplete	q=2876	oi=1	op=1
S	t=arn15165
Gturnin	q=8365	n=15165	m=1446	p=66.56,22.27
S	t=arq2875
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	m=1446	w=1,-8043.5,-5281.5
S	t=arq2876
Gcomplete	q=2876	oi=1
S	t=arn7882
Gturnin	q=2875	n=7882	m=1446	p=67.06,23.89
Gturnin	q=2876	n=7882	m=1446	p=67.06,23.89
Gturnin	q=8366	n=7882	m=1446	p=67.06,23.89
S	t=arq2781	n=an132
Gcollect	q=2781	i=8723	c=1	fk=n7847	oi=1	m=1446	p=62.22,37.75
S	t=arva	w=level=<48|!turnedin=2781	via=1
Ggoto	r=20	m=1446	w=1,-7772,-4953
S	t=arva	w=level=<48|!turnedin=2781	via=1
Ggoto	r=20	m=1446	w=1,-7850,-5039
S	t=arn7857	n=an140	w=!turnedin=2781
Glevel	lv=48	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
S	t=artr3562	n=artn3562	w=!turnedin=2781|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arn7407
Gturnin	q=2781	n=7407	m=1446	p=52.46,28.52
S	t=arn7882
Gturnin	q=2876	n=7882	m=1446	p=67.06,23.89
S	t=arva	w=level=<52|!turnedin=992	via=1
Ggoto	r=20	m=1446	w=1,-7772,-4953
S	t=arva	w=level=<52|!turnedin=992	via=1
Ggoto	r=20	m=1446	w=1,-7850,-5039
S	t=arn7857	n=an140	w=!turnedin=992
Glevel	lv=52	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
S	t=artr3562	n=artn3562	w=!turnedin=992|knows=3562
Gtrain	k=1
C5144			1455	w0,-4613,-929
C5145			1455	w0,-4605,-921.5
C5146			1455	w0,-4602,-918.5
C7312			1455	w0,-4614.5,-928.5
Gbuy	i=17031	c=2	op=1
S	t=arn7724	w=complete=992|onquest=992
Gturnin	q=992	n=7724	m=1446	p=50.21,27.48
]==]}
LF.Guia{id="area/mage/alliance/8-western-plaguelands",t="arz1422",min=52,max=60,f="Alliance",c={"MAGE"},area=8,z=1422,d=[==[
S	t=arn10838
Gaccept	q=5092	n=10838	ql=52	ml=50	m=1422	p=42.7,84.03
S	t=arn10840
Gturnin	q=5401	n=10840	m=1422	p=42.97,83.55
S	t=arq5092	n=an42_76
Gkill	q=5092	n=1783	c=10	kl=50	oi=1	m=1422	p=51,76.16	sp=w0,1206.5,-1752;0,1157.5,-1707.5;0,1057.5,-1766.5;0,1113.5,-1654;0,1036,-1702;0,1083,-1932.5;0,1059,-1617;0,1048,-1928.5
Gkill	q=5092	n=1791	c=10	kl=50	oi=2	m=1422	p=51,76.16	sp=w0,1177,-1786;0,1198,-1773;0,1217.5,-1745;0,1157,-1729;0,1187,-1713.5;0,1129.5,-1728.5;0,1059.5,-1748.5;0,1088,-1681.5
S	t=arn10838
Gturnin	q=5092	n=10838	m=1422	p=42.7,84.03
Gaccept	q=5097	n=10838	ql=56	ml=50	pr=5092	m=1422	p=42.7,84.03
Gaccept	q=5215	n=10838	ql=53	ml=50	pr=5092	m=1422	p=42.7,84.03
S	t=arn11053
Gturnin	q=5215	n=11053	m=1422	p=42.97,84.5
Gaccept	q=5216	n=11053	ql=53	ml=50	pr=5215	m=1422	p=42.97,84.5
S	t=arq5097	n=an139
Gkill	q=5097	n=10902	c=1	kl=1	oi=1	m=1422	p=40.02,71.74
S	t=arq5216
Gcollect	q=5216	i=13194	c=1	fk=n11075	oi=1	m=1422	p=37.12,57.18
S	t=aro176361
Gturnin	q=5216	b=176361	m=1422	p=37.21,56.88
Gaccept	q=5217	b=176361	ql=53	ml=50	pr=5216	m=1422	p=37.21,56.88
S	t=arn10778	n=an133
Gaccept	q=5021	n=10778	ql=52	ml=50	m=1422	p=38.4,54.06
S	t=aro175894	n=an67
Gturnin	q=5021	b=175894	m=1422	p=38.73,55.24
S	t=arq5097	n=an139
Gkill	q=5097	n=10903	c=1	kl=1	oi=2	m=1422	p=42.3,66.04
S	t=arn11053
Gturnin	q=5217	n=11053	m=1422	p=42.97,84.5
Gaccept	q=5219	n=11053	ql=55	ml=50	pr=5217	m=1422	p=42.97,84.5
S	t=arq5097	n=an139
Gkill	q=5097	n=10904	c=1	kl=1	oi=3	m=1422	p=44.18,63.36
S	t=arq5219
Gcollect	q=5219	i=13195	c=1	fk=n11077	oi=1	m=1422	p=46.04,52.34
S	t=aro177289
Gturnin	q=5219	b=177289	m=1422	p=46.19,52.01
Gaccept	q=5220	b=177289	ql=55	ml=50	pr=5219	m=1422	p=46.19,52.01
S	t=aro175926	n=an68
Gturnin	q=5058	b=175926	m=1422	p=47.79,50.67
S	t=aro175925	n=an28
Gturnin	q=5059	b=175925	m=1422	p=48.16,49.64
S	t=ari12739	n=an28	w=!turnedin=5060
Gcollect	i=12739	c=1	m=1422	p=48.16,49.64
S	t=arq5060	w=onquest=5060
Gcollect	q=5060	i=12739	c=1	fk=n10836	oi=1	m=1422	w=0,1943,-1657
S	t=aro175924	n=an70_133_72
Gturnin	q=5060	b=175924	m=1422	p=47.37,49.66
S	t=arn4475	w=!turnedin=5097
Glevel	lv=54	xp=156900	farm=1	en=4475,1785,4474	m=1422	p=47.15,50.15
S	t=arq5097	n=an139
Gkill	q=5097	n=10905	c=1	kl=1	oi=4	m=1422	p=46.52,71.21
S	t=arn10838
Gturnin	q=5097	n=10838	m=1422	p=42.7,84.04
S	t=arn11053
Gturnin	q=5220	n=11053	m=1422	p=42.97,84.51
Gaccept	q=5222	n=11053	ql=55	ml=50	pr=5220	m=1422	p=42.97,84.51
S	t=arq5222
Gcollect	q=5222	i=13197	c=1	fk=n11076	oi=1	m=1422	p=53.11,65.98
S	t=aro176393
Gturnin	q=5222	b=176393	m=1422	p=53.04,65.71
Gaccept	q=5223	b=176393	ql=55	ml=50	pr=5222	m=1422	p=53.04,65.71
S	t=arn11053
Gturnin	q=5223	n=11053	m=1422	p=42.97,84.5
S	t=arn4474	n=an33_3
Glevel	lv=60	farm=1	en=4474,1785	m=1422	p=46.58,52.7
]==]}
LF.Guia{id="area/mage/horde/1-silverpine-hillsbrad",t="arz1424",min=21,max=30,f="Horde",c={"MAGE"},area=9,z=1424,d=[==[
S	t=artr3567	n=an127_118	w=level=>=22|!turnedin=3301
Gtrain	k=1
C5882			1454	w1,1473.5,-4218.5
C5883			1454	w1,1472.5,-4224.5
C5885			1454	w1,1468,-4220
C7311			1454	w1,1467,-4230
S	t=arva	w=!turnedin=3301	via=1
Ggoto	r=20	m=1454	p=49.1,94.82
S	t=arva	w=!turnedin=3301	via=1
Ggoto	r=20	m=1411	p=50.82,13.86
S	t=arva	n=an138	w=!turnedin=3301	via=1
Ggoto	r=20	m=1420	p=61.87,65.02
S	t=arn4551	on=r:Orc,Troll
Ggetfp	n=4551	a=1497	nd=11	lo=Undercity	m=1458	p=63.27,48.6
S	t=ari17031	w=!turnedin=3301
Gcollect	i=17031	c=1	m=1458	p=82.79,15.82
S	t=arva	on=r:Orc,Troll	w=!turnedin=3301	via=1
Ggoto	r=20	m=1420	p=61.85,66.59
S	t=arva	on=r:Orc,Troll	w=!turnedin=3301	via=1
Ggoto	r=20	m=1421	p=67.42,5.91
S	t=arva	w=!turnedin=3301	via=1
Ggoto	r=20	m=1421	p=44.8,39.24
S	t=arn1937	on=r:Orc,Troll
Gaccept	q=493	n=1937	ql=20	ml=19	m=1421	p=42.8,40.87
S	t=arn1937	on=r:Scourge
Gaccept	q=493	n=1937	ql=20	ml=19	m=1421	p=42.8,40.87
S	t=arn8385
Gturnin	q=3301	n=8385	m=1421	p=42.9,41.99
S	t=aro24776
Gturnin	q=264	b=24776	m=1421	p=44.18,42.67
S	t=arn2054	w=!turnedin=494
Glevel	lv=22	farm=1	en=2054,2053	m=1421	p=46.1,85.75
S	t=arn2214
Gaccept	q=494	n=2214	ql=20	ml=19	m=1421	p=72.58,81.35
S	t=arn2215
Gturnin	q=494	n=2215	m=1424	p=62.37,20.58
Gaccept	q=527	n=2215	ql=24	ml=19	m=1424	p=62.37,20.58
S	t=aro2008
Gaccept	q=567	b=2008	ql=28	ml=19	m=1424	p=62.55,19.69
S	t=arn2388
Gsethome	a=272	n=2388	m=1424	p=62.77,19.02
S	t=arn2216
Gturnin	q=493	n=2216	m=1424	p=61.44,19.05
Gturnin	q=1065	n=2216	m=1424	p=61.44,19.05
Gaccept	q=501	n=2216	ql=24	ml=21	m=1424	p=61.44,19.05
S	t=arn2389
Ggetfp	n=2389	a=272	nd=13	lo=Tarren Mill	m=1424	p=60.14,18.62
S	t=arn2360	w=!turnedin=527
Glevel	lv=24	farm=1	en=2360,2266,2268	m=1424	p=35.16,39.06
Gkill	q=527	n=2266	c=6	kl=23	oi=1	op=1
Gkill	q=527	n=2360	c=6	kl=22	oi=2	op=1
Gkill	q=527	n=232	c=1	kl=23	oi=3	op=1
Gkill	q=527	n=2403	c=1	kl=24	oi=4	op=1
Gkill	q=567	n=2449	c=1	kl=25	oi=2	op=1
S	t=arq527	n=an51
Gkill	q=527	n=232	c=1	kl=23	oi=3	m=1424	p=33.45,35.15	sp=w0,-341.5,3.5;0,-342.5,5
S	t=arq527	n=an146
Gkill	q=527	n=2266	c=6	kl=23	oi=1	m=1424	p=35.9,39.3	sp=w0,-448.5,-97.5;0,-422,-46.5;0,-398.5,-57.5;0,-361.5,-22;0,-552,-50;0,-437,47;0,-424,51.5;0,-338,17.5
Gkill	q=527	n=2360	c=6	kl=22	oi=2	m=1424	p=35.9,39.3	sp=w0,-446.5,-72.5;0,-455.5,-55.5;0,-465.5,-48;0,-480,-33;0,-486.5,-14;0,-414,53.5;0,-349,48;0,-388,93.5
S	t=arq567	n=an110
Gkill	q=567	n=2449	c=1	kl=25	oi=2	m=1424	p=36.54,39.44
Gkill	q=527	n=2403	c=1	kl=24	oi=4	op=1
S	t=arq527
Gkill	q=527	n=2403	c=1	kl=24	oi=4	m=1424	p=35.9,39.3	sp=w0,-440.5,-98;0,-423.5,-53.5;0,-462,-59.5;0,-410.5,-59.5
S	t=artr3563	n=an118	w=!turnedin=527|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=527
Gcollect	i=17031	c=1	m=1458	p=82.79,15.82
S	t=artr3563	n=artn3563	w=!turnedin=527|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arva	w=!turnedin=527	via=1
Ggoto	r=20	m=1458	p=65.97,44.73
S	t=arva	w=!complete=527|onquest=527|!turnedin=527	via=1
Ggoto	r=20	m=1424	w=0,-594.8,-213.5
S	t=arq527	n=an146
Gkill	q=527	n=2403	c=1	kl=24	oi=4	m=1424	p=35.16,39.06	sp=w0,-423.5,-53.5;0,-410.5,-59.5;0,-462,-59.5;0,-440.5,-98
S	t=arn2215
Gturnin	q=527	n=2215	m=1424	p=62.34,20.44
Gaccept	q=528	n=2215	ql=25	ml=19	pr=527	m=1424	p=62.34,20.44
S	t=arn2418
Gaccept	q=546	n=2418	ql=25	ml=20	pr=527	m=1424	p=62.13,19.57
S	t=arn2216	w=complete=501
Gturnin	q=501	n=2216	m=1424	p=61.44,19.06
S	t=arn2216
Gaccept	q=502	n=2216	ql=24	ml=21	pr=501	m=1424	p=61.44,19.06
S	t=arva	w=!complete=501|onquest=501|!turnedin=501	via=1
Ggoto	r=20	m=1424	w=0,-594.8,-213.5
S	t=arq501
Gcollect	q=501	i=3496	c=10	fk=n2384	oi=1	m=1424	p=39.1,38.68	sp=w0,-465.5,-205.5;0,-344.5,-199.5;0,-548.5,-147.5;0,-355.5,-308.5;0,-578,-361;0,-336,-489.5;0,-479.5,-533.5;0,-259,-525.5
S	t=arva	w=!turnedin=502	via=1
Ggoto	r=20	m=1424	p=36.02,39.19
S	t=arn2274
Gturnin	q=502	n=2274	m=1424	p=32.66,35.32
S	t=arn2267	w=!turnedin=528
Glevel	lv=25	farm=1	en=2267,2268,2266	m=1424	p=35.29,46.83
Gkill	q=528	n=2267	c=15	kl=23	oi=1	op=1
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=arq528
Gkill	q=528	n=2267	c=15	kl=23	oi=1	m=1424	w=0,-610,-10.5	sp=w0,-610,-10.5;0,-606,-46.5;0,-603.5,-56;0,-585.5,-68.5;0,-583.5,-45.5;0,-574.5,-23.5;0,-569.5,80;0,-569,-99.5
Gcollect	q=546	i=3692	c=30	fk=n232	oi=1	m=1424	w=0,-342.5,5	sp=w0,-342.5,5;0,-341.5,3.5
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=arq567	n=an110
Gkill	q=567	n=2451	c=1	kl=25	oi=4	m=1424	p=36.54,39.44
S	t=arn2215
Gturnin	q=528	n=2215	m=1424	p=62.35,20.51
Gaccept	q=529	n=2215	ql=26	ml=19	pr=528	m=1424	p=62.35,20.51
S	t=arn2418
Gturnin	q=546	n=2418	m=1424	p=62.13,19.57
S	t=arn2216
Gturnin	q=501	n=2216	m=1424	p=61.44,19.06
Gaccept	q=502	n=2216	ql=24	ml=21	pr=501	m=1424	p=61.44,19.06
Gaccept	q=509	n=2216	ql=28	ml=24	m=1424	p=61.44,19.06
S	t=arva	w=!turnedin=529	via=1
Ggoto	r=20	m=1424	p=36.02,39.19
S	t=arn2268	w=!turnedin=529
Glevel	lv=26	farm=1	en=2268,2267,2387	m=1424	p=32,45.44
Gcollect	q=529	i=3564	c=1	fk=o1736	oi=3	op=1
Gkill	q=529	n=2404	c=1	kl=26	oi=1	op=1
Gkill	q=529	n=2265	c=4	kl=24	oi=2	op=1
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=arq529
Gkill	q=529	n=2404	c=1	kl=26	oi=1	m=1424	p=32,45.44
Gkill	q=529	n=2265	c=4	kl=24	oi=2	m=1424	p=32,45.44	sp=w0,-577.5,44;0,-563,23;0,-549,55;0,-596.5,46;0,-596.5,70;0,-536.5,69
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=arq529
Gcollect	q=529	i=3564	c=1	fk=o1736	oi=3	m=1424	p=32,45.44
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=artr3563	n=an118	w=!turnedin=529|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=529
Gcollect	i=17031	c=3	m=1458	p=82.79,15.82
S	t=arva	w=!turnedin=529	via=1
Ggoto	r=20	m=1458	p=65.97,44.73
S	t=arq529
Gcollect	q=529	i=3564	c=1	fk=o1736	oi=3	m=1424	p=32,45.44
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
S	t=arn2215
Gturnin	q=529	n=2215	m=1424	p=62.27,20.4
Gaccept	q=532	n=2215	ql=26	ml=19	pr=529	m=1424	p=62.27,20.4
S	t=arq532	n=an40
Gkill	q=532	n=2387	c=5	kl=24	oi=2	m=1424	p=29.63,42.33	sp=w0,-520.5,123.5;0,-499.5,100.5;0,-515,102.5;0,-477,102;0,-529,99;0,-472,129;0,-447.5,120;0,-505,40.5
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
S	t=arq532	n=an81
Gkill	q=532	n=2335	c=1	kl=30	oi=1	m=1424	p=29.625,41.64
Gcollect	q=532	i=3657	c=1	fk=o1759	oi=4	m=1424	p=29.625,41.64
Ginteract	q=532	b=1761	oi=3	m=1424	p=29.625,41.64
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
S	t=arn2268	w=!turnedin=532
Glevel	lv=27	farm=1	en=2268,2387,2360	m=1424	p=29.625,41.64
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
S	t=arn2215
Gturnin	q=532	n=2215
S	t=arn2215
Gaccept	q=539	n=2215	ql=28	ml=19	pr=532
S	t=arq509	n=an90_0
Gcollect	q=509	i=3502	c=6	fk=o1723	oi=1	m=1424	p=63.7,61.59	sp=w0,-916,-974.5;0,-914.5,-987;0,-933.5,-964;0,-935.5,-985;0,-925.5,-944.5;0,-881.5,-985.5;0,-874,-979.5;0,-942.5,-1009
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
S	t=arva	w=!turnedin=539	via=1
Ggoto	r=20	m=1424	p=27.21,57.2
S	t=arn2269	w=!turnedin=539
Glevel	lv=30	farm=1	en=2269,2503	m=1424	p=31.2,56.02
Gkill	q=539	n=2305	c=1	kl=30	oi=1	op=1
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
Gkill	q=567	n=2450	c=1	kl=29	oi=3	op=1
S	t=arq539	n=an73
Gkill	q=539	n=2269	c=10	kl=26	oi=2	m=1424	w=0,-869.5,62	sp=w0,-869.5,62;0,-834,65.5;0,-806,116.5;0,-784,36;0,-765.5,43;0,-751,106.5;0,-733,67.5;0,-710.5,30
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
Gkill	q=567	n=2450	c=1	kl=29	oi=3	op=1
S	t=arq539	n=an9
Gkill	q=539	n=2305	c=1	kl=30	oi=1	m=1424	p=31.2,56.02
Gkill	q=567	n=2451	c=1	kl=25	oi=4	op=1
Gkill	q=567	n=2448	c=1	kl=26	oi=1	op=1
Gkill	q=567	n=2450	c=1	kl=29	oi=3	op=1
S	t=arq567	n=an54
Gkill	q=567	n=2450	c=1	kl=29	oi=3	m=1424	p=36.54,39.44
S	t=artr3563	n=an118	w=!turnedin=539|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=539
Gcollect	i=17031	c=4	m=1458	p=82.79,15.82
S	t=arn4486
Gaccept	q=1164	n=4486	ql=36	ml=27	m=1458	p=63.82,49.37
S	t=arn2770
Gaccept	q=676	n=2770	ql=32	ml=30	cl=677	m=1424	p=61.86,19.57
S	t=arn2410
Gaccept	q=544	n=2410	ql=33	ml=30	m=1424	p=61.57,20.84
Gaccept	q=556	n=2437	ql=33	ml=30	m=1424	p=61.57,20.84
S	t=arq567	n=an110
Gkill	q=567	n=2451	c=1	kl=25	oi=4	m=1424	p=36.54,39.44
S	t=arq567	n=an68
Gkill	q=567	n=2448	c=1	kl=26	oi=1	m=1424	p=36.54,39.44
S	t=arq567	n=an54
Gkill	q=567	n=2450	c=1	kl=29	oi=3	m=1424	p=36.54,39.44
S	t=arn2215
Gturnin	q=539	n=2215	m=1424	p=62.38,20.56
Gturnin	q=567	n=2215	m=1424	p=62.38,20.56
S	t=arn2229
Gaccept	q=533	n=2229	ql=34	ml=29	pr=498	m=1424	p=63.24,20.65
S	t=arn2429
Gaccept	q=552	n=2429	ql=33	ml=29	m=1424	p=63.88,19.67
S	t=arva	w=!turnedin=655	via=1
Ggoto	r=20	m=1424	p=88.2,48.09
]==]}
LF.Guia{id="area/mage/horde/2-arathi-alterac",t="arz1417",min=30,max=36,f="Horde",c={"MAGE"},area=10,z=1417,d=[==[
S	t=arn9501
Gsethome	a=321	n=9501	m=1417	p=73.84,32.47
S	t=arn2851
Ggetfp	n=2851	a=321	nd=17	lo=Hammerfall	m=1417	p=73.02,32.7
S	t=arn2792
Gaccept	q=655	n=2792	ql=34	ml=29	m=1417	p=72.77,33.67
S	t=arn2706
Gturnin	q=655	n=2706	m=1417	p=74.71,36.29
Gaccept	q=672	n=2706	ql=34	ml=29	pr=655	m=1417	p=74.71,36.29
Gaccept	q=671	n=2706	ql=33	ml=30	m=1417	p=74.71,36.29
S	t=arn2582	w=!turnedin=1164
Glevel	lv=32	farm=1	en=2582,2581	m=1417	p=55.25,39.86
S	t=arq1164
Gcollect	q=1164	i=5831	c=1	fk=n4479	oi=3	m=1417	p=55.38,37.39	sp=w0,-1050,-2839.5;0,-1062,-2902.5
Gcollect	q=1164	i=5832	c=1	fk=n4481	oi=2	m=1417	p=55.38,37.39
Gcollect	q=1164	i=5830	c=1	fk=n4480	oi=1	m=1417	p=55.38,37.39
S	t=artr3563	n=artn3563	w=!turnedin=1164|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=1164
Gcollect	i=17031	c=3	m=1458	p=82.79,15.82
S	t=arn4486
Gturnin	q=1164	n=4486	m=1458	p=63.82,49.37
S	t=arva	w=!turnedin=513	via=1
Ggoto	r=20	m=1458	p=53,77.48
S	t=arn2055
Gturnin	q=513	n=2055	m=1458	p=48.82,69.28
S	t=arq672
Gcollect	q=672	i=4512	c=10	fk=n2559	oi=1	m=1417	p=42.14,39.38	sp=w0,-1127,-2353.5;0,-1120,-2550;0,-1301,-2248;0,-1000.5,-2044;0,-1405.5,-2550.5;0,-911.5,-2749;0,-1188.5,-2778.5
S	t=arva	w=!turnedin=676	via=1
Ggoto	r=20	m=1417	p=55.25,39.86
S	t=arn2582	w=!turnedin=676
Glevel	lv=34	farm=1	en=2582,2581	m=1417	p=55.25,39.86
S	t=arq676	n=an56
Gkill	q=676	n=2562	c=8	kl=32	oi=1	m=1417	p=32.93,44.02	sp=w0,-1164.5,-2115.5;0,-1112.5,-2060;0,-1281.5,-2050.5;0,-1220,-2152;0,-1082,-2051.5;0,-1124.5,-2148.5;0,-1321,-2091;0,-1276,-2170
Gkill	q=676	n=2564	c=10	kl=33	oi=2	m=1417	p=32.93,44.02	sp=w0,-1186.5,-2065.5;0,-1168.5,-2048;0,-1203.5,-2075.5;0,-1203,-2088;0,-1239.5,-2058;0,-1237,-2077;0,-1238.5,-2015;0,-1181.5,-1984.5
S	t=arq671	n=an2
Gcollect	q=671	i=4495	c=10	fk=n2587	oi=1	m=1417	p=32.32,28.58	sp=w0,-812.5,-2028.5;0,-811.5,-1999.5;0,-777,-2021;0,-796,-2069;0,-814,-1971;0,-882,-2022.5;0,-883,-2041;0,-873.5,-2071
S	t=artr3563	n=artn3563	w=!turnedin=676|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=676
Gcollect	i=17031	c=3	m=1458	p=82.79,15.82
S	t=arva	w=!turnedin=676	via=1
Ggoto	r=20	m=1458	p=65.97,44.73
S	t=arn2771
Gturnin	q=676	n=2771	m=1417	p=74.26,33.93
S	t=arn2706
Gturnin	q=671	n=2706	m=1417	p=74.72,36.29
Gturnin	q=672	n=2706	m=1417	p=74.72,36.29
Gaccept	q=674	n=2706	ql=34	ml=29	pr=672	m=1417	p=74.72,36.29
S	t=arn2792
Gturnin	q=674	n=2792	m=1417	p=72.61,34.16
Gaccept	q=675	n=2792	ql=34	ml=29	pr=674	m=1417	p=72.61,34.16
S	t=arn2706
Gturnin	q=675	n=2706	m=1417	p=74.72,36.29
S	t=arn2388
Gsethome	a=272	n=2388	m=1424	p=62.78,19.03
S	t=arq533
Gcollect	q=533	i=3601	c=1	fk=n2240	oi=1	m=1416	p=53,74.855	sp=w0,20.5,-571.5;0,221,-831;0,-15.5,-554.5;0,-26.5,-562;0,199.5,-866;0,206,-869.5;0,223,-859.5;0,-29,-539.5
S	t=arn2252	w=!turnedin=556
Glevel	lv=34	xp=56000	farm=1	en=2252,2253,2240	m=1416	p=52.755,60.69
S	t=arva	n=an69	w=!turnedin=556	via=1
Ggoto	r=20	m=1416	p=42.67,95.3
S	t=arq552
Gcollect	q=552	i=3708	c=1	fk=n2248	oi=1	m=1416	p=40.83,93.24	sp=w0,-241.5,-367.5;0,-262,-339.5;0,-204.5,-369;0,-251,-420.5;0,-281,-414;0,-316.5,-381.5;0,-324.5,-387;0,-316.5,-415
S	t=arq544
Gcollect	q=544	i=3690	c=1	fk=n2412	oi=3	m=1416	p=20.2,86.3	sp=w0,-113,214;0,-112,212.5;0,-213,242.5
Gcollect	q=544	i=3691	c=1	fk=n2413	oi=1	m=1416	p=20.2,86.3	sp=w0,-105,226;0,-103.5,225;0,-206.5,258
Gcollect	q=556	i=3714	c=10	fk=n2271	oi=1	op=1
S	t=arq544
Gcollect	q=544	i=3689	c=1	fk=n2411	oi=2	m=1416	p=19.7,84.6	sp=w0,-73,219;0,-184,242.5
Gcollect	q=556	i=3714	c=10	fk=n2271	oi=1	op=1
S	t=arq544	n=an68_133
Gcollect	q=544	i=3688	c=1	fk=n2414	oi=4	m=1416	p=18.2,83.8	sp=w0,-53,285;0,-52.5,286;0,-162,319
Gcollect	q=556	i=3714	c=10	fk=n2271	oi=1	op=1
S	t=arq556
Gcollect	q=556	i=3714	c=10	fk=n2271	oi=1	m=1416	p=15.4,80.9	sp=w0,-50,282.5;0,-63,276.5;0,-73.5,250.5;0,-49.5,212;0,-83,212;0,-150,245.5;0,-133.5,196.5;0,-131,177
S	t=arn2252	w=!turnedin=556
Glevel	lv=36	farm=1	en=2252,2253,2240	m=1416	p=52.755,60.69
S	t=artr3563	n=an118	w=!turnedin=556|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=ari17031	w=!turnedin=556
Gcollect	i=17031	c=5	m=1458	p=82.79,15.82
S	t=arva	w=!turnedin=556	via=1
Ggoto	r=20	m=1458	p=65.97,44.73
S	t=arn2437
Gturnin	q=556	n=2437	m=1424	p=61.5,20.94
Gturnin	q=544	n=2410	m=1424	p=61.5,20.94
Gaccept	q=557	n=2437	ql=33	ml=30	pr=556	m=1424	p=61.5,20.94
Gaccept	q=545	n=2410	ql=35	ml=30	pa=544,93680	m=1424	p=61.5,20.94
S	t=arn2229
Gturnin	q=533	n=2229	m=1424	p=63.24,20.65
Gaccept	q=503	n=2229	ql=36	ml=29	pr=533	m=1424	p=63.24,20.65
S	t=arn2429
Gturnin	q=552	n=2429	m=1424	p=63.88,19.66
S	t=arq503
Gcomplete	q=503	oi=2	m=1416	p=61.575,42.055
S	t=arq503	n=an133
Gcollect	q=503	i=3704	c=1	fk=n2431	oi=1	m=1416	p=60.64,43.89	sp=w0,682.5,-908;0,686,-919;0,690,-980.5;0,742,-947;0,689,-985;0,682.5,-986.5;0,749.5,-964
S	t=arn2316	n=an133
Gturnin	q=503	n=2316	m=1416	p=60.64,43.89
Gaccept	q=506	n=2316	ql=36	ml=29	pr=503	m=1416	p=60.64,43.89
S	t=arn2252	w=!turnedin=506
Glevel	lv=36	xp=60000	farm=1	en=2252,2253,2240	m=1416	p=52.755,60.69
S	t=arq545
Gkill	q=545	n=2358	c=6	kl=32	oi=1	m=1416	p=16.62,66.915	sp=w0,387.5,117;0,355.5,91.5;0,395,114;0,432.5,117;0,426.5,80.5;0,454.5,100;0,361.5,33;0,494,111.5
Gkill	q=545	n=2359	c=8	kl=32	oi=2	m=1416	p=16.62,66.915	sp=w0,407.5,159.5;0,462,193.5;0,330.5,78.5;0,453.5,157.5;0,487,193;0,404.5,92.5;0,523,219;0,376,52.5
Gcollect	q=557	i=3715	c=4	fk=n2359	oi=1	m=1416	p=16.62,66.915	sp=w0,407.5,159.5;0,462,193.5;0,330.5,78.5;0,453.5,157.5;0,487,193;0,404.5,92.5;0,523,219;0,376,52.5
S	t=arn2388	w=!has=3713/3|!turnedin=506
Gbuy	i=3713	c=3	n=2388	m=1424	p=62.6,19
S	t=arn2229
Gturnin	q=506	n=2229	m=1424	p=63.24,20.66
S	t=arn2437
Gturnin	q=557	n=2437	m=1424	p=61.5,20.94
Gturnin	q=545	n=2410	m=1424	p=61.5,20.94
]==]}
LF.Guia{id="area/mage/horde/3-dustwallow",t="arz1445",min=36,max=42,f="Horde",c={"MAGE"},area=11,z=1445,d=[==[
S	t=arn7714
Gsethome	a=378	n=7714	m=1413	p=45.58,59.04
S	t=aro21015
Gaccept	q=1268	b=21015	ql=35	ml=30	m=1445	p=29.71,47.65
S	t=aro21042	n=an148
Gaccept	q=1269	b=21042	ql=37	ml=30	m=1445	p=29.83,48.24
S	t=aro20992	n=an120
Gaccept	q=1251	b=20992	ql=35	ml=30	m=1445	p=29.64,48.58
S	t=arn4503
Gaccept	q=1177	n=4503	ql=36	ml=32	m=1445	p=35.15,38.26
S	t=arn11899
Ggetfp	n=11899	a=496	nd=55	lo=Brackenwall Village	m=1445	p=35.56,31.88
S	t=arn4926
Gturnin	q=1251	n=4926	m=1445	p=36.42,31.89
Gaccept	q=1321	n=4926	ql=35	ml=30	pr=1251	m=1445	p=36.42,31.89
Gturnin	q=1268	n=4926	m=1445	p=36.42,31.89
Gturnin	q=1269	n=4926	m=1445	p=36.42,31.89
S	t=arn5087
Gturnin	q=1321	n=5087	m=1445	p=36.53,30.79
S	t=arn5087
Gaccept	q=1322	n=5087	ql=37	ml=30	pr=1321	m=1445	p=34.35,22.03
S	t=arn4791
Gaccept	q=1201	n=4791	ql=35	ml=30	m=1445	p=35.21,30.66
S	t=arq1201	n=an119
Gkill	q=1201	n=4834	c=9	kl=35	oi=1	m=1445	p=40.32,25.18	sp=w1,-2926.5,-3124.5;1,-2915.5,-3161.5;1,-2965,-3166;1,-2928,-2972.5;1,-2927.5,-2970.5;1,-2860,-2970.5;1,-2982,-2950.5;1,-2988.5,-3287
S	t=arn4792
Gaccept	q=1218	n=4792	ql=35	ml=30	m=1445	p=55.43,26.26
S	t=arq1218
Gcollect	q=1218	i=3713	c=3	oi=1
S	t=arn4792
Gturnin	q=1218	n=4792	m=1445	p=55.43,26.26
Gaccept	q=1206	n=4792	ql=35	ml=30	pr=1218	m=1445	p=55.43,26.26
Gaccept	q=1238	b=20985	ql=35	ml=30	m=1445	p=55.45,25.92
S	t=arn4359	w=!turnedin=1177
Glevel	lv=38	farm=1	en=4359,4362	m=1445	p=55.885,18.075
Gcollect	q=1177	i=5847	c=12	fk=n4358	oi=1	op=1
S	t=arq1177
Gcollect	q=1177	i=5847	c=12	fk=n4358	oi=1	m=1445	w=1,-2838.5,-3925.5	sp=w1,-2838.5,-3925.5;1,-2824.5,-4009.5;1,-2824.5,-3957;1,-2817.5,-3978;1,-2796.5,-3925.5;1,-2789.5,-3999;1,-2775.5,-3967.5;1,-2761.5,-3925.5
S	t=artr3563	n=artn3563	w=!turnedin=1177|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arq1177
Gcollect	q=1177	i=5847	c=12	fk=n4358	oi=1	m=1413	w=1,-2838.5,-3925.5	sp=w1,-2838.5,-3925.5;1,-2824.5,-4009.5;1,-2824.5,-3957;1,-2817.5,-3978;1,-2796.5,-3925.5;1,-2789.5,-3999;1,-2775.5,-3967.5;1,-2761.5,-3925.5
S	t=arn4503
Gturnin	q=1177	n=4503	m=1445	p=35.15,38.25
S	t=arn4791
Gturnin	q=1201	n=4791	m=1445	p=35.21,30.66
Gturnin	q=1238	n=4791	m=1445	p=35.21,30.66
S	t=arq1206
Gcollect	q=1206	i=5884	c=40	fk=n4376	oi=1	m=1445	p=34.39,21.97	sp=w1,-2782.5,-2785.5;1,-2819.5,-2748;1,-2786,-2814.5;1,-2745.5,-2813.5;1,-2880.5,-2818.5;1,-2813,-2677;1,-2848,-2679;1,-2921,-2788.5
Gcollect	q=1322	i=5959	c=6	fk=n4378	oi=1	m=1445	p=34.39,21.97	sp=w1,-2821,-2815;1,-2819.5,-2818.5;1,-2840,-2808.5;1,-2877.5,-2774;1,-2880.5,-2778;1,-2826.5,-2687;1,-2823.5,-2684.5;1,-2804.5,-2617.5
S	t=arn5087
Gturnin	q=1322	n=5087	m=1445	p=36.53,30.8
Gaccept	q=1323	n=5087	ql=37	ml=30	pr=1322	m=1445	p=36.53,30.8
S	t=arn4926
Gturnin	q=1323	n=4926	m=1445	p=36.42,31.89
S	t=arn4792
Gturnin	q=1206	n=4792	m=1445	p=55.43,26.26
S	t=arn4359	w=!turnedin=1707
Glevel	lv=40	farm=1	en=4359,4362	m=1445	p=55.885,18.075
S	t=artr3563	n=artn3563	on=r:Scourge	w=!turnedin=1707|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arva	on=r:Scourge	w=!turnedin=1707	via=1
Ggoto	r=20	m=1420	p=61.85,66.59
S	t=2393	n=7019	w=level=>=40|!skill=762/1	on=r:Orc
Gaccept	q=97194	n=4752	ql=40	ml=40	cl=97018,97074,97170,97188,97200,97203,97204,97205	t=7017	m=1454	p=69.22,13.09
Gtrain	n=4752	t=7018	m=1454	p=69.12,13.26
S	t=7020	n=7021	w=level=>=40|complete=97194	on=r:Orc
Gturnin	q=97194	n=3362	m=1454	p=69.39,12.7
S	t=2393	n=7028	w=level=>=40|!skill=762/1	on=r:Troll
Gaccept	q=97200	n=7953	ql=40	ml=40	cl=97018,97074,97170,97188,97194,97203,97204,97205	t=7026	m=1411	p=55.17,75.5
Gtrain	n=7953	t=7027	m=1411	p=55.17,75.5
S	t=7029	n=7030	w=level=>=40|complete=97200	on=r:Troll
Gturnin	q=97200	n=7952	m=1411	p=55.17,75.55
S	t=2393	n=7048	w=level=>=40|!skill=762/1	on=r:Scourge
Gaccept	q=97203	n=4773	ql=40	ml=40	cl=97018,97074,97170,97188,97194,97200,97204,97205	t=7046	m=1420	p=60.02,52.49
Gtrain	n=4773	t=7047	m=1420	p=60.02,52.49
S	t=7049	n=7050	w=level=>=40|complete=97203	on=r:Scourge
Gturnin	q=97203	n=4731	m=1420	p=59.85,52.65
S	t=artr3567	n=artn3567	on=r:Troll	w=!turnedin=1707|knows=3567
Gtrain	k=1
C5882			1454	w1,1473.5,-4218.5
C5883			1454	w1,1472.5,-4224.5
C5885			1454	w1,1468,-4220
C7311			1454	w1,1467,-4230
Gbuy	i=17031	c=2	op=1
S	t=arn4359	w=!turnedin=1707
Glevel	lv=42	xp=80000	farm=1	en=4359,4362	m=1445	p=55.885,18.075
S	t=artr3563	n=artn3563	w=!turnedin=1707|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
]==]}
LF.Guia{id="area/mage/horde/4-tanaris",t="arz1446",min=42,max=52,f="Horde",c={"MAGE"},area=12,z=1446,d=[==[
S	t=arn4317
Ggetfp	n=4317	a=484	nd=30	lo=Freewind Post	m=1441	p=45.14,49.11
S	t=arn7733
Gsethome	a=976	n=7733	m=1446	p=52.51,27.91
S	t=arn7408
Gaccept	q=1707	n=7408	ql=44	ml=40	m=1446	p=52.48,28.45
Gaccept	q=1690	n=7407	ql=43	ml=40	m=1446	p=52.48,28.45
S	t=aro150075
Gaccept	q=2781	b=150075	ql=46	ml=39	m=1446	p=51.84,27.02
Gaccept	q=2875	b=150075	ql=45	ml=40	m=1446	p=51.84,27.02
S	t=arn15165
Gaccept	q=8365	n=15165	ql=45	ml=40	m=1446	p=66.56,22.27
S	t=arn7882
Gaccept	q=8366	n=7882	ql=45	ml=40	m=1446	p=67.06,23.89
S	t=arq1707	n=an13
Gcollect	q=1707	i=8483	c=5	fk=n5615	oi=1	m=1446	p=63.67,31.29	sp=w1,-7351,-4421;1,-7486,-4485.5;1,-7577.5,-4714;1,-7581,-4746.5;1,-7651.5,-4614.5;1,-7578.5,-4364.5;1,-7688,-4645;1,-7717.5,-4594
Gkill	q=1690	n=5618	c=10	kl=41	oi=1	m=1446	p=63.67,31.29	sp=w1,-7311.5,-4628;1,-7245,-4620.5;1,-7275.5,-4542.5;1,-7225,-4594;1,-7216,-4617.5;1,-7410,-4548.5;1,-7378.5,-4712.5;1,-7444,-4606.5
Gkill	q=1690	n=5616	c=10	kl=40	oi=2	m=1446	p=63.67,31.29	sp=w1,-7319.5,-4618;1,-7291.5,-4554.5;1,-7236.5,-4631.5;1,-7258,-4544.5;1,-7411.5,-4616;1,-7213,-4630;1,-7386.5,-4729.5;1,-6949.5,-4383.5
S	t=arn7408
Gturnin	q=1707	n=7408	m=1446	p=52.48,28.45
Gturnin	q=1690	n=7407	m=1446	p=52.48,28.45
S	t=arva	w=!turnedin=8365	via=1
Ggoto	r=20	m=1446	p=68.73,41.49
S	t=arq2876
Gaccept	q=2876	i=9250	ql=45	ml=40
S	t=arn7857	n=an140	w=!turnedin=8365
Glevel	lv=44	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=arq8365
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	m=1446	w=1,-8076.5,-5284.5	sp=w1,-8076.5,-5284.5;1,-8063.5,-5313;1,-8057,-5258.5
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=arq2875
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	m=1446	w=1,-8043.5,-5281.5
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
S	t=arq8366
Gkill	q=8366	n=7855	c=10	kl=44	oi=1	m=1446	w=1,-8100.5,-5300	sp=w1,-8100.5,-5300;1,-8093.5,-5194.5;1,-8080.5,-5237;1,-8017,-5322;1,-8013.5,-5346;1,-7987.5,-5316.5;1,-7982.5,-5288;1,-7982.5,-5133.5
Gkill	q=8366	n=7856	c=10	kl=44	oi=2	m=1446	w=1,-8110.5,-5213.5	sp=w1,-8110.5,-5213.5;1,-8052,-5111;1,-8048,-5257;1,-8046.5,-5302.5;1,-8015.5,-5282.5;1,-7971,-5147.5;1,-7964,-5471;1,-7953.5,-5182.5
Gkill	q=8366	n=7857	c=10	kl=44	oi=3	m=1446	w=1,-8096,-5362.5	sp=w1,-8096,-5362.5;1,-8091,-5309;1,-8079.5,-5287.5;1,-8079,-5337;1,-8075,-5251.5;1,-8073,-5383.5;1,-8069.5,-5353.5;1,-8056,-5361.5
Gkill	q=8366	n=7858	c=10	kl=44	oi=4	m=1446	w=1,-8077,-5276	sp=w1,-8077,-5276;1,-8075.5,-5237;1,-8034,-5215;1,-8022.5,-5382;1,-8021,-5199;1,-7996.5,-5390.5;1,-7976.5,-5413;1,-7976.5,-5371.5
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	op=1
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=artr3563	n=artn3563	w=!turnedin=8365|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arva	w=!turnedin=8365	via=1
Ggoto	r=20	m=1446	p=52.3,28.92
S	t=arq8365
Gcollect	q=8365	i=20519	c=20	fk=n15685	oi=1	m=1446	w=1,-8076.5,-5284.5	sp=w1,-8076.5,-5284.5;1,-8063.5,-5313;1,-8057,-5258.5
Gcomplete	q=2876	oi=1	op=1
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	op=1
S	t=arn15165
Gturnin	q=8365	n=15165	m=1446	p=66.56,22.27
S	t=arq2875
Gcollect	q=2875	i=9246	c=1	fk=n7883	oi=1	m=1446	w=1,-8043.5,-5281.5
S	t=arq2876
Gcomplete	q=2876	oi=1
S	t=arn7882
Gturnin	q=2875	n=7882	m=1446	p=67.06,23.89
Gturnin	q=2876	n=7882	m=1446	p=67.06,23.89
Gturnin	q=8366	n=7882	m=1446	p=67.06,23.89
S	t=arq2781	n=an132
Gcollect	q=2781	i=8723	c=1	fk=n7847	oi=1	m=1446	p=62.22,37.75
S	t=arva	w=level=<48|!turnedin=2781	via=1
Ggoto	r=20	m=1446	w=1,-7772,-4953
S	t=arva	w=level=<48|!turnedin=2781	via=1
Ggoto	r=20	m=1446	w=1,-7850,-5039
S	t=arn7857	n=an140	w=!turnedin=2781
Glevel	lv=48	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
S	t=artr3563	n=artn3563	w=!turnedin=2781|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arn7407
Gturnin	q=2781	n=7407	m=1446	p=52.46,28.52
S	t=arva	w=level=<52|!turnedin=5405	via=1
Ggoto	r=20	m=1446	w=1,-7772,-4953
S	t=arva	w=level=<52|!turnedin=5405	via=1
Ggoto	r=20	m=1446	w=1,-7850,-5039
S	t=arn7857	n=an140	w=!turnedin=5405
Glevel	lv=52	farm=1	en=7857,7855,7856	m=1446	p=73.72,46.86
S	t=artr3563	n=artn3563	w=!turnedin=5405|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
]==]}
LF.Guia{id="area/mage/horde/5-western-plaguelands",t="arz1422",min=52,max=58,f="Horde",c={"MAGE"},area=13,z=1422,d=[==[
S	t=arva	w=!turnedin=5405	via=1
Ggoto	r=20	m=1420	p=61.85,66.59
S	t=arn10839
Gturnin	q=5405	n=10839	m=1420	p=83.19,68.45
S	t=arn10837
Gaccept	q=5096	n=10837	ql=53	ml=50	m=1420	p=83.1,68.9
S	t=ari12814	n=an91	w=!turnedin=5096
Gcollect	i=12814	c=1	m=1422	p=26.55,56.18
S	t=arva	w=!complete=5096|onquest=5096|!turnedin=5096	via=1
Ggoto	r=20	m=1420	w=0,1715.6,-788.5
S	t=arq5096	n=an8_26
Guse	q=5096	i=12814	oi=1	m=1422	p=40.5,51.8
S	t=arn10837
Gturnin	q=5096	n=10837	m=1420	p=83.1,68.9
Gaccept	q=5098	n=10837	ql=56	ml=50	pr=5096	m=1420	p=83.1,68.9
Gaccept	q=5228	n=10837	ql=53	ml=50	pr=5096	m=1420	p=83.1,68.9
S	t=arn11055
Gturnin	q=5228	n=11055	m=1420	p=83.03,71.91
Gaccept	q=5229	n=11055	ql=53	ml=50	pr=5228	m=1420	p=83.03,71.91
S	t=arq5229
Gcollect	q=5229	i=13194	c=1	fk=n11075	oi=1	m=1422	p=37.12,57.18
S	t=arn10778	n=an133
Gaccept	q=5021	n=10778	ql=52	ml=50	m=1422	p=38.4,54.05
S	t=aro175894	n=an29
Gturnin	q=5021	b=175894	m=1422	p=38.8,55.3
Gaccept	q=5023	b=175894	ql=52	ml=50	pr=5021	m=1422	p=38.8,55.3
S	t=aro176361
Gturnin	q=5229	b=176361	m=1422	p=37.22,56.88
Gaccept	q=5230	b=176361	ql=53	ml=50	pr=5229	m=1422	p=37.22,56.88
S	t=arn11055
Gturnin	q=5230	n=11055	m=1422	p=26.41,59.14
Gaccept	q=5231	n=11055	ql=55	ml=50	pr=5230	m=1422	p=26.41,59.14
S	t=arq5231
Gcollect	q=5231	i=13195	c=1	fk=n11077	oi=1	m=1422	p=46.04,52.33
S	t=aro177289
Gturnin	q=5231	b=177289	m=1422	p=46.19,52.01
Gaccept	q=5232	b=177289	ql=55	ml=50	pr=5231	m=1422	p=46.19,52.01
S	t=aro175926	n=an68
Gturnin	q=5058	b=175926	m=1422	p=47.79,50.67
S	t=aro175925	n=an28
Gturnin	q=5059	b=175925	m=1422	p=48.16,49.64
S	t=ari12739	n=an28	w=!turnedin=5060
Gcollect	i=12739	c=1	m=1422	p=48.16,49.64
S	t=arq5060	w=onquest=5060
Gcollect	q=5060	i=12739	c=1	fk=n10836	oi=1	m=1422	w=0,1943,-1657
S	t=aro175924	n=an70_133_72
Gturnin	q=5060	b=175924	m=1422	p=47.37,49.66
S	t=arn4474	w=!turnedin=5232
Glevel	lv=53	xp=100000	farm=1	en=4474,4475,1785	m=1422	p=46.49,52.15
S	t=arq5098	n=an139
Gkill	q=5098	n=10904	c=1	kl=1	oi=3	m=1422	p=44.24,63.06
S	t=arn11055
Gturnin	q=5232	n=11055	m=1422	p=26.4,59.14
Gaccept	q=5233	n=11055	ql=55	ml=50	pr=5232	m=1422	p=26.4,59.14
S	t=arn11615
Gaccept	q=5901	n=11615	ql=55	ml=48	m=1422	p=26.68,59.59
S	t=arq5098	n=an139
Gkill	q=5098	n=10903	c=1	kl=1	oi=2	m=1422	p=42.28,66.05
S	t=arn4474	w=!turnedin=5233
Glevel	lv=58	farm=1	en=4474,4475,1785	m=1422	p=46.49,52.15
S	t=arq5233
Gcollect	q=5233	i=13197	c=1	fk=n11076	oi=1	m=1422	p=53.07,65.97
S	t=aro176393
Gturnin	q=5233	b=176393	m=1422	p=53.05,65.71
Gaccept	q=5234	b=176393	ql=55	ml=50	pr=5233	m=1422	p=53.05,65.71
S	t=arn10739
Gaccept	q=4984	n=10739	ql=54	ml=51	m=1422	p=53.73,64.66
S	t=artr3563	n=artn3563	w=!turnedin=5023|knows=3563
Gtrain	k=1
C4566			1458	w0,1788,57.5
C4567			1458	w0,1791.5,53.5
C4568			1458	w0,1813.5,56.5
Gbuy	i=17031	c=2	op=1
S	t=arn10781	n=an123
Gturnin	q=5023	n=10781	m=1458	p=67.62,44.16
Gaccept	q=5049	n=10781	ql=52	ml=50	pr=5023	m=1458	p=67.62,44.16
Gturnin	q=5049	n=8403	m=1458	p=67.62,44.16
Gaccept	q=5050	n=8403	ql=52	ml=50	pr=5048,5049	m=1458	p=67.62,44.16
S	t=arva	w=!turnedin=5234	via=1
Ggoto	r=20	m=1420	p=61.85,66.59
S	t=arn11055
Gturnin	q=5234	n=11055	m=1422	p=26.4,59.15
Gaccept	q=5235	n=11055	ql=58	ml=50	pr=5234	m=1422	p=26.4,59.15
S	t=arn10778	n=an133
Gturnin	q=5050	n=10778	m=1422	p=38.401,54.053
Gaccept	q=5051	n=10778	ql=54	ml=50	pr=5050	m=1422	p=38.401,54.053
S	t=arq5051
Gcollect	q=5051	i=12723	c=1	oi=1	m=1422	p=38,54.7
S	t=arn10778
Gturnin	q=5051	n=10778	m=1422	p=38.401,54.053
S	t=arq4984	n=an83
Gkill	q=4984	n=1817	c=8	kl=53	oi=1	m=1422	p=47.14,44.8	sp=w0,2079,-1583.5;0,2148.5,-1514.5;0,1947.5,-1513;0,2215,-1454;0,2314.5,-1556;0,1845,-1782.5;0,1977.5,-1288;0,1746.5,-1481.5
S	t=arn10739
Gturnin	q=4984	n=10739	m=1422	p=53.72,64.66
Gaccept	q=4985	n=10739	ql=56	ml=51	pr=4984	m=1422	p=53.72,64.66
S
Gabandon	q=4984
S	t=arq5235
Gcollect	q=5235	i=13196	c=1	fk=n11078	oi=1	m=1422	p=62.8,58.76
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=aro176392
Gturnin	q=5235	b=176392	m=1422	p=62.59,58.55
Gaccept	q=5236	b=176392	ql=58	ml=50	pr=5235	m=1422	p=62.59,58.55
S	t=arq4985
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	m=1422	w=0,1516.5,-1955	sp=w0,1516.5,-1955;0,1645,-1879.5;0,1810,-1829.5;0,1836.5,-2453;0,1904.5,-2040.5;0,1925,-2391;0,1982,-1880;0,2053,-1946.5
]==]}
LF.Guia{id="area/mage/horde/6-plaguelands",t="arz1423",min=58,max=60,f="Horde",c={"MAGE"},area=14,z=1423,d=[==[
S	t=arn1855
Gaccept	q=5542	n=1855	ql=56	ml=52	m=1422	p=67.33,24.23
Gaccept	q=5543	n=1855	ql=56	ml=52	m=1422	p=67.33,24.23
Gaccept	q=5544	n=1855	ql=56	ml=52	m=1422	p=67.33,24.23
S	t=arn10926
Gaccept	q=5149	n=10926	ql=55	ml=50	m=1423	w=0,1456.32,-3596.44
S	t=arq5149
Gcollect	q=5149	i=12885	c=1	oi=1	m=1423	p=33.62,78.7
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gkill	q=5542	n=8596	c=20	kl=53	oi=1	op=1
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	op=1
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	op=1
S	t=arn10926
Gturnin	q=5149	n=10926	m=1423	w=0,1456.32,-3596.44
Gaccept	q=5152	n=10926	ql=56	ml=50	pr=5149	m=1423	w=0,1456.32,-3596.44
Gaccept	q=5241	n=10926	ql=56	ml=50	pr=5149	cl=5211	m=1423	w=0,1456.32,-3596.44
S	t=arq5543	n=an6
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	m=1423	p=36.99,59.51	sp=w0,2041,-3733;0,1991,-3979.5;0,1808.5,-3901.5;0,1667.5,-3815;0,1850,-3547.5;0,2016.5,-3476;0,1720.5,-4130;0,1626,-3635
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gkill	q=5542	n=8596	c=20	kl=53	oi=1	op=1
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	op=1
S	t=arq5542	n=an6
Gkill	q=5542	n=8596	c=20	kl=53	oi=1	m=1423	p=38.04,59.29	sp=w0,1992,-3893;0,1870,-3940.5;0,2110,-3834;0,1729,-3901.5;0,1840,-4253;0,1563.5,-3930;0,1672,-3582.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	op=1
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	op=1
S	t=arq5542
Gkill	q=5542	n=8597	c=5	kl=55	oi=2	m=1423	p=66.48,53.08	sp=w0,2170,-5116.5;0,2078.5,-5189.5;0,2008.5,-5073;0,2222,-4938;0,1951,-5120.5;0,2072,-4895.5;0,2402,-5021.5;0,1944,-5289
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	op=1
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	op=1
S	t=arn16256
Gsethome	a=2268	n=16256	m=1423	w=0,2300.9,-5345.09
S	t=arn16131
Gaccept	q=9126	n=16131	ql=60	ml=55	m=1423	w=0,2289.73,-5337.32
S	t=arn16131	w=complete=9126
Gturnin	q=9126	n=16131	m=1423	w=0,2289.73,-5337.32
S	t=arn12636
Ggetfp	n=12636	a=2268	nd=68	lo=Light's Hope Chapel	m=1423	w=0,2328.48,-5290.72
S	t=arn11063
Gturnin	q=5241	n=11063	m=1423	w=0,2257.31,-5340.87
Gaccept	q=5211	n=11063	ql=55	ml=50	m=1423	w=0,2257.31,-5340.87
S	t=arn11038
Gaccept	q=5281	n=11038	ql=60	ml=55	m=1423	w=0,2151.72,-5264.51
Gaccept	q=6021	n=11038	ql=55	ml=50	m=1423	w=0,2151.72,-5264.51
S	t=arq5901	n=an89
Gcollect	q=5901	i=15043	c=100	fk=o177464	oi=1	m=1423	p=29.68,21.15	sp=w0,3134.5,-3492;0,3204,-3721.5;0,3243.5,-3361.5;0,2837.5,-3477;0,2963.5,-3288.5;0,3034,-3197;0,2809.5,-3295.5;0,2920,-3177.5
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	op=1
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gkill	q=5542	n=8596	c=20	kl=53	oi=1	op=1
Gkill	q=5542	n=8598	c=5	kl=57	oi=3	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	op=1
S	t=arn11140
Gturnin	q=5281	n=11140	m=1423	w=0,2929.07,-2744.69
S	t=arq5544
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	m=1423	w=0,2495.18,-4884.55	sp=w0,2393.5,-4987;0,2177,-4923.5;0,2400.5,-4541
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
S	t=arq5542	n=an6
Gkill	q=5542	n=8596	c=20	kl=53	oi=1	m=1423	p=38.04,59.29	sp=w0,1992,-3893;0,1870,-3940.5;0,2110,-3834;0,1729,-3901.5;0,1840,-4253;0,1563.5,-3930;0,1672,-3582.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
S	t=arq5542
Gkill	q=5542	n=8598	c=5	kl=57	oi=3	m=1423	p=19.75,29.32	sp=w0,2888,-3070;0,2848.5,-3389.5;0,3107,-2975.5;0,2718,-3391.5;0,3213.5,-2958.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
S	t=arq5543	n=an6
Gkill	q=5543	n=8600	c=30	kl=53	oi=1	m=1423	p=36.99,59.51	sp=w0,2041,-3733;0,1991,-3979.5;0,1808.5,-3901.5;0,1667.5,-3815;0,1850,-3547.5;0,2016.5,-3476;0,1720.5,-4130;0,1626,-3635
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
S	t=arq5544
Gcollect	q=5544	i=13853	c=15	fk=n8603	oi=1	m=1423	w=0,2495.18,-4884.55	sp=w0,2393.5,-4987;0,2177,-4923.5;0,2400.5,-4541
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
Gtalk	q=5211	n=11064	oi=1	op=1
S	t=arn1855
Gturnin	q=5542	n=1855	m=1423	w=0,2672.04,-2478.26
Gturnin	q=5543	n=1855	m=1423	w=0,2672.04,-2478.26
Gturnin	q=5544	n=1855	m=1423	w=0,2672.04,-2478.26
Gaccept	q=5742	n=1855	ql=56	ml=52	pa=5542,5543,5544	m=1423	w=0,2672.04,-2478.26
S	t=arq5742
Gtalk	q=5742	n=1855	oi=1	m=1423	w=0,2672.04,-2478.26	sp=w0,2672,-2478;0,2673,-2477
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn1855
Gturnin	q=5742	n=1855	m=1423	w=0,2672.04,-2478.26
Gaccept	q=5781	n=1855	ql=57	ml=52	pr=5742	m=1423	w=0,2672.04,-2478.26
S	t=arq6021	n=an36
Gcollect	q=6021	i=15785	c=1	fk=n12250	oi=1	m=1423	w=0,1609.43,-3248.63
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=aro177667	n=an25	w=level=>=54
Gaccept	q=6024	b=177667	ql=60	ml=54	m=1423	w=0,1600.31,-3241.3
S	t=arq5781	n=an27_135
Gcollect	q=5781	i=14613	c=1	fk=n11886	oi=1	m=1423	p=23.85,74.22
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn1855
Gturnin	q=5781	n=1855	m=1423	w=0,2672.04,-2478.26
Gaccept	q=5845	n=1855	ql=58	ml=52	pr=5781	m=1423	w=0,2672.04,-2478.26
S	t=arva	w=!turnedin=5236	via=1
Ggoto	r=20	m=1420	p=61.85,66.59
S	t=arn11055
Gturnin	q=5236	n=11055	m=1420	p=83.04,71.91
S	t=arn11615
Gturnin	q=5901	n=11615	m=1420	p=83.3,72.33
Gaccept	q=5902	n=11615	ql=55	ml=48	pr=5901	m=1420	p=83.3,72.33
S	t=arq5098	n=an139
Gkill	q=5098	n=10902	c=1	kl=1	oi=1	m=1422	p=40.15,71.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn10927
Gturnin	q=5152	n=10927	m=1422	p=49.2,78.6
Gaccept	q=5153	n=10927	ql=56	ml=50	pr=5152	m=1422	p=49.2,78.6
S	t=arq5153	n=an92
Gcollect	q=5153	i=12894	c=1	fk=o176145	oi=1	m=1422	p=49.6,76.8
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq5098	n=an139
Gkill	q=5098	n=10905	c=1	kl=1	oi=4	m=1422	p=46.73,71.14
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn10667	n=an63
Gturnin	q=5153	n=10667	m=1422	p=39.5,66.9
Gaccept	q=5154	n=10667	ql=56	ml=50	pr=5153	m=1422	p=39.5,66.9
S	t=arq5154	n=an35_106
Gcollect	q=5154	i=12900	c=1	fk=o176150	oi=1	m=1422	p=43.4,69.6	sp=w0,1374,-1448;0,1361,-1448.5;0,1385,-1455.5;0,1395,-1450.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn10667
Gturnin	q=5154	n=10667	m=1422	p=39.5,66.8
Gaccept	q=5210	n=10667	ql=56	ml=50	pr=5154	m=1422	p=39.5,66.8
S	t=arn16131	w=complete=9126
Gturnin	q=9126	n=16131	m=1423	w=0,2289.73,-5337.32
S	t=arn11063
Gturnin	q=5210	n=11063	m=1423	w=0,2257.31,-5340.87
Gaccept	q=5181	n=11063	ql=57	ml=50	pr=5210	m=1423	w=0,2257.31,-5340.87
Gaccept	q=5168	n=11063	ql=56	ml=50	pr=5210	m=1423	w=0,2257.31,-5340.87
S	t=arn11038
Gturnin	q=6021	n=11038	m=1423	w=0,2151.72,-5264.51
S	t=arq5845
Gcollect	q=5845	i=14625	c=1	fk=o177264	oi=1	m=1423	p=62.53,26.81
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq6024	n=an128
Gcollect	q=6024	i=15767	c=1	fk=n12248	oi=1	m=1423	p=61.96,11.11
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq5181
Gcollect	q=5181	i=12956	c=1	fk=o176208	oi=1	m=1423	p=44.34,41.18
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq5211	n=an80
Gtalk	q=5211	n=11064	oi=1	m=1423	p=53.43,56.51	sp=w0,2112.5,-4582.5;0,2020,-4481.5;0,1917,-4446.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq5181
Gcollect	q=5181	i=12957	c=1	fk=o176209	oi=2	m=1423	p=46.86,55.43
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=aro177675
Gturnin	q=6024	b=177675	m=1423	w=0,1576.2,-3270.77
S	t=arn1855
Gturnin	q=5845	n=1855	m=1423	w=0,2672.04,-2478.26
Gaccept	q=5846	n=1855	ql=58	ml=52	pr=5845	m=1423	w=0,2672.04,-2478.26
S	t=arq5168	n=an109_112
Gcollect	q=5168	i=12955	c=1	fk=o176207	oi=2	m=1422	p=63.8,57.2
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn11936
Gturnin	q=5846	n=11936	m=1422	p=65.7,75.4
S	t=arn10739
Gturnin	q=4985	n=10739	m=1422	p=53.7,64.7
Gaccept	q=4987	n=10739	ql=56	ml=51	pr=4985	m=1422	p=53.7,64.7
S	t=aro177491
Gturnin	q=5902	b=177491	m=1422	p=48.4,31.9
Gaccept	q=6390	b=177491	ql=55	ml=48	pr=5902	m=1422	p=48.4,31.9
S	t=arva	w=!onquest=6004|!turnedin=6004	via=1
Ggoto	r=20	m=1422	w=0,2279.05,-1750.53
S	t=arva	w=!onquest=6004|!turnedin=6004	via=1
Ggoto	r=20	m=1422	w=0,2495.49,-1733.76
S	t=arn11610
Gaccept	q=6004	n=11610	ql=56	ml=50	m=1422	p=51.9,28.2
S	t=arva	w=!complete=6004|onquest=6004|!turnedin=6004	via=1
Ggoto	r=20	m=1422	w=0,2495.49,-1733.76
S	t=arva	w=!complete=6004|onquest=6004|!turnedin=6004	via=1
Ggoto	r=20	m=1422	w=0,2279.05,-1750.53
S	t=arq6004
Gkill	q=6004	n=10605	c=2	kl=52	oi=1	m=1422	p=46.165,48.02	sp=w0,1896.5,-1616.5;0,1878.5,-1337.5;0,2081.5,-1809;0,1893,-1326;0,1871.5,-1315;0,1763,-1246
Gkill	q=6004	n=1831	c=2	kl=52	oi=2	m=1422	p=46.165,48.02	sp=w0,1894,-1618.5;0,2101.5,-1795.5;0,1863.5,-1347;0,2090,-1803.5;0,1871,-1333;0,1858,-1334.5;0,2088,-1829.5;0,2106.5,-1828
Gkill	q=6004	n=1826	c=2	kl=55	oi=3	m=1422	p=46.165,48.02	sp=w0,2214,-1777.5;0,2206,-1789;0,2290,-1852.5;0,2316,-1855;0,2287,-1888
Gkill	q=6004	n=1833	c=2	kl=54	oi=4	m=1422	p=46.165,48.02	sp=w0,2156.5,-1743;0,2174,-1726;0,2189.5,-1752;0,2184,-1764.5;0,2207,-1747.5;0,2206.5,-1766;0,2379.5,-1551.5;0,2380.5,-1606.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn11610
Gturnin	q=6004	n=11610	m=1422	p=51.92,28.058
Gaccept	q=6023	n=11610	ql=57	ml=50	pr=6004	m=1422	p=51.92,28.058
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2495.49,-1733.76
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2279.05,-1750.53
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2233.19,-1806.86
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2398.59,-1935
S	t=arq6023
Gkill	q=6023	n=11613	c=1	kl=56	oi=1	m=1422	p=57.8,36.2
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2398.59,-1935
S	t=arva	w=!complete=6023|onquest=6023|!turnedin=6023	via=1
Ggoto	r=20	m=1422	w=0,2643.69,-1918.23
S	t=arq6023	n=an103_52
Gkill	q=6023	n=11611	c=1	kl=57	oi=2	m=1422	p=55.1,23.5
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn11610
Gturnin	q=6023	n=11610	m=1422	p=51.9,28
Gaccept	q=6025	n=11610	ql=58	ml=50	pr=6023	m=1422	p=51.9,28
S	t=arq6025
Gcomplete	q=6025	oi=1	m=1422	p=45.7,18.8
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arq5168	n=an93_114
Gcollect	q=5168	i=12954	c=1	fk=o176206	oi=1	m=1422	p=42.5,18.9
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn1883
Glevel	lv=60	farm=1	en=1883	m=1422	p=45.135,13.36
Gkill	q=4985	n=1816	c=8	kl=55	oi=1	op=1
S	t=arn11610
Gturnin	q=6025	n=11610	m=1422	p=51.9,28
]==]}
