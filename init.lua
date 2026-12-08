-- nvim theme
vim.cmd.colorscheme('catppuccin')
-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- Auto pairs
vim.pack.add({ 'https://github.com/windwp/nvim-autopairs' })
require('nvim-autopairs').setup()
-- autocomplete 
vim.pack.add({
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') },
})
require('blink.cmp').setup()
-- Show Line Number
vim.opt.number = true
-- Related to Indent and Spaece
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- LSP Golang
vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig' })
vim.lsp.enable('gopls')

-- show error text next to the line
vim.diagnostic.config({ virtual_text = true })

-- organize imports + format on save
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*.go',
  callback = function()
    local params = vim.lsp.util.make_range_params(0, 'utf-16')
    params.context = { only = { 'source.organizeImports' } }
    local result = vim.lsp.buf_request_sync(0, 'textDocument/codeAction', params, 3000)
    for _, res in pairs(result or {}) do
      for _, action in pairs(res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, 'utf-16')
        end
      end
    end
    vim.lsp.buf.format({ async = false })
  end,
})
-- Telescope 
vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-telescope/telescope.nvim', 
})

local builtin = require('telescope.builtin')
local telescope_actions = require('telescope.actions')
vim.keymap.set('n', '<space>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<space>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<space>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<space>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- nvim-tree
vim.pack.add({
  'https://github.com/nvim-tree/nvim-tree.lua',
})

require("nvim-tree").setup()

vim.keymap.set('n', '<space>e', '<cmd>NvimTreeToggle<cr>')

-- statusline
vim.pack.add({'https://github.com/nvim-lualine/lualine.nvim'})
require('lualine').setup()



