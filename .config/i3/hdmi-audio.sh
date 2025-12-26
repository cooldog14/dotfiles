#!/bin/bash
# Auto-switch audio based on HDMI connection

last_state=""

while true; do
    current_state=$(xrandr --query | grep "HDMI-2" | grep -o "connected\|disconnected")

    if [ "$current_state" != "$last_state" ]; then
        if [ "$current_state" = "connected" ]; then
            pactl set-default-sink alsa_output.0.hdmi-stereo
            notify-send "Audio" "Switched to HDMI" 2>/dev/null
        else
            pactl set-default-sink alsa_output.pci-0000_00_1f.3.analog-stereo
            notify-send "Audio" "Switched to analog" 2>/dev/null
        fi
        last_state="$current_state"
    fi

    sleep 2
done &
