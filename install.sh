#!/usr/bin/env bash

set -euo pipefail

# Midnight Titanium - CachyOS Setup

cd "$(dirname "${BASH_SOURCE[0]}")"

# Ensure we are running CachyOS
source /etc/os-release

if [[ "$ID" != "cachyos" ]]; then
    echo "This installer is designed for CachyOS."
    exit 1
fi

echo "Updating system..."
sudo pacman -Syu

echo "Installing applications..."
bash scripts/applications.sh

echo "Installation complete!"
