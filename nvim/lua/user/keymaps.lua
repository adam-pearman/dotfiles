vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('i', '<C-c>', '<Esc>')

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- When text is wrapped, move by terminal rows, not lines, unless a count is provided.
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true })

-- Reselect visual selection after indenting.
vim.keymap.set('v', '<', '<gv')
vim.keymap.set('v', '>', '>gv')

-- Maintain the cursor position when yanking a visual selection.
vim.keymap.set('v', 'y', 'myy`y')

-- Paste replace visual selection without copying it.
vim.keymap.set('v', 'p', '"_dP')

-- Move lines up and down.
vim.keymap.set('v', 'J', ":move '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":move '<-2<CR>gv=gv")

-- Copy to system clipboard
vim.keymap.set({'n', 'v'}, '<leader>y', '"+y')
vim.keymap.set('n', '<leader>Y', '"+Y')

-- Comment paragraph, maintain cursor position.
vim.keymap.set('n', 'gcap', 'my<cmd>norm vip<bar>gc<cr>`y')

-- Exit terminal mode.
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')
