#!/usr/bin/env bash

########################################
# Hyprland Autostart
########################################

set -e

########################################
# Helper
########################################

run() {
    if ! pgrep -x "$1" >/dev/null 2>&1; then
        "$@" &
    fi
}

########################################
# Wallpaper
########################################

run hyprpaper

########################################
# Status Bar
########################################

run waybar

########################################
# Notifications
########################################

run dunst

########################################
# Network
########################################

run nm-applet

########################################
# Bluetooth
########################################

run blueman-applet

########################################
# Clipboard
########################################

if ! pgrep -f "cliphist store" >/dev/null; then
    wl-paste --type text --watch cliphist store &
    wl-paste --type image --watch cliphist store &
fi

########################################
# Authentication Agent
########################################

if [ -x /usr/lib/polkit-kde-authentication-agent-1 ]; then
    /usr/lib/polkit-kde-authentication-agent-1 &
fi
