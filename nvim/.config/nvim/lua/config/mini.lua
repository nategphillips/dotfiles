-- mini.lua
--
-- Contains setup and configuration for plugins from the `mini.nvim` suite.

--== mini.clue ==--
local clue = require("mini.clue")
clue.setup({
    triggers = {
        { mode = { 'n', 'x' }, keys = "<leader>" },
    },
})

--== mini.completion ==--
require("mini.completion").setup()

--== mini.cursorword ==--
local cursorword = require("mini.cursorword")
cursorword.setup({
    -- Remove delay from highlights.
    delay = 0,
})
-- Highlight words instead of underlining them, don't highlight the word under the cursor.
vim.api.nvim_set_hl(0, "MiniCursorword", { link = "Visual", underline = false })
vim.api.nvim_set_hl(0, "MiniCursorwordCurrent", {})

--== mini.diff ==--
local diff = require("mini.diff")
diff.setup({
    view = {
        style = "sign",
        -- Use the same characters as `gitsigns.nvim`.
        signs = { add = '┃', change = '┃', delete = '┃' },
    },
    delay = {
        text_change = 0,
    },
})

--== mini.files ==--
local files = require("mini.files")
files.setup({
    -- Move deleted files into module-specific trash.
    options = { permanent_delete = false },
})
-- Map `<leader>e` to open the file explorer.
vim.keymap.set('n', "<leader>e", function() MiniFiles.open() end, { desc = "file [e]xplorer" })

--== mini.hipatterns ==--
local hipatterns = require("mini.hipatterns")
hipatterns.setup({
    highlighters = {
        -- Highlight standalone 'FIXME', 'HACK', 'TODO', and 'NOTE'.
        fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
        hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
        todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
        note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },

        -- Highlight hex color strings ('#rrggbb') using that color.
        hex_color = hipatterns.gen_highlighter.hex_color(),
    }
})

--== mini.icons ==--
require("mini.icons").setup()
-- Mock support for `nvim-web-devicons` for plugins that do not support `mini.icons`.
MiniIcons.mock_nvim_web_devicons()
-- Adds icons to the LSP popups from `mini.completion`.
MiniIcons.tweak_lsp_kind()

--== mini.indentscope ==--
local indentscope = require("mini.indentscope")
indentscope.setup({
    draw = {
        -- Remove delay in drawing the vertical lines and remove the animation.
        delay = 0,
        animation = indentscope.gen_animation.none(),
    },
    -- Use a scoping symbol with no vertical spaces.
    symbol = '│',
})

--== mini.move ==--
require("mini.move").setup()

--== mini.notify ==--
local notify = require("mini.notify")
notify.setup({
    -- Disable since it pings every time something is updated in LaTeX, for instance.
    lsp_progress = {
        enable = false,
    },
})
vim.keymap.set('n', "<leader>m", function() MiniNotify.show_history() end, { desc = "view [m]essage history" })

--== mini.pick ==--
require("mini.pick").setup()
vim.keymap.set('n', "<leader>ff", function() MiniPick.builtin.files() end, { desc = "[f]ind [f]iles" })
vim.keymap.set('n', "<leader>fw", function() MiniPick.builtin.grep_live() end, { desc = "[f]ind [w]ords" })
vim.keymap.set('n', "<leader>fb", function() MiniPick.builtin.buffers() end, { desc = "[f]ind [b]uffers" })

--== mini.starter ==--
require("mini.starter").setup()

--== mini.statusline ==--
require("mini.statusline").setup()

--== mini.tabline ==--
require("mini.tabline").setup()
