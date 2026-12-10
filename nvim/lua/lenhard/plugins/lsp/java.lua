vim.lsp.config("jdtls", {
  cmd = { "jdtls" },
  filetypes = { "java" },
  root_markers = {
    { "gradlew", "mvnw" },
    ".git",
  },
})

vim.lsp.semantic_tokens.enable(false, { bufnr = 0 })
vim.lsp.enable("jdtls")
