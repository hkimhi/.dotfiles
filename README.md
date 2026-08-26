Required tooling:

* GNU Stow


# Neovim setup dependencies

* image.nvim: `luajit`, `libmagickwand-dev`


# TODO

* get a cleaner install setup
    * [dotbot](https://github.com/anishathalye/dotbot) looks interesting
    * chezmoi definitely looks like too much
    * maybe [custom makefile](https://github.com/jmervine/zshrc/blob/master/Makefile)? can add different targets, clean / uninstall, test, automate more than just symlinkling ~/.`config` (like adding targets for `lock.sh` in `/usr/local/bin` and the various other things in `misc/`)
    * thinking of going away from stow anyways
    * [useful link](https://dev.to/lostintangent/how-do-you-manage-and-synchronize-your-dotfiles-across-multiple-machines-2n24)

* update dependencies
    * maim
    * i3lock (on desna)
    * betterlockscreen (on erecura)

* update / automate installation of dependencies (currently only have `__setup/debian.sh`)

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
