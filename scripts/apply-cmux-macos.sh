#!/usr/bin/env bash
set -euo pipefail

defaults write com.cmuxterm.app appearanceMode -string dark
defaults write com.cmuxterm.app browserThemeMode -string dark
defaults write com.cmuxterm.app sidebarBlendMode -string withinWindow
defaults write com.cmuxterm.app sidebarBlurOpacity -float 1
defaults write com.cmuxterm.app sidebarMaterial -string sidebar

echo "cmux defaults applied. Fully quit and reopen cmux to see changes."
