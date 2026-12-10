local opt = vim.opt
local g = vim.g

g.mapleader = " "
g.maplocalleader = "\\"

opt.guicursor = "a:blinkwait300-blinkon200-blinkoff150"

opt.number = true
opt.relativenumber = true

opt.wrap = false

opt.swapfile = false
opt.backup = false
opt.undodir = os.getenv("HOME") .. "/./undodir"
opt.undofile = true

opt.hlsearch = false
opt.incsearch = true

opt.termguicolors = true

opt.scrolloff = 999
-- opt.scrolloffpad = 1
opt.isfname:append("@-@")
opt.signcolumn = "yes"
opt.updatetime = 300

opt.autoread = true

opt.mouse = "a"

opt.laststatus = 3

opt.clipboard = "unnamedplus"

opt.conceallevel = 0
opt.showmode = true

opt.showcmd = false

opt.cursorline = true
opt.cursorlineopt = "number"

opt.confirm = true
opt.showtabline = 1
