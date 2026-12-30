return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "auto",
                globalstatus = true,
                component_separators = { left = "│", right = "│" },
                section_separators = { left = "", right = "" },
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff", "diagnostics" },
                lualine_c = { { "filename", path = 1 } },
                lualine_x = { "encoding", "fileformat", "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
        },
    },
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "[B]uffer [P]in" },
            { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "[B]uffer close [O]thers" },
        },
        opts = {
            options = {
                diagnostics = "nvim_lsp",
                always_show_bufferline = false,
                offsets = {
                    {
                        filetype = "NvimTree",
                        text = "Explorer",
                        highlight = "Directory",
                        separator = true,
                    },
                },
            },
        },
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            delay = 300,
            spec = {
                { "<leader>b", group = "[B]uffer" },
                { "<leader>c", group = "[C]ode" },
                { "<leader>f", group = "[F]ind" },
                { "<leader>g", group = "[G]it" },
                { "<leader>h", group = "[H]arpoon" },
                { "<leader>m", group = "[M]arkdown" },
                { "<leader>r", group = "[R]ename / Restart" },
                { "<leader>d", group = "[D]iagnostics / Symbols" },
                { "<leader>w", group = "[W]orkspace" },
            },
        },
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = { "BufReadPost", "BufNewFile" },
        opts = {
            indent = { char = "│" },
            scope = { enabled = true, show_start = false, show_end = false },
            exclude = {
                filetypes = { "help", "lazy", "mason", "NvimTree", "harpoon" },
            },
        },
    },
}
