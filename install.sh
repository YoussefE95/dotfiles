#!/bin/bash
# Update and install packages
packages=(
    # Envs, term, and term apps
    plasma dms-shell niri kitty starship neovim ranger nvtop htop zsh \
    zsh-autosuggestions zsh-history-substring-search zsh-syntax-highlighting \
    # Fonts
    ttf-jetbrains-mono ttf-jetbrains-mono-nerd \
    # Apps
    obsidian dropbox obs-studio discord spotify-launcher spicetify-cli \
    dolphin dolphin-plugins okular gwenview \
    # Dev
    docker docker-buildx jq python-pipx python-pillow \
    # Misc (Clipboard, gnome portals for Niri, etc)
    ripgrep wl-clipboard qt5-wayland qt6-wayland qt6ct \
    xdg-desktop-portal-gnome gnome-keyring libappindicator-gtk3 \
    archlinux-xdg-menu xwayland-satellite playerctl
)
paru -Syu && paru -S "${packages[@]}"

# Copy config files
sudo rsync -a .config .local .zshrc ~/

# Copy theming scripts
sudo cp .config/theme-setter/bin/* /usr/local/bin/

# Create sym links for local icons
sudo ln -s ~/.local/share/icons/* /usr/share/icons

# Set Breeze theme, color scheme, icons, and cursors
lookandfeeltool -a org.kde.breezedark.desktop
.config/theme-setter/setters/plasma.sh \
    $(get-theme --theme) $(get-theme --mode) $(get-theme --tone) \
    $(get-theme --icons) $(get-theme --cursors)

# Set dark color scheme for GTK
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# Enable DMS
systemctl --user enable --now dms

# Enable systemd services
sudo systemctl enable plasmalogin bluetooth docker

# Add user to Docker group
sudo gpasswd -a $USER docker

# Make zsh default shell
chsh -s $(which zsh)

# Delete unnecessary folders
sudo rm -rf ~/Documents ~/Music ~/Public ~/Videos ~/Templates ~/Pictures

# Apply Spicetify
# spicetify config inject_css 1 replace_colors 1 overwrite_assets 1 \
#   inject_theme_js 1
# spicetify config current_theme Comfy
# spicetify config color_scheme dynamic
# spicetify backup apply
