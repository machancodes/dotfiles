#!/bin/bash

# Outdated Homebrew packages; hidden when everything is up to date.
# Click to upgrade in a new Terminal window.
sketchybar --add item packages right \
           --set packages script="$PLUGIN_DIR/package_monitor.sh" \
                          update_freq=3600 \
                          drawing=off \
                          icon="$ICON_PACKAGE" \
                          icon.color=$RED \
                          icon.padding_left=12 \
                          label.padding_right=12 \
                          click_script="osascript -e 'tell application \"Terminal\" to do script \"brew upgrade\"'" \
                          "${PILL[@]}" \
           --subscribe packages system_woke
