return {
    {
        "ibhagwan/fzf-lua",
        -- optional for icon support
        dependencies = { "nvim-tree/nvim-web-devicons" },
        ---@module "fzf-lua"
        ---@type fzf-lua.Config|{}
        ---@diagnostic disable: missing-fields
        opts = {
            fzf_opts = { ["--layout"] = "default" },
            fzf_colors = true,
            files = {
                rg_opts = [[--color=never --files --hidden --no-ignore -g "!.git" -g "!node_modules" -g "!.terraform"]],
            },
            grep = {
                rg_opts = "--hidden --no-ignore --glob=!.git/ --glob=!node_modules/ --glob=!.terraform/ "
                    .. "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 "
                    .. "--colors=path:fg:0x83,0x94,0x96 --colors=line:fg:0x85,0x99,0x00 "
                    .. "--colors=column:fg:0x2a,0xa1,0x98 --colors=match:fg:0xb5,0x89,0x00 "
                    .. "--colors=match:style:bold -e",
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
            fzf_lua.register_ui_select()

            vim.keymap.set("n", "<leader>ff", fzf_lua.files, { silent = true, desc = "FzF-Lua find files" })
            vim.keymap.set("n", "<leader>fl", fzf_lua.live_grep, { silent = true, desc = "FzF-Lua live grep" })
            vim.keymap.set("n", "<leader>fg", fzf_lua.grep_cword, { silent = true, desc = "FzF-Lua grep word" })
            vim.keymap.set("v", "_g", fzf_lua.grep_visual, { silent = true, desc = "FzF-Lua grep selection" })
            vim.keymap.set("n", "<leader>fh", fzf_lua.helptags, { silent = true, desc = "FzF-Lua help tags" })
            vim.keymap.set("n", "<leader>fc", fzf_lua.blines, { silent = true, desc = "FzF-Lua current buffer lines" })
            vim.keymap.set("n", "<leader>fb", fzf_lua.buffers, { silent = true, desc = "FzF-Lua current buffers" })
            vim.keymap.set(
                "n",
                "<leader>fx",
                fzf_lua.command_history,
                { silent = true, desc = "FzF-Lua command history" }
            )
            vim.keymap.set(
                "n",
                "<leader>fs",
                fzf_lua.search_history,
                { silent = true, desc = "FzF-Lua search history" }
            )
            vim.keymap.set(
                "n",
                "<leader>fu",
                fzf_lua.spell_suggest,
                { silent = true, desc = "FzF-Lua spell suggestions" }
            )
        end,
    },
}
