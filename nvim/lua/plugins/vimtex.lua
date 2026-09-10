return {
  "lervag/vimtex",
  lazy = false,
  init = function()
    vim.g.vimtex_version_check = 0 -- Desliga o erro de versão
    vim.g.tex_flavor = "latex"
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_compiler_method = "latexmk"
  end,
}
