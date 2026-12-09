return {
  "stevearc/conform.nvim",

  event = { "BufReadPre", "BufNewFile" },

  cmd = { "ConformInfo" },

  keys = {
    {
      "<leader>fm",
      function()
        require("conform").format({
          async = true,
          lsp_format = "fallback",
        })
      end,
      mode = "",
      desc = "Format file",
    },
  },

  opts = {
    formatters_by_ft = {
      c = { "clang_format" },
      cpp = { "clang_format" },
      lua = { "stylua" },
      ruby = { "rubocop" },
      python = { "black" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      json = { "prettier" },
      jsonc = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
      cmake = { "cmake_format" },
    },
  },
}
