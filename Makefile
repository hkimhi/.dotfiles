SHELL := /bin/bash

# manual list for XORG, because don't want to pull deprecated video drivers (xf86-video-vesa). default modesetting driver is good
XORG_PACKAGES := xorg-server xorg-xinit xf86-input-libinput xorg-xrandr xorg-xset xorg-xsetroot xorg-xauth xorg-xinput xorg-xprop xorg-xwininfo xorg-xrdb xorg-xkbcomp xorg-setxkbmap xorg-xev xorg-xkill xorg-xmodmap
SYSTEM_PACKAGES := $(XORG_PACKAGES) ly tlp alsa-utils wireless-regdb gvfs cups
BUILD_PACKAGES := gcc debugedit fakeroot pkgconf
USER_PACKAGES := git bash kitty nvim i3-wm picom polybar rofi stow feh lua luarocks brightnessctl npm arandr pulsemixer pavucontrol ripgrep tlpui playerctl firefox xss-lock xclip bc tmux which xdg-utils tree gnome-themes-extra thunar

APPS := $(notdir $(wildcard config/*))
#$(info APPS=$(APPS))
.PHONY: all apps $(APPS) other

all: init install
.PHONY: init install

init:
	sudo pacman -S --needed $(SYSTEM_PACKAGES) $(BUILD_PACKAGES) $(USER_PACKAGES)
	@echo ""
	mkdir -p ~/.config ~/.local/bin ~/Downloads ~/Documents ~/Pictures ~/aur ~/repos
	@echo "Make sure to install i3lock-color and xidlehook from the AUR (or elsewhere)!"

install: apps other

apps: $(APPS)

$(APPS):
	ln -sr config/$@ ~/.config

other: ly ssh env bin pics fonts home systemd
.PHONY: ly ssh env bin pics fonts home systemd

ly:
	sudo ln -sr -f other/ly-config.ini /etc/ly/config.ini
	sudo systemctl disable getty@tty2.service
	sudo systemctl enable ly@tty2.service

ssh:
	systemctl --user enable ssh-agent.service
	ln -sr other/ssh-config ~/.ssh/config

env:
	#echo "GTK_THEME=Adwaita:dark" | sudo tee --append /etc/environment
	gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
	gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

bin:
	stow -v -R -t "$(HOME)/.local/bin" bin/

pics:
	ln -sr wallpapers/ ~/Pictures/wallpapers

fonts:
	mkdir -p ~/.local/share/fonts
	cp fonts/*.ttf ~/.local/share/fonts
	fc-cache -f -v

systemd:
	sudo systemctl enable --now cups.service
	mkdir -p ~/.config/systemd/user
	ln -sr systemd/xidlehook.service ~/.config/systemd/user/xidlehook.service
	systemctl --user daemon-reload
	systemctl --user enable --now xidlehook.service

home: git bash x11 profile tmux applications
.PHONY: git bash x11 profile tmux applications

git:
	ln -sr home/dot-gitconfig ~/.gitconfig
	ln -sr home/dot-gitignore ~/.gitignore

bash:
	ln -sr home/dot-bashrc ~/.bashrc
	ln -sr home/dot-bash_aliases ~/.bash_aliases

x11:
	ln -sr home/dot-xinitrc ~/.xinitrc
	ln -sr home/dot-xprofile ~/.xprofile

profile:
	ln -sr home/dot-profile ~/.profile

tmux:
	ln -sr home/dot-tmux.conf ~/.tmux.conf

applications:
	ln -sr misc/feh-exif.desktop ~/.local/share/applications/feh-exif.desktop
