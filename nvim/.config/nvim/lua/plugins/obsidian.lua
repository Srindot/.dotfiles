-- obsidian.nvim (community fork): Obsidian vault features inside nvim.
-- Cheat sheet lives in the vault: ~/obsafe/dev-tools/Nvim Obsidian Guide.md
return {
    "obsidian-nvim/obsidian.nvim",
    version = "*", -- Use latest release
    ft = "markdown",
    cmd = "Obsidian",
    init = function()
        -- Conceal markdown syntax so links/checkboxes render cleanly. Set on
        -- FileType so it is in place before the plugin's UI checks for it.
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "markdown",
            callback = function()
                vim.opt_local.conceallevel = 2
            end,
        })
    end,
    keys = {
        -- Find
        { "<leader>oq", "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian: find note by name" },
        { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Obsidian: search note contents" },
        { "<leader>og", "<cmd>Obsidian tags<cr>", desc = "Obsidian: find by tag" },
        -- Create
        { "<leader>on", "<cmd>Obsidian new<cr>", desc = "Obsidian: new note" },
        { "<leader>ot", "<cmd>Obsidian today<cr>", desc = "Obsidian: today's daily note" },
        { "<leader>oy", "<cmd>Obsidian yesterday<cr>", desc = "Obsidian: yesterday's daily note" },
        { "<leader>od", "<cmd>Obsidian dailies<cr>", desc = "Obsidian: list daily notes" },
        -- Current note
        { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian: backlinks" },
        { "<leader>ol", "<cmd>Obsidian links<cr>", desc = "Obsidian: links in this note" },
        { "<leader>oc", "<cmd>Obsidian toc<cr>", desc = "Obsidian: table of contents" },
        { "<leader>or", "<cmd>Obsidian rename<cr>", desc = "Obsidian: rename note (updates links)" },
        { "<leader>op", "<cmd>Obsidian paste_img<cr>", desc = "Obsidian: paste image" },
        { "<leader>ox", "<cmd>Obsidian toggle_checkbox<cr>", desc = "Obsidian: toggle checkbox" },
        { "<leader>oo", "<cmd>Obsidian open<cr>", desc = "Obsidian: open in Obsidian app" },
        -- Visual selection
        { "<leader>ok", ":Obsidian link<cr>", mode = "v", desc = "Obsidian: link selection to a note" },
        { "<leader>oe", ":Obsidian extract_note<cr>", mode = "v", desc = "Obsidian: extract selection to new note" },
    },
    opts = {
        legacy_commands = false, -- only the new `:Obsidian <subcommand>` form

        workspaces = {
            { name = "obsafe", path = "~/obsafe" },
        },

        picker = { name = "telescope.nvim" },

        -- Match the vault's Obsidian settings: new notes next to the current note,
        -- [[wiki links]], attachments in the same folder as the note, and daily
        -- notes in the vault root (Obsidian's daily-notes defaults).
        new_notes_location = "current_dir",
        link = { style = "wiki" },
        attachments = { folder = "./" },
        daily_notes = {
            folder = nil,
            date_format = "YYYY-MM-DD",
            workdays_only = false,
        },

        -- Name files after the title as typed ("Bank Details.md"), like the Obsidian app.
        note_id_func = function(title)
            if title == nil or title == "" then
                return os.date("%Y-%m-%d %H%M")
            end
            return (title:gsub('[\\/:*?"<>|]', ""))
        end,

        -- Never add or rewrite YAML properties: Obsidian owns them. This also
        -- keeps new notes blank instead of stamping id/aliases/tags into them.
        frontmatter = { enabled = false },

        completion = { min_chars = 2 },

        -- render-markdown.nvim draws the note; two concealers fight each other
        ui = { enable = false },
    },
    config = function(_, opts)
        require("obsidian").setup(opts)

        vim.api.nvim_create_autocmd("User", {
            pattern = "ObsidianNoteEnter",
            callback = function(ev)
                -- gf follows [[links]] too (Enter already does, via smart action).
                vim.keymap.set("n", "gf", "<cmd>Obsidian follow_link<cr>", { buffer = ev.buf, desc = "Obsidian: follow link" })
            end,
        })
    end,
}
