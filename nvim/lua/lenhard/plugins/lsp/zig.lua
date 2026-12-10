vim.lsp.config("zls", {
  cmd = { "zls" },
  filetypes = { "zig" },
  root_markers = { "build.zig", "build.zig.zon" },
})

vim.lsp.enable("zls")
