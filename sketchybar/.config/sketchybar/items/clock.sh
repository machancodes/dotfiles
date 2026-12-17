#!bin/bash

sketchybar --add item clock right                          \
           --set clock update_freq=1 script="$PLUGIN_DIR/clock.sh" \
            icon="$ICON_CLOCK" \
            icon.color=$CRUST \
            label.color=$CRUST \
            icon.padding_left=12 \
            label.padding_right=12 \
            background.drawing=on \
            background.color=$ACCENT \
            background.height=28 \
            background.corner_radius=8 \
            padding_left=6 \
            click_script="open -a Calendar"
