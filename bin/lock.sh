#!/usr/bin/env bash

time_format="%H:%M"
# time_pos="960+w:300"
# time_pos="960:300"
time_pos="w/2:h/4"
date_format="(%A) %b %d, %Y"
# indicator_pos="60+w:h-60"
indicator_pos="60:h-60"
image="$HOME/Pictures/wallpapers/rocket-league-light.png"
# image="$HOME/Pictures/wallpapers/cypress-bowl-lookout.jpg"

if [[ ! -f "$image" ]]; then
    echo "Lock screen wallpaper not found: $image" >&2
    exit 1
fi

# --no-verify \
exec /usr/bin/i3lock \
	-Li "$image" \
	-k \
	--indicator \
	--radius 30 \
	--ring-width=10 \
	--inside-color=00000000 \
	--ring-color=FFFFFFFF \
	--line-color=00000000 \
	--ind-pos="$indicator_pos" \
	--time-str="$time_format" \
	--time-pos="$time_pos" \
	--time-color=FFFFFFFF \
	--timeoutline-color=000000FF \
	--time-font=sans-serif:style=Bold \
	--timeoutline-width=1 \
	--time-size=80 \
	--date-str="$date_format" \
	--date-size=20 \
	--verif-text="" \
	--wrong-text=""
