#!/usr/bin/env bash

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd -P)
COMMANDS_FILE="${SCRIPT_DIR}/commands.list"

cmd=$(
    rofi \
        -dmenu \
        -theme-str '* { font: "Hack Nerd Font Mono 13"; }' \
        -theme-str 'window { width: 40%; }' \
        -theme-str 'listview { lines: 25; }' \
        -p " Insert command:" < "$COMMANDS_FILE" | \
        sed 's/^\[[^]]*] *//') && \
    if [ -n "$WAYLAND_DISPLAY" ]; then
        # Wayland
        printf "%s" "$cmd" | wl-copy
        wtype -M ctrl -M shift v
    else
        # X11
        printf "%s" "$cmd" | xclip -selection clipboard
        # xdotool key --delay 0 "ctrl+shift+v"
        xdotool key --delay 0 --clearmodifiers "ctrl+shift+v"
    fi
