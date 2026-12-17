#!/bin/bash

# Layout pill: shows bsp/stack/float, plus window position in a stack.
# Click cycles the layout of the current space.
sketchybar --add event window_focus \
           --add item yabai left \
           --set yabai script="$PLUGIN_DIR/yabai.sh" \
                       click_script="$PLUGIN_DIR/yabai.sh cycle" \
                       icon.color=$MAUVE \
                       icon.padding_left=12 \
                       label.padding_right=12 \
                       padding_left=6 \
                       "${PILL[@]}" \
           --subscribe yabai window_focus space_change front_app_switched
