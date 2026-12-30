return {
    -- Auto-detect indentation (2 vs 4 spaces, tabs) per file
    {
        "NMAC427/guess-indent.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },
    -- Auto-close pairs
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },
    -- Add/delete/replace surroundings (ys, ds, cs -> sa, sd, sr)
    {
        "nvim-mini/mini.surround",
        version = false,
        event = "VeryLazy",
        opts = {},
    },
    -- Highlight TODO/FIXME/HACK/NOTE comments
    {
        "folke/todo-comments.nvim",
        event = { "BufReadPost", "BufNewFile" },
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = { signs = false },
    },
}
