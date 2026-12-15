local plugin = Custom.plugin

plugin.now(function()
  plugin.add('https://github.com/nvim-mini/mini.statusline')
  require('mini.statusline').setup()
end)

plugin.now(function()
  plugin.add('https://github.com/nvim-mini/mini.notify')
  require("mini.notify").setup()
end)
