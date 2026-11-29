return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local parsers = {
            "lua",
            "vim",
            "bash",
            "awk",
            "csv",
            "diff",
            "dockerfile",
            "git_config",
            "gitignore",
            "go",
            "java",
            "jq",
            "json",
            "make",
            "markdown",
            "python",
            "regex",
            "sql",
            "ssh_config",
            "terraform",
            "xml",
            "yaml",
        }
        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                if pcall(vim.treesitter.start, args.buf) then
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
