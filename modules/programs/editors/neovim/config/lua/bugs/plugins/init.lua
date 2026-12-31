-- Require the plugin modules in a unified place

-- Icons: Loaded first, other plugins use them
require("bugs.plugins.icons")

-- Treesitter
require("bugs.plugins.treesitter")
require("bugs.plugins.textobjects")

-- Snacks: Specs spread across these modules and ui are merged
require("bugs.plugins.picker")
require("bugs.plugins.terminal")
require("bugs.plugins.git")

-- UI
require("bugs.plugins.ui")

-- Editing
require("bugs.plugins.editing")

-- Diagnostics
require("bugs.plugins.diagnostics")

-- Debugging
require("bugs.plugins.dap")

-- Completions
require("bugs.plugins.completions")

-- Formatting
require("bugs.plugins.formatting")

-- Markdown
require("bugs.plugins.markdown")

-- Add and set up everything queued above
Utils.vim_pack.load()
