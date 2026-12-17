sketchybar --add item wifi right                         \
           --set wifi    script="$PLUGIN_DIR/wifi.sh"    \
                         update_freq=5                   \
                         icon.color=$SAPPHIRE            \
                         click_script="open x-apple.systempreferences:com.apple.wifi-settings-extension" \
           --subscribe wifi wifi_change

# Volume, battery and wifi share one pill
sketchybar --add bracket status volume battery wifi \
           --set status "${PILL[@]}"

sketchybar --add item status_gap right \
           --set status_gap width=6 icon.drawing=off label.drawing=off
