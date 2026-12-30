return {
    "nvim-telescope/telescope.nvim",
    tag = "v0.2.2",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        "nvim-tree/nvim-web-devicons",
    },
    keys = {
        {
            "<leader>ff",
            function()
                require("telescope.builtin").find_files()
            end,
            desc = "[F]ind [F]ile",
        },
        {
            "<leader>fw",
            function()
                require("telescope.builtin").live_grep()
            end,
            desc = "[F]ind [W]ord",
        },
        {
            "<leader>fb",
            function()
                require("telescope.builtin").buffers()
            end,
            desc = "[F]ind [B]uffer",
        },
        {
            "<leader>fh",
            function()
                require("telescope.builtin").help_tags()
            end,
            desc = "[F]ind [H]elp",
        },
        {
            "<leader>fr",
            function()
                require("telescope.builtin").oldfiles()
            end,
            desc = "[F]ind [R]ecent",
        },
        {
            "<C-p>",
            function()
                require("telescope.builtin").find_files()
            end,
            desc = "Find file (VSCode style)",
        },
    },
    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")

        telescope.setup({
            defaults = {
                file_ignore_patterns = {
                    "node_modules",
                    "%.git/",
                    "dist/",
                    "build/",
                },
                mappings = {
                    i = {
                        ["<Tab>"] = actions.move_selection_next,
                        ["<S-Tab>"] = actions.move_selection_previous,
                    },
                },
            },
        })
        telescope.load_extension("fzf")
    end,
}
