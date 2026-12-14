-- lsp.lua
--
-- Contains settings pertaining to the Language Server Protocol (LSP).

--== mason.nvim ==--
require("mason").setup()

--== mason-lspconfig.nvim ==--
local masonlsp = require("mason-lspconfig")
masonlsp.setup({
    ensure_installed = {
        "lua_ls",
        "ty",
        -- Ruff is installed here linting highlights while editing, but it's also called from the
        -- CLI via `conform.nvim`.
        "ruff",
        -- There's a huge memory leak with texlab for now, so don't use it.
        -- - <https://github.com/latex-lsp/texlab/issues/1551>
        -- - <https://github.com/neovim/neovim/issues/38968>
        "ltex_plus",
    }
})

--== nvim-lspconfig ==--
vim.lsp.config("jetls", {
    cmd = {
        "jetls",
        "serve",
    },
    filetypes = { "julia" },
    root_markers = { "Project.toml" },
})
vim.lsp.enable({ "lua_ls", "ty", "ruff", "texlab", "ltex_plus", "jetls" })

--== Autocommands ==--
local lsp_augroup = vim.api.nvim_create_augroup("LspAuGroup", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = lsp_augroup,
    desc = "Implement keymaps for LSP once one has attached to the current buffer.",
    callback = function()
        vim.keymap.set('n', "gd", vim.lsp.buf.definition, { desc = "LSP [g]oto [d]efinition" })
        vim.keymap.set('n', "gh", vim.lsp.buf.hover, { desc = "LSP [g]oto [h]over" })
        vim.keymap.set('n', "gr", vim.lsp.buf.references, { desc = "LSP [g]oto [r]eferences" })
        vim.keymap.set('n', "<leader>rn", vim.lsp.buf.rename, { desc = "LSP [r]e[n]ame" })
        vim.keymap.set('n', "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP [c]ode [a]ctions" })
    end,
})
