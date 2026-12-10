# dotfiles

My Arch Linux + Hyprland setup, managed with GNU Stow.

## What's in here

- **hypr** – Hyprland, written in the Lua config format (0.55+), plus hyprpaper and hyprlock
- **nvim** – Neovim nightly config
- **ghostty** – terminal, using Maple Mono NF
- **waybar** – status bar
- **rofi** – launcher (theme is outdated and doesn't match the current setup)
- **cava** – audio visualizer
- **git** – `.gitconfig` and global gitignore
- **home** – loose files that go straight in `~` (`.bashrc`, `.editorconfig`)
- **scripts** – my Neovim build/update script

Most of this is tuned for my ThinkPad X270 (1366x768), so expect to change
monitor and scaling settings in `hypr`.

## Neovim

I run nightly and build it from source with Zig, using
[`build-nvim`](scripts/neovim/bin/build-nvim).

Plugins are managed with the built-in `vim.pack`. LSP uses the native
`vim.lsp.config` / `vim.lsp.enable`, with one file per language under
`lua/lenhard/plugins/lsp/`, no lspconfig. I dropped oil.nvim and use the
builtin directory buffers with my own file-op keymaps instead.

Main plugins: blink.cmp, conform.nvim, snacks.nvim, vim-fugitive, nvim-dap,
mason, mini.icons, kanagawa.nvim.
