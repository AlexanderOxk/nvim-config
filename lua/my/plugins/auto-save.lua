return {
    'okuuva/auto-save.nvim',
    opts = {
        condition = function(buf)
            return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
        end,
        debounce_delay = 800,
    }
}
