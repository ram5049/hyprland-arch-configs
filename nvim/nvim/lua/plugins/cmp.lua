return {
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
        },

        config = function()
            local cmp = require("cmp")

            cmp.setup({
                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping.select_next_item(),
                    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
                }),

                -- Added max_item_count to keep the list clean and under 6 items
                sources = {
                    { name = "nvim_lsp", max_item_count = 6 },
                    { name = "buffer",   max_item_count = 6 },
                    { name = "path",     max_item_count = 6 },
                },
            })
        end,
    },
}
