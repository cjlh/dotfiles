-- https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md

-- Condition skips install in headless mode

if #vim.api.nvim_list_uis() > 0 then
    require('nvim-treesitter').install {
        'vimdoc',
        'lua',
        'bash',
        'fish',
        'python',
        'toml',
        'yaml',
        'gitcommit',
        'gitignore',
        'gitattributes',
        'git_config',
        'git_rebase',
        'diff',
        'javascript',
        'typescript',
        'tsx',
        'html',
        'css',
        'markdown',
        'markdown_inline',
        'json',
    }
end

vim.api.nvim_create_autocmd('FileType', {
    desc = 'Enable treesitter highlighting',
    callback = function(ev)
        pcall(vim.treesitter.start, ev.buf)
    end,
})
