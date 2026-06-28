vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.tabstop = 8
vim.o.softtabstop = 0
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.signcolumn = 'auto'
vim.o.swapfile = false

vim.o.termguicolors = true

vim.g.mapleader = " "

vim.keymap.set('n', '<leader>s', ':update<CR> :source<CR>')

if jit.os == "Windows" then
    vim.keymap.set('n', '<leader>c', ':e ~\\AppData\\Local\\nvim\\init.lua<CR>')
else 
    vim.keymap.set('n', '<leader>c', ':e ~/.config/nvim/init.lua<CR>')
end

-- Plugin list
vim.pack.add({
    {src = 'https://github.com/stevearc/oil.nvim'},
    {src = 'https://github.com/nvim-tree/nvim-web-devicons'},
    {src = 'https://github.com/neovim/nvim-lspconfig'},
    {src = 'https://github.com/nvim-mini/mini.pick'},
    {src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('^1')},
    {src = 'https://github.com/nvim-treesitter/nvim-treesitter'},
    {src = 'https://github.com/rluba/jai.vim'},
    {src = 'https://github.com/xiyaowong/transparent.nvim.git'},
    {src = 'https://github.com/cameronr/nvim-colorizer.lua'}, -- Added
})

require('mini.pick').setup()
vim.keymap.set('n', '<leader>o', ':Pick files<CR>')

require('oil').setup()

require('blink.cmp').setup()

require('nvim-treesitter').setup {
    highlight = true,
}

-- Colorizer setup - Simple and works immediately
require('colorizer').setup()

-- lsp configuration
vim.lsp.enable({"zls"})
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format)
vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.declaration()<CR>', { noremap = true, silent = true })
vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.definition()<CR>', { noremap = true, silent = true })

-- neovide configuration
if vim.g.neovide then
    vim.o.guifont = "JetBrainsMono Nerd Font:h13"
    vim.g.neovide_cursor_animation_length = 0
end
