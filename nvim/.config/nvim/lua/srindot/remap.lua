-- =============================================================================
--  KEYBINDINGS   (leader = Space, localleader = \ for vimtex)
--  Same keys in the terminal and in VS Code (vscode-neovim): inside VS Code
--  the plugin keys call VS Code's own features instead.
--  Press <Space> and wait: which-key shows everything (terminal only).
-- =============================================================================
--
--  [FILES / SEARCH]                       [LSP]  (gr* = nvim 0.11+ defaults)
--  <Space>pv   file explorer              grd / gd   go to definition
--  <Space>sf   find files                 grr        references
--  <Space>sg   grep project               gri        implementation
--  <Space>sw   grep word / selection      grt        type definition
--  <Space>sb   open buffers               grD        declaration
--  <Space>s.   recent files               grn        rename
--  <Space>sh   help pages                 gra        code action
--  <Space>sk   keymaps                    K          hover docs
--  <Space>sd   diagnostics                gO / gW    symbols: file / workspace
--  <Space>sc   commands                   gl         line diagnostic popup
--  <Space>sr   resume last search         ]d / [d    next / prev diagnostic
--  <Space>sn   search nvim config         <Space>q   diagnostics -> list
--  <Space>/    fuzzy find in this file    <Space>th  toggle inlay hints
--  <Space>s/   grep in open files
--
--  [EDITING]                              [GIT]
--  J / K (vis) move selection             <Space>gs  status (fugitive)
--  Alt-j/k     move line                  <Space>gg  lazygit
--  < / > (vis) indent, keep selection     ]c / [c    next / prev hunk
--  J           join, cursor stays         <Space>hs  stage hunk (or selection)
--  <Space>rw   replace word everywhere    <Space>hr  reset hunk
--  <Space>mp   format file                <Space>hp  preview hunk
--  <Space>cx   chmod +x file              <Space>hb  blame line
--  <Space>u    undo tree                  <Space>hd  diff this file
--  =ap         reindent paragraph         ih         "inside hunk" text object
--  s / ss / ds / cs   surround
--
--  [CLIPBOARD]                            [WINDOWS / BUFFERS]
--  y           yank -> system clipboard   Ctrl-h/j/k/l  move between splits
--  <Space>X    cut  -> system clipboard   Ctrl-arrows   resize split
--  <Space>p    paste over, keep clipboard <Space>- / |  split below / right
--  <Space>d    delete, keep clipboard     Alt-q / Alt-e  prev / next tab
--                                         Alt-w / Alt-W  close tab / close all
--                                         Alt-t          open (or create) file
--                                         Alt-1..9 / 0   go to tab N / last tab
--                                         Alt-Tab        last file (needs GNOME Alt-Tab freed)
--                                         <Space>bd     close buffer
--  [TOGGLES]   <Space>tw wrap  <Space>ts spell
--  [MOVE]      Ctrl-d/u, n/N stay centred; j/k follow wrapped lines
--  [NOTES]     <Space>o...  obsidian (plugins/obsidian.lua)
--  [HELP]      F1 / <Space>ch  full cheatsheet (cheatsheet.md, searchable with /)
--  [OTHER]     Ctrl-s save, Esc clear highlight, Q disabled, <Space>mr make it rain
-- =============================================================================

vim.g.mapleader = " "
local map = vim.keymap.set

-- -----------------------------------------------------------------------------
-- Editing: works the same in the terminal and in VS Code
-- -----------------------------------------------------------------------------
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- j/k move by screen line on wrapped text, unless a count is given (5j)
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

map("n", "J", "mzJ`z", { desc = "Join lines, cursor stays" })
map("x", "<", "<gv", { desc = "Indent left, keep selection" })
map("x", ">", ">gv", { desc = "Indent right, keep selection" })
map("n", "=ap", "ma=ap'a", { desc = "Reindent paragraph" })
map("n", "Q", "<nop>")

map("n", "<leader>rw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
map("n", "<leader>cx", "<cmd>!chmod +x %<CR>", { silent = true, desc = "chmod +x file" })

-- clipboard: y already copies to the system clipboard (srindot/clipboard.lua)
map("x", "<leader>p", [["_dP]], { desc = "Paste over, keep clipboard" })
map({ "n", "x" }, "<leader>d", [["_d]], { desc = "Delete, keep clipboard" })
map("n", "<leader>X", '"+dd', { desc = "Cut line to system clipboard" })
map("x", "<leader>X", '"+d', { desc = "Cut selection to system clipboard" })

map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- -----------------------------------------------------------------------------
-- Inside VS Code: the same keys drive VS Code's features
-- -----------------------------------------------------------------------------
if vim.g.vscode then
    local vscode = require("vscode")
    local act = function(cmd, opts)
        return function() vscode.action(cmd, opts) end
    end

    -- files / search
    map("n", "<leader>pv", act("workbench.view.explorer"), { desc = "Explorer" })
    map("n", "<leader>sf", act("workbench.action.quickOpen"), { desc = "Find files" })
    map("n", "<leader>sg", act("workbench.action.findInFiles"), { desc = "Grep" })
    map("n", "<leader>sw", function()
        vscode.action("workbench.action.findInFiles", { args = { query = vim.fn.expand("<cword>") } })
    end, { desc = "Grep word" })
    map("n", "<leader>sb", act("workbench.action.showAllEditors"), { desc = "Open editors" })
    map("n", "<leader>s.", act("workbench.action.openRecent"), { desc = "Recent" })
    map("n", "<leader>sc", act("workbench.action.showCommands"), { desc = "Command palette" })
    map("n", "<leader>sk", act("workbench.action.openGlobalKeybindings"), { desc = "Keybindings" })
    map("n", "<leader>sd", act("workbench.actions.view.problems"), { desc = "Problems" })
    map("n", "<leader>q", act("workbench.actions.view.problems"), { desc = "Problems" })
    map("n", "<leader>/", act("actions.find"), { desc = "Find in file" })

    -- LSP
    map("n", "gd", act("editor.action.revealDefinition"))
    map("n", "grd", act("editor.action.revealDefinition"))
    map("n", "grr", act("editor.action.goToReferences"))
    map("n", "gri", act("editor.action.goToImplementation"))
    map("n", "grt", act("editor.action.goToTypeDefinition"))
    map("n", "grD", act("editor.action.revealDeclaration"))
    map("n", "grn", act("editor.action.rename"))
    map({ "n", "x" }, "gra", act("editor.action.quickFix"))
    map("n", "gO", act("workbench.action.gotoSymbol"))
    map("n", "gW", act("workbench.action.showAllSymbols"))
    map("n", "gl", act("editor.action.showHover"))
    map("n", "]d", act("editor.action.marker.nextInFiles"))
    map("n", "[d", act("editor.action.marker.prevInFiles"))
    map("n", "<leader>mp", act("editor.action.formatDocument"), { desc = "Format" })

    -- git
    map("n", "<leader>gs", act("workbench.view.scm"), { desc = "Source control" })
    map("n", "]c", act("workbench.action.editor.nextChange"))
    map("n", "[c", act("workbench.action.editor.previousChange"))
    map({ "n", "x" }, "<leader>hs", act("git.stageSelectedRanges"), { desc = "Stage hunk" })
    map({ "n", "x" }, "<leader>hr", act("git.revertSelectedRanges"), { desc = "Reset hunk" })
    map("n", "<leader>hp", act("editor.action.dirtydiff.next"), { desc = "Preview hunk" })
    map("n", "<leader>hd", act("git.openChange"), { desc = "Diff this file" })

    -- editors / splits / toggles
    map("x", "J", act("editor.action.moveLinesDownAction"))
    map("x", "K", act("editor.action.moveLinesUpAction"))
    map("n", "<A-j>", act("editor.action.moveLinesDownAction"))
    map("n", "<A-k>", act("editor.action.moveLinesUpAction"))
    -- browser-style tab keys (Alt-q/e/w/t) live in VS Code's keybindings.json
    map("n", "<leader>bd", act("workbench.action.closeActiveEditor"), { desc = "Close editor" })
    map("n", "<leader>-", act("workbench.action.splitEditorDown"))
    map("n", "<leader>|", act("workbench.action.splitEditorRight"))
    map("n", "<leader>tw", act("editor.action.toggleWordWrap"))
    return
end

-- -----------------------------------------------------------------------------
-- Terminal nvim only
-- -----------------------------------------------------------------------------
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save" })

-- move lines (selection: J/K, any mode: Alt-j/k)
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })

-- windows / buffers
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Taller" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Shorter" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Narrower" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Wider" })
map("n", "<leader>-", "<C-w>s", { desc = "Split below" })
map("n", "<leader>|", "<C-w>v", { desc = "Split right" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Close tab (keeps window layout)" })

-- browser-style tabs (work in normal + insert mode)
local function tab(fn)
    return function() vim.cmd.stopinsert(); fn() end
end
local function open_or_create()
    -- Telescope file finder; if nothing matches, Enter creates the typed path
    require("telescope.builtin").find_files({
        prompt_title = "Open file (Enter on no match = create)",
        attach_mappings = function(bufnr)
            local actions = require("telescope.actions")
            local state = require("telescope.actions.state")
            actions.select_default:replace(function()
                local entry = state.get_selected_entry()
                local typed = state.get_current_line()
                actions.close(bufnr)
                if entry then
                    vim.cmd.edit(vim.fn.fnameescape(entry.path or entry.value))
                elseif typed ~= "" then
                    vim.fn.mkdir(vim.fn.fnamemodify(typed, ":h"), "p")
                    vim.cmd.edit(vim.fn.fnameescape(typed))
                end
            end)
            return true
        end,
    })
end
map({ "n", "i" }, "<A-q>", tab(function() vim.cmd("BufferLineCyclePrev") end), { desc = "Prev tab" })
map({ "n", "i" }, "<A-e>", tab(function() vim.cmd("BufferLineCycleNext") end), { desc = "Next tab" })
map({ "n", "i" }, "<A-w>", tab(function() Snacks.bufdelete() end), { desc = "Close tab" })
map({ "n", "i" }, "<A-W>", tab(function() Snacks.bufdelete.all() end), { desc = "Close all tabs" })
map({ "n", "i" }, "<A-Tab>", tab(function() vim.cmd("buffer #") end), { desc = "Last file" })
map({ "n", "i" }, "<A-t>", tab(open_or_create), { desc = "Open / new file" })
for i = 1, 9 do -- Alt-1..9 jump to tab N (the number shown on the tab)
    map({ "n", "i" }, "<A-" .. i .. ">", tab(function() require("bufferline").go_to(i, true) end), { desc = "Go to tab " .. i })
end
map({ "n", "i" }, "<A-0>", tab(function() require("bufferline").go_to(-1, true) end), { desc = "Go to last tab" })

-- file explorer: focus nvim-tree, open it if closed
map("n", "<leader>pv", function()
    local view = require("nvim-tree.view")
    if view.is_visible() then
        view.focus()
    else
        vim.cmd("NvimTreeOpen")
    end
end, { desc = "File explorer" })

-- telescope
local tb = function(name, opts)
    return function() require("telescope.builtin")[name](opts) end
end
map("n", "<leader>sf", tb("find_files"), { desc = "Find files" })
map("n", "<leader>sg", tb("live_grep"), { desc = "Grep" })
map({ "n", "x" }, "<leader>sw", tb("grep_string"), { desc = "Grep word / selection" })
map("n", "<leader>sb", tb("buffers"), { desc = "Buffers" })
map("n", "<leader>s.", tb("oldfiles"), { desc = "Recent files" })
map("n", "<leader>sh", tb("help_tags"), { desc = "Help" })
map("n", "<leader>sk", tb("keymaps"), { desc = "Keymaps" })
map("n", "<leader>sd", tb("diagnostics"), { desc = "Diagnostics" })
map("n", "<leader>sc", tb("commands"), { desc = "Commands" })
map("n", "<leader>sr", tb("resume"), { desc = "Resume last search" })
map("n", "<leader>/", tb("current_buffer_fuzzy_find"), { desc = "Fuzzy find in file" })
map("n", "<leader>s/", function()
    require("telescope.builtin").live_grep({ grep_open_files = true, prompt_title = "Grep open files" })
end, { desc = "Grep open files" })
map("n", "<leader>sn", function()
    require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config"), follow = true })
end, { desc = "Search nvim config" })

-- diagnostics
map("n", "gl", vim.diagnostic.open_float, { desc = "Line diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })

-- LSP: extends nvim's built-in grn / gra / grr / gri / grt / gO / K
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("srindot_lsp_keys", { clear = true }),
    callback = function(ev)
        local b = function(desc) return { buffer = ev.buf, desc = desc } end
        local t = require("telescope.builtin")
        map("n", "gd", t.lsp_definitions, b("Definition"))
        map("n", "grd", t.lsp_definitions, b("Definition"))
        map("n", "grr", t.lsp_references, b("References"))
        map("n", "gri", t.lsp_implementations, b("Implementation"))
        map("n", "grt", t.lsp_type_definitions, b("Type definition"))
        map("n", "grD", vim.lsp.buf.declaration, b("Declaration"))
        map("n", "gO", t.lsp_document_symbols, b("File symbols"))
        map("n", "gW", t.lsp_dynamic_workspace_symbols, b("Workspace symbols"))
        map("n", "<leader>th", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
        end, b("Toggle inlay hints"))
    end,
})

-- format
map("n", "<leader>mp", function()
    require("conform").format({ lsp_fallback = true, async = false, timeout_ms = 500 })
end, { desc = "Format" })

-- git
map("n", "<leader>gs", vim.cmd.Git, { desc = "Git status (fugitive)" })
map("n", "<leader>gg", function()
    require("toggleterm.terminal").Terminal:new({ cmd = "lazygit", direction = "float", hidden = true }):toggle()
end, { desc = "Lazygit" })

-- cheatsheet: every key in a searchable float (/ to search, q to close)
local function cheatsheet()
    local win = Snacks.win({
        file = vim.fn.stdpath("config") .. "/cheatsheet.md",
        width = 0.8,
        height = 0.9,
        border = "rounded",
        title = " Cheatsheet   / search   n next   q close ",
        title_pos = "center",
        bo = { modifiable = false, readonly = true, filetype = "markdown" },
        wo = { wrap = false, spell = false, number = false, relativenumber = false, signcolumn = "no", conceallevel = 2 },
        keys = { q = "close" },
    })
    return win
end
map("n", "<F1>", cheatsheet, { desc = "Cheatsheet" })
map("n", "<leader>ch", cheatsheet, { desc = "Cheatsheet" })

-- toggles
map("n", "<leader>tw", "<cmd>set wrap!<CR>", { desc = "Toggle wrap" })
map("n", "<leader>ts", "<cmd>set spell!<CR>", { desc = "Toggle spell" })

-- fun
map("n", "<leader>mr", "<cmd>CellularAutomaton make_it_rain<CR>", { desc = "Make it rain" })
