#!/bin/bash

# Current conditions from wttr.in (location by IP). Click to refresh.
sketchybar --add item weather right \
           --set weather script="$PLUGIN_DIR/weather.sh" \
                         update_freq=900 \
                         icon.color=$YELLOW \
                         icon.padding_left=12 \
                         label.padding_right=12 \
                         padding_left=6 \
                         "${PILL[@]}" \
           --subscribe weather system_woke mouse.clicked
