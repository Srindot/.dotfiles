-- Markdown rendering inside nvim (headings, callouts, checkboxes, tables, code),
-- plus images and $math$ drawn inline through kitty's graphics protocol.
--
--  <leader>om  toggle rendered / raw markdown
return {
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = "markdown", -- treesitter highlighting is started in treesitter.lua
        keys = {
            { "<leader>om", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown: toggle render" },
        },
        opts = {
            latex = { enabled = false },          -- snacks.image renders math instead
            completions = { lsp = { enabled = true } }, -- callout / checkbox completion in cmp
        },
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            image = {
                enabled = true,
                doc = { inline = true, max_width = 80, max_height = 30 },
                math = { enabled = true }, -- renders $...$ / $$...$$ with pdflatex
            },
        },
    },
}
