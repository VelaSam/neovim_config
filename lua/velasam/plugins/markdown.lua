return {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    keys = {
        { "<leader>mt", "<cmd>RenderMarkdown toggle<CR>", ft = "markdown", desc = "[M]arkdown [T]oggle render" },
    },
    opts = {
        completions = {
            blink = { enabled = true },
        },
        heading = {
            border = true,
        },
        code = {
            border = "thin",
        },
    },
}
