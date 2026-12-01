#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

# Verify operating system
source /etc/os-release

if [[ "${ID:-}" != "cachyos" ]]; then
    echo "This installer requires CachyOS."
    exit 1
fi

echo "=============================="
echo "   CachyOS - Personal Setup"
echo "=============================="

# Install applications
bash scripts/applications.sh

echo "=============================="
echo "   Installation complete!"
echo "=============================="
