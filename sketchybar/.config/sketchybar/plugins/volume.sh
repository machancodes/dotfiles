#!/bin/bash

case "$SENDER" in
  mouse.scrolled)
    osascript -e "set volume output volume (output volume of (get volume settings) + $(( SCROLL_DELTA * 5 )))"
    exit 0
    ;;
  mouse.clicked)
    osascript -e "set volume output muted (not output muted of (get volume settings))"
    MUTED=$(osascript -e "output muted of (get volume settings)")
    [ "$MUTED" = "true" ] && sketchybar --set "$NAME" icon="󰝟" label="muted"
    [ "$MUTED" = "false" ] && sketchybar --trigger volume_change INFO="$(osascript -e 'output volume of (get volume settings)')"
    exit 0
    ;;
esac

# The volume_change event supplies a $INFO variable with the current percentage.
if [ "$SENDER" = "volume_change" ]; then
  VOLUME="$INFO"

  # Determine Emoji based on Volume Level
  case "$VOLUME" in
    [6-9][0-9]|100) 
      ICON="󰕾" 
      ;;
    [3-5][0-9]) 
      ICON="󰖀" 
      ;;
    [1-9]|[1-2][0-9]) 
      ICON="󰕿" 
      ;;
    *) 
      ICON="󰝟" 
      ;;
  esac

  # Update SketchyBar
  sketchybar --set "$NAME" \
    icon="$ICON" \
    label="$VOLUME%"
fi
