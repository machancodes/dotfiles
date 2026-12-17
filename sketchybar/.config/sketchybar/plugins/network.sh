#!/bin/bash

# Compares byte counters with the previous run instead of blocking on netstat -w1
IFACE=$(route -n get default 2>/dev/null | awk '/interface:/ {print $2}')
STATE="${TMPDIR:-/tmp}/sketchybar_network"

if [ -z "$IFACE" ]; then
  sketchybar --set network.down label="--" --set network.up label="--"
  exit 0
fi

read -r IN OUT <<< "$(netstat -ibn -I "$IFACE" | awk 'NR==2 {print $7, $10}')"
NOW=$(date +%s)

if [ -f "$STATE" ]; then
  read -r PIFACE PIN POUT PNOW < "$STATE"
fi
echo "$IFACE $IN $OUT $NOW" > "$STATE"

# First run, or the interface changed: nothing to compare against yet
[ "$PIFACE" != "$IFACE" ] && exit 0

ELAPSED=$(( NOW - PNOW ))
[ "$ELAPSED" -le 0 ] && ELAPSED=1

human() {
  awk -v b="$1" 'BEGIN {
    if (b >= 1048576) printf "%.1f MB/s", b / 1048576
    else if (b >= 1024) printf "%.0f KB/s", b / 1024
    else printf "%d B/s", b
  }'
}

sketchybar --set network.down label="$(human $(( (IN - PIN) / ELAPSED )))" \
           --set network.up   label="$(human $(( (OUT - POUT) / ELAPSED )))"
