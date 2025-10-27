return {
    {
        "stevearc/conform.nvim",
        event = "BufWritePre", -- uncomment for format on save
        config = function()
            require("configs.conform")
        end,
    },

    -- These are some examples, uncomment them if you want to see them work!
    {
        "neovim/nvim-lspconfig",
        config = function()
            require("configs.lspconfig")
        end,
    },

    -- test new blink
    -- { import = "nvchad.blink.lazyspec" },

    {
        "nvim-treesitter/nvim-treesitter",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("configs.treesitter")
        end,
    },

    {
        'mrcjkb/rustaceanvim',
        version = '^4', --recommended
        lazy = false, -- this plugin is already lazy
        ["rust-analyzer"] = {
            cargo = {
                allFeatures = true,
            },
        },
    },
}

    -- this is default nvchad treesitter config
    -- but "programming rainbow" prefers to have treesitter config in its own file so that pointer is directly above this deprecated code below
    -- {
    -- 	"nvim-treesitter/nvim-treesitter",
    -- 	opts = {
    -- 		ensure_installed = {
    -- 			"vim", "lua", "vimdoc",
    --      "html", "css"
    -- 		},
    -- 	},
    -- },


