vim.keymap.set("n", "-", function ()
  local name = vim.api.nvim_buf_get_name(0)
  local dir
  if name == "" then
    dir = vim.uv.cwd()
  elseif vim.fn.isdirectory(name) == 1 then
    dir = vim.fs.dirname(vim.fs.normalize(name)) -- in a dir buffer: go up
  else
    dir = vim.fs.dirname(name)
  end
  vim.cmd.edit(vim.fn.fnameescape(dir))
end, { desc = "Open parent directory" }
)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move highlighted text down" })

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move highlighted text up" })

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- greatest remap ever
vim.keymap.set("x", "<leader>p", [["_dP]])

-- next greatest remap ever : asbjornHaland
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copies highlighted text locally" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copies highlighted text globally" })

vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])
vim.keymap.set("n", "<Q>", "<nop>")

vim.keymap.set("n", "<leader>u", function ()
  vim.cmd.packadd("nvim.undotree")
  vim.cmd.Undotree()
end)
