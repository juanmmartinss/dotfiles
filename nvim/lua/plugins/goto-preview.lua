return {
  'rmagatti/goto-preview',
  dependencies = {
    'rmagatti/logger.nvim',
  },

  config = function()
    require('goto-preview').setup({})

    vim.keymap.set('n', 'gp', function()
      require('goto-preview').goto_preview_definition()
    end, { desc = 'Preview definition' })
  end,
}
