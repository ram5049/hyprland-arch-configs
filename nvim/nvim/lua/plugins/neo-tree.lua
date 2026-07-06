return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },

        opts = {
            filesystem = {
                filtered_items = {
                    visible = true, -- show hidden files
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
            },

            -- 1. Configure the look of the modified/unsaved indicator
            default_component_configs = {
                git_status = {
                    symbols = {
                        modified = "", -- Standard dot icon for unsaved/modified files
                    },
                },
            },

            -- 2. Event listeners to automatically refresh Neo-tree on unsaved changes
            event_handlers = {
                {
                    event = "buf_modified_change",
                    handler = function(_)
                        vim.cmd("Neotree refresh")
                    end,
                },
            },
        },
    },
}
