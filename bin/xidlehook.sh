#!/usr/bin/env bash

# timers are additive
# 1st timer (lock) triggers after 10 minutes (600 seconds) of inactivity
# 2nd timer (screen off) triggers after ANOTHER 10 minutes (20 total minutes) of inactivity
# 3rd timer (sleep -> triggers suspend-then-hibernate) triggers after ANOTHER 5 minutes (25 total minutes)

xidlehook \
	--not-when-fullscreen \
	--not-when-audio \
	--detect-sleep \
	--timer 600 'lock.sh' '' \
	--timer 600 'xset dpms force off' '' \
	--timer 300 'systemctl sleep' ''
