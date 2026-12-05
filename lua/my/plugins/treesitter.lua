local parsers = {
    "bash",
    "c",
    "cmake",
    "comment",
    "cpp",
    "css",
    "diff",
    "gdscript",
    "godot_resource",
    "gdshader",
    "html",
    "java",
    "javascript",
    "json",
    "lua",
    "make",
    "markdown",
    "markdown_inline",
    "matlab",
    "php",
    "python",
    "query",
    "rust",
    "systemverilog",
    "vim",
    "vimdoc",
    "xml",
    "yaml",
}

local max_filesize = 1000 * 1024 -- 1 MB

return {
    "nvim-treesitter/nvim-treesitter",
    branch = 'main',
    lazy = false,
    build = ":TSUpdate",

    config = function()
        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            desc = "Start treesitter highlighting",
            group = vim.api.nvim_create_augroup("my-treesitter-start", { clear = true }),
            callback = function(ev)
                local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(ev.buf))
                if stats and stats.size > max_filesize then
                    return
                end

                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end
}
