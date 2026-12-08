-- Code-aware text objects: use them with any action (d, c, y, v).
--   af / if   function (around / inside)      daf  delete whole function
--   ac / ic   class                           cif  rewrite function body
--   aa / ia   argument                        daa  delete argument + comma
--   al / il   loop                            yal  copy a loop
--   ai / ii   if / else block                 vii  select inside an if
--   ]f / [f   next / prev function start      ]F / [F  function end
return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
        require("nvim-treesitter-textobjects").setup({
            select = { lookahead = true }, -- jump forward to the next match if not inside one
            move = { set_jumps = true },   -- Ctrl-o jumps back
        })

        local select = require("nvim-treesitter-textobjects.select")
        local move = require("nvim-treesitter-textobjects.move")

        local objects = {
            f = { "function", "function" },
            c = { "class", "class" },
            a = { "parameter", "argument" },
            l = { "loop", "loop" },
            i = { "conditional", "if block" },
        }
        for key, o in pairs(objects) do
            vim.keymap.set({ "x", "o" }, "a" .. key, function()
                select.select_textobject("@" .. o[1] .. ".outer", "textobjects")
            end, { desc = "around " .. o[2] })
            vim.keymap.set({ "x", "o" }, "i" .. key, function()
                select.select_textobject("@" .. o[1] .. ".inner", "textobjects")
            end, { desc = "inside " .. o[2] })
        end

        local nxo = { "n", "x", "o" }
        vim.keymap.set(nxo, "]f", function() move.goto_next_start("@function.outer", "textobjects") end, { desc = "Next function" })
        vim.keymap.set(nxo, "[f", function() move.goto_previous_start("@function.outer", "textobjects") end, { desc = "Prev function" })
        vim.keymap.set(nxo, "]F", function() move.goto_next_end("@function.outer", "textobjects") end, { desc = "Next function end" })
        vim.keymap.set(nxo, "[F", function() move.goto_previous_end("@function.outer", "textobjects") end, { desc = "Prev function end" })
    end,
}
