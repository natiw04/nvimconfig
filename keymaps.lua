-- Format: vim.keymap.set(mode, key, action, options)

vim.g.mapleader = ' '    -- Set leader to space

vim.keymap.set('n', '<leader>w', function()
     vim.cmd('write')
     print('Saved')

end)

-- NvimTreeToggle
vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })

--Window Navigation 
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to window below' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to window above' })


--LSP
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K",  vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end,
})

-- Telescope keymaps
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' } )
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' } )
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Neovim help docs' } )


-- ToggleTerm keymaps


