# Neovim config with Nix flake managed plugin

Neovim configuration using Nix flakes for plugin management and lz.n for lazy loading.
Uses standard Neovim config structure with native Lua files instead of embedding Lua as strings in Nix.

## Features

- Nix flake managed plugins
- Lazy loading with [lz.n](https://github.com/lumen-oss/lz.n)
- Native Lua configuration files
- LSP, autocompletion, formatting, file navigation

## Prerequisites

- [Nix](https://nixos.org/download.html) with [flakes](https://nixos.wiki/wiki/Flakes) enabled
- [Neovim](https://neovim.io/) (I'm using 0.11, but 0.10+ should work too)
- [just](https://just.systems/) (optional, for build commands)

### Required system packages for plugins

**Search and file navigation:**

- [ripgrep](https://github.com/BurntSushi/ripgrep) - Fast text search tool (used by Telescope)
- [fzf](https://github.com/junegunn/fzf) - Fuzzy finder (used by Telescope)

**Language servers:**

- [lua-language-server](https://github.com/LuaLS/lua-language-server) - Lua Language Server
- [nixd](https://github.com/nix-community/nixd) - Nix Language Server
- [bash-language-server](https://github.com/bash-lsp/bash-language-server) - Bash Language Server

**Code formatters:**

- [stylua](https://github.com/JohnnyMorganz/StyLua) - Lua code formatter
- [alejandra](https://github.com/kamadorueda/alejandra) - Nix code formatter
- [shfmt](https://github.com/mvdan/sh) - Shell script formatter
- [jq](https://github.com/jqlang/jq) - JSON processor and formatter (maybe there are better options for JSON formatting,
  I use it because it's lightweight and already included in my config)

Make sure these are available in your environment (add to your Nix config) so Neovim plugins work correctly.
Here are examples for different Nix setups:

### For NixOS/nix-darwin configuration

Add to your `configuration.nix`:

```nix
programs.neovim = {
  enable = true;
  viAlias = true; # optional
  vimAlias = true; # optional
};

environment.systemPackages = with pkgs; [
  just # optional
  ripgrep
  fzf
  lua-language-server
  stylua
  nixd
  alejandra
  bash-language-server
  shfmt
  jq
];
```

### For home-manager

Add to your `home.nix`:

```nix
programs.neovim = {
  enable = true;
  viAlias = true; # optional
  vimAlias = true; # optional
};

home.packages = with pkgs; [
  just # optional
  ripgrep
  fzf
  lua-language-server
  stylua
  nixd
  alejandra
  bash-language-server
  shfmt
  jq
];
```

## Usage

Clone this repo to neovim config directory and build.
If you want to use a different config directory, set `NVIM_APPNAME` env variable before cloning.
See https://neovim.io/doc/user/starting.html#_nvim_appname for details.
```shell
# this will change config directory to ~/.config/nvim-lznix
# add this to your shell config file if you want to make it permanent
# unset it to use default ~/.config/nvim
export NVIM_APPNAME=nvim-lznix
```

Skip above if you want to use default `~/.config/nvim`.
```bash
git clone https://github.com/bearoffwork/nvim-nix-lzn ~/.config/"${NVIM_APPNAME:-nvim}"

cd ~/.config/"${NVIM_APPNAME:-nvim}"
# install plugins
nix build . -o pack
# or if you have just installed
just build
```

## Plugins

### Core functionality
- [lz.n](https://github.com/lumen-oss/lz.n) - Plugin lazy loading manager
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configuration
- [blink.cmp](https://github.com/Saghen/blink.cmp) - Completion engine
- [conform.nvim](https://github.com/stevearc/conform.nvim) - Code formatting

### File management
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) - Fuzzy finder
- [oil.nvim](https://github.com/stevearc/oil.nvim) - File explorer as a buffer
- [mini.nvim](https://github.com/echasnovski/mini.nvim) - Collection of minimal modules:
  - [mini.files](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-files.md) - File manager
  - [mini.icons](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-icons.md) - Icon provider
  - [mini.misc](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-misc.md) - Miscellaneous utilities (auto root detection, etc.)

### UI and theming
- [catppuccin-nvim](https://github.com/catppuccin/nvim) - Color scheme
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Syntax highlighting

### Development
- [lazydev.nvim](https://github.com/folke/lazydev.nvim) - Lua development support
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) - Lua utility functions

All plugins are managed via nix flake and loaded lazily with lz.n for optimal startup performance.
