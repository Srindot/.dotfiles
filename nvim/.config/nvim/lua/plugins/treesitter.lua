-- Treesitter (main branch): parsers + highlighting.
-- Needs: tree-sitter CLI >= 0.26.1 (cargo install --locked tree-sitter-cli) and a C compiler.
-- :TSUpdate updates parsers, :checkhealth nvim-treesitter for problems.
local parsers = {
    "bash", "c", "cpp", "lua", "python", "json", "yaml", "toml",
    "vim", "vimdoc", "query", "regex",
    "markdown", "markdown_inline", "html",
    "latex", "bibtex", -- latex: math in markdown (snacks.image, render-markdown)
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
        -- no-op for parsers already installed
        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("srindot_treesitter", { clear = true }),
            callback = function(ev)
                -- vimtex does its own (better) highlighting for .tex
                if ev.match == "tex" then return end
                -- starts only if a parser exists for this filetype
                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end,
}
