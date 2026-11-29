return {
    {
        "ibhagwan/fzf-lua",
        -- optional for icon support
        dependencies = { "nvim-tree/nvim-web-devicons" },
        ---@module "fzf-lua"
        ---@type fzf-lua.Config|{}
        ---@diagnostic disable: missing-fields
        opts = {},
        ---@diagnostic enable: missing-fields
        config = function()
            local fzf_lua = require("fzf-lua")
            vim.keymap.set("n", "<leader>ff", fzf_lua.files, { silent = true, desc = "FzF-Lua find files" })
        end,
    },
}
