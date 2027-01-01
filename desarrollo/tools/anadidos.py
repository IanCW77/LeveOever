# Escribe Datos/Anadidos.lua (misiones de clase nuevas, objetos que inician misión y sus nombres) y mete en las rutas los pasos nuevos.
#   python3 -I anadidos.py <carpeta del repositorio polestar> [carpeta del addon]
# Todos los datos salen de forever-db (GPL-3.0). Lo que falta ahí (algunas posiciones y pasos) se comprobó en las páginas anotadas en FUENTES.md.
import sys,os,re
AQUI=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,AQUI); import base
POL=sys.argv[1].rstrip('/'); ADD=(sys.argv[2] if len(sys.argv)>2 else AQUI+'/../../addon/LeveOever').rstrip('/')
B=base.Base(POL+'/forever-db')
T={}   # clave -> (inglés, español)
def t(k,en,es=None): T[k]=(en,es if es is not None else en); return k
G=[]   # guías
def guia(cab,pasos): G.append((cab,pasos))
def g(tipo,**k):
    k={('b' if a=='o' else a):v for a,v in k.items() if v is not None}
    return 'G'+tipo+''.join('\t%s=%s'%(a,v) for a,v in k.items())
def s(tit=None,nota=None,w=None,on=None): return 'S'+''.join('\t%s=%s'%(a,v) for a,v in(('t',tit),('n',nota),('on',on),('w',w)) if v)
def sitios(clase,i,c=None,n=8):
    v=[p for p in B.sitios(clase,i) if c is None or p[0]==c]
    paso=max(1,len(v)//n); v=v[::paso][:n]
    return 'w'+';'.join('%d,%g,%g'%p for p in v)

######## Paladín: Hombreras de vindicación (Alianza, 35+)
K=dict(m=1453,p='48.5,49.1')
guia('id="class/paladin/pauldrons-of-vindication",t="pv0",min=37,max=44,f="Alliance",c={"PALADIN"},z=1453,rel=3,why="pv0w"',[
 s('kat',t('pv1',"She waits in Stormwind's cathedral. This chain opens after the cloak chain. Its last part is inside the Scarlet Monastery Cathedral: you need a group and the Scarlet Key.",
   "Está en la catedral de Ventormenta. Esta cadena se abre al terminar la de la capa. Su última parte está dentro de la Catedral del Monasterio Escarlata: necesitas grupo y la Llave Escarlata.")),
 g('accept',q=96438,n=5492,ql=40,ml=35,pr=78093,**K),
 s(t('pv2','{object:423703}'),t('pv3','The hammer lies in the Mannoroc Coven, in the south of {zone:1443}, among level 38-39 Burning Blade demonists.','El martillo está en el Aquelarre Mannoroc, al sur de {zone:1443}, entre brujos Filo Ardiente de nivel 38 a 39.')),
 g('level',lv=37),g('turnin',q=96438,o=423703,m=1443,p='52.7,84.8'),g('accept',q=79939,o=423703,ql=40,ml=35,pr=96438,m=1443,p='52.7,84.8'),
 s(t('pv4','{npc:4668}'),t('pv5','The Torn Letter is a rare drop, so this can take a while.','La carta rota cae pocas veces: esto puede tardar.')),
 g('collect',q=79939,i=216956,fk='n4668',c=1,kl=38,m=1443,w='1,-2003,1918',sp=sitios('npc',4668,1)),
 s('kat'),g('turnin',q=79939,n=5492,**K),g('accept',q=79940,n=5492,ql=40,ml=35,pr=79939,**K),g('turnin',q=79940,n=5492,**K),
 s(t('pv6','{npc:3179}'),t('pv7','He is the fishing trainer of Menethil Harbor, in {zone:1437}. The quest does not point you to him.','Es el instructor de pesca del Puerto de Menethil, en {zone:1437}. La misión no te dice que vayas con él.')),
 g('accept',q=96449,n=3179,ql=40,ml=35,pr=79940,m=1437,p='8.1,58.6'),
 s(t('pv8',"Newman's Landing"),t('pv9',"Use the Old Dinghy near the docks. It takes you to Newman's Landing.\nCareful: when you search the body, a level 40 elite assassin attacks you. Arrive with full health and mana.",
   'Usa el bote viejo que hay cerca de los muelles: te lleva a la costa donde está el cuerpo.\nCuidado: al registrar el cuerpo te ataca una asesina élite de nivel 40. Llega con la vida y el maná llenos.')),
 g('goto',r=15,tt=t('pv10','the Old Dinghy','el bote viejo'),m=1437,p='9.7,62.2'),g('turnin',q=96449,n=217957,m=1426,p='11.4,75.7'),
 s(t('pv11','{npc:218908}'),t('pv12','She drops the Orders from the Grand Crusader: right-click them to start the next quest.','Suelta las órdenes del Gran Cruzado: haz clic derecho en ellas para empezar la misión siguiente.')),
 g('kill',n=218908,kl=40,g='e40',op=1,m=1426,p='11.4,75.7'),g('accept',q=79945,i=215468,ql=40,ml=35,pr=96449),
 s('kat'),g('turnin',q=79945,n=5492,**K),g('accept',q=79946,n=5492,g='d',ql=40,ml=35,pr=79945,**K),
 s(t('pv13','{npc:217996}'),t('pv14','He is in the Cathedral wing, in the room behind High Inquisitor Whitemane. Heal him to finish the quest.','Está en el ala de la Catedral, en la sala detrás de la Alta Inquisidora Melenablanca. Cúralo para completar la misión.')),
 g('turnin',q=79946,n=217996,g='d',m=1420,p='82.6,33.8'),g('accept',q=79963,n=217996,g='d',ql=40,ml=35,pr=79946,m=1420,p='82.6,33.8'),
 g('turnin',q=79963,n=217996,g='d',m=1420,p='82.6,33.8'),g('accept',q=79970,n=217996,g='d',ql=40,ml=35,pr=79963,m=1420,p='82.6,33.8'),
 s(t('pv15','{npc:218160}'),t('pv16','He meets you beside Katherine in the cathedral and gives you the shoulders.','Te espera junto a Katherine en la catedral y te da las hombreras.')),
 g('turnin',q=79970,n=218160,m=1453,p='48.6,49.1')])
t('kat','{npc:5492}'); t('pv0','Pauldrons of Vindication','Hombreras de vindicación')
t('pv0w','Plate shoulders with 10 Strength, 10 Stamina and 0.7% critical strike. You also get six quests worth 2,350 XP each.','Hombreras de placas con 10 de fuerza, 10 de aguante y 0.7 % de golpe crítico. Además, seis misiones de 2 350 de experiencia cada una.')

######## Paladín: Whisper (Alianza, 45+)
A=dict(m=1448,p='45.1,52.1'); R=dict(m=1448,p='44.7,52')
guia('id="class/paladin/whisper",t="wh0",min=47,max=56,f="Alliance",c={"PALADIN"},z=1453,rel=3,why="wh0w"',[
 s(t('wh1','{npc:218160}'),t('wh2','This chain opens after the shoulders. The two of them stand side by side.','Esta cadena se abre después de las hombreras. Los dos están uno al lado del otro.')),
 g('accept',q=81762,n=218160,ql=50,ml=45,pr=79970,m=1453,p='48.6,49.1'),g('turnin',q=81762,n=5492,**K),g('accept',q=81764,n=5492,ql=50,ml=45,pr=81762,**K),
 s(t('wh3','{npc:221575}'),t('wh4',"He is in the Theramore inn. Careful: the meeting is a trap and you have to fight him. Loot the Bloody Missive from his body. If you miss it, Bartender Lillian sells it in the same inn.",
   'Está en la posada de Theramore. Cuidado: la cita es una trampa y tienes que pelear con él. Saquea de su cuerpo la carta ensangrentada. Si no la consigues, Lillian la vende en la misma posada.')),
 g('turnin',q=81764,n=221575,m=1445,p='66.5,45.4'),g('accept',q=81765,n=221575,ql=50,ml=45,pr=81764,m=1445,p='66.5,45.4'),g('turnin',q=81765,n=6272,m=1445,p='66.6,45.2'),
 g('accept',q=81766,i=219930,ql=50,ml=45,pr=81764,m=1445,p='66.6,45.2'),
 s('kat'),g('turnin',q=81766,n=5492,**K),g('accept',q=96476,n=5492,ql=53,ml=45,pr=81766,**K),
 s(t('wh5','{npc:221587}'),t('wh6','First search the Silver Hand Charger at the Emerald Sanctuary, in the south of {zone:1448}. Then ride north to Bloodvenom Falls and climb the rope.','Primero registra el destrero de la Mano de Plata en el Santuario Esmeralda, al sur de {zone:1448}. Luego sube al norte, a las Cascadas del Veneno, y trepa por la cuerda.')),
 g('level',lv=50),g('talk',q=96476,n=221832,oi=1,m=1448,p='51.1,81.8'),g('complete',q=96476,m=1448,p='43.1,57.1'),g('turnin',q=96476,n=221587,**A),
 s(t('wh7','{npc:221636}'),t('wh8','He asks for four materials. None of them drops before you take this quest. Two are inside dungeons: Maraudon and Blackrock Depths.','Te pide cuatro materiales. Ninguno cae antes de tomar esta misión. Dos están en mazmorras: Maraudon y las Profundidades de Roca Negra.')),
 g('accept',q=81790,n=221636,g='d',ql=53,ml=45,pr=96476,**R),
 s(t('wh9','{npc:7136}'),t('wh10','Three cores from the elite infernals of level 52-54 in northern {zone:1448}: bring help.','Tres núcleos de los infernales élite de nivel 52 a 54 del norte de {zone:1448}: lleva ayuda.')),
 g('collect',q=81790,i=220166,fk='n7136',c=3,oi=1,g='e54',m=1448,p='42.8,40.3',sp=sitios('npc',7136,1)),
 s(t('wh11','{npc:214529}'),t('wh12','Talk to him for the Symbol of Faith. He stands in the mountains between {zone:1424} and {zone:1416}.','Habla con él para conseguir el símbolo de fe. Está en las montañas, entre {zone:1424} y {zone:1416}.')),
 g('collect',q=81790,i=220169,fk='n214529',c=1,oi=4,m=1416,p='67,75.8'),
 s(t('wh13','Maraudon and Blackrock Depths','Maraudon y Profundidades de Roca Negra'),t('wh14',"The Shimmering Grave Dust is in the grave mound at Zaetar's grave, in the last part of Maraudon. The Triple-Brewed Molten Lager is sold by Plugger Spazzring at the bar of Blackrock Depths.",
   'El polvo de tumba está en el montículo de la tumba de Zaetar, en la última parte de Maraudon. La cerveza la vende Plugger Aropatoso en el bar de las Profundidades de Roca Negra.')),
 g('collect',q=81790,i=220167,c=1,oi=2,g='d'),g('collect',q=81790,i=220168,c=1,oi=3,g='d'),
 s('wh5'),g('turnin',q=81790,n=221636,**R),g('accept',q=81885,n=221587,ql=53,ml=45,pr=81790,**A),g('talk',q=81885,n=221636,**R),g('turnin',q=81885,n=221587,**A),g('accept',q=82135,n=221587,ql=53,ml=44,pr=81885,**A),
 s('kat'),g('turnin',q=82135,n=5492,**K)])
t('wh0','Whisper'); t('wh0w','A two-hand mace with 45.7 damage per second and 23 Strength. The first five quests need no dungeon and give about 21,500 XP.','Una maza de dos manos con 45.7 de daño por segundo y 23 de fuerza. Las cinco primeras misiones no piden mazmorra y dan unos 21 500 de experiencia.')

######## Paladín: Orthas (Alianza, 54+)
O=dict(m=1423,p='53.5,58.5'); E=dict(m=1423,p='23.1,73.5')
guia('id="class/paladin/hammer-of-the-fallen-thane",t="or0",min=55,max=60,f="Alliance",c={"PALADIN"},z=1423,rel=2,why="or0w"',[
 s(t('or1','{npc:228620}'),t('or2','Kill Slack-Jawed Ghouls north of Darrowshire. The ghost of Orthas appears near {area:2264} and gives you the quest. There is no exclamation mark to lead you there.',
   'Mata necrófagos de mandíbula floja al norte de Darrowshire. El fantasma de Orthas aparece cerca de {area:2264} y te da la misión. No hay ningún signo de exclamación que te lleve hasta él.')),
 g('level',lv=55),g('accept',q=84318,n=228619,ql=57,ml=54,**O),g('kill',n=228620,kl=56,op=1,m=1423,w='0,1575.5,-3612.5',sp=sitios('npc',228620,0)),
 s(t('or3','Ornate Warhammer','Martillo de guerra ornamentado'),t('or4','The hammer is upstairs in a house in {area:2264}. Careful: Fallen Heroes (58-59, elite) walk through the town.','El martillo está en el piso de arriba de una casa de {area:2264}. Cuidado: hay Héroes caídos élite de nivel 58 a 59 en el pueblo.')),
 g('collect',q=84318,i=227686,c=1,m=1423,p='53.5,58.6'),g('turnin',q=84318,n=228619,**O),g('accept',q=84319,n=228619,ql=58,ml=54,pr=84318,**O),
 s(t('or5','Plaguewood','Bosque de la Plaga'),t('or6','His armor is in the corpse of an abomination in the Plaguewood. Careful: Ziggurat Protectors and other elites of level 58 guard the ziggurats.','Su armadura está en el cuerpo de una abominación, en el Bosque de la Plaga. Cuidado: hay élites de nivel 58 alrededor de los zigurats.')),
 g('collect',q=84319,i=227689,c=1,m=1423,p='28,22.3'),
 s(t('or7','{npc:228619}'),t('or8','The next quest needs Stratholme: only if you have a group.','La misión siguiente pide Stratholme: solo si tienes grupo.')),
 g('turnin',q=84319,n=228619,**O),g('accept',q=84330,n=228619,g='d',ql=59,ml=54,pr=84319,**O),
 s('Stratholme'),g('collect',q=84330,i=227690,fk='n10438',c=1,oi=1,g='d'),
 s(t('or9','{npc:229018}'),t('or10','The corpse lies outside the Undercroft. A level 60 spirit appears: fight it and then open the chest.','El cuerpo está fuera de la cripta del suroeste. Aparece un espíritu de nivel 60: vence y luego abre el cofre.')),
 g('turnin',q=84330,n=229018,**E),g('accept',q=84414,n=229018,ql=59,ml=54,pr=84330,**E),g('turnin',q=84414,o=462236,**E),g('accept',q=84332,o=462236,ql=59,ml=54,pr=84414,**E),g('turnin',q=84332,o=462236,**E)])
T['Stratholme']=('Stratholme','Stratholme')
t('or0','Hammer of the Fallen Thane','Martillo del thane caído'); t('or0w','Two quests worth 12,200 XP that need no dungeon, next to your route. With Stratholme you also get a one-hand mace for healing.','Dos misiones que dan 12 200 de experiencia sin mazmorra y al lado de tu ruta. Con Stratholme consigues además una maza de una mano para sanar.')

######## Paladín no-muerto: Espada del luto (Horda, 50+)
N=dict(m=1420,p='17.6,67.6')
guia('id="class/paladin/sword-of-mourning",t="sm0",min=54,max=60,f="Horde",r={"Scourge"},c={"PALADIN"},z=1420,rel=3,why="sm0w"',[
 s(t('sm1','{npc:276110}'),t('sm2','He stands in the west of {zone:1420}. The quest opens at 50, but the dungeon is for levels 55-60: take it only if you have a group.','Está al oeste de {zone:1420}. La misión se abre al 50, pero la mazmorra es para niveles 55 a 60: tómala solo si tienes grupo.')),
 g('accept',q=93030,n=276110,ql=58,ml=50,**N),g('turnin',q=93030,n=276110,**N),g('accept',q=99187,n=276110,g='d',ql=58,ml=50,pr=93030,**N),
 s(t('sm3','Blackmaw Hold ({zone:1447})','Bastión Fauce Negra ({zone:1447})'),t('sm4','The relic drops from Elder Shaman Bloodmane, and only if you have the quest. Every paladin in the group can take one.','La reliquia la suelta el anciano chamán Sangremelena, y solo si llevas la misión. Cada paladín del grupo puede llevarse una.')),
 g('collect',q=99187,i=286415,fk='n247209',c=1,oi=1,g='d'),
 s('sm1'),g('turnin',q=99187,n=276110,g='d',**N)])
t('sm0','Sword of Mourning','Espada del luto'); t('sm0w','A two-hand sword with 49.7 damage per second, 22 Strength and 1% critical strike.','Una espada de dos manos con 49.7 de daño por segundo, 22 de fuerza y 1 % de golpe crítico.')

######## Mago: Lección de lectura (42+)
guia('id="class/mage/a-lesson-in-literacy",t="li0",min=46,max=52,c={"MAGE"},z=1444,rel=3,why="li0w"',[
 s(t('li1','{npc:211033}'),t('li2','The librarian of Stormwind, in the Mage Quarter.','El bibliotecario de Ventormenta, en el Barrio de los Magos.'),on='f:Alliance'),g('accept',q=82084,n=211033,g='d',ql=45,ml=42,m=1453,p='48.9,86.6'),
 s(t('li3','{npc:211022}'),t('li4','The librarian of the Undercity, in the Magic Quarter.','El bibliotecario de Entrañas, en el Barrio de la Magia.'),on='f:Horde'),g('accept',q=82084,n=211022,g='d',ql=45,ml=42,m=1458,p='73.4,33'),
 s(t('li5',"Zukk'ash Resin","Resina Zukk'ash"),t('li6',"The Zukk'ash insects (44-46) of the Writhing Deep, in {zone:1444}. Careful: some of them are elite.","Los insectos Zukk'ash (44 a 46) de Las Profundidades Reptantes, en {zone:1444}. Cuidado: algunos son élite.")),
 g('level',lv=45),g('collect',q=82084,i=221361,fk='n5246',c=5,oi=2,kl=45,m=1444,p='75.4,63.2',sp=sitios('npc',5246,1)),
 s(t('li7','Pristine Owlbeast Quill','Pluma de lechubestia impecable'),t('li8','Any owlbeast of {zone:1425} can drop it: they go from level 42 to 47.','La puede soltar cualquier lechubestia de {zone:1425}: van del nivel 42 al 47.')),
 g('collect',q=82084,i=221359,fk='n2929',c=1,oi=1,kl=46,m=1425,p='59.8,50.7',sp=sitios('npc',2929,0)),
 s("zf",t('li9','The Farraki zombies of this dungeon drop the papyrus.','Los zombis Farraki de esta mazmorra sueltan el papiro.')),
 g('collect',q=82084,i=221360,c=8,oi=3,g='d',m=1446,p='38.7,20.1'),
 s('li1',on='f:Alliance'),g('turnin',q=82084,n=211033,m=1453,p='48.9,86.6'),s('li3',on='f:Horde'),g('turnin',q=82084,n=211022,m=1458,p='73.4,33')])
T['zf']=("Zul'Farrak","Zul'Farrak"); t('li0','A Lesson in Literacy','Una lección de lectura'); t('li0w','An off-hand book with 16 spell damage and 9 Intellect, plus 3,900 XP. It needs Zul\'Farrak.','Un libro para la mano izquierda con 16 de daño con hechizos y 9 de intelecto, y 3 900 de experiencia. Pide Zul\'Farrak.')

######## Druida: Sabiduría de los guardianes (40+)
Y=dict(m=1444,p='57.2,68.9')
guia('id="class/druid/wisdom-of-the-guardians",t="wg0",min=47,max=55,c={"DRUID"},z=1444,rel=3,why="wg0w"',[
 s(t('wg1','{npc:221985}'),t('wg2','He asks you to pass a test at three shrines: {zone:1444}, {zone:1425} and {zone:1447}. It is a long trip: do each shrine when your route takes you to that zone.','Te pide superar una prueba en tres santuarios: {zone:1444}, {zone:1425} y {zone:1447}. Es un viaje largo: haz cada santuario cuando la ruta te lleve a esa zona.')),
 g('accept',q=81924,n=221985,ql=50,ml=40,**Y),
 s(t('wg3','{npc:221935}'),t('wg4',"Let a Gordunni Warlock curse you with Shrink and remove it with {spell:2782}. Then let a Zukk'ash Wasp poison you and remove it with {spell:2893} ({spell:8946} does not count). Then go to the shrine and kill the avatar.\nCareful: some players report that the avatar does not always appear.",
   "Deja que un brujo Gordunni te maldiga con Encoger y quítatela con {spell:2782}. Luego deja que una avispa Zukk'ash te envenene y quítatelo con {spell:2893} ({spell:8946} no cuenta). Después ve al santuario y mata al avatar.\nCuidado: algunos jugadores dicen que el avatar no siempre aparece.")),
 g('kill',q=81924,n=221935,c=1,oi=1,kl=50,m=1444,p='58.4,52.1'),
 s(t('wg5','{npc:221933}'),t('wg6','Beside the shrine, cast {spell:740} and then {spell:16914}. Kill the avatar that appears.','Junto al santuario, lanza {spell:740} y después {spell:16914}. Mata al avatar que aparece.')),
 g('kill',q=81924,n=221933,c=1,oi=2,kl=50,m=1425,p='66.1,53.5'),
 s(t('wg7','{npc:221928}'),t('wg8',"Kill a Child of Apa'ro in melee (players say it is immune to spells). Take its Sacred Stag Heart to the shrine and kill the avatar.","Mata cuerpo a cuerpo a un hijo de Apa'ro (los jugadores dicen que es inmune a los hechizos). Lleva su corazón al santuario y mata al avatar.")),
 g('collect',i=221326,fk='n222580',c=1,kl=50,op=1,m=1447,w='1,4097.5,-5424',sp=sitios('npc',222580,1)),g('kill',q=81924,n=221928,c=1,oi=3,kl=50,m=1447,p='34.6,49'),
 s('wg1'),g('turnin',q=81924,n=221985,**Y)])
t('wg0','Wisdom of the Guardians','La sabiduría de los guardianes'); t('wg0w','5,900 XP and an item for druids, with no dungeon. You have to visit three zones.','5 900 de experiencia y un objeto para druidas, sin mazmorra. Hay que visitar tres zonas.')

######## Tauren: tres pruebas de Boarton (guía de Polestar, GPL-3.0)
Z=dict(m=1456,p='39.4,65.8')
guia('id="race/tauren/stalk-with-the-earthmother",t="st0",min=10,max=14,f="Horde",r={"Tauren"},z=1456,rel=3,why="st0w"',[
 s(t('st1','{npc:205729}'),t('st2','He hides in stealth on the main mesa, south of the pool: walk to the arrow until you see him. He gives you the Venture Co. disguise.','Está oculto en sigilo en la meseta principal, al sur del estanque: ve hasta la flecha y aparecerá. Te da el disfraz de Ventura y Cía.')),
 g('accept',q=76156,n=205729,ql=10,ml=4,**Z),
 s(t('st3','The Venture Co. Mine','La mina de Ventura y Cía.'),t('st4','Put on the disguise and open the carts of Blasting Supplies, inside the mine and on the slope outside. Stay on the upper levels.','Ponte el disfraz y abre los carros de suministros explosivos, dentro de la mina y en la ladera de fuera. Quédate en los niveles de arriba.')),
 g('collect',q=76156,i=206157,fk='o403041',c=5,oi=1,m=1412,p='58.5,47.7',sp='p57.7,42.4;58.5,47.7;60.2,50'),
 s('st1'),g('turnin',q=76156,n=205729,**Z),g('accept',q=76160,n=205729,ql=11,ml=4,pr=76156,**Z),
 s(t('st5','Windfury Cones','Piñas de Viento Furioso'),t('st6','The cones lie on the ground under the trees, north-west of Thunder Bluff. With eight of them, use the Mortar and Pestle. Careful: the harpies (9-11) stand close together.','Las piñas están en el suelo, bajo los árboles, al noroeste de Cima del Trueno. Cuando tengas ocho, usa el mortero. Cuidado: las arpías (9 a 11) están muy juntas.')),
 g('collect',i=206170,c=8,op=1,m=1412,p='31.9,32'),g('use',q=76160,i=206176,oi=1,m=1412,p='31.9,32'),
 s('st1'),g('turnin',q=76160,n=205729,**Z),g('accept',q=76240,n=205729,ql=11,ml=4,pr=76160,**Z),
 s(t('st7','{item:6291}'),t('st8','Buy one at the Auction House or fish it in the pool of the mesa. Then use the Knife Set.','Compra uno en la casa de subastas o péscalo en el estanque de la meseta. Luego usa el juego de cuchillos.')),
 g('collect',i=6291,c=1,op=1,m=1456,p='40.4,51.8'),g('use',q=76240,i=206344,oi=1,m=1456,p='41.7,59.9'),
 s('st1',t('st9','You choose a one-hand blade or a one-hand mace.','Eliges un arma de filo o una maza, de una mano.')),g('turnin',q=76240,n=205729,**Z)])
t('st0',"Boarton's three tests",'Las tres pruebas de Boarton'); t('st0w','2,150 XP and a one-hand weapon at level 11, for a Tauren of any class.','2 150 de experiencia y un arma de una mano al nivel 11, para tauren de cualquier clase.')

######## Pasos nuevos dentro de las rutas
t('dw1','{object:222856}','{object:222856}'); T['dw1']=('Challenge of the Desert Wolf','El desafío del lobo del desierto')
t('dw2','Clear the enemies along one side of the giant skeleton first. Then take the quest, use {spell:2645} and run along the bones to the second totem. If you move away from the skeleton or run out of time, it fails.',
  'Limpia antes los enemigos de un lado del esqueleto gigante. Luego toma la misión, usa {spell:2645} y corre junto a los huesos hasta el segundo tótem. Si te alejas del esqueleto o se acaba el tiempo, falla.')
LOBO=[s('dw1','dw2',on='c:SHAMAN'),g('accept',q=95753,n=222856,ql=45,ml=37,m=1446,p='43,41.3'),g('turnin',q=95753,n=222857,m=1446,p='45.7,37.7')]
t('ha1','{npc:12248}'); t('ha2',"The scroll in the crypt asks for his key. He walks through Zul'Mashar at level 60: if you cannot beat him alone, press Skip.","El pergamino de la cripta pide su llave. Está en Zul'Mashar y es de nivel 60: si no puedes con él, pulsa Saltar.")
t('ha3','The scroll lies here, by the crypt: take it now and hand it in when you come back.','El pergamino está aquí, junto a la cripta: tómalo ahora y entrégalo cuando vuelvas.')
HA=g('accept',q=6024,o=177667,ql=60,ml=54,t='ha3',m=1423,p='22.9,73')
HB=[s('ha1','ha2',w='onquest=6024|level=>=57'),g('collect',q=6024,i=15767,fk='n12248',c=1,oi=1,kl=60,m=1423,p='62,11.1')]
HC=g('turnin',q=6024,o=177675,m=1423,p='23.6,73.8')
METE=[ # archivo, línea que empieza así (única), dónde, líneas nuevas
 ('Rutas_Horda.lua','Gcollect\tq=97534\ti=278191\t','despues',LOBO),
 ('Rutas_Alianza.lua','Gturnin\tq=3161\tn=7771\t','despues',LOBO),
 ('Rutas_Alianza.lua','Gcollect\tq=6021\ti=15785\t','despues',[HA]),('Rutas_Horda.lua','Gcollect\tq=6021\ti=15785\t','despues',[HA]),
 ('Rutas_Alianza.lua','Gkill\tq=5542\tn=8598\t','paso',HB),('Rutas_Horda.lua','Gkill\tq=5542\tn=8598\t','paso',HB),
 ('Rutas_Alianza.lua','Gcollect\tq=5781\ti=14613\t','despues',[HC]),('Rutas_Horda.lua','Gcollect\tq=5781\ti=14613\t','despues',[HC]),
]
NUEVAS={95753,6024}
def mete():
    for arch,marca,donde,nuevas in METE:
        p=ADD+'/Datos/'+arch; L=open(p,encoding='utf-8').read().split('\n')
        if '\n'.join(nuevas) in '\n'.join(L): continue
        i=[k for k,l in enumerate(L) if l.startswith(marca)]
        assert len(i)==1,(arch,marca,len(i)); i=i[0]+1
        if donde=='paso':
            while L[i][:1] in 'GC' and L[i]!='' : i+=1
        L[i:i]=nuevas; open(p,'w',encoding='utf-8').write('\n'.join(L)); print('ruta',arch,marca.replace('\t',' '),'+%d líneas'%len(nuevas))

######## Objetos que inician una misión: si te cae uno, el panel te avisa y te dice dónde se entrega
CL={1:'WARRIOR',2:'PALADIN',4:'HUNTER',8:'ROGUE',16:'PRIEST',64:'SHAMAN',128:'MAGE',256:'WARLOCK',1024:'DRUID'}
FUERA={9247}|set(range(9319,9333))|{8552,79624}  # guerra de Ahn'Qiraj; fiesta del solsticio; y dos objetos que en el cliente 1.60.1 no inician misión (ItemSparse.StartQuestID = 0)
EXTRA={95935:271612,95936:271613}   # el objeto de inicio está en bindonforever.com (2026-12-31), no en forever-db
HZ=[]; USA={'npc':set(),'object':set(),'quest':set(),'item':set()}
for q,Q in sorted(B.Q.items()):
    I=[r['id'] for r in B.ini[q] if r['kind']=='item'] or ([EXTRA[q]] if q in EXTRA else [])
    if not I or q in FUERA or Q.get('repeatable') or (Q.get('xp') or 0)<200 or Q.get('type') in(41,62): continue
    F=[(r['kind'],r['id'],p) for r in B.fin[q] if r['kind'] in('npc','object') for p in B.sitios(r['kind'],r['id'])[:1]]
    if not F: continue
    k,i,p=F[0]; m=B.en(*p)
    if not m: continue
    c=[n for b,n in CL.items() if (Q.get('classes') or 0)&b]
    HZ.append('{q=%d,i={%s},ml=%d,ql=%d%s%s,%s=%d,c=%d,n=%g,o=%g,m=%d}'%(q,','.join(map(str,I)),Q.get('min_level') or 1,Q.get('level') or 60,',f=%d'%Q['side'] if Q.get('side') else '',',cl={%s}'%','.join('"%s"'%x for x in c) if c else '','npc' if k=='npc' else 'obj',i,*p,m[0]))
    USA[k].add(i); USA['quest'].add(q); USA['item'].update(I)

######## Nombres
def polestar(loc):
    d={}; x=open(f'{POL}/addon/Polestar_{loc}/Names.lua',encoding='utf-8').read()
    for m in re.finditer(r'R\("(\w+)", \d+, \d+, \[\[\n(.*?)\]\]',x,re.S):
        for l in m.group(2).split('\n'):
            y=re.match(r'(\d+)\t(.*)$',l)
            if y: d.setdefault(m.group(1),{})[int(y.group(1))]=re.sub('%([0-9A-F]{2})',lambda z:chr(int(z.group(1),16)),y.group(2))
    return d
todo='\n'.join(l for _,p in G for l in p)+'\n'+'\n'.join(l for x in METE for l in x[3])
for a,k in(('n','npc'),('b','object'),('q','quest'),('i','item')): USA[k]|={int(x) for x in re.findall(r'\t%s=(\d+)'%a,todo)}
for c,i in re.findall(r'\tfk=([no])(\d+)',todo): USA['npc' if c=='n' else 'object'].add(int(i))
for en,es in T.values():
    for k,i in re.findall(r'\{(npc|object|quest|item):(\d+)\}',en+es): USA[k].add(int(i))
def tengo(loc,tipo):
    x=open(f'{ADD}/Datos/Nombres_{loc}.lua',encoding='utf-8').read(); m=re.search(tipo+r'=\[==\[\n(.*?)\]==\]',x,re.S)
    return {int(i) for i in re.findall(r'^(\d+)=',m.group(1),re.M)} if m else set()
EN={'npc':B.NPC,'object':B.OBJ,'item':B.IT,'quest':{q:{'name':d.get('title')} for q,d in B.Q.items()}}
PS={l:polestar(l) for l in('esES','esMX')}
def limpia(s): return re.sub(r'\s*\(\d+\)aa$','',s).replace('\n',' ')
NOM={}
for loc in('enUS','esES','esMX'):
    for tipo in USA:
        ya=tengo(loc,tipo)
        for i in sorted(USA[tipo]-ya):
            n=(EN[tipo].get(i) or {}).get('name') if loc=='enUS' else PS[loc].get(tipo,{}).get(i)
            if n: NOM.setdefault((loc,tipo),[]).append('%d=%s'%(i,limpia(n)))
esc=lambda x:x.replace('\\','\\\\').replace('"','\\"').replace('\n','\\n')
o=['-- Misiones añadidas en la versión 1.1: cadenas de clase que faltaban, objetos que inician misión y sus nombres.','-- Datos de forever-db (GPL-3.0) y las páginas anotadas en FUENTES.md. Lo escribe desarrollo/tools/anadidos.py. Ver CREDITOS.txt.','local _, LF = ...','',
   'local function texto(k, en, es) LF.TextosEN[k], LF.TextosES[k] = en, es end']
for k,(en,es) in T.items(): o.append('texto("%s", "%s", "%s")'%(k,esc(en),esc(es)))
o+=['','local function nombres(idioma, tipo, lista)','\tlocal n = LF.Nombres and LF.Nombres[idioma]','\tif n then n[tipo] = (n[tipo] or "") .. "\\n" .. lista end','end']
for (loc,tipo),v in NOM.items(): o.append('nombres("%s", "%s", [==[\n%s\n]==])'%(loc,tipo,'\n'.join(v)))
o+=['']
for cab,p in G: o.append('LF.Guia{%s,d=[==[\n%s\n]==]}'%(cab,'\n'.join(p)))
o+=['','-- Objetos que inician misión: q misión, i objetos, ml nivel mínimo, ql nivel, f facción (1 Alianza, 2 Horda), cl clases; se entrega a npc u obj en c, n, o (mapa m).','LF.Hallazgos = {']+[x+',' for x in HZ]+['}','']
open(ADD+'/Datos/Anadidos.lua','w',encoding='utf-8').write('\n'.join(o))
mete()
print('guías',len(G),'| textos',len(T),'| objetos con misión',len(HZ),'| nombres',{k:len(v) for k,v in NOM.items()},'| KB',os.path.getsize(ADD+'/Datos/Anadidos.lua')//1024)
