return {
  "danymat/neogen",

  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },

  config = function()
    require("neogen").setup()
  end,

  keys = {
    {
      "<leader>dg",
      function()
        require("neogen").generate()
      end,
      desc = "Generate annotations",
    },
  },
}
