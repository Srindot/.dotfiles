-- Buffer tabs along the top (like NvChad's tabufline), rose-pine colours.
--   <A-q>/<A-e>  prev / next tab      <A-w> close   <A-W> close all
--   <A-1..9>     go to tab N          <A-0> last tab
--   <A-t>        open / create file   <A-Tab> last file   (keys in remap.lua)
--   <leader>bp   pin tab              <leader>bo  close all others
--   <leader>bP   close unpinned       click a tab to jump, click its x or middle-click to close
return {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin tab" },
        { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", desc = "Close unpinned tabs" },
        { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other tabs" },
    },
    config = function()
        require("bufferline").setup({
            highlights = require("rose-pine.plugins.bufferline"),
            options = {
                mode = "buffers",
                numbers = "ordinal", -- 1 2 3 ... on each tab, matches Alt-1..9
                themable = true,
                separator_style = "thin",
                indicator = { style = "underline" },
                show_buffer_close_icons = true,    -- small x on each tab, like VS Code
                buffer_close_icon = "\u{f00d}",
                show_close_icon = false,
                always_show_bufferline = false, -- hidden when only one file is open
                close_command = function(n) Snacks.bufdelete(n) end,
                middle_mouse_command = function(n) Snacks.bufdelete(n) end,
                modified_icon = "\u{25cf}",
                diagnostics = "nvim_lsp",
                diagnostics_indicator = function(_, _, diag)
                    local s = {}
                    if diag.error then table.insert(s, "\u{f057} " .. diag.error) end
                    if diag.warning then table.insert(s, "\u{f071} " .. diag.warning) end
                    return table.concat(s, " ")
                end,
                offsets = {
                    { filetype = "NvimTree", text = "\u{f07b}  Files", highlight = "Directory", separator = true },
                },
            },
        })
    end,
}
