-- Small quality-of-life plugins
return {
    -- :SudaWrite saves a root-owned file (/etc/...) by asking for sudo.
    -- Smart edit: opening a file you can't write switches to suda automatically.
    {
        "lambdalisue/vim-suda",
        lazy = false,
        init = function() vim.g.suda_smart_edit = 1 end,
    },

    -- Detects each file's indentation (tabs / 2 / 4 spaces) and matches it.
    { "tpope/vim-sleuth", event = { "BufReadPre", "BufNewFile" } },

    -- Proper completion + docs for vim.* while editing the nvim config.
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
        },
    },

    -- TODO / FIXME / HACK / NOTE / WARN / PERF highlighted in comments.
    --   ]t / [t     next / prev todo
    --   <leader>st  search all todos (Telescope)
    {
        "folke/todo-comments.nvim",
        event = { "BufReadPost", "BufNewFile" },
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = { signs = false },
        keys = {
            { "]t", function() require("todo-comments").jump_next() end, desc = "Next todo" },
            { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev todo" },
            { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Search todos" },
        },
    },
}
