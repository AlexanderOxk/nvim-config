return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        automatic_enable = false,
        -- list of servers for mason to install
        ensure_installed = {
            "bashls",
            "clangd",
            "cssls",
            "html",
            "phpactor",
            "basedpyright",
            "ruff",
            "lua_ls",
            "cmake",
        },
    },
    dependencies = {
        {
            "mason-org/mason.nvim",
            opts = {
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗",
                    },
                },
            },
        },
        { "neovim/nvim-lspconfig", },
        { 'j-hui/fidget.nvim',     opts = { notification = { override_vim_notify = true } } },
        {
            "folke/lazydev.nvim",
            ft = "lua", -- only load on lua files
            opts = {
                library = {
                    -- Load luvit types when the `vim.uv` word is found
                    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                },
            },
        },
    },
}
