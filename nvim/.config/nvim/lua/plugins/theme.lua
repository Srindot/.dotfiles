-- rose-pine (matches kitty / zathura), see-through background, tuned floats
return {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    config = function()
        require("rose-pine").setup({
            variant = "main",
            dim_inactive_windows = false,
            extend_background_behind_borders = true,
            styles = { bold = true, italic = true, transparency = true },
            highlight_groups = {
                -- floats: transparent body, soft iris borders
                NormalFloat = { bg = "none" },
                FloatBorder = { fg = "highlight_high", bg = "none" },
                FloatTitle = { fg = "iris", bg = "none", bold = true },
                -- line numbers: current one pops, the rest fade out
                CursorLineNr = { fg = "gold", bold = true },
                LineNr = { fg = "muted" },
                CursorLine = { bg = "highlight_low" },
                -- statusline / separators blend into the terminal
                StatusLine = { bg = "none" },
                StatusLineNC = { bg = "none" },
                WinSeparator = { fg = "highlight_med", bg = "none" },
                -- completion menu
                Pmenu = { fg = "subtle", bg = "none" },
                PmenuSel = { fg = "text", bg = "highlight_med", bold = true },
                PmenuSbar = { bg = "none" },
                PmenuThumb = { bg = "highlight_high" },
                -- telescope
                TelescopeBorder = { fg = "highlight_high", bg = "none" },
                TelescopeNormal = { bg = "none" },
                TelescopePromptNormal = { bg = "none" },
                TelescopePromptBorder = { fg = "iris", bg = "none" },
                TelescopePromptTitle = { fg = "base", bg = "iris", bold = true },
                TelescopePreviewTitle = { fg = "base", bg = "foam", bold = true },
                TelescopeResultsTitle = { fg = "base", bg = "rose", bold = true },
                TelescopeSelection = { fg = "text", bg = "highlight_med", bold = true },
                TelescopeSelectionCaret = { fg = "rose", bg = "highlight_med" },
                TelescopeMatching = { fg = "love", bold = true },
                -- nvim-tree
                NvimTreeNormal = { bg = "none" },
                NvimTreeWinSeparator = { fg = "highlight_med", bg = "none" },
                NvimTreeIndentMarker = { fg = "highlight_high" },
                NvimTreeRootFolder = { fg = "iris", bold = true },
                -- indent guides (snacks)
                SnacksIndent = { fg = "highlight_low" },
                SnacksIndentScope = { fg = "iris" },
                -- dashboard
                SnacksDashboardHeader = { fg = "iris" },
                SnacksDashboardIcon = { fg = "rose" },
                SnacksDashboardKey = { fg = "gold", bold = true },
                SnacksDashboardDesc = { fg = "text" },
                SnacksDashboardFooter = { fg = "muted", italic = true },
            },
        })
        vim.cmd.colorscheme("rose-pine")
    end,
}
