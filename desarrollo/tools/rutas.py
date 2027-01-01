# Carpetas que usan las herramientas. Se pueden cambiar con variables de entorno:
#   POLESTAR=<copia del repositorio polestar-guides/polestar>   DATOS=<dónde escribir los .lua>
# Por defecto NO se escribe encima del addon, sino en desarrollo/out/Datos.
import os
B=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
POL=os.environ.get('POLESTAR',os.path.join(B,'polestar')).rstrip('/')+'/'
DATOS=os.environ.get('DATOS',os.path.join(B,'out/Datos')).rstrip('/')+'/'
GUIAS=os.path.join(B,'out/guides.pkl')
ARBOL=os.path.join(B,'datos_cliente/tree71619.json'); ARBOL_VIEJO=os.path.join(B,'datos_cliente/tree70450.json')
os.makedirs(DATOS,exist_ok=True)
