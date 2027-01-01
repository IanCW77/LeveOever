#!/bin/sh
# sh todo.sh enUS|esES|esMX : las 56 combinaciones reales de raza y clase en ese idioma
cd "$(dirname "$0")" || exit 1
l=${1:-esMX}; sal=${SALIDA:-/tmp/leveo_$l}; mkdir -p "$sal"; rm -f "$sal"/*.txt
printf '%s\n' AllianceHuman AllianceDwarf AllianceNightElf AllianceGnome AllianceSkyborne HordeOrc HordeScourge HordeTauren HordeTroll HordeSkyborne | xargs -P "$(nproc)" -I{} sh -c "luajit sim.lua $l {} > $sal/{}.txt 2>&1"
cat "$sal"/*.txt > "$sal/todo_$l.log"
echo "terminadas: $(grep -c FIN "$sal/todo_$l.log")"; grep -E "ROTO|ERROR|	NO	" "$sal/todo_$l.log" | head; grep -hE "^[0-9]+	" "$sal/todo_$l.log" | sort | uniq -c | sort -rn | head -30
