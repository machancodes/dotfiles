#!/bin/bash

DATA=$(curl -sf -m 10 'https://wttr.in/?format=%C|%t')

if [ -z "$DATA" ]; then
  sketchybar --set "$NAME" icon="󰖐" label="--"
  exit 0
fi

CONDITION=$(echo "${DATA%%|*}" | tr '[:upper:]' '[:lower:]')
TEMP="${DATA##*|}"
TEMP="${TEMP#+}"

HOUR=$(date +%H)
case "$CONDITION" in
  *thunder*)                     ICON="󰖓" ;;
  *snow*|*sleet*|*ice*|*blizzard*) ICON="󰖘" ;;
  *rain*|*drizzle*|*shower*)     ICON="󰖗" ;;
  *fog*|*mist*|*haze*)           ICON="󰖑" ;;
  *partly*)                      ICON="󰖕" ;;
  *cloud*|*overcast*)            ICON="󰖐" ;;
  *)
    if [ "$HOUR" -ge 6 ] && [ "$HOUR" -lt 19 ]; then ICON="󰖙"; else ICON="󰖔"; fi
    ;;
esac

sketchybar --set "$NAME" icon="$ICON" label="$TEMP"
