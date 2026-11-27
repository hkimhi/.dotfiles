Required tooling:

* GNU Stow


# Neovim setup dependencies

* image.nvim: `luajit`, `libmagickwand-dev`

# Manual configs

Configs that currently have to be manually entered

## Firefox

Go to `about:config` and set the following keys:
* ui.prefersReducedMotion = 1
* general.smoothScroll = true (is set to false after prefersReducedMotion is set to 1)

## AUR

packages currently installed via aur:
* i3lock-color
* xidlehook

## current X11 setup:

* lock.sh is a custom script (symlinked from bin/ into ~/.local/bin) which will lock the screen (via i3lock-color)
* xss-lock (with --transfer-sleep-lock) detects when system is preparing to sleep and locks the screen with external locker (in this case, lock.sh again)
* xidlehook.sh calls xidlehook and sets three timers:
    1. 15 minutes - lock the screen
    2. 30 minutes - turn screen off
    3. 45 minutes - call systemctl sleep (which on its own will call `suspend-then-hibernate`, using the config of sleep.conf)
* `xset s off` and `xset -dpms` to make sure not to fight xidlehook for inactivity timers, and also because they are too simple (inactivity triggers while watching movie or something, while xidlehook doesn't trigger inactivity if audio is playing or an app is fullscreen)
