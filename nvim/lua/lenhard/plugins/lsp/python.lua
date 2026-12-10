vim.lsp.config("ruff", {
  filetypes = { "python" },
  cmd = { "ruff", "server" },
  root_markers = {
    { "pyproject.toml", "ruff.toml" },
    ".git"
  },
  init_options = {
    settings = {
      showSyntaxErrors = false
    }
  }
})

vim.lsp.config("ty", {
  filetypes = { "python" },
  cmd = { "ty", "server" },
  root_markers = {
    { "ty.toml", "pyproject.toml", "uv.lock", "venv", ".venv" },
    ".git"
  },
  settings = {
    ty = {
      showSyntaxErrors = true
    }
  }
})

vim.lsp.enable({ "ty", "ruff" })
