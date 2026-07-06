return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            -- Rust
            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        cargo = {
                            allFeatures = true,
                        },
                        checkOnSave = true,
                    },
                },
            })

            -- C / C++
            vim.lsp.config("clangd", {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--completion-style=detailed",
                    "--header-insertion=iwyu",
                },
            })

            -- JavaScript / TypeScript
            vim.lsp.config("ts_ls", {})

            -- Java
            vim.lsp.config("jdtls", {})

            -- Enable all servers
            vim.lsp.enable("rust_analyzer")
            vim.lsp.enable("clangd")
            vim.lsp.enable("ts_ls")
            vim.lsp.enable("jdtls")
        end,
    },
}
