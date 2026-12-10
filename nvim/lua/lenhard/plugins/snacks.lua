vim.pack.add({
  { src = "git@github.com:folke/snacks.nvim.git" }
})

require("snacks").setup({
  bigfile = { enabled = true },
  indent = {
    enabled = false,
    filter = function (buf)
      local excluded = {
        markdown = true,
        toml = true,
        rasi = true,
        text = true,
        mason = true,
        trouble = true,
        help = true,
        tutor = true,
        pager = true,
        gitconfig = true,
        ["checkhealth"] = true
      }
      return not excluded[vim.bo[buf].filetype]
    end
  },
  input = { enabled = true },
  picker = { enabled = true },
  quickfile = { enabled = true },
  rename = { enabled = true }
})

local Snacks = require("snacks")

vim.keymap.set("n", "<leader>fb", function ()
  Snacks.picker.buffers()
end, { desc = "Buffers" }
)

vim.keymap.set("n", "<leader>fc", function ()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Config File" }
)

vim.keymap.set("n", "<leader>ff", function ()
  Snacks.picker.files()
end, { desc = "Find Files" }
)

vim.keymap.set("n", "<leader>fg", function ()
  Snacks.picker.git_files()
end, { desc = "Find Git Files" }
)

vim.keymap.set("n", "<leader>fp", function ()
  Snacks.picker.projects()
end, { desc = "Projects" }
)

vim.keymap.set("n", "<leader>fr", function ()
  Snacks.picker.recent()
end, { desc = "Recent" }
)

vim.keymap.set("n", "<leader>rg", function ()
  Snacks.picker.grep()
end, { desc = "Grep" }
)

vim.keymap.set("n", "<leader>sh", function ()
  Snacks.picker.help()
end, { desc = "Help Pages" }
)

vim.keymap.set("n", "<leader>bd", function ()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" }
)
