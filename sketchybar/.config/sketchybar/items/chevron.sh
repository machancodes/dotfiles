#!bin/bash

# Front App pill (click toggles float for the focused window)
sketchybar --add item front_app left \
           --set front_app script="$PLUGIN_DIR/front_app.sh" \
                           click_script="yabai -m window --toggle float" \
                           icon=󰣆 \
                           icon.color=$BLUE \
                           icon.padding_left=12 \
                           label.padding_right=12 \
                           "${PILL[@]}" \
           --subscribe front_app front_app_switched
