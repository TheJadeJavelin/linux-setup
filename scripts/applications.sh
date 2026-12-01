#!/usr/bin/env bash

set -euo pipefail

# Native applications
packages=(
    steam
    flatpak
)

sudo pacman -S --needed "${packages[@]}"

# Configure Flathub
flatpak remote-add --user --if-not-exists \
    flathub https://flathub.org/repo/flathub.flatpakrepo

# Install Waterfox
flatpak install --user -y flathub net.waterfox.waterfox
