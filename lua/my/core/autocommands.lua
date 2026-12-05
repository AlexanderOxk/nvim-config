-- Highlight Yanked Text
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = 'Highlight yanked text',
    group = vim.api.nvim_create_augroup('my-highlight-yank', { clear = true }),
    callback = function()
        vim.highlight.on_yank({ higroup = "Visual", timeout = 200 })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    desc = 'Size the fugitive status window to its content',
    group = vim.api.nvim_create_augroup('my-fugitive-height', { clear = true }),
    pattern = "fugitive",
    callback = function()
        local buf = vim.api.nvim_get_current_buf()
        local lines = vim.api.nvim_buf_line_count(buf)
        vim.api.nvim_win_set_height(0, math.max(15, math.min(lines + 2, 30)))
    end
})
