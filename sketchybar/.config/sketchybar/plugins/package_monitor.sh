#!/bin/bash

BREW=$(command -v brew || echo /opt/homebrew/bin/brew)
"$BREW" update &> /dev/null
COUNT=$("$BREW" outdated --quiet 2>/dev/null | grep -c .)

if [ "$COUNT" -gt 0 ]; then
  sketchybar --set "$NAME" drawing=on label="$COUNT"
else
  sketchybar --set "$NAME" drawing=off
fi
