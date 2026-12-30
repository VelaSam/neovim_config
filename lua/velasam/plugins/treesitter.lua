return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        -- On Windows without MSVC (cl.exe), tell tree-sitter-cli to compile with gcc
        if vim.fn.has("win32") == 1 and vim.fn.executable("cl") == 0 and vim.fn.executable("gcc") == 1 then
            vim.env.CC = "gcc"
        end

        local parsers = {
            "bash",
            "c",
            "cpp",
            "css",
            "html",
            "javascript",
            "json",
            "lua",
            "markdown",
            "markdown_inline",
            "query",
            "toml",
            "tsx",
            "typescript",
            "vim",
            "vimdoc",
            "yaml",
        }

        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            desc = "Enable Treesitter highlighting",
            group = vim.api.nvim_create_augroup("treesitter-setup", { clear = true }),
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
