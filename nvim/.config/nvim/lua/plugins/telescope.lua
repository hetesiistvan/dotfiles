return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.1.9",
        cmd = "Telescope",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        config = function()
            require("telescope").setup({
                pickers = {
                    find_files = {
                        hidden = true,
                        no_ignore = true,
                    },
                    live_grep = {
                        additional_args = function()
                            return {
                                "--hidden",
                                "--no-ignore",
                            }
                        end,
                    },
                },
                defaults = {
                    fuzzy = true,
                    file_sorter = require("telescope.sorters").get_fzf_sorter,
                    generic_sorter = require("telescope.sorters").get_fzf_sorter,
                    file_ignore_patterns = {
                        "node_modules/",
                        ".git/",
                        ".terraform/",
                    },
                },
                extensions = {
                    fzf = {
                        override_file_sorter = true,
                        override_generic_sorter = true,
                    },
                },
            })
            require("telescope").load_extension("fzf")
        end,
    },
}
