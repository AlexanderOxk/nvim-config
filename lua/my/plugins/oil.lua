local is_godot_project = vim.uv.fs_stat(vim.fn.getcwd() .. '/project.godot') ~= nil

return {
    'stevearc/oil.nvim',
    lazy = false,
    priority = 1000,
    opts = {
        buf_options = {
            buflisted = false,
            bufhidden = "hide",
            modifiable = true,
            readonly = false,
        },
        view_options = {
            is_always_hidden = function(name, _)
                -- for godot projects ignore *.uid files
                if not is_godot_project then
                    return false
                end
                return vim.endswith(name, '.uid') or name == 'server.pipe'
            end,
        },
    },
}
