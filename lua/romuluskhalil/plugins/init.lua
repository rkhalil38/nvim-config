-- Build hooks must be registered before the first vim.pack.add()
-- so they also fire when plugins are installed from the lockfile.
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "markdown-preview.nvim" and (kind == "install" or kind == "update") then
            if vim.fn.executable("npx") == 1 then
                vim.system({ "npx", "--yes", "yarn", "install" }, { cwd = ev.data.path .. "/app" })
            else
                if not ev.data.active then
                    vim.cmd.packadd("markdown-preview.nvim")
                end
                vim.fn["mkdp#util#install"]()
            end
        end
    end,
})

require("romuluskhalil.plugins.theme")
require("romuluskhalil.plugins.lsp")
require("romuluskhalil.plugins.autocomplete")
require("romuluskhalil.plugins.trouble")
require("romuluskhalil.plugins.remote-nvim")
require("romuluskhalil.plugins.grugfar")
require("romuluskhalil.plugins.harpoon")
require("romuluskhalil.plugins.indent_line")
require("romuluskhalil.plugins.miscellaneous")
require("romuluskhalil.plugins.alpha")
require("romuluskhalil.plugins.debugger")
require("romuluskhalil.plugins.fzf-lua")
