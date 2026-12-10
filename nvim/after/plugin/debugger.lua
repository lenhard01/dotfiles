vim.cmd('packadd nvim-dap')
vim.cmd('packadd nvim-dap-view')
vim.cmd('packadd nvim-dap-python')

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    vim.keymap.set("n", "<leader>db", require("dap").toggle_breakpoint)
    vim.keymap.set("n", "<leader>dc", require("dap").continue)
    vim.keymap.set("n", "<leader>ds", require("dap").step_over)
    vim.keymap.set("n", "<leader>di", require("dap").step_into)
    vim.keymap.set("n", "<leader>do", require("dap").step_out)
    vim.keymap.set("n", "<leader>dq", require("dap").terminate)
  end,
})
