-- LSP + completion.  Completion: Ctrl-k / Ctrl-j next / prev, Ctrl-y accept,
-- Ctrl-Space open, Ctrl-e close.  Snippets: Tab / Shift-Tab jump between fields.
-- Servers: lua_ls clangd texlab basedpyright ruff (+ bashls when npm is installed)
return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        {
            "L3MON4D3/LuaSnip",
            -- friendly-snippets: ready-made snippets for C++, Python, bash, LaTeX, markdown...
            dependencies = { "rafamadriz/friendly-snippets" },
            config = function() require("luasnip.loaders.from_vscode").lazy_load() end,
        },
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
    },

    config = function()
        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("fidget").setup({ notification = { window = { winblend = 0 } } })
        require("mason").setup()
        -- mason-lspconfig v2 enables installed servers itself; per-server
        -- settings go through vim.lsp.config (the old `handlers` table is ignored).
        vim.lsp.config("*", { capabilities = capabilities })
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim", "it", "describe", "before_each", "after_each" },
                    },
                },
            },
        })

        -- Python: report real errors, not every missing type hint
        vim.lsp.config("basedpyright", {
            settings = { basedpyright = { analysis = { typeCheckingMode = "standard" } } },
        })

        -- servers: installed by Mason, enabled automatically
        local servers = {
            "lua_ls",
            "clangd",
            "texlab",       -- LaTeX: diagnostics, completion for \ref/\cite
            "basedpyright", -- Python: types, go-to-definition, completion
            "ruff",         -- Python: lint + quick fixes
        }
        if vim.fn.executable("npm") == 1 then
            table.insert(servers, "bashls") -- bash/sh scripts (uses shellcheck); needs npm
        end
        require("mason-lspconfig").setup({
            ensure_installed = servers,
            -- stylua is installed as a formatter (conform), not as a language server
            automatic_enable = { exclude = { "stylua" } },
        })

        -- non-LSP tools Mason should install (used by bashls / conform)
        local registry = require("mason-registry")
        registry.refresh(function()
            for _, tool in ipairs({ "shellcheck", "shfmt", "stylua" }) do
                local ok, pkg = pcall(registry.get_package, tool)
                if ok and not pkg:is_installed() then pkg:install() end
            end
        end)

        local cmp_select = { behavior = cmp.SelectBehavior.Select }

        local kind_icons = {
            Text = "󰉿", Method = "󰆧", Function = "󰊕", Constructor = "", Field = "󰜢",
            Variable = "󰀫", Class = "󰠱", Interface = "", Module = "", Property = "󰜢",
            Unit = "󰑭", Value = "󰎠", Enum = "", Keyword = "󰌋", Snippet = "",
            Color = "󰏘", File = "󰈙", Reference = "󰈇", Folder = "󰉋", EnumMember = "",
            Constant = "󰏿", Struct = "󰙅", Event = "", Operator = "󰆕", TypeParameter = "",
        }

        cmp.setup({
            window = {
                completion = cmp.config.window.bordered({
                    winhighlight = "Normal:Pmenu,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
                }),
                documentation = cmp.config.window.bordered(),
            },
            formatting = {
                fields = { "kind", "abbr", "menu" },
                format = function(entry, item)
                    item.kind = " " .. (kind_icons[item.kind] or "") .. " "
                    item.menu = ({ nvim_lsp = "lsp", luasnip = "snip", buffer = "buf", path = "path", lazydev = "nvim" })[entry.source.name]
                    return item
                end,
            },
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-j>'] = cmp.mapping.select_prev_item(cmp_select),
                ['<C-k>'] = cmp.mapping.select_next_item(cmp_select),
                ['<C-y>'] = cmp.mapping.confirm({ select = true }),
                ["<C-Space>"] = cmp.mapping.complete(),
                -- snippets: Tab / Shift-Tab jump to the next / previous field
                ["<Tab>"] = cmp.mapping(function(fallback)
                    local ls = require("luasnip")
                    if ls.locally_jumpable(1) then ls.jump(1) else fallback() end
                end, { "i", "s" }),
                ["<S-Tab>"] = cmp.mapping(function(fallback)
                    local ls = require("luasnip")
                    if ls.locally_jumpable(-1) then ls.jump(-1) else fallback() end
                end, { "i", "s" }),
            }),
            sources = cmp.config.sources({
                { name = "lazydev", group_index = 0 }, -- nvim API completion in config files
                { name = 'nvim_lsp' },
                { name = 'luasnip' },
            }, {
                { name = 'buffer' },
            })
        })

        vim.diagnostic.config({
            severity_sort = true,
            underline = true,
            update_in_insert = false,
            virtual_text = { spacing = 4, prefix = "●" },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = " ",
                    [vim.diagnostic.severity.WARN] = " ",
                    [vim.diagnostic.severity.INFO] = " ",
                    [vim.diagnostic.severity.HINT] = "󰌵 ",
                },
            },
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end
}
