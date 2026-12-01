-- lua/plugins/treesitter.lua
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local d = ev.data
        if d.spec.name == "nvim-treesitter" and (d.kind == "install" or d.kind == "update") then
            if not d.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
})

require("nvim-treesitter").install({ "lua", "vim", "vimdoc", "bash", "python" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "lua", "vim", "sh", "python" },
    callback = function() vim.treesitter.start() end,
})
