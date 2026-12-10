# dotfiles

My Arch Linux + Hyprland setup, managed with GNU Stow.

![desktop](screenshot.png)

## What's in here

- **hypr** – Hyprland, written in the Lua config format (0.55+), plus hyprpaper and hyprlock
- **nvim** – Neovim nightly config
- **ghostty** – terminal, using Maple Mono NF
- **waybar** – status bar
- **rofi** – launcher
- **cava** – audio visualizer
- **git** – `.gitconfig` and global gitignore
- **home** – loose files that go straight in `~` (`.bashrc`, `.editorconfig`)
- **scripts** – my Neovim build/update script

Colorscheme is Kanagawa Wave wherever I can get it.

## Neovim

I run nightly and build it from source with Zig:

```sh
zig build -Dluajit=true -Doptimize=ReleaseFast --prefix /usr/local
```

Plugins are managed with the built-in `vim.pack`, and LSP is set up with plain
`vim.lsp.config` / `vim.lsp.enable` from `ftplugin/` files, no plugin manager or
lspconfig layer. I dropped oil.nvim and use the builtin directory buffers with
my own file-op keymaps instead.

Main plugins: blink.cmp, conform.nvim, snacks.nvim, trouble.nvim, harpoon,
vim-fugitive, nvim-dap, mason, mini.icons, kanagawa.nvim.

## Install

```sh
git clone https://github.com/lenhard01/dotfiles ~/.dotfiles
cd ~/.dotfiles
stow nvim ghostty hypr waybar rofi
```

Pick whichever packages you want. Most of this is tuned for my ThinkPad X270
(1366x768), so expect to change monitor and scaling settings in `hypr`.
