return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        signs = {
            add = { text = "▎" },
            change = { text = "▎" },
            delete = { text = "" },
            topdelete = { text = "" },
            changedelete = { text = "▎" },
            untracked = { text = "▎" },
        },
        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local map = function(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            -- Hunk navigation
            map("n", "]h", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "]c", bang = true })
                else
                    gs.nav_hunk("next")
                end
            end, "Next git hunk")

            map("n", "[h", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "[c", bang = true })
                else
                    gs.nav_hunk("prev")
                end
            end, "Previous git hunk")

            -- Actions
            map("n", "<leader>gs", gs.stage_hunk, "[G]it [S]tage hunk")
            map("n", "<leader>gr", gs.reset_hunk, "[G]it [R]eset hunk")
            map("v", "<leader>gs", function()
                gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "[G]it [S]tage selected hunk")
            map("v", "<leader>gr", function()
                gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "[G]it [R]eset selected hunk")
            map("n", "<leader>gp", gs.preview_hunk, "[G]it [P]review hunk")
            map("n", "<leader>gb", gs.toggle_current_line_blame, "[G]it toggle [B]lame")
            map("n", "<leader>gd", gs.diffthis, "[G]it [D]iff this")
        end,
    },
}
