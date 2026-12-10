vim.pack.add({ "git@github.com:saghen/blink.lib", "git@github.com:saghen/blink.cmp" })

require("blink.cmp").build():wait(600000)
require("blink.cmp").setup({
  enabled = function()
    return not vim.tbl_contains({ "markdown", "gitcommit" }, vim.bo.filetype)
  end,
  snippets = { preset = "default" },
  completion = {
    list = { selection = { preselect = true, auto_insert = true } },
    menu = {
      auto_show = true,
      draw = {
        treesitter = { "lsp" },
        columns = {
          { "label" },
          { "kind_icon", "kind", gap = 1 },
        },
      },
    },
    documentation = { auto_show = true, auto_show_delay_ms = 500 },
  },
  sources = {
    default = function(ctx)
      local success, node = pcall(vim.treesitter.get_node)
      if success and node and vim.tbl_contains({ "comment", "line_comment", "block_comment" }, node:type()) then
        return { "buffer" }
      elseif vim.bo.filetype == "lua" then
        return { "lsp", "path" }
      else
        return { "lsp", "path", "snippets", "buffer" }
      end
    end,
    providers = {
      path = {
        opts = {
          get_cwd = function()
            return vim.fn.getcwd()
          end,
        },
      },
      snippets = {
        sources = {
          snippets = {
            opts = {
              paths = { "$HOME/.config/nvim/snippets" },
            },
          },
        },
      },
      lsp = {
        name = "LSP",
        module = "blink.cmp.sources.lsp",
        transform_items = function(_, items)
          return vim.tbl_filter(function(item)
            return item.kind ~= require("blink.cmp.types").CompletionItemKind.Keyword
          end, items)
        end,
      },
    },
  },
  fuzzy = { implementation = "prefer_rust_with_warning" },
  keymap = { preset = "default" },
  cmdline = {
    enabled = false,
    keymap = { preset = "inherit" },
    completion = { menu = { auto_show = true } },
  },
  signature = { enabled = true },
})
