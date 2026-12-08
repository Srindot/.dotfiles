vim.g.netrw_banner = 0
vim.opt.nu = true             -- line numbers
vim.opt.relativenumber = true -- relative numbers for jumps (5j, 12k)

vim.opt.tabstop = 4           -- tabs are 4 spaces
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.ignorecase = true     -- search is case-insensitive...
vim.opt.smartcase = true      -- ...unless you type a capital
vim.opt.inccommand = "split"  -- live preview of :s (great with <Space>rw)
vim.opt.scrolloff = 8         -- keep 8 lines around the cursor
vim.opt.splitright = true     -- new splits open right / below
vim.opt.splitbelow = true
vim.opt.undofile = true       -- undo survives closing the file
vim.opt.updatetime = 250      -- faster gitsigns / diagnostics
vim.opt.timeoutlen = 400      -- which-key popup delay
vim.opt.confirm = true        -- ask to save instead of failing on :q

if not vim.g.vscode then
    vim.opt.signcolumn = "yes"  -- no text jumping when signs appear
    vim.opt.cursorline = true
    vim.opt.mouse = "a"
    vim.opt.breakindent = true
    vim.opt.list = true         -- show tabs / trailing spaces
    vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

    -- looks
    vim.opt.termguicolors = true
    vim.opt.showmode = false        -- lualine already shows the mode
    vim.opt.laststatus = 3          -- one statusline across all splits
    vim.opt.pumheight = 12          -- completion menu never fills the screen
    vim.opt.smoothscroll = true
    vim.opt.fillchars = { eob = " ", fold = " ", foldopen = "▾", foldclose = "▸", foldsep = " ", diff = "╱" }
    vim.opt.cursorlineopt = "number,line"
end

-- flash the text you just yanked
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("srindot_yank_hl", { clear = true }),
    callback = function() vim.hl.on_yank() end,
})
