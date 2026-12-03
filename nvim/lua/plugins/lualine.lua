return {
  'nvim-lualine/lualine.nvim',
  enabled = true,
  lazy = false,
  priority = 500,
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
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
      -- Modo atual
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

      -- Git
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

      -- Arquivo atual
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

      -- Informações de desenvolvimento
      lualine_x = {
        {
          'diagnostics',
          symbols = {
            error = ' ',
            warn = ' ',
            info = ' ',
            hint = ' ',
          },
        },

        -- Servidor LSP ativo
        {
          function()
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            if #clients == 0 then
              return ''
            end

            local names = {}
            for _, client in ipairs(clients) do
              table.insert(names, client.name)
            end

            return '󰒋 ' .. table.concat(names, ', ')
          end,
        },

        -- Pesquisa atual
        'searchcount',

        -- Macro em gravação
        {
          function()
            local recording = vim.fn.reg_recording()
            if recording == '' then
              return ''
            end

            return 'REC @' .. recording
          end,
        },

        'encoding',
        'fileformat',
        'filetype',
      },

      -- Progresso
      lualine_y = {
        'progress',
      },

      -- Posição do cursor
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
          'tabs',
          mode = 2,
          path = 0,
          max_length = function()
            return vim.o.columns - 15
          end,
          tab_max_length = 30,
          show_modified_status = true,
          symbols = {
            modified = ' ●',
          },
        },
      },

      lualine_z = {
        function()
          return '󰓩 ' .. #vim.api.nvim_list_tabpages()
        end,
      },
    },
  },
}

