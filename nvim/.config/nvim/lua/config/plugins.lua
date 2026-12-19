-- plugins.lua
--
-- Contains configuration for all other external plugins.

--== conform.nvim ==--
local conform = require("conform")
conform.setup({
    formatters_by_ft = {
        python = {
            -- Fix all auto-fixable linting errors.
            "ruff_fix",
            -- Run the Ruff formatter.
            "ruff_format",
            -- Organize imports automatically.
            "ruff_organize_imports",
        },
        tex = {
            -- Configuration file is located at `~/.config/tex-fmt/tex-fmt.toml`.
            "tex-fmt",
        },
    },
    format_after_save = {
        -- Allow asyncronous formatting to be applied after a save is triggered, which is useful for
        -- some plugins like Runic.jl, bundled with JETLS.jl, that are slow to apply changes.
        async = true,
        -- If a formatter isn't explicitly installed, fall back to the LSP implementation.
        lsp_format = "fallback",
    },
})
vim.keymap.set('n', "<leader>cf",
    function()
        conform.format({ async = true, lsp_format = "fallback" })
    end,
    { desc = "[c]onform.nvim [f]ormat" }
)

--== dropbar.nvim ==--
local dropbar = require("dropbar.api")
vim.keymap.set('n', "<leader>;", dropbar.pick, { desc = "pick symbols in winbar" })
vim.keymap.set('n', "[;", dropbar.goto_context_start, { desc = "go to start of current context" })
vim.keymap.set('n', "];", dropbar.select_next_context, { desc = "select next context" })

--== helpview.nvim ==--
local helpview = require("helpview")
helpview.setup({
    preview = {
        icon_provider = "mini",
    },
})

--== iron.nvim ==--
local iron_core = require("iron.core")
local iron_view = require("iron.view")

local function send_current_file()
    -- Reference relative path to allow calling files from a subdirectory like `src/`.
    local file = vim.fn.expand("%:.")
    iron_core.send(nil, { string.format('include("%s"); main()\n', file) })
end

iron_core.setup({
    config = {
        repl_definition = {
            julia = {
                -- Works for script files that call Julia projects.
                command = { "julia", "--project", "--banner=no" },
                block_dividers = { "#%%" },
            },
        },
        repl_open_cmd = iron_view.split.vertical.rightbelow("%40"),
    },
    keymaps = {
        toggle_repl = "<leader>rr",
        restart_repl = "<leader>rR",
        -- Send file is redefined below, so this is unused.
        -- send_file = "<leader>sf",
        send_line = "<leader>sl",
        send_paragraph = "<leader>sp",
        send_until_cursor = "<leader>su",
        send_mark = "<leader>sm",
        send_code_block = "<leader>sb",
        send_code_block_and_move = "<leader>sn",
        exit = "<leader>sq",
        clear = "<leader>cl",
    },
    highlight = { italic = true },
    ignore_blank_lines = true,
})

local iron_augroup = vim.api.nvim_create_augroup("IronAuGroup", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    group = iron_augroup,
    desc = "Send Julia files to the REPL via iron.nvim.",
    pattern = "julia",
    callback = function(ev)
        vim.keymap.set('n', "<leader>sf", send_current_file, { buffer = ev.buf, desc = "[s]end [f]ile to Julia REPL" })
    end
})

--== neogen ==--
require("neogen").setup()

--== render-markdown.nvim ==--
require("render-markdown").setup()

--== vimtex ==--
-- Note that zathura needs an extension to open PDFs.
vim.g.vimtex_view_method = "zathura"
-- Prevent warnings from opening the error dialog box each time the document is compiled.
vim.g.vimtex_quickfix_open_on_warning = 0
-- Enable shell escape for svg, minted, etc.
vim.g.vimtex_compiler_latexmk = {
    options = {
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
        "-shell-escape",
    },
}
