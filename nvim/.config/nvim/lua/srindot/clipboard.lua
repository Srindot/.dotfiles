-- 1. CLIPBOARD SETUP
-- Yanks go to the system clipboard (and so into Pano); deletes stay inside nvim,
-- so dd/p, ddp, diw/p work like normal Vim without flooding Pano's history.
-- nvim finds the clipboard tool by itself; each OS just needs one installed:
--   X11 (Ubuntu): xclip         Wayland (Hyprland): wl-clipboard
--   WSL: win32yank.exe or clip.exe (built in)       Windows: built in

-- The last system clipboard content nvim has seen or written, so a pull only
-- happens when something new was copied outside nvim.
local last_clip = nil

-- Yank (y, yy, yiw, ...) into the unnamed register also copies it to the system clipboard.
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("srindot_clipboard_yank", { clear = true }),
    callback = function()
        local ev = vim.v.event
        if ev.operator ~= "y" or ev.regname ~= "" then
            return
        end
        vim.fn.setreg("+", ev.regcontents, ev.regtype)
        last_clip = vim.fn.getreg("+")
    end,
})

-- Auto sync: when nvim starts or regains focus, text newly copied elsewhere
-- (browser, Pano, another nvim) becomes what p pastes.
local function pull_system_clipboard()
    local ok, clip = pcall(vim.fn.getreg, "+")
    if not ok or clip == "" or clip == last_clip then
        return
    end
    last_clip = clip
    vim.fn.setreg('"', clip, vim.fn.getregtype("+"))
end

vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
    group = vim.api.nvim_create_augroup("srindot_clipboard_sync", { clear = true }),
    callback = pull_system_clipboard,
})

-- 2. KEYMAPS live in remap.lua: <leader>X cut to system clipboard,
-- <leader>p paste over a selection, <leader>d delete without touching registers.
