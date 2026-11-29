return {
    {
        "ibhagwan/fzf-lua",
        -- optional for icon support
        dependencies = { "nvim-tree/nvim-web-devicons" },
        ---@module "fzf-lua"
        ---@type fzf-lua.Config|{}
        ---@diagnostic disable: missing-fields
        opts = {
            grep = {
                rg_opts = "--hidden --no-ignore --glob=!.git/ --glob=!node_modules/ --glob=!.terraform/ "
                    .. "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 -e",
            },
            keymap = {
                builtin = {
                    true,
                    ["<C-d>"] = "preview-page-down",
                    ["<C-u>"] = "preview-page-up",
                },
                fzf = {
                    true,
                    ["ctrl-d"] = "preview-page-down",
                    ["ctrl-u"] = "preview-page-up",
                },
            },
        },
        ---@diagnostic enable: missing-fields
        config = function(_, opts)
            local fzf_lua = require("fzf-lua")
            fzf_lua.setup(opts)

            vim.keymap.set("n", "<leader>ff", fzf_lua.files, { silent = true, desc = "FzF-Lua find files" })
        end,
    },
}
