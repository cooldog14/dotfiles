#!/bin/bash
# Monitor battery and notify/suspend at thresholds

WARN_PERCENT=20
CRITICAL_PERCENT=10
NOTIFIED=0
LAST_PERCENT=100

while true; do
    # Get battery percentage
    PERCENT=$(cat /sys/class/power_supply/BAT?/capacity 2>/dev/null | head -1)
    STATUS=$(cat /sys/class/power_supply/BAT?/status 2>/dev/null | head -1)

    # Only check when discharging
    if [ "$STATUS" = "Discharging" ]; then
        if [ "$PERCENT" -le "$CRITICAL_PERCENT" ]; then
            # Critical - suspend
            dunstify -u critical "Battery Critical" "Suspending at $PERCENT%" &
            systemctl suspend
            NOTIFIED=0
            LAST_PERCENT=100  # Reset after suspend
            sleep 60
        elif [ "$PERCENT" -le "$WARN_PERCENT" ] && [ "$NOTIFIED" -eq 0 ]; then
            # Warning - notify once
            dunstify -u normal "Battery Low" "Will suspend at $CRITICAL_PERCENT%" &
            NOTIFIED=1
        fi
        LAST_PERCENT=$PERCENT
    else
        # Reset when charging
        NOTIFIED=0
        LAST_PERCENT=100
    fi

    # Smart polling: check more often when low, less when high
    if [ "$PERCENT" -le 15 ]; then
        sleep 15     # Every 15s when critical
    elif [ "$PERCENT" -le 30 ]; then
        sleep 60     # Every minute when low
    else
        sleep 300    # Every 5 min when healthy
    fi
done
