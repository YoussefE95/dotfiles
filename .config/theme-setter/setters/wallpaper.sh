#!/bin/bash
w=$(find "$HOME/Dropbox/Pictures/Wallpapers/$(get-theme --theme)" \
    -maxdepth 1 -type f | shuf -n 1)

if [ $(echo $XDG_CURRENT_DESKTOP) == "KDE" ]; then
    plasma-apply-wallpaperimage $w
else
    dms ipc call wallpaper set $w
fi
