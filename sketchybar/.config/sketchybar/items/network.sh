#!/bin/bash

sketchybar --add item stats_gap right \
           --set stats_gap width=6 icon.drawing=off label.drawing=off

# Live down/up throughput of the default-route interface
sketchybar --add item network.up right \
           --set network.up icon=󰕒 \
                            icon.color=$PEACH \
                            label.width=62 \
                            label.align=right \
           --add item network.down right \
           --set network.down script="$PLUGIN_DIR/network.sh" \
                              update_freq=2 \
                              icon=󰇚 \
                              icon.color=$TEAL \
                              label.width=62 \
                              label.align=right \
                              click_script="open -a 'Activity Monitor'"

sketchybar --add bracket network network.down network.up \
           --set network "${PILL[@]}"

sketchybar --add item network_gap right \
           --set network_gap width=6 icon.drawing=off label.drawing=off
