#!/bin/bash

# Simple power menu for i3
# Use dmenu to display options

OPTIONS="Shutdown\nReboot\nLogout\nCancel"
CHOICE=$(echo -e "$OPTIONS" | dmenu -i -b -fn 'Poppins:size=9' -nb '#141c21' -nf '#93a1a1' -sb '#289c93' -sf '#141c21' -p "Power menu:")

case "$CHOICE" in
    "Shutdown")
        systemctl poweroff
        ;;
    "Reboot")
        systemctl reboot
        ;;
    "Logout")
        i3-msg exit
        ;;
    "Cancel")
        exit 0
        ;;
    *)
        exit 0
        ;;
esac