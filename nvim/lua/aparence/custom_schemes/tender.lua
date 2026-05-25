local status_ok, _ = pcall(vim.cmd, "colorscheme tender")
if not status_ok then
  return
end

vim.o.background = "dark"
