-- gitsigns: changed lines in the gutter + hunk actions (keys from kickstart.nvim)
return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local map = function(mode, l, r, desc)
                vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
            end

            map("n", "]c", function()
                if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
            end, "Next hunk")
            map("n", "[c", function()
                if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
            end, "Prev hunk")

            map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
            map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
            map("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selection")
            map("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selection")
            map("n", "<leader>hS", gs.stage_buffer, "Stage file")
            map("n", "<leader>hR", gs.reset_buffer, "Reset file")
            map("n", "<leader>hp", gs.preview_hunk_inline, "Preview hunk")
            map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
            map("n", "<leader>hd", gs.diffthis, "Diff this file")
            map("n", "<leader>tb", gs.toggle_current_line_blame, "Toggle inline blame")
            map({ "o", "x" }, "ih", gs.select_hunk, "Inside hunk")
        end,
    },
}
