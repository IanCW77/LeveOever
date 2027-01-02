# Qué debes probar en el juego

LeveOever 1.5.0. Nada de esto se pudo probar fuera del juego: aquí solo lo simulé.

Si algo falla, escribe `/leveo informe`, copia el texto con Ctrl+C y envíamelo con el número de la prueba.

## Primero, 10 minutos con cualquier personaje

1. **Carga.** En la pantalla de personajes, el botón AddOns muestra «LeveOever 1.4.0» activado, con los tres addons de caminos debajo, y sin aviso de versión antigua. Al entrar no sale ningún error. El nombre y la versión se ven también en la ayuda del título del panel y en las ventanas.
2. **Ventana de inicio.** Sale sola, en tu idioma, con tu clase, facción y nivel correctos. Elige rama y forma de levear, y guarda.
3. **Panel.** El primer paso corresponde a tu nivel y a tu zona. Los nombres de misiones y personajes son los mismos que muestra el juego.
4. **Flecha.** Apunta al sitio correcto y la distancia baja al acercarte.
5. **Caminos.** La primera vez puede haber un tirón corto mientras se carga el mapa. Mide si dura más de un segundo. Después, la flecha te lleva por el camino y no contra una montaña o al agua.
6. **Aceptar y entregar.** Las misiones de la ruta se aceptan y entregan solas. Con Mayús pulsado, no. Si hay que elegir recompensa, no elige por ti.
7. **Recargar.** Escribe `/reload`. El paso, la rama y los ajustes siguen igual.

## Durante el leveo

8. **Talentos** (nivel 10 o más). Abre tu árbol: el aro dorado está sobre el talento que dice el panel y el juego te deja ponerlo. Prueba sobre todo paladín y pícaro, cuyos planes se corrigieron.
9. **Piedra de hogar.** Al ligarla en una posada, el aviso desaparece. Cuando sale el botón, al pulsarlo se usa la piedra.
10. **Combate.** El botón de la piedra y el panel no dan el error «acción bloqueada» en combate.
11. **Vuelos, barcos y zepelines.** El panel propone el correcto y reconoce que ya llegaste.
12. **Misiones repetibles.** Entrega una, sal y vuelve a entrar. El addon no la ofrece otra vez.
13. **Objetos que inician misión.** Si te cae uno, el panel te avisa y te dice a quién entregar la misión.
14. **Memoria.** Con los caminos activados calculo unos 70 MB en total. Si el juego va lento, quita «La flecha sigue los caminos» en `/leveo` y dime si mejora.

## Según tu clase

| Clase | Qué mirar |
|---|---|
| Mago, nivel 21 o más | En «Solo área», los campamentos existen, los enemigos son del nivel que dice el panel y el nivel al que te manda a otro sitio es razonable. Apunta tu experiencia por hora |
| Paladín humano o enano, nivel 35, 45 y 54 | Las cadenas nuevas aparecen en `/leveo clase` y cada personaje está donde dice la flecha |
| Paladín no-muerto, nivel 50 y 54 | Lo mismo con las dos misiones nuevas. Mira también si Orthas, cerca de Villa Darrow, te ofrece «Oi!» |
| Druida, nivel 40 o más | La misión 81924: si el avatar aparece en las tres zonas |
| Mago, nivel 42 o más | La misión 82084 |
| Chamán, nivel 37 o más | La misión 95753, en Tanaris: está en la ruta normal |
| Tauren | Las tres misiones «Stalk With The Earthmother» |
| Guerrero | Qué rama te rinde más, Armas o Furia. Las fuentes no coinciden |

## Casos en que las fuentes no coinciden

Si haces uno de estos personajes, dime si el juego te ofrece la misión:

- Mago: 1919, 1921, 1938, 1940, 1941, 1942, 1959, 1960 y 1962.
- Brujo orco o trol: 1471 y 1473.
- Druida: 6124.
- Cazador Cielonato (Skyborne) de la Horda: 94013, 94050, 94978 y 94979.
- Cualquiera: 97946.

Para saberlo, escribe esto en el chat con el número de la misión; dice `true` si ya la completaste:

`/run print(C_QuestLog.IsQuestFlaggedCompleted(1919))`

## Nuevo en la 1.2.0

1. **Misiones cerca.** Entra en un pueblo de tu nivel. El panel muestra «Misiones cerca» con su número (clic para abrirla) y la flecha pasa por ellas antes de salir. Apunta cualquiera que el dador no te ofrezca.
2. **Varias a la vez.** Con varias misiones de la misma zona, «También aquí» enseña los objetivos cercanos y su cuenta.
3. **Flecha en la zona.** Ve a un campo de enemigos de una misión. Al llegar a un punto vacío, la flecha debe pasar a otro en un segundo o dos.
4. **A la vista.** Con las placas de nombre activadas, al ver al enemigo la flecha se cambia por «A la vista: nombre». Prueba también en combate: ahí el juego puede ocultar ese dato y la flecha sigue normal.
5. **Mapa.** Abre el mapa de la zona: los puntos dorados son las misiones que puedes tomar.

## Nuevo en la 1.3.0

1. **Panel en reposo.** Sin el ratón encima solo se ve el texto sobre un fondo muy suave. Comprueba que se lee bien en zonas claras, como nieve o desierto.
2. **Ratón encima.** Aparecen el fondo, los botones y la X. Al pasar del panel a los botones no deben desaparecer.
3. **Plegar.** Un clic en el título deja una sola línea; arrastrar el título mueve el panel sin plegarlo.
4. **Mapa.** Números sin caja para la ruta y puntos pequeños para las misiones. Prueba también con zoom.

## Nuevo en la 1.4.0: aviso de área (mago, nivel 14 o más)

1. **Encenderlo.** En `/leveo` elige «Misiones y área» o «Solo área». Activa las placas de nombre de los enemigos.
2. **Cuenta.** Con 2 o 3 enemigos persiguiéndote, el número grande debe coincidir. Cambia de color al pasar del máximo.
3. **Orden.** Junta, Nova, Traslación, Ventisca, otra Ventisca, Cono de frío. Cada aviso debe cambiar al lanzar el hechizo.
4. **Tecla.** La esquina del icono muestra tu tecla. No sale si el hechizo está en una macro o usas otro addon de barras.
5. **Poca vida.** Por debajo del 35 % debe aparecer el aviso rojo encima del icono, y desaparecer al curarte.
6. **Aprendizaje.** Tras 3 combates contra 2 o más enemigos, la palabra «estimado» debe desaparecer. Necesita el medidor de daño del juego.
7. **Errores.** Mira `/leveo informe` después del primer combate.

## Nuevo en la 1.5.0: botón e instalador

1. **Botón.** Con MinimapButtonButton activado, ábrelo: debe salir un icono de mapa con el nombre LeveOever. Sin él, sale en el borde del minimapa.
2. **Apagar.** Un clic lo pone gris y oculta panel, flecha, números del mapa, aviso de área y marcas de talentos. Habla con alguien que dé una misión: no debe aceptarla.
3. **Encender.** Otro clic lo devuelve todo. Apágalo, escribe `/reload` y comprueba que sigue apagado.
4. **Clic derecho.** Abre los ajustes.
5. **Instalador.** Ya se prueba solo en un Windows de GitHub en cada versión (`desarrollo/instalador/prueba_ventana.py`). Falta verlo en tu ordenador, con tu carpeta del juego.
