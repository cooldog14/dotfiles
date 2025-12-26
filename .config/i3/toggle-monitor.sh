#!/bin/bash

# Monitor toggle script for i3
# Toggles between single monitor (laptop only) and mirror mode

LAPTOP="eDP-1"
EXTERNAL="HDMI-2"

# Check if external monitor is connected
if xrandr | grep -q "$EXTERNAL connected"; then
    # Check if external monitor is currently active
    if xrandr | grep "$EXTERNAL" | grep -q " connected [0-9]"; then
        # External monitor is active, turn it off (single monitor)
        xrandr --output "$EXTERNAL" --off --output "$LAPTOP" --primary --mode 1920x1080 --pos 0x0
        notify-send "Monitor Setup" "Single monitor mode"
    else
        # External monitor is connected but inactive, enable mirror mode
        xrandr --output "$LAPTOP" --primary --mode 1920x1080 --pos 0x0 --output "$EXTERNAL" --mode 1920x1080 --same-as "$LAPTOP"
        notify-send "Monitor Setup" "Mirror mode"
    fi
else
    # No external monitor connected
    notify-send "Monitor Setup" "No external monitor connected"
fi
