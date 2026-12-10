vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy" },
  filetypes = { "c", "cpp" },
  root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd" },
  capabilities = {
    offsetEncoding = { "utf-8" },
  },
})

vim.lsp.enable("clangd")
