vim.pack.add({
  { src = "https://github.com/tpope/vim-fugitive" },
})

vim.keymap.set("n", "<leader>gg", ":Git<CR>", { desc = "[G]it" })
vim.keymap.set(
  "n",
  "<leader>gc",
  ":Git commit<CR>",
  { desc = "[G]it [C]ommit" }
)
vim.keymap.set(
  "n",
  "<leader>gr",
  ":Git rebase<CR>",
  { desc = "[G]it [R]ebase" }
)
vim.keymap.set("n", "<leader>gd", ":Git diff<CR>", { desc = "[G]it [D]iff" })
