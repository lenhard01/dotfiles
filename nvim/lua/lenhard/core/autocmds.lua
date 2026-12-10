vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "fugitive",
    "fugitiveblame",
    "git",
    "gitcommit",
    "gitrebase",
    "harpoon",
    "help",
    "qf",
  },
  callback = function(ev)
    vim.keymap.set("n", "q", "<cmd>close<CR>", {
      buffer = ev.buf,
      silent = true,
    })
  end,
})
