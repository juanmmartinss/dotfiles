local status_ok, gruvbox = pcall(require, "gruvbox")
if not status_ok then
  return
end

gruvbox.setup({
  contrast = "hard", -- Opções: "soft", "medium", "hard"
  transparent_mode = false,
})

vim.g.airline_theme = "base16_gruvbox_dark_hard"
vim.o.background = 'dark'
vim.cmd("colorscheme gruvbox")
