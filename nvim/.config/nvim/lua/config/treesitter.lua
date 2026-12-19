-- treesitter.lua
--
-- Contains settings for `nvim-treesitter`.

local treesitter = require("nvim-treesitter")
local parsers = {
    "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "python",
    "julia", "rust", "yaml", "html", "bash", "powershell", "toml", "xml", "regex"
}
local patterns = {}
-- Not every Treesitter parser is the same as the file type detected, so the patterns need to be
-- registered by iterating through all possible filetypes for each language.
for _, lang in ipairs(parsers) do
    for _, filetype in ipairs(vim.treesitter.language.get_filetypes(lang)) do
        -- Prevents duplicate patterns when used with `vim.tbl_keys()` below.
        patterns[filetype] = true
    end
end

--== User commands ==--
-- Create a command to install all the selected parsers once instead of checking on every startup.
vim.api.nvim_create_user_command("InstallTSParsers",
    function()
        treesitter.install(parsers)
        vim.notify("Installing Treesitter parsers...")
    end,
    { desc = "Install treesitter parsers." }
)

--== Autocommands ==--
local treesitter_augroup = vim.api.nvim_create_augroup("TreesitterAuGroup", { clear = true })

-- Taken (roughly) from <https://mhpark.me/posts/update-treesitter-main/>.
vim.api.nvim_create_autocmd("FileType", {
    group = treesitter_augroup,
    desc = "Enable Treesitter when the requested parser is available.",
    pattern = vim.tbl_keys(patterns),
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(ev.buf, lang)
        end
    end
})

-- Taken from <https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack.html>.
vim.api.nvim_create_autocmd("PackChanged", {
    group = treesitter_augroup,
    desc = "Update Treesitter parsers whenever the plugin is updated.",
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        -- Update parsers whenever `nvim-treesitter` updates.
        if name == "nvim-treesitter" and kind == "update" then
            -- Make sure that `nvim-treesitter` is loaded to use `:TSUpdate`.
            if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd('TSUpdate')
        end
    end
})
