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
    cmd = { "jetls", "serve" },
    filetypes = { "julia" },
    root_markers = { "Project.toml" },
})
vim.lsp.enable({ "lua_ls", "ty", "ruff", "ltex_plus", "jetls" })

--== Autocommands ==--
local lsp_augroup = vim.api.nvim_create_augroup("LspAuGroup", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = lsp_augroup,
    desc = "Implement keymaps for the current buffer once LSP has attached.",
    callback = function(ev)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "LSP [g]oto [d]efinition")
        map("gh", vim.lsp.buf.hover, "LSP [g]oto [h]over")
        map("gr", vim.lsp.buf.references, "LSP [g]oto [r]eferences")
        map("<leader>rn", vim.lsp.buf.rename, "LSP [r]e[n]ame")
        map("<leader>ca", vim.lsp.buf.code_action, "LSP [c]ode [a]ctions")
    end,
})
