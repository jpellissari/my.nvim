-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Keybinds to make split navigation easier.
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = 'which_key_ignore' })
vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = 'which_key_ignore' })

-- move line
vim.keymap.set('n', '<A-j>', '<cmd>m .+1<cr>==', { desc = 'which_key_ignore' })
vim.keymap.set('n', '<A-k>', '<cmd>m .-2<cr>==', { desc = 'which_key_ignore' })
vim.keymap.set('i', '<A-j>', '<esc><cmd>m .+1<cr>==gi', { desc = 'which_key_ignore' })
vim.keymap.set('i', '<A-k>', '<esc><cmd>m .-2<cr>==gi', { desc = 'which_key_ignore' })
vim.keymap.set('x', '<A-j>', ":m '>+1<cr>gv=gv", { desc = 'which_key_ignore' })
vim.keymap.set('x', '<A-k>', ":m '<-2<cr>gv=gv", { desc = 'which_key_ignore' })

-- Centralize buffer on half down/up and search
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'which_key_ignore' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'which_key_ignore' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'which_key_ignore' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'which_key_ignore' })

-- Better indenting
vim.keymap.set('v', '>', '>gv', { desc = 'which_key_ignore' })
vim.keymap.set('v', '<', '<gv', { desc = 'which_key_ignore' })

-- Quit
vim.keymap.set('n', '<leader>qq', vim.cmd.qa, { desc = 'quit all' })

-- Toggles
-- spellcheck
vim.keymap.set('n', '<leader>ts', function()
  vim.wo.spell = not vim.wo.spell
end, { desc = '[T]oggle [s]pell' })

-- CLipboard
-- yank file path
vim.keymap.set('n', '<leader>yp', '<cmd>let @+ = expand("%:p")<CR>', { desc = 'Yank abs path' })
