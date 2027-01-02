# LeveOever: herramientas y pruebas

Nada de esto hace falta para jugar. Sirve para rehacer los datos y volver a probar el addon.

## Probar

Hace falta LuaJIT. Desde `desarrollo/prueba`:

| Orden | Qué comprueba |
|---|---|
| `SALIDA=/tmp/p sh todo.sh esMX` | Las 56 combinaciones de raza y clase, de principio a fin (también `enUS` y `esES`) |
| `luajit ui.lua` | Ventanas, botones y órdenes |
| `luajit varios.lua` | Aceptar y entregar, piedra de hogar, recarga, tiempos y memoria |
| `luajit anadidos.lua esMX` | Misiones nuevas y objetos que inician misión |
| `luajit area.lua esMX` | Ruta de área de mago |
| `luajit zona.lua esMX` | Misiones cercanas y flecha que recorre los puntos de aparición |
| `luajit rotacion.lua esMX` | Aviso de área de mago |
| `luajit boton.lua esMX` | Botón de encendido y apagado, y MinimapButtonButton |
| `luajit caminos.lua` y `luajit camina.lua` | Mapas de caminos y personaje que sigue la flecha |
| `python3 -I ../tools/talentos_cliente.py revisa` | Talentos contra el árbol del cliente |

Todo es una simulación del juego hecha en `juego.lua`: no demuestra que funcione dentro del juego.

## Rehacer los datos

Necesitas una copia de Polestar y otra de Azeroth Pilot Reloaded (los commits están en `FUENTES.md`).

1. `POLESTAR=<copia> python3 tools/survey.py` y `POLESTAR=<copia> python3 tools/convert.py`. Escriben en `out/Datos`, no encima del addon. Dan los mismos archivos de la versión 1.0.0.
2. `python3 -I tools/anadidos.py <polestar> [addon]`: misiones nuevas.
3. `python3 -I tools/area.py <polestar> <apr>`: ruta de área.
4. `python3 -I tools/talentos_cliente.py arregla`: talentos.
5. `python3 -I tools/caminos.py <polestar> [carpeta de addons]`: las tres carpetas de caminos.
6. `python3 -I tools/zona.py <polestar> [addon]`: misiones de zona y puntos de aparición. Va después de los pasos 1 a 3, porque lee las rutas.
7. `python3 -I traduccion/une.py [addon]`: consejos en español. La traducción está en `traduccion/consejos_es.txt` y se puede corregir ahí.

`gen2.py` y `replay.py` necesitan los árboles `tree70450.json` y `tree71619.json`, que no venían en el material. Los sustituye `talentos_cliente.py`.

## Instalador y actualizaciones

`sh instalador/construye.sh dueño/repositorio` hace el .zip y el instalador de Windows (hace falta Go) y pasa sus pruebas. Sin repositorio, el instalador no busca versiones nuevas.

La ventana está en `instalador/ventana_windows.go` y sus textos legales en `instalador/terminos.txt`: si cambian, el instalador vuelve a pedir que se acepten. `instalador/prueba_ventana.py` la abre en un Windows de verdad, pulsa sus botones y hace capturas; GitHub la pasa antes de publicar. Una rama `prueba-…` pasa todo sin publicar.

El cartel y el icono salen de `python3 -I instalador/recursos/dibuja.py ../addon/LeveOever/Medios/flecha.tga`. Después: `go run github.com/akavel/rsrc@v0.10.2 -manifest recursos/programa.manifest -ico recursos/icono.ico -arch amd64 -o recursos_windows_amd64.syso`.

Para publicar una versión: sube el número en `LeveOever.toc` y envíalo a `main`. GitHub Actions (`.github/workflows/publica.yml`) pasa las pruebas, construye y publica. El repositorio debe ser público para que el actualizador descargue. Solo se instala si la suma SHA-256 que da GitHub coincide.
