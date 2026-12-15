return {
  {
    "jbyuki/venn.nvim",
    keys = {
      {
        "<leader>v",
        function()
          if vim.w.venn_enabled then
            vim.wo.virtualedit = vim.w.venn_previous_virtualedit
            vim.w.venn_enabled = nil
            vim.w.venn_previous_virtualedit = nil
            vim.notify("Venn disabled")
            return
          end

          vim.w.venn_previous_virtualedit = vim.wo.virtualedit
          vim.wo.virtualedit = "all"
          vim.w.venn_enabled = true
          vim.notify(
            "Venn enabled. Use Ctrl-v to select at least 2 rows and 2 columns, then press <leader>b. "
              .. "One-row or one-column selections draw lines or arrows."
          )
        end,
        desc = "Toggle Venn drawing",
      },
      {
        "<leader>b",
        ":VBox<CR>",
        mode = "x",
        desc = "Draw box",
      },
    },
  },
}
