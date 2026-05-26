return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local status, configs = pcall(require, "nvim-treesitter.configs")
      if not status then 
        return 
      end

      configs.setup({
        ensure_installed = { "c", "ruby", "python", "lua", "vim" },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        matchup = { enable = true },
      })
    end,
  },
}
