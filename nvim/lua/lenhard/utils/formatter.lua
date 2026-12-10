local M = {}

M.opts = {
  default_format_opts = { lsp_format = "never" },
  formatters_by_ft = {
    c = { "clang-format" },
    cs = { "csharpier" },
    css = { "prettier" },
    cpp = { "clang-format" },
    go = { "goimports" },
    java = { "google-java-format" },
    javascript = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    lua = { "luafmt" },
    markdown = { "prettier" },
    python = {
      "ruff_format",
      "ruff_organize_imports",
      "ruff_fix",
    },
    toml = { "taplo" },
  },
  formatters = {
    ["google-java-format"] = {
      args = { "--aosp", "-" },
    },
  },
  async = true,
  format_on_save = true,
}

M.config = function()
  require("conform").setup(M.opts)
end

return M
