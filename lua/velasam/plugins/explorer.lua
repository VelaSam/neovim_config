return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    keys = {
        { "<C-n>", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file tree" },
        { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file [E]xplorer" },
    },
    opts = {
        view = {
            width = 34,
        },
        renderer = {
            group_empty = true,
            highlight_git = "name",
            indent_markers = {
                enable = true,
            },
        },
        update_focused_file = {
            enable = true,
        },
        diagnostics = {
            enable = true,
            show_on_dirs = true,
        },
        filters = {
            custom = { "^\\.git$", "^\\.DS_Store$" },
        },
        git = {
            enable = true,
            ignore = false,
        },
    },
}
