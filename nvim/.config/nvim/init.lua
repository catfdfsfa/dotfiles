vim.opt.shortmess:append("I")
vim.g.mapleader = " "
vim.o.termguicolors = true

require("config.plugins")
require("config.options")
require("config.keymaps")
require("config.autocmds")
