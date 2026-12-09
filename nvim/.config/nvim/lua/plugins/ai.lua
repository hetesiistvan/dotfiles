return {
    {
        "zbirenbaum/copilot.lua",
        cmd = "Copilot",
        event = "InsertEnter",
        opts = {
            suggestion = { enabled = false },
            panel = { enabled = false },
        },
    },
    {
        "nickjvandyke/opencode.nvim",
        dependencies = {
            {
                "folke/snacks.nvim",
                opts = {
                    input = { enabled = true },
                    picker = { enabled = true },
                    terminal = { enabled = true },
                },
            },
        },
        config = function()
            -- OpenCode v2 runs a single background server; sessions are scoped per directory.
            -- Starting the TUI in the project root keeps one opencode per project.
            local opencode_cmd = "opencode"

            -- Neovim's terminal mis-encodes Ctrl+Alt keys under the kitty keyboard protocol
            -- (e.g. <C-M-d> becomes CSI 4;3u), so send the correct sequences ourselves.
            local function send(seq)
                return function(self)
                    vim.api.nvim_chan_send(vim.bo[self.buf].channel, seq)
                end
            end

            local function terminal_opts()
                return {
                    cwd = vim.fn.getcwd(),
                    win = {
                        position = "right",
                        width = 0.5,
                        enter = false,
                        keys = {
                            opencode_scroll_down = { "<C-M-d>", send("\27[100;7u"), mode = "t" },
                            opencode_scroll_up = { "<C-M-u>", send("\27[117;7u"), mode = "t" },
                        },
                    },
                }
            end

            local function toggle()
                require("snacks.terminal").toggle(opencode_cmd, terminal_opts())
            end

            ---@type opencode.Opts
            vim.g.opencode_opts = {
                server = {
                    start = function()
                        require("snacks.terminal").open(opencode_cmd, terminal_opts())
                    end,
                },
            }

            -- User commands
            vim.api.nvim_create_user_command("OpencodeAsk", function(opts)
                require("opencode").ask(opts.args)
            end, { nargs = "*", desc = "Ask opencode a question" })
            vim.api.nvim_create_user_command("OpencodeSelect", function()
                require("opencode").select()
            end, { desc = "Select opencode action" })
            vim.api.nvim_create_user_command("OpencodeToggle", toggle, { desc = "Toggle opencode terminal" })
            vim.api.nvim_create_user_command("OpencodePrompt", function(opts)
                require("opencode").prompt(opts.args)
            end, { nargs = "+", desc = "Send prompt to opencode" })
            vim.api.nvim_create_user_command("OpencodeCommand", function(opts)
                require("opencode").command(opts.args)
            end, { nargs = 1, desc = "Execute opencode command" })

            -- Key bindings
            vim.keymap.set("n", "<leader>to", toggle, { silent = true, desc = "Toggle opencode terminal" })
            vim.keymap.set("t", "<C-t>o", toggle, { silent = true, desc = "Toggle opencode terminal" })

            vim.keymap.set({ "n", "x" }, "<leader>oa", function()
                require("opencode").ask("@this: ")
            end, { desc = "Ask opencode…" })
            vim.keymap.set({ "n", "x" }, "<leader>os", function()
                require("opencode").select()
            end, { desc = "Select opencode action…" })
            vim.keymap.set({ "n", "x" }, "go", function()
                return require("opencode").operator("@this")
            end, { desc = "Send range to opencode", expr = true })
            vim.keymap.set("n", "goo", function()
                return require("opencode").operator("@this") .. "_"
            end, { desc = "Send line to opencode", expr = true })
        end,
    },
}
