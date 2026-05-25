local status_ok, _ = pcall(vim.cmd, "colorscheme tender")
if not status_ok then
  return
end

vim.g.airline_theme = "tender"
vim.o.background = "dark"
