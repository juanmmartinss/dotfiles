-- Define o Espaço como tecla principal (Leader)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = vim.keymap.set

-- Limpar destaque de pesquisa apertando Esc
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })

-- Navegação entre janelas (Splits)
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move to left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move to right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move to lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move to upper window' })

-- Salvar
map('n', '<C-s>', ':w<CR>', { silent = true, desc = 'Save buffer' })
map('i', '<C-s>', '<Esc>:w<CR>a', { silent = true, desc = 'Save buffer' })
map('v', '<C-s>', '<Esc>:w<CR>', { silent = true, desc = 'Save buffer' })

-- Fechar
map('n', '<C-q>', ':q<CR>', { silent = true, desc = 'Quit' })

-- Pular meia página e manter o cursor no centro
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll half a page down and center the cursor' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll half a page up and center the cursor' })

-- Navegação entre buffers (Abas)
map('n', '<S-l>', ':bnext<CR>', { silent = true, desc = 'Next buffer' })
map('n', '<S-h>', ':bprevious<CR>', { silent = true, desc = 'Previous buffer' })

-- Identação no modo visual
map('v', '<Tab>', '>gv', { desc = 'Indent selection' })
map('v', '<S-Tab>', '<gv', { desc = 'Outdent selection' })

-- Mover blocos de linhas no modo visual (Corrigido)
map('v', 'J', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })
map('v', 'K', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })

-- Substituir a palavra em que o cursor está
map('n', 's', 's', { desc = 'Replace character' })
map('x', 's', 's', { desc = 'Replace selection' })

-- Selecionar todo o arquivo
map('n', '<leader>a', 'ggVG', { desc = 'Select entire file' })
