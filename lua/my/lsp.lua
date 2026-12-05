-- Append .venv/bin to path if there is a python .venv in the project
local git_root = vim.fs.root(0, ".git")
local stop_dir = git_root and vim.fs.dirname(git_root) or nil
local venv = vim.fs.find(".venv", { upward = true, type = "directory", stop = stop_dir })[1]
if venv then
    vim.env.VIRTUAL_ENV = venv
    vim.env.PATH = venv .. "/bin:" .. vim.env.PATH
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions

        local map = function(mode, keys, func, desc)
            if desc then
                desc = 'LSP: ' .. desc
            end

            vim.keymap.set(mode, keys, func, { buffer = ev.buf, silent = true, desc = desc })
        end

        -- set keybinds
        map('n', '<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        map('n', '<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

        map('n', 'gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')
        map('n', 'gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')
        map('n', 'gi', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')
        map('n', 'gt', require('telescope.builtin').lsp_type_definitions, 'Type [D]efinition')
        map('n', 'gds', require('telescope.builtin').lsp_document_symbols, '[D]ocument [S]ymbols')

        -- See `:help K` for why this keymap
        map('n', 'K', vim.lsp.buf.hover, 'Hover Documentation')
        map('n', '<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')

        -- Lesser used LSP functionality
        map('n', 'gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

        -- Create a command `:Format` local to the LSP buffer
        vim.api.nvim_buf_create_user_command(ev.buf, 'Format', function(_)
            vim.lsp.buf.format()
        end, { desc = 'Format current buffer with LSP' })
        map('n', '<leader>f', ':Format<cr>', 'Format document')
        map('v', '<leader>f', vim.lsp.buf.format, 'Format selection')
    end,
})

vim.keymap.set('n', '<leader>ih', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'LSP: Toggle [I]nlay [H]ints' })

vim.diagnostic.config({
    virtual_lines = { current_line = true },
    signs = true,
    update_in_insert = false,
})

-- :VirtualLines all|line|none
local virtual_lines_mode = {
    all  = true,
    line = { current_line = true },
    none = false,
}
vim.api.nvim_create_user_command("VirtualLines", function(opts)
    local mode = virtual_lines_mode[opts.args]
    if mode == nil then
        vim.notify("VirtualLines: expected all|line|none, got '" .. opts.args .. "'", vim.log.levels.ERROR)
        return
    end
    vim.diagnostic.config({ virtual_lines = mode })
end, {
    nargs = 1,
    desc = "Set diagnostic virtual lines: all, line, or none",
    complete = function(arg_lead)
        return vim.tbl_filter(function(m)
            return vim.startswith(m, arg_lead)
        end, { "all", "line", "none" })
    end
})

vim.lsp.config('*', {
    -- nvim-cmp supports additional completion capabilities, so broadcast that to servers
    capabilities = require('cmp_nvim_lsp').default_capabilities()
})


vim.lsp.enable({
    "bashls",
    "clangd",
    "cssls",
    "html",
    "phpactor",
    "basedpyright",
    "ruff", -- Python formatter
    "rust_analyzer",
    "lua_ls",
    "cmake",
    "gdscript",
})
