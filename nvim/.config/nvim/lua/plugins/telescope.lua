return {
    'nvim-telescope/telescope.nvim',
    -- FIX: Version 0.1.8 is the most stable for modern Arch/Neovim
    tag = '0.1.8',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- faster + smarter fuzzy matching (compiled with make)
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
        require('telescope').setup({
            defaults = {
                -- THE CRASH FIX: Disabling treesitter in the previewer stops the
                -- 'ft_to_lang' nil value error you saw in the screenshot.
                preview = {
                    treesitter = false,
                },
                -- Keeps the search results clean for your project folders
                file_ignore_patterns = { "node_modules", ".git/", "target/", "build/" },
                prompt_prefix = "   ",
                selection_caret = " ",
                entry_prefix = "  ",
                sorting_strategy = "ascending", -- results flow down from the prompt
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = { prompt_position = "top", preview_width = 0.55 },
                    width = 0.87,
                    height = 0.80,
                },
                borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                winblend = 0,
            }
        })
        pcall(require('telescope').load_extension, 'fzf')
    end
}
