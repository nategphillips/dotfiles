-- colorscheme.lua
--
-- Load and configure the colorscheme.

local catppuccin = require("catppuccin")
catppuccin.setup({
    flavour = "mocha",
    integrations = {
        dropbar = {
            enabled = true,
            color_mode = true,
        },
        mason = true,
        mini = {
            enabled = true,
            indentscope_color = "",
        },
        treesitter = true,
        render_markdown = true,
    },
})
vim.cmd.colorscheme("catppuccin-mocha")
