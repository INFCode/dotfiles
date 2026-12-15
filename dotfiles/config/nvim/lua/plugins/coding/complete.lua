local plugin = Custom.plugin

local setup_capabilities = function()
  local blink = require("blink.cmp")
  local capabilities = blink.get_lsp_capabilities()
  vim.lsp.config("*", { capabilities = capabilities })
end

plugin.now_if_args(function()
  plugin.add('https://github.com/Kaiser-Yang/blink-cmp-avante')
  plugin.add({
    src = 'https://github.com/Saghen/blink.cmp',
    version = 'v1.8.0',
  })

  require("blink.cmp").setup({
    completion = {
      list = {
        selection = {
          preselect = false,
          auto_insert = false
        }
      },
      ghost_text = {
        enabled = true,
        show_without_selection = true
      }
    },
    keymap = {
      preset = 'enter',
      ['<Tab>'] = { 'snippet_forward', 'select_next', 'fallback' },
      ['<S-Tab>'] = { 'snippet_backward', 'select_prev', 'fallback' },
    },
    sources = {
      default = { 'avante', 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        avante = {
          module = 'blink-cmp-avante',
          name = 'Avante',
        }
      },
    }
  })
  setup_capabilities()
end)
