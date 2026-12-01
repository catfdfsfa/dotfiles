-- lua/plugins/tiny-cmdline.lua
vim.o.cmdheight = 0
require("vim._core.ui2").enable({})

vim.pack.add({
    "https://github.com/rachartier/tiny-cmdline.nvim",
})

local function cmdline_hl()
    local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
    local border = vim.api.nvim_get_hl(0, { name = "FloatBorder", link = false })
    vim.api.nvim_set_hl(0, "TinyCmdlineNormal", { fg = normal.fg, bg = normal.bg })
    vim.api.nvim_set_hl(0, "TinyCmdlineBorder", { fg = border.fg, bg = normal.bg })
end

cmdline_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = cmdline_hl })
