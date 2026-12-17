#!/bin/bash

# Red pill that only appears while the built-in camera is in use
sketchybar --add item camera right \
           --set camera script="$PLUGIN_DIR/camera.sh" \
                        update_freq=2 \
                        drawing=off \
                        icon=󰄀 \
                        icon.color=$CRUST \
                        icon.padding_left=10 \
                        label="CAM" \
                        label.color=$CRUST \
                        label.padding_right=10 \
                        padding_left=6 \
                        "${PILL[@]}" \
                        background.color=$RED
