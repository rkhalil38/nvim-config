vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/neovim/nvim-lspconfig",
})

--------------------------------------------------
-- init
--------------------------------------------------

-- enables func ref counts and the like
vim.lsp.codelens.enable(true)

--------------------------------------------------
-- mason
--------------------------------------------------
require("mason").setup()

-- automatically installs and calls vim.lsp.enable
require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",
        "rust_analyzer",
        "ts_ls",
        "eslint",
        "texlab",
        "ast_grep",
        "jdtls",
        "tailwindcss",
        "pyright",
        "marksman",
        "clangd",
        "phpactor",
        "ruby_lsp",
        "hyprls",
        "qmlls",
    },
})

--------------------------------------------------
-- lspconfig
--------------------------------------------------
local config_dir = vim.fn.stdpath("config")

-- IMPORTANT! --
-- Note that nvim-lspconfig provides default configs for all lsps
-- The changes below are merged with those defaults to form final config
-- This means changes below are my own custom tweaks

-- TypeScript / Vue setup
vim.lsp.config("ts_ls", {
    init_options = {
        plugins = {
            {
                name = "@vue/typescript-plugin",
                location = config_dir .. "/node_modules/@vue/typescript-plugin",
                languages = { "javascript", "typescript", "vue" },
            },
        },
    },
    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
    },
})

-- Ruby LSP setup
vim.lsp.config("ruby_lsp", {
    init_options = {
        addonSettings = {
            ["Ruby LSP Rails"] = {
                enablePendingMigrationsPrompt = false,
            },
        },
    },
})

-- Lua LSP setup
vim.lsp.config("lua_ls", {
    on_init = function(client)
        if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if
                path ~= vim.fn.stdpath("config")
                and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
            then
                return
            end
        end

        client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
            runtime = {
                version = "LuaJIT",
                path = {
                    "lua/?.lua",
                    "lua/?/init.lua",
                },
            },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
        })
    end,
    settings = {
        Lua = {},
    },
})

--------------------------------------------------
-- lsp bindings
--------------------------------------------------
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto definition" })
