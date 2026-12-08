-- 1. DISABLE NETRW
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("nvim-tree").setup({
            hijack_netrw = true,
            -- `nvim .` is handled below (tree on the right + dashboard in the middle),
            -- so the tree must not take over the whole window.
            hijack_directories = { enable = false },
            update_focused_file = { enable = true },
            view = {
                width = 32,
                side = "right",
            },
            renderer = {
                root_folder_label = ":~:s?$?/..?",
                highlight_git = "name",
                indent_markers = { enable = true },
                icons = {
                    git_placement = "after",
                    glyphs = {
                        git = {
                            unstaged = "✗", staged = "✓", unmerged = "",
                            renamed = "➜", untracked = "★", deleted = "", ignored = "◌",
                        },
                    },
                },
            },
            diagnostics = { enable = true, show_on_dirs = true },
        })

        -- Keybinds
        vim.keymap.set("n", "<leader>pv", ":NvimTreeFocus<CR>")
        vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>")

        vim.api.nvim_create_autocmd("QuitPre", {
            -- :q with only the tree + one editor window left quits nvim,
            -- no matter which of the two you are in (:q! discards changes)
            callback = function()
                local cur = vim.api.nvim_get_current_win()
                local tree_wins, others = {}, 0
                for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                    if vim.api.nvim_win_get_config(w).relative == "" then
                        if vim.bo[vim.api.nvim_win_get_buf(w)].filetype == "NvimTree" then
                            table.insert(tree_wins, w)
                        else
                            others = others + 1
                        end
                    end
                end
                if #tree_wins == 0 or others > 1 then return end
                if vim.tbl_contains(tree_wins, cur) then
                    -- quitting from inside the tree: quit everything after this :q
                    local bang = vim.fn.histget("cmd", -1):match("^%s*%a+!") ~= nil
                    vim.schedule(function() vim.cmd(bang and "qa!" or "confirm qa") end)
                else
                    for _, w in ipairs(tree_wins) do vim.api.nvim_win_close(w, true) end
                end
            end,
        })

        -- ── Layout: tree on the right, dashboard in the middle ───────────────
        local function main_win()
            for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                local b = vim.api.nvim_win_get_buf(w)
                if vim.api.nvim_win_get_config(w).relative == "" and vim.bo[b].filetype ~= "NvimTree" then
                    return w
                end
            end
        end

        -- restore this folder's session, keeping the tree on the right
        _G.srindot_restore_session = function()
            local ok, persistence = pcall(require, "persistence")
            if not ok then return end
            if vim.fn.filereadable(persistence.current()) == 0 then
                vim.notify("No saved session for this folder", vim.log.levels.INFO)
                return
            end
            persistence.load()
            vim.schedule(function()
                require("nvim-tree.api").tree.open()
                vim.cmd.wincmd("p")
            end)
        end

        -- project view: no menu, just what is going on in this folder
        local function project_sections()
            local name = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
            local in_git = vim.fs.root(vim.fn.getcwd(), ".git") ~= nil
            return {
                { section = "header", padding = 1 },
                { text = { { "\u{f07c}  " .. name, hl = "SnacksDashboardHeader" } }, align = "center", padding = 2 },
                { icon = "\u{f0e2} ", key = "s", desc = "Restore session", action = function() _G.srindot_restore_session() end, padding = 1 },
                { icon = "\u{f1da} ", title = "Recent here", section = "recent_files", cwd = true, limit = 8, indent = 2, padding = 2 },
                in_git and {
                    icon = "\u{e725} ", title = "Git", section = "terminal", cmd = "git -c color.status=always status --short --branch",
                    height = 10, padding = 1, ttl = 0, indent = 3,
                } or nil,
            }
        end

        local function show_dashboard()
            local win = main_win()
            if not win then return end
            local buf = vim.api.nvim_create_buf(false, true)
            vim.api.nvim_win_set_buf(win, buf)
            vim.api.nvim_set_current_win(win)
            Snacks.dashboard.open({ buf = buf, win = win, sections = project_sections() })
        end

        local grp = vim.api.nvim_create_augroup("srindot_layout", { clear = true })

        -- `nvim <dir>`: cd there, tree on the right, dashboard in the middle
        vim.api.nvim_create_autocmd("VimEnter", {
            group = grp,
            callback = function()
                if vim.fn.argc() ~= 1 or vim.fn.isdirectory(vim.fn.argv(0)) == 0 then return end
                local dirbuf = vim.api.nvim_get_current_buf()
                vim.cmd.cd(vim.fn.fnameescape(vim.fn.argv(0)))
                require("nvim-tree.api").tree.open()
                show_dashboard() -- also moves the cursor back to the middle
                pcall(vim.api.nvim_buf_delete, dirbuf, { force = true })
            end,
        })

        -- closed the last file (Alt-w / Space bd): show the dashboard again
        vim.api.nvim_create_autocmd("BufDelete", {
            group = grp,
            callback = function(ev)
                if vim.v.exiting ~= vim.NIL or vim.api.nvim_buf_get_name(ev.buf) == "" then return end
                vim.schedule(function()
                    for _, b in ipairs(vim.api.nvim_list_bufs()) do
                        if vim.bo[b].buflisted and vim.api.nvim_buf_get_name(b) ~= "" then return end
                    end
                    local win = main_win()
                    if not win then return end
                    local b = vim.api.nvim_win_get_buf(win)
                    local empty = vim.bo[b].buftype == "" and vim.api.nvim_buf_get_name(b) == ""
                        and not vim.bo[b].modified and vim.api.nvim_buf_line_count(b) == 1
                        and vim.api.nvim_buf_get_lines(b, 0, 1, false)[1] == ""
                    if empty then
                        show_dashboard()
                        if vim.api.nvim_buf_is_valid(b) and not vim.bo[b].modified then
                            pcall(vim.api.nvim_buf_delete, b, {})
                        end
                    end
                end)
            end,
        })
    end,
}
