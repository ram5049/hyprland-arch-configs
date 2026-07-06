return {
  {
    "saghen/blink.cmp",
    version = "*",
    opts = {
      keymap = {
        preset = "default",
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        list = {
          max_items = 6, -- This perfectly locks the total menu items to 6
        },

        documentation = {
          auto_show = true,
        },
      },

      sources = {
        default = { "lsp", "path", "buffer" },
      },
    },
  },
}
