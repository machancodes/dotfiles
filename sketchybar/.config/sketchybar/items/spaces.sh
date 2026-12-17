#!/bin/bash

# Apple logo pill
sketchybar --add item logo left                     \
           --set logo icon=                       \
                      icon.color=$CRUST             \
                      icon.font="$FONT:Bold:16.0"   \
                      icon.padding_left=10          \
                      icon.padding_right=10         \
                      label.drawing=off             \
                      background.drawing=on         \
                      background.color=$ACCENT      \
                      background.height=28          \
                      background.corner_radius=8   \
                      padding_right=6

SPACE_ICONS=("1" "2" "3" "4" "5" "6" "7" "8" "9" "10")
for i in "${!SPACE_ICONS[@]}"; do
  sid="$(($i+1))"
  space=(
    space="$sid"
    icon="${SPACE_ICONS[i]}"
    icon.color=$OVERLAY0
    icon.highlight_color=$CRUST
    icon.padding_left=9
    icon.padding_right=9
    label.drawing=off
    padding_left=1
    padding_right=1
    background.color=$ACCENT
    background.height=22
    background.corner_radius=6
    background.drawing=off
    script="$PLUGIN_DIR/space.sh"
    click_script="yabai -m space --focus $sid"
  )
  sketchybar --add space space."$sid" left --set space."$sid" "${space[@]}"
done

sketchybar --add bracket spaces '/space\..*/' \
           --set spaces "${PILL[@]}"

# Gap between the spaces pill and the front-app pill
sketchybar --add item spaces_gap left \
           --set spaces_gap width=6 icon.drawing=off label.drawing=off
