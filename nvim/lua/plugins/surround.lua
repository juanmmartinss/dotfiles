return {
  {
    "kylechui/nvim-surround",
    version = "*", -- Usa a versão estável mais recente
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
            -- As configurações padrão já funcionam perfeitamente
            -- Bind usada "viw" para envolver a palavra atual com aspas, parênteses, etc.
            -- Exemplo: "viw" + "S" + "{" para envolver a palavra atual com chaves
        })
    end
  }
}
