-- ~/.config/nvim/ftplugin/markdown.lua

-- Editing
vim.opt_local.textwidth = 100 -- No hard wrapping; renderers reflow
vim.opt_local.wrap = true -- Soft wrap long lines visually
vim.opt_local.linebreak = true -- Break at word boundaries, not mid-word
vim.opt_local.breakindent = true -- Wrapped lines preserve indentation
vim.opt_local.conceallevel = 2

vim.bo.omnifunc = nil
vim.bo.completefunc = nil
vim.opt_local.completeopt = "menu,menuone,noselect"
--- Formatoptions: strip everything that interferes with prose
vim.opt_local.formatoptions:remove({ "t", "c", "r", "o" })

--- Spell check
vim.opt_local.spell = true
vim.opt_local.spelllang = "en_us"

--- Navigation: move by visual lines, not logical lines (nicer with wrap=true)
vim.keymap.set("n", "j", "gj", { buffer = true, silent = true })
vim.keymap.set("n", "k", "gk", { buffer = true, silent = true })
