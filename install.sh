#!/bin/bash
set -e

TMUX_DIR="$HOME/.config/tmux"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$TMUX_DIR/scripts"

# Backup existing config
if [ -f "$TMUX_DIR/tmux.conf" ] && [ ! -L "$TMUX_DIR/tmux.conf" ]; then
    echo "Backing up existing tmux.conf to tmux.conf.bak"
    cp "$TMUX_DIR/tmux.conf" "$TMUX_DIR/tmux.conf.bak"
fi

# Symlink config and scripts
ln -sf "$SCRIPT_DIR/tmux.conf" "$TMUX_DIR/tmux.conf"
for script in "$SCRIPT_DIR"/scripts/*.sh; do
    ln -sf "$script" "$TMUX_DIR/scripts/$(basename "$script")"
done

echo "Done! Reload tmux config with: tmux source ~/.config/tmux/tmux.conf"
