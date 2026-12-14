-- lua/plugins/colorscheme.lua
vim.pack.add({
    "https://github.com/morhetz/gruvbox",
})

vim.g.gruvbox_contrast_dark = "hard"   

vim.o.termguicolors = true
vim.o.background = "dark"             
vim.cmd.colorscheme("gruvbox")
