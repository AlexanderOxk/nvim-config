return {
    'lewis6991/gitsigns.nvim',
    opts = {
        signs = {
            add = { text = '+' },
            change = { text = '~' },
            delete = { text = '_' },
            topdelete = { text = '‾' },
            changedelete = { text = '~' },
        },
        current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
        current_line_blame_opts = {
            virt_text = true,
            virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
            delay = 1000,
            ignore_whitespace = false,
            virt_text_priority = 100,
        },
        current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',

        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local move_hunk = function(dir)
                if vim.wo.diff then
                    vim.api.nvim_feedkeys(dir == "next" and "]c" or "[c", "n", true)
                else
                    gs.nav_hunk(dir)
                end
            end
            local move_next_hunk = function() move_hunk('next') end
            local move_prev_hunk = function() move_hunk('prev') end

            vim.keymap.set('n', 'gs', gs.preview_hunk, { buffer = bufnr, desc = 'Preview git hunk' })
            vim.keymap.set('n', '<leader>gr', gs.reset_hunk, { buffer = bufnr, desc = 'Reset git hunk' })
            vim.keymap.set('n', 'ga', gs.stage_hunk, { buffer = bufnr, desc = '(Un)stage git hunk' })
            vim.keymap.set('n', ']]', move_next_hunk, { buffer = bufnr, desc = 'Next git hunk' })
            vim.keymap.set('n', '[[', move_prev_hunk, { buffer = bufnr, desc = 'Previous git hunk' })
            vim.keymap.set('n', 'gb', gs.blame_line, { buffer = bufnr, desc = 'Show git blame for line' })

            vim.keymap.set('v', '<leader>gr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                { buffer = bufnr, desc = 'Reset selected lines' })
            vim.keymap.set('v', 'ga', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                { buffer = bufnr, desc = '(Un)stage selected lines' })
        end,
    },
    config = function(_, opts)
        require('gitsigns').setup(opts)

        -- :Gdiff [args] maps to :Gitsigns diff [args]
        vim.api.nvim_create_user_command('GDiff', function(cmd)
            vim.cmd('Gitsigns diff ' .. cmd.args)
        end, {
            nargs = '*',
            desc = 'Open Gitsigns diff panel',
            complete = function(_, cmdline)
                local args = cmdline:gsub('^%s*GDiff%s*', '')
                return vim.fn.getcompletion('Gitsigns diff ' .. args, 'cmdline')
            end
        })
    end,
}
