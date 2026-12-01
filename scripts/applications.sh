#!/usr/bin/env bash

set -euo pipefail

# CachyOS - Personal Application Installer
# Installs selected applications from native repositories.

packages=(
    waterfox-bin
    steam
    discord
    heroic-games-launcher
    prismlauncher
    gimp
    proton-pass
)

echo "Installing applications..."

sudo pacman -Syu --needed "${packages[@]}"

echo "All applications installed successfully."
