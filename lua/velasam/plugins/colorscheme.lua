return {
    "savq/melange-nvim",
    version = "*",
    lazy = false,
    priority = 1000,
    config = function()
        vim.o.background = "dark"
        vim.cmd.colorscheme("melange")

        -- Deepen the dark dusk vibe slightly with rich crimson & warm amber accents
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "#322826" })
        vim.api.nvim_set_hl(0, "Visual", { bg = "#5A2A2D" })
        vim.api.nvim_set_hl(0, "LineNr", { fg = "#7E675C" })
        vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#EBC06D", bold = true })
    end,
}
