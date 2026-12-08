-- vimtex: compile .tex with latexmk, view in zathura (SumatraPDF on Windows), SyncTeX both ways.
--
--  \ll  toggle continuous compile (recompiles on save)
--  \lv  forward search: jump zathura to the cursor line
--  \le  show errors/warnings        \lk  stop compiler
--  \lc  clean aux files             \lt  table of contents
--  Ctrl+click in zathura            inverse search: jump nvim to that line
--
-- Engine defaults to pdflatex. Per file, put on line 1:  %! TeX program = xelatex
return {
    "lervag/vimtex",
    lazy = false, -- vimtex must not be lazy-loaded
    init = function()
        if vim.fn.has("win32") == 1 then
            vim.g.vimtex_view_method = "sumatrapdf"
        else
            -- "zathura" needs xdotool (X11) to track and focus the viewer window.
            vim.g.vimtex_view_method = vim.fn.executable("xdotool") == 1 and "zathura" or "zathura_simple"
        end
        vim.g.vimtex_quickfix_open_on_warning = 0
    end,
}
