#!/bin/bash
w=$(find "$HOME/Dropbox/Pictures/Wallpapers/$1" \
    -maxdepth 1 -type f | shuf -n 1)

dms ipc call wallpaper set $w
plasma-apply-wallpaperimage $w
