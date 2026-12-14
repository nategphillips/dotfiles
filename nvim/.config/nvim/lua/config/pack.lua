-- pack.lua
--
-- Loads built-in and external plugins using `vim.pack()`.

--== Built-in plugins ==--
vim.cmd.packadd("nvim.undotree")
-- Open undotree with a short keymap.
vim.keymap.set('n', "<leader>ut", function() require("undotree").open() end, { desc = "[u]ndo [t]ree" })

--== External plugins ==--
vim.pack.add({
    -- catppuccin - pastel colorscheme.
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
    -- conform.nvim - calls formatters from the command line.
    "https://github.com/stevearc/conform.nvim",
    -- dropbar.nvim - IDE-like breadcrumbs that follow scopes.
    "https://github.com/Bekaboo/dropbar.nvim",
    -- helpview.nvim - vimdoc/helpfile viewer.
    "https://github.com/OXY2DEV/helpview.nvim",
    -- iron.nvim - an interactive REPL.
    "https://github.com/Vigemus/iron.nvim",
    -- neogen - annotation generator for docstrings, etc.
    "https://github.com/danymat/neogen",
    -- nvim-lspconfig - quickstart configurations for LSP.
    "https://github.com/neovim/nvim-lspconfig",
    -- nvim-treesitter - Treesitter configurations and abstraction layer.
    "https://github.com/nvim-treesitter/nvim-treesitter",
    -- mason.nvim - a plugin manager for LSP servers, formatters, and linters.
    "https://github.com/mason-org/mason.nvim",
    -- mason-lspconfig.nvim - an interface between `mason.nvim` and `nvim-lspconfig`.
    "https://github.com/mason-org/mason-lspconfig.nvim",
    -- mini.nvim - a suite of small, useful plugins.
    "https://github.com/nvim-mini/mini.nvim",
    -- render-markdown.nvim - improve markdown viewing.
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
    -- vimtex - handles compilation for LaTeX files.
    "https://github.com/lervag/vimtex",
    -- vim-tmux-navigator - allows for navigation between tmux panes and nvim splits.
    "https://github.com/christoomey/vim-tmux-navigator",
})
