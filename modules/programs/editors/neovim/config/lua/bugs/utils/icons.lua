local M = {}

-- stylua: ignore start
-- Icon policy: glyphs are bare Nerd Font icons with no trailing space
-- Consumers are responsible for any padding/spacing they need.

-- Diagnostic severities.
M.diagnostics = {
  ERROR = "",
  WARN  = "",
  HINT  = "",
  INFO  = "",
}

-- For folding.
M.arrows = {
  right = "",
  left  = "",
  up    = "",
  down  = "",
}

-- For statusline git status
M.git = {
  branch   = "",
  added    = "",
  modified = "",
  removed  = "",
}

-- LSP symbol kinds.
M.symbol_kinds = {
  Array         = "",
  Boolean       = "",
  Class         = "",
  Codeium       = "",
  Color         = "",
  Control       = "",
  Collapsed     = "",
  Constant      = "",
  Constructor   = "",
  Copilot       = "",
  Enum          = "",
  EnumMember    = "",
  Event         = "",
  Field         = "",
  File          = "",
  Folder        = "",
  Function      = "",
  Interface     = "",
  Key           = "",
  Keyword       = "",
  Method        = "",
  Module        = "",
  Namespace     = "",
  Null          = "",
  Number        = "",
  Object        = "",
  Operator      = "",
  Package       = "",
  Property      = "",
  Reference     = "",
  Snippet       = "",
  String        = "",
  Struct        = "",
  Supermaven    = "",
  TabNine       = "",
  Text          = "",
  TypeParameter = "",
  Unit          = "",
  Value         = "",
  Variable      = "",
}

-- For dap gutter signs
M.dap = {
  Stopped             = "",
  Breakpoint          = "󰃤",
  BreakpointCondition = "",
  BreakpointRejected  = "󰅙",
  LogPoint            = "",
}

-- Shared icons that don't really fit into a category.
M.misc = {
  bug          = "󰃤",
  dashed_bar   = "┊",
  done         = "✓",
  ellipsis     = "…",
  gear         = "",
  git          = "󰊢",
  lock         = "󰌾",
  palette      = "󰏘",
  recording    = "",
  robot        = "󰚩",
  root_dir     = "󱉭",
  search       = "",
  terminal     = "󰆍",
  toolbox      = "󰦬",
  vertical_bar = "│",
}

-- Cmdline prompt symbols.
M.cmdline = {
  command     = "",
  lua         = "",
  shell       = "",
  help        = "󰮥",
  search_down = " ",
  search_up   = " ",
  expression  = "",
  input       = "󰥻",
}

-- Clock icons.
M.clock_icons = { "󱑊", "󱐿", "󱑀", "󱑁", "󱑂", "󱑃", "󱑄", "󱑅", "󱑆", "󱑇", "󱑈", "󱑉" }

-- Spinner icons.
M.spinner_icons = { "󰪞", "󰪟", "󰪠", "󰪡", "󰪢", "󰪣", "󰪤", "󰪥" }

-- stylua: ignore end

return M
