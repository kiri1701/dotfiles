vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.fileencodings = { "ucs-boms", "utf-8", "euc-jp", "cp932" }
opt.backup = false
opt.swapfile = false
opt.autoread = true
opt.hidden = true
opt.clipboard:append("unnamed")
opt.mouse = "a"
opt.number = true
opt.cursorline = true
opt.virtualedit = "onemore"
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.scrolloff = 5
opt.ambiwidth = "double"
opt.signcolumn = "yes"
opt.termguicolors = true
opt.winborder = "rounded"
