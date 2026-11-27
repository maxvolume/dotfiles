vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.termguicolors = true
o.scrolloff = 8
o.laststatus = 3
o.showmode = false -- lualine shows the mode

o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

o.undofile = true
o.splitright = true
o.splitbelow = true
o.updatetime = 250
o.clipboard = "unnamedplus"

o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

o.completeopt = { "menuone", "noselect", "popup", "fuzzy" }
o.winborder = "rounded"
