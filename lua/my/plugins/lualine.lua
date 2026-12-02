return {
    'nvim-lualine/lualine.nvim',
    opts = {
        options = {
            icons_enabled = false,
            theme = 'catppuccin-nvim',
            component_separators = '|',
            section_separators = '',
        },
        extensions = { "fugitive", "oil", "quickfix" },
    },
}
