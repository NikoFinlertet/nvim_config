local km = vim.keymap

-- Main
km.set('n', '<leader>w', ':w<CR>', {desc='Save file'})
km.set('n', '<leader>q', ':q<CR>', {desc='Quit'})
km.set('n', '<leader>Q', ':q!<CR>', {desc='Quit without save'})

-- Navigation in window
km.set('n', '<C-h>', '<C-w>h', { desc = 'Move in left' })
km.set('n', '<C-j>', '<C-w>j', { desc = 'Move in down' })
km.set('n', '<C-k>', '<C-w>k', { desc = 'Move in up' })
km.set('n', '<C-l>', '<C-w>l', { desc = 'Move in RIGHT' })

-- Move string
km.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move str down' })
km.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move str up' })

-- Search
km.set('n', 'n', 'nzzzv', { desc = 'Next result' })
km.set('n', 'N', 'Nzzzv', { desc = 'Prev result' })

-- Buffer
km.set('n', '<leader>bn', ':bnext<CR>', { desc = 'Next buffer' })
km.set('n', '<leader>bp', ':bprevious<CR>', { desc = 'Prev buffer' })
km.set('n', '<leader>bd', ':bdelete<CR>', { desc = 'Close buffer' })



