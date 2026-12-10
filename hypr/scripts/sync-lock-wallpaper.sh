#!/usr/bin/env bash

for _ in {1..50}; do
    CURRENT=$(hyprctl hyprpaper listactive 2>/dev/null |
        grep '^eDP-1' |
        awk '{print $2}')

    if [[ -n "$CURRENT" && -f "$CURRENT" ]]; then
        ln -sfn "$CURRENT" "$HOME/.config/hypr/current_wallpaper"
        exit 0
    fi

    sleep 0.1
done

exit 1
