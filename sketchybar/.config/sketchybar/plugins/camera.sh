#!/bin/bash

# Apple silicon exposes the camera state on the AppleH13CamIn driver
if ioreg -r -c AppleH13CamIn -d 1 | grep -q '"FrontCameraActive" = Yes'; then
  sketchybar --set "$NAME" drawing=on
else
  sketchybar --set "$NAME" drawing=off
fi
