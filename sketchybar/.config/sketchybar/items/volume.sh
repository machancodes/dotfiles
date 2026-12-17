#!bin/bash

sketchybar --add item volume right                         \
           --set volume script="$PLUGIN_DIR/volume.sh"     \
            icon.color=$LAVENDER \
           --subscribe volume volume_change mouse.scrolled mouse.clicked
