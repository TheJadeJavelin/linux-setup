
#!/usr/bin/env bash

set -euo pipefail

repo="https://github.com/TheJadeJavelin/linux-setup.git"
target="$HOME/linux-setup"

# Install Git if missing
if ! command -v git >/dev/null 2>&1; then
    sudo pacman -Syu --needed git
fi

# Clone or update repository
if [[ ! -d "$target" ]]; then
    git clone --depth 1 "$repo" "$target"
else
    git -C "$target" pull --ff-only
fi

# Run installer
cd "$target"
bash install.sh
