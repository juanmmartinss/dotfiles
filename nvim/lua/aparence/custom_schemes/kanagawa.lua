local status_ok, kanagawa = pcall(require, "kanagawa")
if not status_ok then
  return
end

kanagawa.setup({
  compile = false,
  undercurl = true,
  commentStyle = { italic = true },
  functionStyle = {},
  keywordStyle = { italic = true },
  statementStyle = { bold = true },
  typeStyle = {},
  transparent = false,
  dimInactive = false,
  terminalColors = true,
  theme = "dragon",
  background = {
    dark = "dragon",
    light = "dragon"
  },
})

vim.g.airline_theme = "base16_default_dark"
vim.cmd("colorscheme kanagawa")
