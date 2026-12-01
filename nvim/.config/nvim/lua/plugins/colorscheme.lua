-- lua/plugins/colorscheme.lua
vim.pack.add({
    "https://github.com/morhetz/gruvbox",
})

-- настройки задаются ДО применения темы
vim.g.gruvbox_contrast_dark = "hard"   -- soft | medium | hard (по желанию)

vim.o.termguicolors = true
vim.o.background = "dark"              -- или "light"
vim.cmd.colorscheme("gruvbox")
