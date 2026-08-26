# timers are additive
# 1st timer (lock) triggers after 5 minutes (300) seconds of inactivity
# 2nd timer (screen off) triggers after ANOTHER 5 minutes (10 total minutes) of inactivity
# 3rd timer (sleep -> triggers suspend-then-hibernate) triggers after ANOTHER 5 minutes (15 total minutes)

xidlehook \
	--not-when-fullscreen \
	--not-when-audio \
	--detect-sleep \
	--timer 300 'lock.sh' '' \
	--timer 300 'xset dpms force off' '' \
	--timer 500 'systemctl sleep' ''
