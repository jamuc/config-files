#!/bin/bash

# Setup script for config files
# This creates symlinks from your home directory to these config files

set -e

CONFIG_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Setting up config files from: $CONFIG_DIR"

# Function to backup and symlink
link_file() {
    local src="$1"
    local dst="$2"
    
    if [ -L "$dst" ]; then
        echo "Removing existing symlink: $dst"
        rm "$dst"
    elif [ -e "$dst" ]; then
        echo "Backing up existing file: $dst -> ${dst}.backup"
        mv "$dst" "${dst}.backup"
    fi
    
    # Create parent directory if needed
    mkdir -p "$(dirname "$dst")"
    
    echo "Linking: $dst -> $src"
    ln -sf "$src" "$dst"
}

# Tmux config
echo ""
echo "=== Tmux ==="
link_file "$CONFIG_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_file "$CONFIG_DIR/tmux/.tmux" "$HOME/.tmux"

# Neovim config
echo ""
echo "=== Neovim ==="
link_file "$CONFIG_DIR/nvim" "$HOME/.config/nvim"

# Install TPM if not present
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    echo ""
    echo "=== Installing TPM ==="
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

echo ""
echo "✓ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Open tmux and press prefix + I to install tmux plugins"
echo "  2. Open neovim - plugins will auto-install on first launch"
