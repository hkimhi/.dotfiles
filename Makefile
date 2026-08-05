SHELL := /bin/bash

APPS := $(patsubst config/%/,%,$(wildcard config/*/))
#$(info APPS=$(APPS))
.PHONY: all init install apps $(APPS) fonts home bin pics other ly ssh env

all: init install

init:
	sudo pacman -S --needed git bash kitty nvim i3-wm i3lock picom polybar rofi stow feh xorg xorg-xinit lua luarocks ly brightnessctl npm arandr pulsemixer pavucontrol ripgrep tlp tlpui playerctl firefox alsa-utils gnome-themes-extra xss-lock xclip gcc debugedit fakeroot pkgconf bc
	mkdir -p ~/.config ~/.local/bin ~/Downloads ~/Documents ~/Pictures ~/aur ~/repos

install: apps other

apps: $(APPS)

$(APPS):
	ln -sr config/$@ ~/.config


other: ly ssh env bin pics home fonts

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

ly:
	sudo ln -sr -f other/ly/config.ini /etc/ly/config.ini
	sudo systemctl disable getty@tty2.service
	sudo systemctl enable ly@tty2.service

ssh:
	systemctl --user enable ssh-agent.service
	ln -sr other/ssh-config ~/.ssh/config

env:
	#echo "GTK_THEME=Adwaita:dark" | sudo tee --append /etc/environment
	gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
	gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
