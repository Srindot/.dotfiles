-- Eye candy (all snacks.nvim, already installed for images):
--   dashboard  start screen with recent files
--   indent     indent guides + animated current-scope line
--   scroll     smooth <C-d>/<C-u>/zz
--   input      pretty vim.ui.input (rename box, etc.)
--   words      highlight other uses of the word under the cursor
--   zen        <leader>z  distraction-free (centred text, everything else hidden)
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    keys = {
        { "<leader>z", function() Snacks.zen() end, desc = "Zen mode" },
    },
    opts = {
        indent = {
            enabled = true,
            indent = { char = "│" },
            scope = { char = "│" },
            animate = { duration = { step = 15, total = 250 } },
        },
        scroll = { enabled = true, animate = { duration = { step = 10, total = 150 } } },
        input = { enabled = true },
        words = { enabled = true },
        zen = { toggles = { dim = false, git_signs = false, diagnostics = false } },
        dashboard = {
            enabled = true,
            preset = {
                header = table.concat({
                    "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
                    "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
                    "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
                    "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
                    "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
                    "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
                }, "\n"),
                keys = {
                    { icon = " ", key = "f", desc = "Find file", action = ":Telescope find_files" },
                    { icon = " ", key = "g", desc = "Grep", action = ":Telescope live_grep" },
                    { icon = " ", key = "r", desc = "Recent", action = ":Telescope oldfiles" },
                    { icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
                    { icon = "󰠮 ", key = "o", desc = "Notes (obsafe)", action = ":cd ~/obsafe | Telescope find_files" },
                    { icon = " ", key = "c", desc = "Config", action = ":cd ~/.config/nvim | Telescope find_files" },
                    { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
                    { icon = " ", key = "q", desc = "Quit", action = ":qa" },
                },
            },
            sections = {
                { section = "header", padding = 2 },
                { section = "keys", gap = 1, padding = 2 },
                { icon = " ", title = "Recent", section = "recent_files", cwd = true, limit = 5, indent = 2, padding = 2 },
                { section = "startup" },
            },
        },
    },
}
