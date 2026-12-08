-- persistence: saves open tabs per folder on exit, restores them on demand
--   <leader>rs   restore this folder's session
--   s            restore session (on the `nvim .` project view)
return {
    "folke/persistence.nvim",
    event = "BufReadPre", -- start recording once a real file is opened
    opts = {},
    init = function()
        -- what a session remembers (no help/terminal/empty windows)
        vim.opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "folds" }
        -- the file tree can't be restored from a session; close it before saving
        vim.api.nvim_create_autocmd("User", {
            pattern = "PersistenceSavePre",
            callback = function() pcall(function() require("nvim-tree.api").tree.close() end) end,
        })
    end,
    keys = {
        { "<leader>rs", function() _G.srindot_restore_session() end, desc = "Restore session (this folder)" },
    },
}
