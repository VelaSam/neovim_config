return {
    "mason-org/mason-lspconfig.nvim",
    version = "*",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        {
            "mason-org/mason.nvim",
            version = "*",
            opts = {
                ui = {
                    border = "rounded",
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗",
                    },
                },
            },
        },
        "neovim/nvim-lspconfig",
        "saghen/blink.cmp",
    },
    config = function()
        -- Share blink.cmp capabilities with all LSP servers (Neovim 0.11+ native API)
        vim.lsp.config("*", {
            capabilities = require("blink.cmp").get_lsp_capabilities(),
        })

        -- Server-specific overrides (merged with nvim-lspconfig defaults)
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    workspace = {
                        checkThirdParty = false,
                        library = {
                            vim.env.VIMRUNTIME,
                        },
                    },
                    telemetry = { enable = false },
                },
            },
        })

        vim.lsp.config("clangd", {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--header-insertion=iwyu",
            },
        })

        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "ts_ls",
                "html",
                "cssls",
                "tailwindcss",
                "clangd",
                "jsonls",
            },
            automatic_enable = {
                exclude = { "stylua" },
            },
        })

        -- Buffer-local keymaps when an LSP attaches
        vim.api.nvim_create_autocmd("LspAttach", {
            desc = "Configure LSP keymaps on attach",
            group = vim.api.nvim_create_augroup("velasam-lsp-attach", { clear = true }),
            callback = function(ev)
                local map = function(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
                end

                local tb = require("telescope.builtin")
                map("n", "gd", tb.lsp_definitions, "LSP: [G]o to [D]efinition")
                map("n", "gD", vim.lsp.buf.declaration, "LSP: [G]o to [D]eclaration")
                map("n", "gr", tb.lsp_references, "LSP: [G]o to [R]eferences")
                map("n", "gi", tb.lsp_implementations, "LSP: [G]o to [I]mplementation")
                map("n", "gy", tb.lsp_type_definitions, "LSP: Go to t[Y]pe definition")
                map("n", "K", vim.lsp.buf.hover, "LSP: Hover documentation")
                map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "LSP: [C]ode [A]ction")
                map("n", "<leader>rn", vim.lsp.buf.rename, "LSP: [R]e[N]ame symbol")
                map("n", "<leader>ds", tb.lsp_document_symbols, "LSP: [D]ocument [S]ymbols")
                map("n", "<leader>ws", tb.lsp_dynamic_workspace_symbols, "LSP: [W]orkspace [S]ymbols")
                map("n", "<leader>d", vim.diagnostic.open_float, "LSP: Line [D]iagnostics")
                map("n", "<leader>D", function()
                    tb.diagnostics({ bufnr = 0 })
                end, "LSP: Buffer [D]iagnostics")
                map("n", "[d", function()
                    vim.diagnostic.jump({ count = -1, float = true })
                end, "LSP: Previous diagnostic")
                map("n", "]d", function()
                    vim.diagnostic.jump({ count = 1, float = true })
                end, "LSP: Next diagnostic")
                map("n", "<leader>rs", "<cmd>LspRestart<CR>", "LSP: [R]e[S]tart server")

                local client = vim.lsp.get_client_by_id(ev.data.client_id)
                if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
                    map("n", "<leader>ih", function()
                        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
                        vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
                    end, "LSP: Toggle [I]nlay [H]ints")
                end
            end,
        })
    end,
}
