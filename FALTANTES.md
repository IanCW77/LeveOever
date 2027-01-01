# Qué falta o está mal en LeveOever

Versión 1.2.0. Hasta la 1.1.0 se llamaba Leveo Forever; de la 1.1.0 a la 1.1.1 solo cambiaron los nombres.

Límites de las misiones de zona añadidas en la 1.2.0:

- No se recomiendan misiones repetibles, JcJ, de banda, de mazmorra, de evento ni de profesión. Las de élite, solo si activas las de grupo.
- La base no siempre dice si una misión pide reputación o excluye a otra. Si el dador no la ofrece, el addon deja de proponerla hasta el nivel siguiente.
- 293 misiones no tienen posición conocida del dador o de la entrega y no aparecen.
- El juego no dice a los addons dónde está cada enemigo. La flecha usa puntos de aparición de la base y los sitios donde ya avanzaste. Consulta: 31 de diciembre de 2026. Juego: 1.60.1.71619. Las claves entre corchetes, como [F1], remiten a `FUENTES.md`.

**Nada se probó dentro del juego.** Todo lo que aquí dice «hecho» está probado en una simulación fuera del juego. Lo que tienes que mirar tú está en `PRUEBAS.md`.

## 1. Qué pasó con cada problema de la 1.0.0

El número es el del análisis de la 1.0.0, más abajo.

| N.º | Problema | Estado en la 1.1.0 |
|---|---|---|
| 1 | Planes de talentos imposibles | Hecho. Todos los planes pasan punto por punto contra el árbol del cliente |
| 2 | Talentos sin número o con el número de otro | Hecho |
| 3 | «Piedra hogar» | Hecho: «piedra de hogar» |
| 4 | Misiones repetibles que se vuelven a ofrecer | Hecho: el addon recuerda las que entregaste |
| 5 | Los tres cambios de la maqueta | Hecho |
| 6 | Próximos pasos que no te corresponden | Hecho |
| 7 | Modo de área sin ruta | Hecho para mago, del 21 al 60. Para las otras ocho clases: **no encontrado**, y el addon lo dice |
| 8 | Misiones de clase | Hecho en parte. Ver la sección 2 |
| 9 | Consejos solo en inglés | Hecho: 1 723 traducidos. Uno de los 1 724 era un código interno, no un consejo |
| 10 | Flecha en línea recta | Hecho: sigue los caminos si instalas las tres carpetas de caminos |
| 11 | Tres posadas sin registrar | Hecho. En la de Adarien, la zona está deducida por cercanía: **sin confirmar** |
| 12 | 77 misiones candidatas | Revisadas una a una. Ver la sección 3 |

## 2. Misiones de clase

**Añadidas** (dos fuentes [F2] [F18] [F19] [F20]):

- Paladín humano o enano: cadena de Aeonas (96438, 79939, 79940, 79945, 79946, 79963, 79970, 96449), segunda parte (81762, 81764, 81765, 81766, 81790, 81885, 82135, 96476) y cadena de Orthas (84318, 84319, 84330, 84332, 84414).
- Paladín no-muerto: 99187 y 93030.
- Mago: 82084. Druida: 81924. Chamán: 95753.
- Tauren de cualquier clase: 76156, 76160 y 76240.

**No añadidas**:

| Clase | Misiones | Motivo |
|---|---|---|
| Guerrero | 78132 a 78134, 84135, 84124 | Inicio o pasos no encontrados o sin confirmar |
| Sacerdote | 5659 | Sin inicio en la base |
| Sacerdote | 79731 | Empieza con un objeto que cae en Tuercespina. El addon te avisa si lo tienes |
| Chamán | 79365, 8411, 96243, 98517 | Falta quién la da o quién la recibe, o las fuentes no coinciden |
| Mago | 97286 | No da experiencia |
| Todas | Libros de clase, 7498 a 7506 | El libro sale en la mazmorra de La Masacre |
| Paladín | 81944 | La base no le da objetivos ni experiencia |

**Sin confirmar**: si un paladín no-muerto puede hacer la cadena de Orthas. Las fuentes no coinciden y el addon solo la muestra a la Alianza.

## 3. Misiones candidatas

- **Añadidas a la ruta**: 6024 (Hameya's Plea) y 95753.
- **Empiezan con un objeto que cae de un enemigo o de un cofre**: no hay paso fijo, porque pueden no salir. El addon conoce 112 objetos que inician misión y te avisa cuando uno llega a tus bolsas: entre las candidatas, 136, 770, 897, 927, 3513, 91746, 92707, 94926, 95328, 95935, 95936, 96876, 96877 y 98424. Las que siguen a 136 (138, 139 y 140) y a 927 (941) no tienen paso propio: las verás en tu diario.
- **Solo en la ruta de área de mago**: 90, 943 y 9126, porque Azeroth Pilot Reloaded las aprovecha allí.
- **Rechazadas**:

| Motivo | Misiones |
|---|---|
| Piden reputación | 1368, 1370, 1374, 92754, 92814, 92817 |
| Piden una profesión u objetos fabricados | 768, 2178, 6026, 92911, 95184, 95982, 96026 |
| Piden mazmorra, élites o grupo | 167, 168, 278, 280, 283, 2521, 9124, 9128, 92753, 96085, 98293 |
| Dan menos experiencia por distancia que la ruta actual | 161, 372, 424, 615, 670, 730, 741, 942, 1017, 1057, 1059, 1063, 3301, 6384 a 6386, 6392, 6421, 86667, 93963 |
| Cierran o sustituyen otra misión de la ruta | 995, 5601 |
| Nivel demasiado alto para el momento en que la ruta pasa por allí | 5381, 5581 |
| Tienen límite de tiempo o una espera desconocida | 812, 813, 5943 |
| No comprobé si compensan o faltaba un dato | 116 (qué vendedores tienen las bebidas), 147, 765, 6133 (24 enemigos en el extremo norte de las Tierras de la Peste del Este) |

## 4. Sin confirmar

- **¿Alcanzan las misiones para llegar a 60?** Las de la ruta suman entre 3,24 y 3,30 millones de experiencia. Llegar a 60 pide 4 084 700, según dos guías [F15]. El resto tendría que salir de matar enemigos y explorar. En la simulación, el nivel sigue el que marca cada guía, no la experiencia real: las rutas de la Horda terminan en 59 y las de la Alianza en 60.
- **Rendimiento del área de mago**: nadie ha publicado una medición con los cambios de diciembre [F8] [F16] [F17]. En la simulación, el recorrido llega al final sin atascos, pero deja sin hacer unas 25 de las 191 misiones de área de la Alianza y 14 de las 92 de la Horda.
- **22 casos en que las fuentes no coinciden** sobre qué raza o clase puede tomar una misión. El addon sigue a Polestar. La lista está más abajo.
- **Mejor rama de guerrero**: el addon recomienda Armas y una guía recomienda Furia [F13].
- **Traducción**: es mía y no la revisó otra persona. Unos 700 personajes y objetos nuevos de Forever no tienen nombre en español en las fuentes, así que salen en inglés hasta que los veas en el juego.
- **Bastión Faucenegra** (Blackmaw Hold), un paso de la ruta de área de mago: solo encontré la zona, no la entrada exacta.
- **Druida**: algunos jugadores dicen que el avatar de la misión 81924 no siempre aparece.

## 5. No encontrado

- Una medición comprobable de qué guía sube más rápido. Todas las velocidades publicadas son del propio autor.
- Rutas de área comprobadas para clases que no sean mago.
- Los textos de las guías de pago y de las que piden cuenta.

---

# Análisis de la versión 1.0.0

Este es el informe original de la etapa 1, sin cambios. Consulta: 31 de diciembre de 2026. Juego: 1.60.1.71619. Las claves entre corchetes, como [F1], remiten a `FUENTES.md`.

Todo sale de comparar los archivos del addon con datos del cliente, con otras rutas y con guías. **Nada se probó dentro del juego** y el addon todavía no se modificó.

## 1. Comprobado: está mal

| N.º | Problema | Qué provoca | Fuentes |
|---|---|---|---|
| 1 | Tres planes de talentos son imposibles en el orden escrito. **Paladín Reprensión**: pide Unsealed Wrath (punto 31) antes que Repentance (32), que es su requisito. **Paladín Protección**: pide Swift Judgement (16) antes que Templar's Bulwark (17). **Pícaro Asesinato**: pide Mutilate (31) y nunca toma Venom, su requisito | El juego no deja poner ese punto | [F1] [F12] |
| 2 | 30 talentos no tienen número: 9 de paladín, 8 de druida, 8 de pícaro, 2 de mago, 2 de chamán y 1 de sacerdote. Otros 12, más o menos, llevan el número de otro talento | En un cliente en español el addon solo puede reconocerlos por su posición en el árbol | [F1] |
| 3 | El addon dice «piedra hogar». El objeto se llama «Piedra de hogar» en esES y en esMX | Nombre distinto al del juego | [F1] |
| 4 | Hay misiones repetibles que el juego no marca como completadas (por ejemplo 1442, 1655, 95042, 94616, 822, 841, 7725, 7726 y 7738) | Tras volver a entrar, el addon puede ofrecerlas otra vez. Lo deduje leyendo el código | [F1] [F2] |
| 5 | La ventana de talentos tapa el panel, los títulos largos se cortan y el aviso de fijar la piedra queda escondido | Son los tres cambios que ya aprobaste en la maqueta | Maqueta |
| 6 | La vista de próximos pasos no comprueba si el paso te corresponde | Puede anunciar pasos que luego se saltan | Código del addon |

## 2. Comprobado: falta

| N.º | Qué falta | Detalle | Fuentes |
|---|---|---|---|
| 7 | **Modo de área sin ruta** | «Área» solo mide tu experiencia por hora. APR tiene 17 rutas de área para mago (10 Alianza, 7 Horda), con licencia que permite usarlas. Para las demás clases: **no encontrado** | [F3] |
| 8 | **Misiones de clase** | Ver la sección 3 | [F2] [F7] |
| 9 | **1 724 consejos solo en inglés**, unas 35 500 palabras | Casi todos son de 30 a 60. Las traducciones de Polestar los tienen vacíos, así que hay que traducirlos | [F2] |
| 10 | **La flecha va en línea recta** | Polestar tiene un addon aparte, Polestar_Nav, con mapas de caminos de los dos continentes. Es GPL-3.0 y ocupa unos 31 MB | [F2] |
| 11 | **Tres posadas sin registrar**: Adarien (Shen'dralas 42.4, 69.7), Ortak Lomgok (Mount Hyjal 12.9, 52.8) y Caitir Flinthew (Mount Hyjal 15.7, 50.4) | Si fijas la piedra ahí, el addon no la tiene en cuenta al calcular el viaje | [F2] |
| 12 | **Misiones normales** que usan al menos dos de las otras cuatro rutas y el addon no | 77 candidatas en el anexo. Suman unos 117 000 puntos de experiencia para la Alianza y 109 000 para la Horda | [F2] [F3] [F4] [F5] [F6] |

## 3. Misiones de clase que el addon no incluye

Antes del nivel 58, sin contar las repetibles ni «The Hunter's Path», que solo te manda a hablar con el instructor.

| Clase | Misiones (ID) | Nivel mínimo |
|---|---|---|
| Paladín humano o enano | Cadena de Aeonas: 79939, 79940, 79945, 79946, 79963, 79970, 96438, 96449 | 35 |
| Paladín humano o enano | Segunda parte: 81762, 81764, 81765, 81766, 81790, 81885, 81944, 82135, 96476 | 44–45 |
| Paladín | Cadena de Orthas: 84318, 84330, 84332, 84414 | 54 |
| Paladín no-muerto | 99187 The Reliquary of Tyr | 50 |
| Chamán | 95753 Challenge of the Desert Wolf; Horda: 79365 With Wind Beneath Your Wings y 8411 Mastering the Elements | 30–50 |
| Chamán | 96243 Call of Earth (enano) y 98517 Call of Fire (Skyborne de la Horda). Polestar las menciona en notas; la base no tiene quién cierra la primera ni quién da la segunda | 4 y 10 |
| Guerrero | 78132, 78133 y 78134, equipo Dragonslayer; 84124 (sin inicio en la base) y 84135 | 15 y 55 |
| Mago | 97286 Research Access y 82084 A Lesson in Literacy | 1 y 42 |
| Druida | 81924 Wisdom of the Guardians | 40 |
| Sacerdote | 79731 The Troll Scroll; 5659 Touch of Weakness, sin inicio en la base | 1 y 10 |
| Las nueve clases | Libros de clase, uno por clase: 7498 a 7506 | 54 |

La base no dice qué recompensa dan las cadenas de paladín. Varias pasan por mazmorras. Hay que comprobar cuáles valen la pena para subir de nivel antes de añadirlas.

## 4. Comprobado: está bien

- **Coordenadas**: comparé 4 976 puntos de coger o entregar misión con APR. Solo 76 difieren en más de 60 yardas, y varios son la misma misión dada por otro personaje.
- **Vuelos**: los 65 puntos del addon coinciden con el cliente. No falta ninguno útil para leveo.
- **Posadas**: las 52 del addon están en su sitio.
- **Rutas**: de las misiones que usan Classic WoW Forever y WarcraftMaps, solo 8 títulos de la Alianza y 10 de la Horda aparecen en las dos y faltan en el addon.
- **Piedra de hogar**: 52 pasos dicen dónde fijarla. El uso no va en pasos fijos: el addon compara el viaje normal con usar la piedra y avisa si ahorra tiempo.
- **Forma felina**: resuelto. **Se gana con misión** a nivel 20 (The Great Cat Spirit) y el addon ya la incluye.
- **Base del addon**: Polestar no ha publicado cambios desde la copia que usa el addon (29 de diciembre).
- **Política de addons de Blizzard**: el addon es gratuito, con código visible, sin anuncios ni donaciones, y la piedra solo se usa con tu clic.

## 5. Sin confirmar

- **¿Alcanzan las misiones para llegar a 60?** Las de la ruta suman entre 3,24 y 3,30 millones de experiencia, contando opcionales y de grupo. Llegar a 60 pide 4 084 700, según dos guías. El resto, cerca de un 20 %, tendría que salir de matar enemigos y explorar.
- **22 casos en que las fuentes no coinciden** sobre qué raza o clase puede tomar una misión: túnicas de mago (1919, 1921, 1938, 1940, 1941, 1942, 1959, 1960, 1962), abisario de brujo orco y trol (1471, 1473), Curing the Sick (6124), cazador Skyborne de la Horda (94013, 94050, 94978, 94979) y 97946. Polestar las deja a propósito y explica por qué. Solo se resuelve en el juego.
- **10 misiones con nivel mínimo en el addon pero sin ese dato en la base**: 94961, 95120, 95261, 95294, 95312, 95321, 95383, 95792, 95934 y 96063.
- **Shred (Triturar)**: una guía dice que las notas del 15 de octubre lo pasaron a nivel 20. Otras no coinciden en si lo da la misión o el instructor.
- **Límite de objetivos en área**: en el foro, durante la beta, unos jugadores decían que el daño de área baja a partir del quinto enemigo y otros lo negaban. No encontré un texto de Blizzard. [F16]
- **Daño de área del mago**: Blizzard sí confirmó el 1 de diciembre que Fingers of Frost se tira una vez por oleada de Blizzard, y que los enemigos del mundo hacen un 20 % más de daño. Una guía añade que también se debilitaron la ralentización de Blizzard y Cone of Cold. No hay una medición de cuánto rinde hoy. [F8] [F17]
- **Mejor plan de talentos**: comparé el plan recomendado de cada clase con WoW4Ever News, que dice seguir a Icy Veins (no se pudo abrir). La rama coincide en ocho clases. En guerrero no: el addon recomienda Armas y la guía Furia. El reparto de los 51 puntos difiere en las nueve. Ninguno publica una medición, así que no elegí uno. Esa guía pone Repentance en el nivel 33 y Unsealed Wrath en el 40, lo que apoya el error n.º 1. [F13]

## 6. No encontrado

- Una medición comprobable de qué guía sube más rápido. Todas las velocidades publicadas son del propio autor.
- Rutas de área probadas para clases que no sean mago.
- Los textos de las guías de pago y las que piden cuenta.

## Anexo: misiones candidatas

Las emparejé por título en dos de las fuentes, así que hay que revisarlas una a una. «Mín.» es el nivel mínimo.

| ID | Misión | Nivel | Mín. | Facción | Experiencia | La usan |
|---|---|---|---|---|---|---|
| 136 | Captain Sander's Hidden Treasure | 16 | 10 | Ambas | 575 | Classic WoW Forever, WarcraftMaps |
| 138 | Captain Sander's Hidden Treasure | 16 | 10 | Ambas | 575 | Classic WoW Forever, WarcraftMaps |
| 139 | Captain Sander's Hidden Treasure | 16 | 10 | Ambas | 575 | Classic WoW Forever, WarcraftMaps |
| 140 | Captain Sander's Hidden Treasure | 16 | 10 | Ambas | 1 150 | Classic WoW Forever, WarcraftMaps |
| 1370 | Stealing Supplies | 35 | 30 | Ambas | 1 350 | APR, Classic WoW Forever |
| 92754 | A New Need for Shadow Protection | 35 | 30 | Ambas | 2 050 | Classic WoW Forever, WarcraftMaps |
| 92814 | I Need a Tailor | 35 | 30 | Ambas | 2 050 | Classic WoW Forever, WarcraftMaps |
| 92817 | Leather Technique | 35 | 30 | Ambas | 2 050 | Classic WoW Forever, WarcraftMaps |
| 1374 | Khan Jehn | 37 | 30 | Ambas | 2 850 | APR, Classic WoW Forever |
| 95982 | Not My Circus | 38 | 36 | Ambas | 2 850 | APR, Classic WoW Forever, WarcraftMaps |
| 5943 | Gizelton Caravan | 38 | 32 | Ambas | 2 850 | Classic WoW Forever, WarcraftMaps |
| 670 | Sunken Treasure | 40 | 35 | Ambas | 3 150 | Classic WoW Forever, WarcraftMaps |
| 615 | The Captain's Cutlass | 51 | 35 | Ambas | 490 | APR, Classic WoW Forever |
| 2521 | To Serve Kum'isha | 55 | 45 | Ambas | 8 450 | APR, Classic WoW Forever |
| 5601 | Sister Pamela | 55 | 50 | Ambas | 550 | APR, Classic WoW Forever |
| 6026 | That's Asking A Lot | 58 | 54 | Ambas | 6 200 | APR, WarcraftMaps |
| 6024 | Hameya's Plea | 60 | 54 | Ambas | 6 600 | APR, Classic WoW Forever, WarcraftMaps |
| 9124 | Cryptstalker Armor Doesn't Make Itself... | 60 | 55 | Ambas | 6 600 | APR, Classic WoW Forever |
| 9126 | Bonescythe Digs | 60 | 55 | Ambas | 6 600 | APR, Classic WoW Forever, WarcraftMaps |
| 9128 | The Elemental Equation | 60 | 55 | Ambas | 6 600 | APR, Classic WoW Forever, WarcraftMaps |
| 147 | Manhunt | 10 | 7 | Alianza | 850 | APR, RestedXP, WarcraftMaps |
| 6392 | Return to Brock | 10 | 10 | Alianza | 1 050 | APR, RestedXP |
| 86667 | Snowbound | 10 | 10 | Alianza | 420 | APR, RestedXP, WarcraftMaps |
| 927 | The Moss-twined Heart | 12 | 5 | Alianza | 460 | APR, RestedXP, WarcraftMaps |
| 941 | Planting the Heart | 12 | 9 | Alianza | 900 | APR, RestedXP, WarcraftMaps |
| 2178 | Easy Strider Living | 12 | 9 | Alianza | 900 | APR, RestedXP |
| 91746 | Elmpaw's Head | 12 | 7 | Alianza | 900 | APR, RestedXP, WarcraftMaps |
| 93963 | Exploring the Alliance | 13 | 7 | Alianza | 1 150 | APR, RestedXP |
| 730 | Trouble In Darkshore? | 14 | 14 | Alianza | 490 | APR, RestedXP |
| 116 | Dry Times | 15 | 12 | Alianza | 1 050 | RestedXP, WarcraftMaps |
| 92911 | Harvesting the Harvesters | 15 | 8 | Alianza | 1 050 | Classic WoW Forever, WarcraftMaps |
| 168 | Collecting Memories | 18 | 14 | Alianza | 1 350 | APR, RestedXP |
| 92753 | Destruction in Deadmines | 18 | 9 | Alianza | 2 700 | Classic WoW Forever, WarcraftMaps |
| 161 | A Dark Threat Looms | 18 | 16 | Alianza | 1 350 | Classic WoW Forever, WarcraftMaps |
| 280 | A Dark Threat Looms | 18 | 16 | Alianza | 675 | Classic WoW Forever, WarcraftMaps |
| 167 | Oh Brother... | 20 | 15 | Alianza | 1 550 | APR, RestedXP |
| 741 | The Absent Minded Prospector | 20 | 15 | Alianza | 1 150 | APR, Classic WoW Forever, RestedXP, WarcraftMaps |
| 942 | The Absent Minded Prospector | 20 | 15 | Alianza | 1 550 | APR, Classic WoW Forever, RestedXP, WarcraftMaps |
| 995 | Escape Through Stealth | 20 | 10 | Alianza | 775 | APR, RestedXP |
| 283 | A Dark Threat Looms | 20 | 16 | Alianza | 1 950 | Classic WoW Forever, WarcraftMaps |
| 943 | The Absent Minded Prospector | 24 | 15 | Alianza | 2 400 | APR, Classic WoW Forever, WarcraftMaps |
| 90 | Seasoned Wolf Kabobs | 25 | 18 | Alianza | 2 000 | APR, Classic WoW Forever, WarcraftMaps |
| 1017 | Mage Summoner | 25 | 20 | Alianza | 2 550 | APR, WarcraftMaps |
| 1057 | Reclaiming the Charred Vale | 27 | 20 | Alianza | 2 200 | APR, Classic WoW Forever |
| 1059 | Reclaiming the Charred Vale | 27 | 20 | Alianza | 2 200 | APR, Classic WoW Forever |
| 98293 | Forced Disarmament | 30 | 22 | Alianza | 2 450 | APR, WarcraftMaps |
| 95184 | The Sharpest of Blades | 38 | 36 | Alianza | 2 850 | APR, Classic WoW Forever, WarcraftMaps |
| 96085 | Upstream Contamination | 42 | 36 | Alianza | 4 300 | APR, WarcraftMaps |
| 95935 | Hail the Dragonslayer | 43 | 36 | Alianza | 4 450 | APR, WarcraftMaps |
| 94926 | Drop the Hammer | 45 | 38 | Alianza | 4 850 | APR, WarcraftMaps |
| 768 | Gathering Leather | 8 | 4 | Horda | 875 | APR, RestedXP |
| 96876 | Ukor's Lost Pack | 8 | 5 | Horda | 875 | APR, RestedXP, WarcraftMaps |
| 812 | Need for a Cure | 9 | 7 | Horda | 975 | APR, RestedXP, WarcraftMaps |
| 6384 | Ride to Orgrimmar | 10 | 10 | Horda | 420 | APR, Classic WoW Forever, RestedXP |
| 6386 | Return to the Crossroads | 10 | 10 | Horda | 1 050 | APR, RestedXP |
| 76156 | Stalk With The Earthmother | 10 | 4 | Horda | 625 | APR, RestedXP |
| 98424 | Fizsprocket's Notes | 10 | 5 | Horda | 850 | APR, RestedXP, WarcraftMaps |
| 76160 | Stalk With The Earthmother | 11 | 4 | Horda | 650 | APR, RestedXP |
| 76240 | Stalk With The Earthmother | 11 | 4 | Horda | 875 | APR, RestedXP |
| 372 | At War With The Scarlet Crusade | 12 | 5 | Horda | 900 | APR, RestedXP, WarcraftMaps |
| 765 | Supervisor Fizsprocket | 12 | 5 | Horda | 900 | APR, RestedXP, WarcraftMaps |
| 770 | The Demon Scarred Cloak | 12 | 6 | Horda | 900 | APR, RestedXP, WarcraftMaps |
| 96877 | Halikor's Hoof | 12 | 6 | Horda | 1 150 | APR, RestedXP |
| 95328 | Whispering Horror Residue | 13 | 7 | Horda | 900 | APR, RestedXP |
| 424 | Arugal's Folly | 15 | 9 | Horda | 1 050 | APR, RestedXP, WarcraftMaps |
| 3301 | Mura Runetotem | 15 | 10 | Horda | 1 050 | APR, Classic WoW Forever, RestedXP |
| 1063 | The Elder Crone | 18 | 13 | Horda | 675 | APR, RestedXP |
| 6421 | Boulderslide Ravine | 18 | 14 | Horda | 1 350 | APR, Classic WoW Forever, WarcraftMaps |
| 897 | The Harvester | 24 | 10 | Horda | 2 400 | APR, WarcraftMaps |
| 3513 | The Runed Scroll | 25 | 15 | Horda | 2 550 | APR, RestedXP, WarcraftMaps |
| 1368 | Gelkis Alliance | 33 | 30 | Horda | 650 | APR, Classic WoW Forever, WarcraftMaps |
| 92707 | The Giant in the Den | 33 | 30 | Horda | 3 300 | APR, WarcraftMaps |
| 5381 | Hand of Iruxos | 38 | 32 | Horda | 2 850 | APR, WarcraftMaps |
| 5581 | Portals of the Legion | 38 | 32 | Horda | 3 550 | APR, WarcraftMaps |
| 96026 | Step Two: More Rock | 41 | 38 | Horda | 2 450 | Classic WoW Forever, WarcraftMaps |
| 95936 | Hail the Dragonslayer | 43 | 36 | Horda | 4 450 | APR, WarcraftMaps |
| 6133 | The Ranger Lord's Behest | 60 | 54 | Horda | 6 600 | APR, Classic WoW Forever, WarcraftMaps |
