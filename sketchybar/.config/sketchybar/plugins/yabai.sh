#!/bin/bash

if [ "$1" = "cycle" ]; then
  case "$(yabai -m query --spaces --space | jq -r .type)" in
    bsp)   yabai -m space --layout stack ;;
    stack) yabai -m space --layout float ;;
    *)     yabai -m space --layout bsp ;;
  esac
fi

SPACE=$(yabai -m query --spaces --space)
LAYOUT=$(echo "$SPACE" | jq -r .type)
LABEL="$LAYOUT"

case "$LAYOUT" in
  bsp)   ICON="󰕴" ;;
  stack)
    ICON="󰓩"
    # "2/5" = focused window's position in the stack
    WIN=$(yabai -m query --windows --window 2>/dev/null)
    IDX=$(echo "$WIN" | jq -r '."stack-index" // 0')
    TOTAL=$(yabai -m query --windows --space | jq '[.[] | select(."stack-index" > 0)] | length')
    [ "$IDX" -gt 0 ] && LABEL="stack $IDX/$TOTAL"
    ;;
  *)     ICON="󰖲" ;;
esac

sketchybar --set yabai icon="$ICON" label="$LABEL"
