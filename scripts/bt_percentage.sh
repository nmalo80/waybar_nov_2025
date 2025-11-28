#!/bin/bash
battery_info=$(upower -d | grep -E "model:|percentage:" | paste - - | sed 's/  model: *//' | sed 's/  percentage: */ - /' | head -n -1)

gum style \
  --border rounded \
  --border-foreground 212 \
  --padding "1 2" \
  --margin "1" \
  "⚡ Battery Status" "" "$battery_info"

echo "Press any key to close..."
read -n 1
