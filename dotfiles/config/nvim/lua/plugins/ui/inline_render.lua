local plugin = Custom.plugin

plugin.later(function()
  plugin.add('https://github.com/nvim-treesitter/nvim-treesitter')
  plugin.add('https://github.com/nvim-mini/mini.icons')
  plugin.add('https://github.com/MeanderingProgrammer/render-markdown.nvim')
  require('render-markdown').setup({
    file_types = { "markdown", "Avante" },
  })
end)
