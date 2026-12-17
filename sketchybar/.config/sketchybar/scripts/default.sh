#!/bin/bash

#-----Defaults-----#
FONT="Hack Nerd Font"

default=(
  padding_left=2
  padding_right=2
  icon.font="$FONT:Bold:15.0"
  label.font="$FONT:Bold:13.0"
  icon.color=$TEXT
  label.color=$TEXT
  icon.padding_left=6
  icon.padding_right=4
  label.padding_left=2
  label.padding_right=6
  background.drawing=off
  background.height=28
  background.corner_radius=8
)
sketchybar --default "${default[@]}"

# Shared look for every pill (used by brackets and stand-alone items)
PILL=(
  background.drawing=on
  background.color=$PILL_COLOR
  background.border_width=0
  background.height=28
  background.corner_radius=8
)
