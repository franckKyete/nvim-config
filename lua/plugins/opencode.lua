return {
    {
        "NickvanDyke/opencode.nvim",
        lazy=false,
        dependencies = {
            -- Recommended for `ask()` and `select()`.
            -- Required for `snacks` provider.
            ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
            { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
        },
        config = function()
            local opencode_cmd = "opencode"
            ---@type snacks.terminal.Opts
            local terminal_opts = {
                win = { position = "right", enter = false },
            }

            ---@type opencode.Opts
            vim.g.opencode_opts = {
                server = {
                    -- opencode.nvim 0.11+ no longer bundles a terminal manager;
                    -- use snacks.terminal so the toggle below controls the same window.
                    start = function()
                        require("snacks.terminal").open(opencode_cmd, terminal_opts)
                    end,
                },
            }

            -- Required for `opts.events.reload`.
            vim.o.autoread = true

            -- Recommended/example keymaps.
            vim.keymap.set({ "n", "x" }, "<leader>aa", function() require("opencode").ask("@this: ") end,
                { desc = "Ask opencode" })
            vim.keymap.set({ "n", "x" }, "<leader>ax", function() require("opencode").select() end,
                { desc = "Execute opencode action…" })

            vim.keymap.set("n", "<leader>at", function()
                require("snacks.terminal").toggle(opencode_cmd, terminal_opts)
            end, { desc = "Toggle opencode" })

            -- Avoid <leader> in terminal mode: Neovim would wait `timeoutlen` on
            -- every <Space> typed into the TUI looking for mappings.
            vim.keymap.set("t", "<C-.>", function()
                require("snacks.terminal").toggle(opencode_cmd, terminal_opts)
            end, { desc = "Toggle opencode" })

            vim.keymap.set({ "n", "x" }, "<leader>ar", function() return require("opencode").operator("@this ") end,
                { expr = true, desc = "Add range to opencode" })
            vim.keymap.set("n", "<leader>al", function() return require("opencode").operator("@this ") .. "_" end,
                { expr = true, desc = "Add line to opencode" })

            vim.keymap.set("n", "<S-C-u>", function() require("opencode").command("session.half.page.up") end,
                { desc = "opencode half page up" })
            vim.keymap.set("n", "<S-C-d>", function() require("opencode").command("session.half.page.down") end,
                { desc = "opencode half page down" })

            -- You may want these if you stick with the opinionated "<C-a>" and "<C-x>" above — otherwise consider "<leader>o".
            vim.keymap.set("n", "+", "<C-a>", { desc = "Increment", noremap = true })
            vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement", noremap = true })
        end,


    },
}
