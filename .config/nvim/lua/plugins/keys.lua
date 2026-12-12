return {
    -- Fuzzy file/buffer/grep finder
    {
        "junegunn/fzf.vim",
        dependencies = { "junegunn/fzf" },
        cmd = { "Files", "Buffers", "Rg", "Ag", "Lines", "BLines", "Commits", "BCommits" },
        -- Set keybinding in keys -> `config` func _not_ run before plugin load
        keys = {
            { "<leader>f", "<cmd>Files<cr>", desc = "Find files (fzf)" },
        },
    },
    -- Change enclosing characters
    {
        "tpope/vim-surround",
        keys = {
            { "ys", desc = "Add surrounding" },
            { "cs", desc = "Change surrounding" },
            { "ds", desc = "Delete surrounding" },
            { "S",  mode = "v",                 desc = "Add surrounding in visual mode" },
            {
                "Sl",
                function()
                    local url = vim.trim(vim.fn.getreg("+"))
                    if url == "" then
                        return ""
                    end
                    vim.b.surround_108 = "[\r](" .. url .. ")"
                    return "<Plug>VSurroundl"
                end,
                mode = "x",
                ft = "markdown",
                expr = true,
                desc = "Wrap selection in Markdown link from clipboard",
            }
        },
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    }
}
