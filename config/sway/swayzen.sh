#!/bin/sh

pkill -SIGUSR1 waybar

zenmode_off="$XDG_RUNTIME_DIR/sway-zenmode"

if [ -f "$zenmode_off" ]; then
    swaymsg "gaps inner all set 10; gaps outer all set 0"
    rm "$zenmode_off"
    swaymsg smart_borders off
else
    swaymsg "gaps inner all set 0; gaps outer all set 0"
    touch "$zenmode_off"
    swaymsg smart_borders on
fi

