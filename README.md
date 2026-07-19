# Config Files

My tmux and neovim configuration files.

## Structure

```
├── nvim/          # Neovim configuration (LazyVim)
└── tmux/          # Tmux configuration
    └── .tmux/     # Tmux plugins
```

## Setup

Run the setup script to create symlinks:

```bash
./setup.sh
```

This will:
- Back up any existing configs
- Create symlinks to these config files
- Install tmux plugins via TPM (if not already installed)

## Manual Setup

```bash
# Tmux
ln -sf ~/.config-files/tmux/.tmux.conf ~/.tmux.conf
ln -sf ~/.config-files/tmux/.tmux ~/.tmux

# Neovim
ln -sf ~/.config-files/nvim ~/.config/nvim
```

## Neovim Plugins

Plugins are managed by [LazyVim](https://www.lazyvim.org/). Open neovim and run `:Lazy` to manage.

## Tmux Plugins

Plugins are managed by [TPM](https://github.com/tmux-plugins/tpm). Press `prefix + I` to install.
