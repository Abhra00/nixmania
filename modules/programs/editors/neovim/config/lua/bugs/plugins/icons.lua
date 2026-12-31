-- Import the package manager wrapper functions
local add = Utils.vim_pack.add

add({
  -- Mini.icons: Colored icons used by various plugins
  {
    src = "nvim-mini/mini.icons",
    on_setup = function()
      local mini_icons = require("mini.icons")
      mini_icons.setup()
      mini_icons.mock_nvim_web_devicons()
    end,
  },
})
