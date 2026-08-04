SHELL := /bin/bash

APPS := $(patsubst config/%/,%,$(wildcard config/*/))
#$(info APPS=$(APPS))
.PHONY: init install all fonts home bin misc etc pics $(APPS)

all: init install

init:
	sudo pacman -S --needed git bash kitty nvim i3-wm i3lock picom polybar rofi stow feh xorg xorg-xinit lua luarocks ly brightnessctl npm arandr pulsemixer pavucontrol ripgrep 2>/dev/null
	mkdir -p ~/.config ~/.local/bin ~/Downloads ~/Documents ~/Pictures ~/aur ~/repos

install: fonts home bin pics apps

apps: $(APPS)

$(APPS):
	ln -sr config/$@ ~/.config

fonts:
	mkdir -p ~/.local/share/fonts
	cp fonts/*.ttf ~/.local/share/fonts
	fc-cache -f -v

home:
	@if [ -f "$(HOME)/.bashrc" ]; then \
		read -p "found existing $(HOME)/.bashrc. Remove? [y/N]: " yn; \
		case $$yn in \
			[Yy]* ) rm "$(HOME)/.bashrc";; \
			* ) echo "not overwriting"; exit 1;; \
		esac \
	fi

	stow --dotfiles -v -R -t "$(HOME)" home/

bin:
	stow -v -R -t "$(HOME)/.local/bin" bin/

pics:
	ln -sr wallpapers/ ~/Pictures/wallpapers

etc:
	sudo ln -sr -f etc/ly/config.ini /etc/ly/config.ini
	sudo systemctl disable getty@tty2.service
	sudo systemctl enable ly@tty2.service
