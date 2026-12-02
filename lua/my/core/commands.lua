-- Copy a filename modifier (see :h filename-modifiers) of the current buffer to the + register
local function copy_buf_name(modifier)
    local name = vim.api.nvim_buf_get_name(0)
    if name == "" then
        vim.notify("Buffer has no file name", vim.log.levels.WARN)
        return
    end
    local value = vim.fn.fnamemodify(name, modifier)
    vim.fn.setreg("+", value)
    vim.notify("Copied: " .. value)
end

vim.api.nvim_create_user_command("CopyFilename", function()
    copy_buf_name(":t")
end, {desc = "Copy current buffer file name to + register"})

vim.api.nvim_create_user_command("CopyFilepath", function()
    copy_buf_name(":p")
end, {desc = "Copy current buffer absolute path to + register"})
