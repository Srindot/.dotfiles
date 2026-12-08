-- statusline: rounded "bubbles", one bar for all splits
return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    config = function()
        local function lsp_names()
            local names = {}
            for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                table.insert(names, c.name)
            end
            return #names > 0 and (" " .. table.concat(names, " ")) or ""
        end

        require("lualine").setup({
            options = {
                theme = "rose-pine", -- see-through middle because transparency is on
                globalstatus = true,
                component_separators = "",
                section_separators = { left = "", right = "" },
                disabled_filetypes = { statusline = { "snacks_dashboard" } },
            },
            sections = {
                lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
                lualine_b = { { "branch", icon = "" } },
                lualine_c = {
                    { "filetype", icon_only = true, padding = { left = 2, right = 0 } },
                    { "filename", path = 1, symbols = { modified = " ●", readonly = " ", unnamed = "" } },
                    { "diff", symbols = { added = " ", modified = " ", removed = " " } },
                },
                lualine_x = {
                    { "diagnostics", symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " } },
                    { lsp_names, color = { fg = "#908caa" } },
                },
                lualine_y = { "progress" },
                lualine_z = { { "location", separator = { right = "" }, left_padding = 2 } },
            },
            inactive_sections = {
                lualine_a = {}, lualine_b = {}, lualine_c = { "filename" },
                lualine_x = {}, lualine_y = {}, lualine_z = { "location" },
            },
            extensions = { "nvim-tree", "toggleterm", "fugitive", "lazy", "mason" },
        })
    end,
}
