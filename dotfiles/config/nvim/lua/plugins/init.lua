-- Neovim's built-in plugin manager (`vim.pack`). Plugins are installed under
-- `$XDG_DATA_HOME/nvim/site/pack/core/opt`, while `nvim-pack-lock.json` in the
-- config directory pins their revisions.
--
-- `mini.misc` is only used for its fail-safe `safely()` helper that implements
-- the `now`/`later` startup staging below.
local misc

-- Register plugin hooks before the first `vim.pack.add()` call so they also run
-- when plugins are installed from the lockfile.
vim.api.nvim_create_autocmd('PackChanged', {
  desc = 'Plugin install/update hooks',
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'avante.nvim' and (kind == 'install' or kind == 'update') then
      require('plugins.ai.build')(ev.data)
    elseif name == 'nvim-treesitter' and kind == 'update' then
      if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({ 'https://github.com/nvim-mini/mini.misc' }, { load = true, confirm = false })
misc = require('mini.misc')

local add = function(spec)
  if type(spec) == 'string' then spec = { spec } end
  if spec.src then spec = { spec } end
  vim.pack.add(spec, { load = true, confirm = false })
end

local now = function(f) misc.safely('now', f) end
local later = function(f) misc.safely('later', f) end

Custom.plugin = {
  add = add,
  now = now,
  later = later,
  now_if_args = vim.fn.argc(-1) > 0 and now or later,
}

require("plugins.ui")
require("plugins.motion")
require("plugins.structure")
require("plugins.coding")
require("plugins.tool")
require("plugins.git")
require("plugins.ai")
