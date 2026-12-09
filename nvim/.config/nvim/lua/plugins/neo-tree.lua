return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        lazy = false,
        config = function()
            require("neo-tree").setup({
                close_if_last_window = true,
                window = {
                    mappings = {
                        ["h"] = {
                            function(state)
                                local node = state.tree:get_node()
                                local parent_id = node and node:get_parent_id()
                                if parent_id then
                                    require("neo-tree.ui.renderer").focus_node(state, parent_id)
                                end
                            end,
                            desc = "focus_parent",
                        },
                    },
                },
                filesystem = {
                    filtered_items = {
                        hide_dotfiles = false,
                        hide_gitignored = false,
                    },
                },
            })

            vim.keymap.set(
                "n",
                "<leader>nn",
                ":Neotree filesystem left<CR>",
                { silent = true, desc = "Open Neotree filesystem wo revealing" }
            )
            vim.keymap.set(
                "n",
                "<leader>nr",
                ":Neotree filesystem reveal left<CR>",
                { silent = true, desc = "Open Neotre filesystem with revealing" }
            )
            vim.keymap.set("n", "<leader>nc", ":Neotree close<CR>", { silent = true, desc = "Neotree close" })
            vim.keymap.set("n", "<leader>nb", ":Neotree buffers<CR>", { silent = true, desc = "Neotree show buffers" })
            vim.keymap.set(
                "n",
                "<leader>ng",
                ":Neotree git_status<CR>",
                { silent = true, desc = "Neotree show git status" }
            )
            vim.keymap.set(
                "n",
                "<leader>ns",
                ":Neotree document_symbols<CR>",
                { silent = true, desc = "Neotree show document symbols" }
            )
        end,
    },
}
