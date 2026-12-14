-- init.lua
--
-- Sets native Neovim options and loads all externally required configuration files.

--== Basics ==--
vim.o.number = true         -- Enable line numbers.
vim.o.relativenumber = true -- Enable relative line numbers.
vim.o.cursorline = true     -- Highlight the line and line number the cursor is on.
vim.o.scrolloff = 5         -- Set minimum number of lines before scrolling up and down.
vim.o.sidescrolloff = 10    -- Set minimum number of lines before scrolling left and right.
vim.o.mouse = 'a'           -- Enable mouse support for all modes.
vim.o.encoding = "utf-8"    -- Set UTF-8 encoding (default).
vim.o.conceallevel = 0      -- Don't conceal text (default).
vim.o.spell = true          -- Enable spell checking.
vim.o.spelllang = "en_us"   -- Set spelling locale to the US.

--== Cursor ==--
-- This is the same as the default option, just with blinking added in normal mode.
vim.o.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t-n:block-blinkon500-blinkoff500-TermCursor"

--== Diagnostics ==--
vim.o.signcolumn = "auto"     -- Enable the sign column only when necessary (default).
vim.diagnostic.config({
    virtual_text = true,      -- Enable virtual text popups for LSP warnings, etc.
    update_in_insert = false, -- Don't update diagnostics while in insert mode.
    underline = true,         -- Underline code where warnings appear.
    severity_sort = true,     -- Sort popups by severity.
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '',
            [vim.diagnostic.severity.WARN] = '',
            [vim.diagnostic.severity.INFO] = '',
            [vim.diagnostic.severity.HINT] = '',
        }
    }
})

--== Leader keys ==--
vim.g.mapleader = ' '      -- Set global leader key.
vim.g.maplocalleader = ' ' -- Set local (to a buffer) leader key.

--== Indentation ==--
vim.o.expandtab = true   -- Expand tabs to spaces.
vim.o.tabstop = 4        -- Set width of tabs.
vim.o.shiftwidth = 4     -- Number of spaces to use for autoindent.
vim.o.softtabstop = 4    -- Number of spaces that tab counts for.
vim.o.smartindent = true -- Smart autoindenting when starting a new line.
vim.o.autoindent = true  -- Copy indent from current line when starting a new line (default).
vim.o.list = true        -- Show <tab> and trailing spaces.

--== Search ==--
vim.o.ignorecase = true -- Ignore case when searching.
vim.o.smartcase = true  -- If search contains a capital, don't ignore case.

--== Visual ==--
vim.o.termguicolors = true -- Ensure 24-bit color in the TUI.
vim.o.colorcolumn = "100"  -- Set a visual ruler at 100 characters.

--== Files ==--
vim.o.undofile = true -- Enable persistent undo history for each file.
vim.o.confirm = true  -- Confirm before exiting a file without saving.

--== Keymaps ==--
-- Exit terminal mode with the same keybind as entering.
vim.keymap.set('t', "<C-/>", [[<C-\><C-n>:q<CR>]], { silent = true })
-- Create a tmux and Windows Terminal compatible mode, since <C-/> gets interpreted as <C-_>.
vim.keymap.set('t', "<C-_>", [[<C-\><C-n>:q<CR>]], { silent = true })
-- Remap <C-c> to trigger the InsertLeave command.
vim.keymap.set({ 'i', 'n', 'v' }, "<C-c>", "<Esc>")
-- Toggle word wrapping.
vim.keymap.set('n', "<leader>ww", ":set wrap!<CR>", { silent = true })
-- Open the diagnostic message under the cursorline.
vim.keymap.set('n', "<leader>dd", "<cmd>lua vim.diagnostic.open_float()<CR>", { silent = true })
-- Clear multicursors with <Esc> instead of <C-l>, since <C-l> is used for `vim-tmux-navigator`.
vim.keymap.set('n', "<Esc>", function()
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { silent = true })


--== Autocommands ==--
local init_augroup = vim.api.nvim_create_augroup("InitAuGroup", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
    group = init_augroup,
    desc = "Highlight when yanking (copying) text.",
    callback = function()
        vim.hl.hl_op()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = init_augroup,
    desc = "Conceal text like $\frac{1}{2}$ to ½ in TeX files.",
    pattern = "tex",
    callback = function()
        vim.opt_local.conceallevel = 2
    end,
})

vim.api.nvim_create_autocmd("UIEnter", {
    group = init_augroup,
    desc = "Sync clipboard between the OS and Neovim.",
    callback = function()
        vim.o.clipboard = "unnamedplus"
    end,
})

--== Config files ==--
require("config.pack")
require("config.colorscheme")
require("config.mini")
require("config.lsp")
require("config.treesitter")
require("config.plugins")
