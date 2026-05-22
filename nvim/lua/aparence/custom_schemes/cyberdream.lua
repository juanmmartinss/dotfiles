local status_ok, cyberdream = pcall(require, "cyberdream")
if not status_ok then
  return
end

cyberdream.setup({
  transparent = false,
  italic_comments = true,
  hide_fillchars = false,
  borderless_telescope = true,
  terminal_colors = true,
  theme = {
    variant = "default",
  },
  overrides = function(colors)
    return {
      Comment = { italic = true },
      Function = { bold = false },
      Keyword = { italic = true },
    }
  end,
})

vim.cmd("colorscheme cyberdream")
