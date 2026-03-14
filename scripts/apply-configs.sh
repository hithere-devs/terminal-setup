#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$HOME/.config/ghostty"
cp "$ROOT_DIR/configs/zsh/.zshrc" "$HOME/.zshrc"
cp "$ROOT_DIR/configs/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"

echo "Applied .zshrc and Ghostty config."
echo "To import the Apple Terminal profile, run: open '$ROOT_DIR/configs/apple-terminal/catppuccin-mocha.terminal'"
echo "To apply cmux wrapper preferences, run: '$ROOT_DIR/scripts/apply-cmux-macos.sh'"
