#!/bin/sh
# sh construye.sh [dueño/repositorio] : hace el .zip del addon y el instalador de Windows en ../../
# Sin repositorio, el instalador funciona pero no puede buscar versiones nuevas.
set -e
cd "$(dirname "$0")"; raiz=$(cd ../.. && pwd); origen=${1:-}
v=$(sed -n 's/^## Version: *//p' "$raiz/addon/LeveOever/LeveOever.toc" | tr -d '\r'); zip="$raiz/LeveOever-$v.zip"
rm -f "$zip"; (cd "$raiz/addon" && zip -q -r -X "$zip" LeveOever LeveOever_Caminos LeveOever_CaminosEste LeveOever_CaminosKalimdor)
mkdir -p carga; export CGO_ENABLED=0
: > carga/addon.zip; : > carga/actualizador.exe
GOOS=windows GOARCH=amd64 go build -trimpath -ldflags "-s -w -H windowsgui -X main.silencioso=si -X main.origen=$origen" -o "$raiz/.act.exe" .
mv "$raiz/.act.exe" carga/actualizador.exe; cp "$zip" carga/addon.zip
go test ./...; GOOS=windows go vet ./...
GOOS=windows GOARCH=amd64 go build -trimpath -ldflags "-s -w -H windowsgui -X main.origen=$origen" -o "$raiz/LeveOever-Instalador-$v.exe" .
rm -rf carga
echo "hecho: $v, descargas de: ${origen:-ninguna}"
