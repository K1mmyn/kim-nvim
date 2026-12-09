require("lualine").setup({ options = { theme = "tokyonight" } })
require("nvim-highlight-colors").setup({})

-- Open terminal in the current window (<leader>tt)
vim.keymap.set('n', '<leader>tt', '<cmd>terminal<CR>', { desc = 'Open terminal' })

-- Open terminal in a vertical split (<leader>tv)
vim.keymap.set('n', '<leader>tv', '<cmd>vsplit | terminal<CR>', { desc = 'Open vertical terminal' })
