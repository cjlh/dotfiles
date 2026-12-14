local scrollbar = require 'scrollbar'

scrollbar.setup {
    providers = {
        mini_diff = true,
    },
    scrollbar = {
        preset = 'minimal',
        thumb = {
            -- Make thumb visible against a transparent background
            highlight = { bg = '#3c3c4a' },
            blend = 0,
        },
    },
}

vim.keymap.set('n', '<leader>m', require('scrollbar.minimap').toggle, { desc = 'Toggle minimap scrollbar' })
