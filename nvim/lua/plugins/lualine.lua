return {
  'nvim-lualine/lualine.nvim',
  enabled = true,
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  event = 'VeryLazy',
  opts = {
    options = {
      theme = 'auto',
      globalstatus = true,
      icons_enabled = true,

      component_separators = '',
      section_separators = {
        left = '',
        right = '',
      },

      disabled_filetypes = {
        statusline = { 'dashboard', 'alpha' },
      },
    },

    sections = {
      lualine_a = {
        {
          'mode',
          fmt = function(str)
            return str:upper()
          end,
          separator = { left = '', right = '' },
          right_padding = 2,
        },
      },

      lualine_b = {
        'branch',
        {
          'diff',
          symbols = {
            added = '+',
            modified = '~',
            removed = '-',
          },
        },
      },

      lualine_c = {
        {
          'filename',
          path = 1,
          symbols = {
            modified = ' ●',
            readonly = ' 󰌾',
            unnamed = '[Sem nome]',
          },
        },
      },

      lualine_x = {
        'diagnostics',
        'encoding',
        'fileformat',
        'filetype',
      },

      lualine_y = {
        'progress',
      },

      lualine_z = {
        {
          'location',
          separator = { left = '', right = '' },
          left_padding = 2,
        },
      },
    },

    -- Navegação entre buffers
    tabline = {
      lualine_a = {
        {
          'buffers',
          show_filename_only = true,
          show_modified_status = true,
        },
      },
      lualine_z = {
        'tabs',
      },
    },
  },
}

