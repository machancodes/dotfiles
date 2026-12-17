sketchybar --add item cpu right \
           --set cpu update_freq=2 \
                 icon="$ICON_CPU" \
                 icon.color=$PEACH \
                 label.width=40 \
                 label.align=center \
                 click_script="open -a 'Activity Monitor'" \
                 script="$CONFIG_DIR/plugins/cpu.sh"

# RAM
sketchybar --add item ram right \
           --set ram update_freq=15 \
                 icon="$ICON_RAM" \
                 icon.color=$GREEN \
                 label.width=40 \
                 label.align=center \
                 click_script="open -a 'Activity Monitor'" \
                 script="$CONFIG_DIR/plugins/ram.sh"

# Disk
sketchybar --add item disk right \
           --set disk update_freq=60 \
                 icon="$ICON_DISK" \
                 icon.color=$PINK \
                 label.width=40 \
                 label.align=center \
                 click_script="open -a 'Activity Monitor'" \
                 script="$CONFIG_DIR/plugins/disk.sh"

SYSTEM_ITEMS=(cpu ram disk)

# Create the bracket
sketchybar --add bracket system_stats "${SYSTEM_ITEMS[@]}" \
           --set system_stats "${PILL[@]}"
