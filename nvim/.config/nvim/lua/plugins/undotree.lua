-- undotree: browse every undo state of the file (persists thanks to undofile)
return {
    "mbbill/undotree",
    keys = {
        { "<leader>u", "<cmd>UndotreeToggle<CR><cmd>UndotreeFocus<CR>", desc = "Undo tree" },
    },
}
