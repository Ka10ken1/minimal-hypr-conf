#!/usr/bin/env bash

DIR="$HOME/pics/Screenshots/"

FILE="$DIR/screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"

grim -g "$(slurp)" "$FILE" \
    && wl-copy < "$FILE" \
    && notify-send "Screenshot saved " "$FILE"
