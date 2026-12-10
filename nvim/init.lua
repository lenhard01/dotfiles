require("vim._core.ui2").enable({})

require("lenhard.core.init")
require("lenhard.pack")
require("lenhard.plugins.lsp.init")

vim.api.nvim_create_autocmd("LspAttach", {
  once = true,
  callback = function ()
    require("lenhard.core.diagnostics")
  end
})
