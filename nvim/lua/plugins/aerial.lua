return {
  {
    "stevearc/aerial.nvim",
    opts = {
      close_on_select = true,

      layout = {
        default_direction = "float",
        -- Controla a largura da janela float (50 colunas ou 40% da tela)
        width = 55,
        min_width = 50,
        max_width = 0.6,
      },

      float = {
        border = "rounded",
        relative = "editor",
        -- Ocupa entre 50% e 75% da altura da tela, mesmo com poucas funções
        max_height = 0.75,
        min_height = 0.5,
      },

      show_guides = true,
      highlight_on_hover = true,
      highlight_on_jump = 300,

      keymaps = {
        ["<CR>"] = "actions.jump",
        ["o"] = "actions.jump",
        ["q"] = "actions.close",
        ["<Esc>"] = "actions.close",
      },
    },

    keys = {
      {
        "<leader>o",
        "<cmd>AerialToggle float<CR>",
        desc = "Open symbol picker",
      },
    },
  },
}
