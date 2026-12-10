vim.pack.add({
  { src = "git@github.com:mfussenegger/nvim-dap.git" },
  { src = "git@github.com:igorlfs/nvim-dap-view.git" },
  { src = "git@github.com:mfussenegger/nvim-dap-python.git" },
})

require("dap-python").setup("uv")
require("dap-view").setup({
  winbar = {
    sections = {
      "watches",
      "scopes",
      "exceptions",
      "breakpoints",
      "threads",
      "repl",
    },
    show_keymap_hints = false,
    controls = {
      enabled = false,
      position = "right",
    },
  },
  auto_toggle = true,
  windows = {
    size = 0.45,
    position = "right",
    terminal = {
      size = 0.45,
      position = "right",
      -- List of debug adapters for which the terminal should be ALWAYS hidden
      hide = {},
    },
  },
})
require("dap").listeners.after.event_initialized["dapview"] =
  require("dap-view").open
require("dap").listeners.before.event_terminated["dapview"] =
  require("dap-view").close
require("dap").listeners.before.event_exited["dapview"] =
  require("dap-view").close

require("dap").configurations.python = {
  {
    type = "debugpy",
    request = "launch",
    name = "Launch file",
    program = "${file}",
    pythonPath = function()
      local venv = vim.fn.finddir(".venv", vim.fn.getcwd() .. ";")
      if venv ~= "" then
        return vim.fn.getcwd() .. "/" .. venv .. "/bin/python"
      end
      return "python3"
    end,
  },
}
