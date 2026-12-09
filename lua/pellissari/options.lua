-- [[ Setting options ]]
-- Useful documentation:
--   `:help mapleader`
--   `:help vim.opt`
--   `:help option-list`

-- Leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Display and navigation
vim.opt.number = true
-- vim.opt.relativenumber = true
vim.opt.scrolloff = 10

vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.signcolumn = 'yes'
vim.opt.colorcolumn = '80,120'

vim.opt.showmode = false

-- Wrapped-line display
vim.opt.breakindent = true
vim.opt.linebreak = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Search and substitution
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = 'split'

-- Timing (CursorHold / swap updates and mapping timeout)
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- Show completion suggestions without selecting or inserting one automatically.
vim.opt.completeopt = { 'menu', 'menuone', 'noselect', 'popup' }

-- Window placement
vim.opt.splitright = true
vim.opt.splitbelow = true

-- File safety and persistent undo
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.undodir = os.getenv 'HOME' .. '/.vim/undodir'
vim.opt.confirm = true

-- Spellcheck
vim.opt.spell = true
vim.opt.spelllang = { 'en_us', 'pt_br' }

-- System clipboard
vim.opt.clipboard = 'unnamedplus'
