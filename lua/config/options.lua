vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- nvim-tree replaces netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local o = vim.opt
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.termguicolors = false -- use the terminal palette, see colors/terminal.lua
o.scrolloff = 8
o.wrap = false
o.splitright = true
o.splitbelow = true

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2

o.ignorecase = true
o.smartcase = true

o.clipboard = "unnamedplus"
o.undofile = true
o.updatetime = 250

vim.diagnostic.config({ virtual_text = true, severity_sort = true })

vim.cmd.colorscheme("terminal")
