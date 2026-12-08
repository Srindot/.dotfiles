-- which-key: press <Space> (or g, [, ], ") and wait to see every key you can press next
return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "modern",
        spec = {
            { "<leader>s", group = "search" },
            { "<leader>g", group = "git" },
            { "<leader>h", group = "git hunk", mode = { "n", "x" } },
            { "<leader>o", group = "obsidian / notes" },
            { "<leader>t", group = "toggle" },
            { "<leader>b", group = "buffer" },
            { "<leader>m", group = "make (format / rain)" },
            { "<leader>c", group = "code" },
            { "<leader>r", group = "replace / restore" },
            { "gr", group = "lsp" },
        },
    },
    keys = {
        { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Keys for this buffer" },
    },
}
