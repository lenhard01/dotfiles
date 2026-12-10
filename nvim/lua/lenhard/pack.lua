vim.pack.add({
  { src = "https://github.com/echasnovski/mini.icons" },
  { src = "https://github.com/stevearc/conform.nvim" },
  { src = "https://github.com/williamboman/mason.nvim" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git" },
})

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local icons = require("mini.icons")
    icons.setup()

    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    require("lenhard.plugins.blink")
    require("lenhard.plugins.fugitive")
    require("lenhard.plugins.debugger")
    require("lenhard.utils.formatter").config()
  end,
})

require("lenhard.plugins.snacks")
