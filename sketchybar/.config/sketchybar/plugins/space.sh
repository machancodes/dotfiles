#!/bin/sh

# The $SELECTED variable is available for space components and indicates if
# the space invoking this script (with name: $NAME) is currently selected:
# https://felixkratz.github.io/SketchyBar/config/components#space----associate-mission-control-spaces-with-an-item

# Active space becomes a filled accent pill with dark text
sketchybar --set "$NAME" background.drawing="$SELECTED" icon.highlight="$SELECTED"
