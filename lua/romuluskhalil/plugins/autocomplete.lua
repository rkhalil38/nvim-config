vim.pack.add({
    "https://github.com/hrsh7th/cmp-nvim-lsp",
    "https://github.com/hrsh7th/cmp-buffer",
    "https://github.com/hrsh7th/cmp-path",
    "https://github.com/hrsh7th/cmp-cmdline",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/L3MON4D3/LuaSnip",
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/hrsh7th/nvim-cmp",
    "https://github.com/saadparwaiz1/cmp_luasnip",
})

-----------------------------------------------
-- Treesitter
-----------------------------------------------
require("nvim-treesitter").install({
    "javascript",
    "typescript",
    "java",
    "rust",
    "c",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "html",
})

-- highlighting and indent are opt-in per buffer on nvim-treesitter's main branch
vim.api.nvim_create_autocmd("FileType", {
    callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})

-----------------------------------------------
-- LuaSnip
-----------------------------------------------
require("luasnip.loaders.from_vscode").lazy_load()

local ls = require("luasnip")
local s, i, fmta = ls.snippet, ls.insert_node, require("luasnip.extras.fmt").fmta

ls.add_snippets("tex", {
    s({ trig = "ttt", desc = "\\texttt{}" }, fmta("\\texttt{<>}<>", { i(1), i(0) })),
})

-----------------------------------------------
-- nvim-cmp
-----------------------------------------------
local cmp = require("cmp")

cmp.setup({
    snippet = {
        -- REQUIRED - you must specify a snippet engine
        expand = function(args)
            ls.lsp_expand(args.body)
        end,
    },
    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
        ["<C-j>"] = cmp.mapping.select_next_item(),
        ["<C-k>"] = cmp.mapping.select_prev_item(),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-q>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
        ["<Tab>"] = cmp.mapping(function(fallback)
            if ls.locally_jumpable(1) then
                ls.jump(1)
            else
                fallback()
            end
        end, { "i", "s" }),
    }),
    sources = cmp.config.sources({
        { name = "luasnip" }, -- For luasnip users.
        { name = "nvim_lsp" },
        { name = "path" },
        { name = "buffer" },
    }),
    formatting = {
        fields = { "kind", "abbr", "menu" },
        format = function(entry, vim_item)
            -- icons (you can tweak these)
            local icons = {
                Text = "",
                Method = "󰆧",
                Function = "󰊕",
                Constructor = "",
                Field = "󰇽",
                Variable = "󰂡",
                Class = "󰠱",
                Interface = "",
                Module = "",
                Property = "󰜢",
                Unit = "",
                Value = "󰎠",
                Enum = "",
                Keyword = "󰌋",
                Snippet = "",
                Color = "󰏘",
                File = "󰈙",
                Reference = "",
                Folder = "󰉋",
                EnumMember = "",
                Constant = "󰏿",
                Struct = "󰙅",
                Event = "",
                Operator = "󰆕",
                TypeParameter = "",
            }

            vim_item.kind = (icons[vim_item.kind] or "") .. " " .. vim_item.kind

            -- source labels
            vim_item.menu = ({
                nvim_lsp = "[LSP]",
                buffer = "[BUF]",
                path = "[PATH]",
                luasnip = "[SNIP]",
            })[entry.source.name]

            return vim_item
        end,
    },
    performance = {
        max_view_entries = 10,
    },
})

cmp.setup.cmdline({ "/", "?" }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = "buffer" },
    },
})

cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = "path" },
    }, {
        { name = "cmdline" },
    }),
    matching = { disallow_symbol_nonprefix_matching = false },
})
