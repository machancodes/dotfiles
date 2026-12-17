#!/bin/bash

#-----Appearance-----#
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

# Transparent, floating bar: each group of items draws its own pill
sketchybar --bar position=top       \
                 height=40          \
                 margin=8           \
                 y_offset=4         \
                 corner_radius=0    \
                 blur_radius=0      \
                 shadow=off         \
                 padding_left=4     \
                 padding_right=4    \
                 color=$BAR_COLOR
