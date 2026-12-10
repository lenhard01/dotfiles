#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$(dirname "$0")/../logs"
source "$(dirname "$0")/../lib/utils.sh"

CONFIG_SRC="$HOME/.dotfiles/nvim"
CONFIG_DEST="$HOME/.config/nvim"

log "Linking Neovim config from $CONFIG_SRC → $CONFIG_DEST"
stow --target="$CONFIG_DEST" nvim

log "Neovim config successfully stowed."
