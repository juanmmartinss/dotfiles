return {
  {
    "stevearc/aerial.nvim",
    opts = {
      layout = {
        default_direction = "float",
      },

      float = {
        border = "rounded",
        relative = "editor",
        max_height = 0.75,
        min_height = 10,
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

