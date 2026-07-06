vim.g.mapleader = " "

require("config.lazy")
require("config.keymaps")




-- Line Numbers
vim.opt.number = true
-- vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Mouse
vim.opt.mouse = "a"

-- better scrolling
vim.opt.scrolloff = 8

-- persistent undo
vim.opt.undofile = true

-- split screen
vim.opt.splitright = true
vim.opt.splitbelow = true

-- clipboard 
vim.opt.clipboard = "unnamedplus"

vim.opt.showmatch = true
