{
  flake.modules.nixos.editor_neovim = {
    config,
    lib,
    ...
  }: let
    stx = config.lib.stylix.colors.withHashtag;
    baseColors = config.lib.stylix.extended-palette.colors;

    transparent = config.stylix.opacity.terminal < 1.0;

    surfaces = {
      bg_normal =
        if transparent
        then baseColors.none
        else baseColors.bg;
      bg_overlay =
        if transparent
        then baseColors.none
        else baseColors.base04;
      bg_sidebar = baseColors.base04;
      bg_float = baseColors.base04;
      bg_statusline = baseColors.base03;
      bg_statusline_nc = baseColors.base04;
      bg_menu = baseColors.base02;
      bg_menu_sel = baseColors.base01;
      bg_raised = baseColors.base02;
      bg_line = baseColors.base03;
      bg_code = baseColors.green900;
    };

    colors = baseColors // surfaces;
    colorLines = lib.concatStringsSep "\n" (
      lib.mapAttrsToList (name: value: "    ${name} = '${value}',") colors
    );

    lualineStylix = ''
      local colors = {
      ${colorLines}
      }

      return {
        normal = {
          a = { fg = colors.base04, bg = colors.blue  },
          b = { fg = colors.base04, bg = colors.base0 },
          c = { fg = colors.fg,     bg = colors.bg_statusline },
        },
        insert   = { a = { fg = colors.base04, bg = colors.green } },
        command  = { a = { fg = colors.base04, bg = colors.yellow } },
        visual   = { a = { fg = colors.base04, bg = colors.magenta } },
        replace  = { a = { fg = colors.base04, bg = colors.red } },
        terminal = { a = { fg = colors.base04, bg = colors.green } },
        inactive = {
          a = { fg = colors.blue,   bg = colors.bg_statusline, },
          b = { fg = colors.fg,     bg = colors.bg_statusline },
          c = { fg = colors.fg,     bg = colors.bg_statusline },
        },
      }
    '';

    colorschemeLua = ''

      -- Clear all highlights.
      vim.cmd.highlight 'clear'
      if vim.fn.exists 'syntax_on' then
          vim.cmd.syntax 'reset'
      end

      -- Enable 24-bit colors
      vim.o.termguicolors = true

      -- Set the colorscheme name.
      vim.g.colors_name = 'stylix'

      -- Colors table.
      local colors = {
      ${colorLines}
      }

      -- Terminal colors.
      vim.g.terminal_color_0  = colors.base03
      vim.g.terminal_color_1  = colors.red500
      vim.g.terminal_color_2  = colors.green500
      vim.g.terminal_color_3  = colors.yellow500
      vim.g.terminal_color_4  = colors.blue500
      vim.g.terminal_color_5  = colors.magenta500
      vim.g.terminal_color_6  = colors.cyan500
      vim.g.terminal_color_7  = colors.base3
      vim.g.terminal_color_8  = colors.base02
      vim.g.terminal_color_9  = colors.red300
      vim.g.terminal_color_10 = colors.green300
      vim.g.terminal_color_11 = colors.yellow300
      vim.g.terminal_color_12 = colors.blue300
      vim.g.terminal_color_13 = colors.magenta300
      vim.g.terminal_color_14 = colors.cyan300
      vim.g.terminal_color_15 = colors.base4
      vim.g.terminal_color_background = colors.bg
      vim.g.terminal_color_foreground = colors.fg

      ---@type table<string, vim.api.keyset.highlight>
      local groups = {

        -- Editor builtin UI.
        ColorColumn                                = { bg = colors.bg_raised },
        Conceal                                    = { fg = colors.blue500 },
        Cursor                                     = { fg = colors.base03, bg = colors.base0 },
        lCursor                                    = { fg = colors.base03, bg = colors.base00 },
        CursorIM                                   = { fg = colors.base03, bg = colors.base0 },
        MCursor                                    = { fg = colors.base03, bg = colors.orange500 },
        MCursorVisual                              = { link = "Visual" },
        CursorColumn                               = { bg = colors.bg_raised },
        CursorLine                                 = { bg = colors.bg_line },
        ComplMatchIns                              = { fg = colors.violet500 },
        Dimmed                                     = { fg = colors.base01 },
        Directory                                  = { fg = colors.blue500 },
        DiffAdd                                    = { bg = colors.cyan900 },
        DiffChange                                 = { bg = colors.orange950 },
        DiffDelete                                 = { bg = colors.red950 },
        DiffText                                   = { bg = colors.cyan800, bold = true },
        EndOfBuffer                                = { fg = colors.base01 },
        ErrorMsg                                   = { fg = colors.red500, reverse = true },
        VertSplit                                  = { fg = colors.base00 },
        WinSeparator                               = { fg = colors.base02, bold = true },
        Folded                                     = { fg = colors.base0, bg = colors.bg_raised, bold = true },
        FoldColumn                                 = { fg = colors.base0 },
        SignColumn                                 = { fg = colors.base0 },
        SignColumnSB                               = { fg = colors.base0 },
        Substitute                                 = { fg = colors.base04, bg = colors.red500 },
        LineNr                                     = { fg = colors.yellow700, bg = colors.bg_normal },
        LineNrAbove                                = { fg = colors.yellow700, bg = colors.bg_normal },
        LineNrBelow                                = { fg = colors.yellow700, bg = colors.bg_normal },
        CursorLineNr                               = { fg = colors.orange500, sp = colors.base1 },
        CursorLineSign                             = { link = "FoldColumn" },
        CursorLineFold                             = { link = "SignColumn" },
        MatchParen                                 = { fg = colors.red100, bg = colors.red500, bold = true },
        ModeMsg                                    = { fg = colors.blue500 },
        MsgArea                                    = { fg = colors.base01 },
        MsgSeparator                               = { fg = colors.yellow700, bg = colors.none },
        MoreMsg                                    = { fg = colors.blue500 },
        NonText                                    = { fg = colors.base00, bold = true },
        Normal                                     = { fg = colors.base0, bg = colors.bg_normal },
        NormalNC                                   = { fg = colors.base00, bg = colors.bg_normal },
        NormalSB                                   = { fg = colors.base01, bg = colors.bg_sidebar },
        NormalFloat                                = { fg = colors.base0, bg = colors.bg_float },
        FloatBorder                                = { fg = colors.yellow700, bg = colors.bg_float },
        FloatTitle                                 = { fg = colors.base2, bg = colors.bg_float },
        FloatFooter                                = { fg = colors.base2, bg = colors.bg_float },
        Pmenu                                      = { fg = colors.base0, bg = colors.bg_menu },
        PmenuSel                                   = { fg = colors.base2, bg = colors.bg_menu_sel },
        PmenuKind                                  = { fg = colors.cyan500, bg = colors.none },
        PmenuKindSel                               = { link = "PmenuSel" },
        PmenuExtra                                 = { link = "Pmenu" },
        PmenuExtraSel                              = { link = "PmenuSel" },
        PmenuMatch                                 = { fg = colors.violet500, bg = colors.none },
        PmenuMatchSel                              = { link = "PmenuSel" },
        PmenuSbar                                  = { fg = colors.base02, reverse = true },
        PmenuThumb                                 = { fg = colors.base0, reverse = true },
        Question                                   = { fg = colors.cyan500, bold = true },
        QuickFixLine                               = { bg = colors.blue900, bold = true },
        Search                                     = { fg = colors.yellow500, reverse = true },
        IncSearch                                  = { fg = colors.base2, bg = colors.orange500 },
        CurSearch                                  = { link = "IncSearch" },
        SpecialKey                                 = { fg = colors.base00 },
        SpellBad                                   = { sp = colors.red500, undercurl = true },
        SpellCap                                   = { sp = colors.violet500, undercurl = true },
        SpellLocal                                 = { sp = colors.cyan500, undercurl = true },
        SpellRare                                  = { sp = colors.yellow500, undercurl = true },
        StatusLine                                 = { fg = colors.base1, bg = colors.bg_statusline },
        StatusLineNC                               = { fg = colors.base0, bg = colors.bg_statusline_nc },
        StatusLineRemote                           = { fg = colors.orange500, bg = colors.bg_statusline },
        TabLine                                    = { fg = colors.base0, bg = colors.bg_normal },
        TabLineActive                              = { fg = colors.base4, bg = colors.yellow, bold = true },
        TabLineFill                                = { fg = colors.base0, bg = colors.bg_normal },
        TabLineInactive                            = { fg = colors.base0, bg = colors.bg_raised },
        TabLinePickActiveLabel                     = { fg = colors.base4, bg = colors.yellow, bold = true, italic = true },
        TabLinePickInactiveLabel                   = { fg = colors.magenta, bg = colors.bg_raised, bold = true, italic = true },
        TabLineSel                                 = { fg = colors.base4, bg = colors.yellow, bold = true },
        TabLineSepActive                           = { fg = colors.yellow, bg = colors.bg_normal },
        TabLineSepInactive                         = { fg = colors.base02, bg = colors.bg_normal },
        TermCursor                                 = { fg = colors.fg },
        TermCursorNC                               = { fg = colors.base01 },
        Title                                      = { fg = colors.orange500, bold = true },
        Visual                                     = { bg = colors.bg_raised },
        VisualNOS                                  = { bg = colors.bg_line, reverse = true },
        WarningMsg                                 = { fg = colors.orange500, bold = true },
        Whitespace                                 = { fg = colors.base01 },
        WildMenu                                   = { fg = colors.base2, bg = colors.bg_menu, reverse = true },
        WinBar                                     = { link = "StatusLine" },
        WinBarNC                                   = { link = "StatusLineNC" },
        WinBarDir                                  = { fg = colors.magenta500, bg = colors.bg_statusline },
        WinBarSeparator                            = { fg = colors.blue500, bg = colors.bg_statusline },


        LspReferenceText                           = { bg = colors.magenta900 },
        LspReferenceRead                           = { bg = colors.magenta900 },
        LspReferenceWrite                          = { bg = colors.magenta900 },
        LspReferenceTarget                         = { link = "LspReferenceText" },
        LspSignatureActiveParameter                = { bg = colors.bg_line, bold = true },
        LspCodeLens                                = { fg = colors.base01 },
        LspCodeLensSeparator                       = { fg = colors.base01 },
        LspInlayHint                               = { bg = colors.violet900, fg = colors.violet500 },
        LspInfoBorder                              = { fg = colors.base02, bg = colors.bg_float },

        DiagnosticError                            = { fg = colors.red500 },
        DiagnosticWarn                             = { fg = colors.yellow500 },
        DiagnosticInfo                             = { fg = colors.blue500 },
        DiagnosticHint                             = { fg = colors.cyan500 },
        DiagnosticOK                               = { fg = colors.green500 },
        DiagnosticUnnecessary                      = { fg = colors.base00 },
        DiagnosticDeprecated                       = { fg = colors.base01, strikethrough = true },

        DiagnosticFloatingError                    = { fg = colors.red500 },
        DiagnosticFloatingWarn                     = { fg = colors.yellow500 },
        DiagnosticFloatingInfo                     = { fg = colors.blue500 },
        DiagnosticFloatingHint                     = { fg = colors.cyan500 },
        DiagnosticFloatingOk                       = { fg = colors.green500 },

        DiagnosticVirtualTextError                 = { bg = colors.red900, fg = colors.red500 },
        DiagnosticVirtualTextWarn                  = { bg = colors.yellow900, fg = colors.yellow500 },
        DiagnosticVirtualTextInfo                  = { bg = colors.blue900, fg = colors.blue500 },
        DiagnosticVirtualTextHint                  = { bg = colors.cyan900, fg = colors.cyan500 },
        DiagnosticVirtualTextOk                    = { bg = colors.green900, fg = colors.green500 },

        DiagnosticVirtualLinesError                = { bg = colors.red900, fg = colors.red500 },
        DiagnosticVirtualLinesWarn                 = { bg = colors.yellow900, fg = colors.yellow500 },
        DiagnosticVirtualLinesInfo                 = { bg = colors.blue900, fg = colors.blue500 },
        DiagnosticVirtualLinesHint                 = { bg = colors.cyan900, fg = colors.cyan500 },
        DiagnosticVirtualLinesOk                   = { bg = colors.green900, fg = colors.green500 },

        DiagnosticSignError                        = { fg = colors.red500 },
        DiagnosticSignWarn                         = { fg = colors.yellow500 },
        DiagnosticSignInfo                         = { fg = colors.blue500 },
        DiagnosticSignHint                         = { fg = colors.cyan500 },
        DiagnosticSignOk                           = { fg = colors.green500 },

        DiagnosticUnderlineError                   = { undercurl = true, sp = colors.red500 },
        DiagnosticUnderlineWarn                    = { undercurl = true, sp = colors.yellow500 },
        DiagnosticUnderlineInfo                    = { undercurl = true, sp = colors.blue500 },
        DiagnosticUnderlineHint                    = { undercurl = true, sp = colors.cyan500 },
        DiagnosticUnderlineOk                      = { undercurl = true, sp = colors.green500 },

        healthError                                = { fg = colors.red },
        healthSuccess                              = { fg = colors.cyan },
        healthWarning                              = { fg = colors.yellow },

        diffAdded                                  = { fg = colors.green500 },
        diffRemoved                                = { fg = colors.red500 },
        diffChanged                                = { fg = colors.yellow500 },
        diffOldFile                                = { fg = colors.violet500 },
        diffNewFile                                = { fg = colors.orange500 },
        diffFile                                   = { fg = colors.blue500 },
        diffLine                                   = { fg = colors.base01 },
        diffIndexLine                              = { fg = colors.magenta500 },

        -- Yank and put highlight.
        TextOpsHighlight                           = { fg = colors.orange500, bg = colors.orange900 },

        -- Builtin syntax.
        Comment                                    = { fg = colors.base01, italic = true },
        Constant                                   = { fg = colors.cyan500 },
        String                                     = { fg = colors.cyan500 },
        Character                                  = { link = "Constant" },
        Number                                     = { link = "Constant" },
        Boolean                                    = { link = "Constant" },
        Float                                      = { link = "Constant" },
        Identifier                                 = { fg = colors.blue500 },
        Function                                   = { fg = colors.blue500 },
        Statement                                  = { fg = colors.green500 },
        Conditional                                = { link = "Statement" },
        Repeat                                     = { link = "Statement" },
        Label                                      = { link = "Statement" },
        Operator                                   = { fg = colors.green500 },
        Keyword                                    = { fg = colors.green500, italic = true },
        Exception                                  = { link = "Statement" },
        PreProc                                    = { fg = colors.red500 },
        Include                                    = { link = "PreProc" },
        Define                                     = { link = "PreProc" },
        Macro                                      = { link = "PreProc" },
        PreCondit                                  = { link = "PreProc" },
        Type                                       = { fg = colors.yellow500 },
        StorageClass                               = { link = "Type" },
        Structure                                  = { link = "Type" },
        Typedef                                    = { link = "Type" },
        Special                                    = { fg = colors.orange500 },
        SpecialChar                                = { link = "Special" },
        Tag                                        = { link = "Special" },
        Delimiter                                  = { link = "Special" },
        SpecialComment                             = { link = "Special" },
        Debug                                      = { fg = colors.orange500 },
        Underlined                                 = { underline = true },
        htmlH1                                     = { fg = colors.magenta500, bold = true },
        htmlH2                                     = { fg = colors.blue500, bold = true },
        mkdHeading                                 = { fg = colors.orange, bold = true },
        mkdCode                                    = { bg = colors.bg_code },
        mkdCodeDelimiter                           = { fg = colors.base0, bg = colors.green700 },
        mkdCodeStart                               = { fg = colors.orange500, bold = true },
        mkdCodeEnd                                 = { fg = colors.orange500, bold = true },
        mkdLink                                    = { fg = colors.blue, underline = true },
        markdownHeadingDelimiter                   = { fg = colors.orange500, bold = true },
        markdownCode                               = { fg = colors.yellow500, bg = colors.bg_code },
        markdownCodeBlock                          = { fg = colors.yellow500, bg = colors.bg_code },
        markdownH1                                 = { fg = colors.magenta500, bold = true },
        markdownH2                                 = { fg = colors.violet500, bold = true },
        markdownLinkText                           = { fg = colors.blue500, underline = true },

        -- Treesitter highlights.
        ["@annotation"]                            = { link = "PreProc" },
        ["@attribute"]                             = { link = "PreProc" },
        ["@boolean"]                               = { link = "Boolean" },
        ["@character"]                             = { link = "Character" },
        ["@character.special"]                     = { link = "SpecialChar" },
        ["@comment"]                               = { link = "Comment" },
        ["@comment.documentation"]                 = { link = "@comment" },
        ["@comment.error"]                         = { fg = colors.red500 },
        ["@comment.hint"]                          = { fg = colors.cyan500 },
        ["@comment.info"]                          = { fg = colors.blue500 },
        ["@comment.note"]                          = { fg = colors.cyan500 },
        ["@comment.todo"]                          = { fg = colors.violet500 },
        ["@comment.warning"]                       = { fg = colors.yellow500 },
        ["@constant"]                              = { link = "Constant" },
        ["@constant.builtin"]                      = { link = "Special" },
        ["@constant.macro"]                        = { link = "Define" },
        ["@constructor"]                           = { fg = colors.orange500 },
        ["@constructor.tsx"]                       = { fg = colors.blue500 },
        ["@define"]                                = { link = "Define" },
        ["@diff.delta"]                            = { link = "DiffChange" },
        ["@diff.minus"]                            = { link = "DiffDelete" },
        ["@diff.plus"]                             = { link = "DiffAdd" },
        ["@error"]                                 = { fg = colors.red500 },
        ["@function"]                              = { link = "Function" },
        ["@function.builtin"]                      = { link = "Special" },
        ["@function.call"]                         = { link = "@function" },
        ["@function.macro"]                        = { link = "Macro" },
        ["@function.method"]                       = { link = "Function" },
        ["@function.method.call"]                  = { link = "@function.method" },
        ["@keyword"]                               = { fg = colors.green500, italic = true },
        ["@keyword.conditional"]                   = { link = "Conditional" },
        ["@keyword.conditional.ternary"]           = { link = "@keyword.conditional" },
        ["@keyword.coroutine"]                     = { link = "@keyword" },
        ["@keyword.debug"]                         = { link = "Debug" },
        ["@keyword.directive"]                     = { link = "PreProc" },
        ["@keyword.directive.define"]              = { link = "Define" },
        ["@keyword.exception"]                     = { link = "Exception" },
        ["@keyword.function"]                      = { fg = colors.green500 },
        ["@keyword.import"]                        = { link = "Include" },
        ["@keyword.javascript"]                    = { fg = colors.green500, italic = true },
        ["@keyword.operator"]                      = { link = "@operator" },
        ["@keyword.repeat"]                        = { link = "Repeat" },
        ["@keyword.return"]                        = { link = "@keyword" },
        ["@keyword.return.javascript"]             = { fg = colors.green500, italic = true },
        ["@keyword.return.tsx"]                    = { fg = colors.green500, italic = true },
        ["@keyword.storage"]                       = { link = "StorageClass" },
        ["@keyword.tsx"]                           = { fg = colors.green500, italic = true },
        ["@label"]                                 = { fg = colors.green500 },
        ["@markup"]                                = { link = "@none" },
        ["@markup.environment"]                    = { link = "Macro" },
        ["@markup.environment.name"]               = { link = "Type" },
        ["@markup.heading"]                        = { link = "Title" },
        ["@markup.heading.1"]                      = { link = "markdownH1" },
        ["@markup.heading.2"]                      = { link = "markdownH2" },
        ["@markup.heading.3"]                      = { link = "@markup.heading" },
        ["@markup.heading.4"]                      = { link = "@markup.heading" },
        ["@markup.heading.5"]                      = { link = "@markup.heading" },
        ["@markup.heading.6"]                      = { link = "@markup.heading" },
        ["@markup.italic"]                         = { italic = true },
        ["@markup.link"]                           = { fg = colors.blue500, underline = true },
        ["@markup.link.label"]                     = { link = "SpecialChar" },
        ["@markup.link.label.symbol"]              = { link = "Identifier" },
        ["@markup.link.url"]                       = { link = "Underlined" },
        ["@markup.list"]                           = { fg = colors.blue500 },
        ["@markup.list.checked"]                   = { fg = colors.green500 },
        ["@markup.list.markdown"]                  = { fg = colors.orange500, bold = true },
        ["@markup.list.unchecked"]                 = { fg = colors.yellow500 },
        ["@markup.math"]                           = { link = "Special" },
        ["@markup.quote"]                          = { link = "Comment" },
        ["@markup.raw"]                            = { link = "String" },
        ["@markup.raw.block"]                      = { link = "markdownCodeBlock" },
        ["@markup.raw.markdown"]                   = { fg = colors.blue500 },
        ["@markup.raw.markdown_inline"]            = { link = "markdownCode" },
        ["@markup.strikethrough"]                  = { strikethrough = true },
        ["@markup.strong"]                         = { bold = true },
        ["@markup.underline"]                      = { underline = true },
        ["@module"]                                = { link = "Include" },
        ["@module.builtin"]                        = { link = "Special" },
        ["@namespace.builtin"]                     = { link = "@variable.builtin" },
        ["@none"]                                  = {},
        ["@number"]                                = { link = "Number" },
        ["@number.float"]                          = { link = "Float" },
        ["@operator"]                              = { link = "Operator" },
        ["@preproc"]                               = { link = "PreProc" },
        ["@property"]                              = { link = "Identifier" },
        ["@punctuation.bracket"]                   = { fg = colors.orange500 },
        ["@punctuation.delimiter"]                 = { fg = colors.green500 },
        ["@punctuation.special"]                   = { fg = colors.orange500 },
        ["@punctuation.special.markdown"]          = { fg = colors.orange500, bold = true },
        ["@string"]                                = { link = "String" },
        ["@string.documentation"]                  = { fg = colors.cyan500 },
        ["@string.escape"]                         = { fg = colors.orange700 },
        ["@string.regexp"]                       = { fg = colors.cyan300 },
        ["@string.special"]                        = { link = "SpecialChar" },
        ["@string.special.symbol"]                 = { link = "@string.special" },
        ["@string.special.url"]                    = { link = "@markup.link.url" },
        ["@symbol"]                                = { link = "@string.special.symbol" },
        ["@tag"]                                   = { link = "Label" },
        ["@tag.attribute"]                         = { link = "@property" },
        ["@tag.delimiter"]                         = { link = "Delimiter" },
        ["@tag.delimiter.html"]                    = { fg = colors.orange500 },
        ["@tag.delimiter.javascript"]              = { fg = colors.orange500 },
        ["@tag.delimiter.tsx"]                     = { fg = colors.orange500 },
        ["@tag.delimiter.vue"]                     = { fg = colors.orange500 },
        ["@tag.javascript"]                        = { fg = colors.yellow500 },
        ["@tag.tsx"]                               = { fg = colors.yellow500 },
        ["@type"]                                  = { link = "Type" },
        ["@type.builtin"]                          = { link = "Type" },
        ["@type.definition"]                       = { link = "Typedef" },
        ["@type.qualifier"]                        = { link = "@keyword" },
        ["@variable"]                              = { fg = colors.base0 },
        ["@variable.builtin"]                      = { link = "Special" },
        ["@variable.javascript"]                   = { fg = colors.yellow500 },
        ["@variable.member"]                       = { fg = colors.cyan500 },
        ["@variable.parameter"]                    = { link = "Special" },
        ["@variable.parameter.builtin"]            = { fg = colors.yellow300 },
        ["@variable.typescript"]                   = { fg = colors.yellow500 },

        -- Lsp semantic tokens.
        ["@lsp.type.boolean"]                      = { link = "@boolean" },
        ["@lsp.type.builtinType"]                  = { link = "@type.builtin" },
        ["@lsp.type.comment"]                      = { link = "@comment" },
        ["@lsp.type.decorator"]                    = { link = "@attribute" },
        ["@lsp.type.deriveHelper"]                 = { link = "@attribute" },
        ["@lsp.type.enum"]                         = { link = "@type" },
        ["@lsp.type.enumMember"]                   = { link = "@constant" },
        ["@lsp.type.escapeSequence"]               = { link = "@string.escape" },
        ["@lsp.type.formatSpecifier"]              = { link = "@markup.list" },
        ["@lsp.type.generic"]                      = { link = "@variable" },
        ["@lsp.type.interface"]                    = { fg = colors.blue500 },
        ["@lsp.type.keyword"]                      = { link = "@keyword" },
        ["@lsp.type.lifetime"]                     = { link = "@keyword.storage" },
        ["@lsp.type.namespace"]                    = { link = "@module" },
        ["@lsp.type.number"]                       = { link = "@number" },
        ["@lsp.type.operator"]                     = { link = "@operator" },
        ["@lsp.type.parameter"]                    = { link = "@variable.parameter" },
        ["@lsp.type.property"]                     = { link = "@property" },
        ["@lsp.type.selfKeyword"]                  = { link = "@variable.builtin" },
        ["@lsp.type.selfTypeKeyword"]              = { link = "@variable.builtin" },
        ["@lsp.type.string"]                       = { link = "@string" },
        ["@lsp.type.typeAlias"]                    = { link = "@type.definition" },
        ["@lsp.type.unresolvedReference"]          = { undercurl = true, sp = colors.red500 },
        ["@lsp.type.variable"]                     = {}, -- use treesitter styles for regular variables
        ["@lsp.typemod.class.defaultLibrary"]      = { link = "@type.builtin" },
        ["@lsp.typemod.enum.defaultLibrary"]       = { link = "@type.builtin" },
        ["@lsp.typemod.enumMember.defaultLibrary"] = { link = "@constant.builtin" },
        ["@lsp.typemod.function.defaultLibrary"]   = { link = "@function.builtin" },
        ["@lsp.typemod.keyword.async"]             = { link = "@keyword.coroutine" },
        ["@lsp.typemod.keyword.injected"]          = { link = "@keyword" },
        ["@lsp.typemod.macro.defaultLibrary"]      = { link = "@function.builtin" },
        ["@lsp.typemod.method.defaultLibrary"]     = { link = "@function.builtin" },
        ["@lsp.typemod.operator.injected"]         = { link = "@operator" },
        ["@lsp.typemod.string.injected"]           = { link = "@string" },
        ["@lsp.typemod.struct.defaultLibrary"]     = { link = "@type.builtin" },
        ["@lsp.typemod.type.defaultLibrary"]       = { fg = colors.blue500 },
        ["@lsp.typemod.typeAlias.defaultLibrary"]  = { fg = colors.blue500 },
        ["@lsp.typemod.variable.callable"]         = { link = "@function" },
        ["@lsp.typemod.variable.defaultLibrary"]   = { link = "@variable.builtin" },
        ["@lsp.typemod.variable.injected"]         = { link = "@variable" },
        ["@lsp.typemod.variable.static"]           = { link = "@constant" },

        -- Treesitter context.
        TreesitterContext                          = { bg = colors.violet900 },

        -- Blink Cmp.
        BlinkCmpLabel                              = { fg = colors.fg, bg = colors.none },
        BlinkCmpLabelDeprecated                    = { fg = colors.base01, bg = colors.none, strikethrough = true },
        BlinkCmpLabelMatch                         = { fg = colors.violet500, bg = colors.none },
        BlinkCmpDoc                                = { fg = colors.fg, bg = colors.bg_float },
        BlinkCmpDocBorder                          = { fg = colors.yellow700, bg = colors.bg_float },
        BlinkCmpGhostText                          = { fg = colors.base01 },
        BlinkCmpSignatureHelp                      = { fg = colors.violet500, bg = colors.bg_overlay },
        BlinkCmpSignatureHelpBorder                = { fg = colors.base02, bg = colors.bg_overlay },
        BlinkCmpSignatureHelpActiveParameter       = { fg = colors.orange, bg = colors.bg_overlay },
        BlinkCmpMenu                               = { fg = colors.base01, bg = colors.bg_menu },
        BlinkCmpKind                               = { fg = colors.base01, bg = colors.none },
        BlinkCmpKindCodeium                        = { fg = colors.cyan500, bg = colors.none },
        BlinkCmpKindCopilot                        = { fg = colors.cyan500, bg = colors.none },
        BlinkCmpKindTabNine                        = { fg = colors.cyan500, bg = colors.none },
        BlinkCmpKindSupermaven                     = { fg = colors.cyan500, bg = colors.none },
        BlinkCmpKindKeyword                        = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindVariable                       = { fg = colors.magenta, bg = colors.none },
        BlinkCmpKindConstant                       = { fg = colors.magenta, bg = colors.none },
        BlinkCmpKindReference                      = { fg = colors.magenta, bg = colors.none },
        BlinkCmpKindValue                          = { fg = colors.magenta, bg = colors.none },
        BlinkCmpKindFunction                       = { fg = colors.blue, bg = colors.none },
        BlinkCmpKindMethod                         = { fg = colors.blue, bg = colors.none },
        BlinkCmpKindConstructor                    = { fg = colors.blue, bg = colors.none },
        BlinkCmpKindClass                          = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindInterface                      = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindStruct                         = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindEvent                          = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindEnum                           = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindUnit                           = { fg = colors.orange, bg = colors.none },
        BlinkCmpKindModule                         = { fg = colors.yellow, bg = colors.none },
        BlinkCmpKindProperty                       = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindField                          = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindTypeParameter                  = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindEnumMember                     = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindOperator                       = { fg = colors.cyan, bg = colors.none },
        BlinkCmpKindSnippet                        = { fg = colors.violet500, bg = colors.none },

        -- Cursor animation.
        CursorAnimation                            = { fg = colors.base0, reverse = true, nocombine = true },

        -- Nvim dap.
        DapBreakpoint                              = { fg = colors.blue500 },
        DapBreakpointCondition                     = { fg = colors.blue500 },
        DapBreakpointRejected                      = { fg = colors.red500 },
        DapLogPoint                                = { fg = colors.blue500 },
        DapStopped                                 = { fg = colors.yellow500 },
        DapStoppedLine                             = { link = "Visual" },

        -- Nvim dap ui.
        DapUIFloatBorder                           = { link = "FloatBorder" },
        DapUIModifiedValue                         = { fg = colors.orange500, bold = true },
        DapUIBreakpointsCurrentLine                = { fg = colors.orange500, bold = true },
        DapUICurrentFrameName                      = { link = "DapUIBreakpointsCurrentLine" },
        DapUIPlayPause                             = { fg = colors.green500 },
        DapUIRestart                               = { fg = colors.green500 },
        DapUIStop                                  = { fg = colors.red500 },
        DapUIStepOver                              = { fg = colors.blue500 },
        DapUIStepInto                              = { fg = colors.blue500 },
        DapUIStepBack                              = { fg = colors.blue500 },
        DapUIStepOut                               = { fg = colors.blue500 },
        DapUIUnavailable                           = { fg = colors.base01 },

        -- Git Signs.
        GitSignsAdd                                = { fg = colors.cyan500 },
        GitSignsChange                             = { fg = colors.yellow500 },
        GitSignsDelete                             = { fg = colors.red500 },
        GitSignsCurrentLineBlame                   = { fg = colors.violet600 },
        GitSignsStagedAdd                          = { fg = colors.green700 },
        GitSignsStagedChange                       = { fg = colors.orange900 },
        GitSignsStagedDelete                       = { fg = colors.red700 },

        -- Grug far.
        GrugFarHelpHeader                          = { fg = colors.blue500 },
        GrugFarHelpHeaderKey                       = { fg = colors.orange500 },
        GrugFarHelpWinHeader                       = { fg = colors.orange500, bold = true },
        GrugFarHelpWinActionPrefix                 = { fg = colors.orange500, bold = true },
        GrugFarHelpWinActionText                   = { fg = colors.blue500 },
        GrugFarHelpWinActionKey                    = { fg = colors.cyan500 },
        GrugFarHelpWinActionDescription            = { fg = colors.base0, bg = colors.bg_float },
        GrugFarInputLabel                          = { fg = colors.orange500, bold = true },
        GrugFarInputPlaceholder                    = { fg = colors.base01, italic = true },
        GrugFarResultsHeader                       = { fg = colors.base01, italic = true },
        GrugFarResultsStats                        = { fg = colors.base01, italic = true },
        GrugFarResultsActionMessage                = { fg = colors.blue500 },
        GrugFarResultsMatch                        = { bg = colors.cyan800, bold = true },
        GrugFarResultsMatchAdded                   = { bg = colors.cyan900 },
        GrugFarResultsMatchRemoved                 = { bg = colors.red900 },
        GrugFarResultsPath                         = { fg = colors.blue500, underline = true },
        GrugFarResultsLineNr                       = { link = "LineNr" },
        GrugFarResultsCursorLineNo                 = { link = "CursorLineNr" },
        GrugFarResultsColumnNr                     = { link = "GrugFarResultsLineNr" },
        GrugFarResultsNumbersSeparator             = { link = "GrugFarResultsLineNr" },
        GrugFarResultsChangeIndicator              = { fg = colors.yellow500 },
        GrugFarResultsRemoveIndicator              = { fg = colors.red500 },
        GrugFarResultsAddIndicator                 = { fg = colors.cyan500 },
        GrugFarResultsDiffSeparatorIndicator       = { fg = colors.base02 },
        GrugFarResultsCmdHeader                    = { fg = colors.base01, italic = true },
        GrugFarResultsNumberLabel                  = { fg = colors.violet500 },
        GrugFarResultsLongLineStr                  = { fg = colors.base01 },
        GrugFarVisualBufrange                      = { link = "Visual" },
        GrugFarCurrentMatch                        = { link = "IncSearch" },

        -- Incline.
        InclineNormal                              = { fg = colors.base04, bg = colors.magenta500 },
        InclineNormalNC                            = { fg = colors.violet500, bg = colors.bg_line },
        InclineModified                            = { fg = colors.base04, bold = true },

        -- Lualine extras.
        LualineRootDir                             = { fg = colors.orange500 },
        LualineFile                                = { fg = colors.base0, bold = true },
        LualineFileReadonlyIcon                    = { fg = colors.red500, bold = true },
        LualineFileModified                        = { fg = colors.red500, bold = true },
        LualineSearchCount                         = { fg = colors.orange500, bold = true },
        LualineLspStatus                           = { fg = colors.blue500 },
        LualineLspSpinner                          = { fg = colors.orange500 },
        LualineMacroRecording                      = { fg = colors.red500, bold = true },

        -- Mini Icons.
        MiniIconsAzure                             = { fg = colors.blue300 },
        MiniIconsBlue                              = { fg = colors.blue },
        MiniIconsCyan                              = { fg = colors.cyan },
        MiniIconsGreen                             = { fg = colors.green },
        MiniIconsGrey                              = { fg = colors.base2 },
        MiniIconsOrange                            = { fg = colors.orange },
        MiniIconsPurple                            = { fg = colors.violet },
        MiniIconsRed                               = { fg = colors.red },
        MiniIconsYellow                            = { fg = colors.yellow },

        -- Snacks.nvim/Dashboard.
        SnacksDashboardDesc                        = { fg = colors.cyan500 },
        SnacksDashboardKey                         = { fg = colors.orange500 },
        SnacksDashboardFooter                      = { fg = colors.yellow, italic = true },
        SnacksDashboardSpecial                     = { fg = colors.yellow500 },
        SnacksDashboardHeader                      = { fg = colors.blue },
        SnacksDashboardIcon                        = { fg = colors.cyan500, bold = true },
        SnacksDashboardDir                         = { fg = colors.base01 },

        -- Snacks.nvim/Lazygit.
        SnacksLazygitActiveBorder                  = { fg = "${stx.base0D}" },
        SnacksLazygitInactiveBorder                = { fg = "${stx.base03}" },
        SnacksLazygitSearchBorder                  = { fg = "${stx.base04}" },
        SnacksLazygitOptionsText                   = { fg = "${stx.base06}" },
        SnacksLazygitSelectedLine                  = { bg = "${stx.base03}" },
        SnacksLazygitCherryBg                      = { fg = "${stx.base02}" },
        SnacksLazygitCherryFg                      = { fg = "${stx.base03}" },
        SnacksLazygitUnstaged                      = { fg = "${stx.base08}" },
        SnacksLazygitDefaultFg                     = { fg = "${stx.base05}" },

        -- Snacks.nvim/Notifier.
        SnacksNotifierBorderTrace                  = { fg = colors.magenta500 },
        SnacksNotifierIconTrace                    = { fg = colors.magenta500 },
        SnacksNotifierTitleTrace                   = { fg = colors.magenta500 },
        SnacksNotifierTrace                        = { fg = colors.base0, bg = colors.bg_overlay },
        SnacksNotifierDebug                        = { fg = colors.base0, bg = colors.bg_overlay },
        SnacksNotifierBorderDebug                  = { fg = colors.base01, bg = colors.bg_overlay },
        SnacksNotifierIconDebug                    = { fg = colors.base01 },
        SnacksNotifierTitleDebug                   = { fg = colors.base01 },
        SnacksNotifierInfo                         = { fg = colors.base0, bg = colors.bg_overlay },
        SnacksNotifierBorderInfo                   = { fg = colors.blue500, bg = colors.bg_overlay },
        SnacksNotifierIconInfo                     = { fg = colors.blue500 },
        SnacksNotifierTitleInfo                    = { fg = colors.blue500 },
        SnacksNotifierWarn                         = { fg = colors.base0, bg = colors.bg_overlay },
        SnacksNotifierBorderWarn                   = { fg = colors.yellow500, bg = colors.bg_overlay },
        SnacksNotifierIconWarn                     = { fg = colors.yellow500 },
        SnacksNotifierTitleWarn                    = { fg = colors.yellow500 },
        SnacksNotifierError                        = { fg = colors.base0, bg = colors.bg_overlay },
        SnacksNotifierBorderError                  = { fg = colors.red500, bg = colors.bg_overlay },
        SnacksNotifierIconError                    = { fg = colors.red500 },
        SnacksNotifierTitleError                   = { fg = colors.red500 },

        -- Snacks.nvim/indent.
        SnacksIndentScope                          = { fg = colors.violet700, nocombine = true },
        SnacksIndent                               = { fg = colors.base03, nocombine = true },

        -- Snacks.nvim/indent rainbow (levels).
        SnacksIndent1                              = { fg = colors.blue500, nocombine = true },
        SnacksIndent2                              = { fg = colors.yellow500, nocombine = true },
        SnacksIndent3                              = { fg = colors.green500, nocombine = true },
        SnacksIndent4                              = { fg = colors.cyan500, nocombine = true },
        SnacksIndent5                              = { fg = colors.magenta500, nocombine = true },
        SnacksIndent6                              = { fg = colors.violet500, nocombine = true },
        SnacksIndent7                              = { fg = colors.orange500, nocombine = true },
        SnacksIndent8                              = { fg = colors.red500, nocombine = true },

        -- Snacks.nvim/picker.
        SnacksPickerBorder                         = { fg = colors.base02, bg = colors.bg_float },
        SnacksPickerTitle                          = { link = "Title" },
        SnacksPickerPreviewTitle                   = { fg = colors.blue, bg = colors.bg_float },
        SnacksPickerInputBorder                    = { fg = colors.orange500, bg = colors.bg_float },
        SnacksPickerInputTitle                     = { fg = colors.orange500, bg = colors.bg_float },
        SnacksPickerBoxTitle                       = { fg = colors.orange500, bg = colors.bg_float },
        SnacksPickerSelected                       = { fg = colors.magenta500 },
        SnacksPickerToggle                         = { link = "SnacksProfilerBadgeInfo" },
        SnacksPickerPickWinCurrent                 = { fg = colors.base04, bg = colors.magenta500, bold = true },
        SnacksPickerPickWin                        = { fg = colors.fg, bg = colors.blue700, bold = true },

        -- Snacks.nvim/input.
        SnacksInputIcon                            = { fg = colors.cyan500 },
        SnacksInputBorder                          = { fg = colors.blue500 },
        SnacksInputTitle                           = { fg = colors.orange500 },

        -- Snacks.nvim/profiler.
        SnacksProfilerIconInfo                     = { fg = colors.cyan500, bg = colors.cyan900 },
        SnacksProfilerBadgeInfo                    = { fg = colors.cyan500, bg = colors.cyan950 },
        SnacksProfilerIconTrace                    = { fg = colors.base01, bg = colors.blue900 },
        SnacksProfilerBadgeTrace                   = { fg = colors.base01, bg = colors.blue950 },

        -- Snacks.nvim/footer.
        SnacksFooterKey                            = { link = "SnacksProfilerIconInfo" },
        SnacksFooterDesc                           = { link = "SnacksProfilerBadgeInfo" },

        -- Snacks.nvim/zen.
        SnacksZenIcon                              = { fg = colors.magenta500 },

        -- Snacks.nvim/gh.
        SnacksGhLabel                              = { fg = colors.cyan500, bold = true },
        SnacksGhDiffHeader                         = { fg = colors.cyan500, bg = colors.cyan950 },

        -- Snacks.nvim/diff.
        SnacksDiffLabel                            = { fg = colors.cyan500, bold = true },

        -- Tiny cmdline.
        TinyCmdlineNormal                          = { fg = colors.fg, bg = colors.bg_overlay },
        TinyCmdlineTitle                           = { fg = colors.orange, bg = colors.bg_overlay },
        TinyCmdlineBorder                          = { fg = colors.blue, bg = colors.bg_overlay },
        TinyCmdlineSymbol                          = { fg = colors.blue, bg = colors.bg_overlay },

        -- Trouble.
        TroubleNormal                              = { link = "NormalFloat" },
        TroubleNormalNC                            = { link = "NormalFloat" },
        TroubleText                                = { link = "Normal" },
        TroublePreview                             = { link = "Visual" },
        TroubleFilename                            = { link = "Directory" },
        TroubleBasename                            = { link = "TroubleFilename" },
        TroubleDirectory                           = { link = "Directory" },
        TroubleIconDirectory                       = { link = "Special" },
        TroubleSource                              = { link = "Comment" },
        TroubleCode                                = { link = "Special" },
        TroublePos                                 = { link = "LineNr" },
        TroubleCount                               = { link = "TabLineSel" },
        TroubleIndent                              = { link = "LineNr" },
        TroubleIndentFoldClosed                    = { link = "CursorLineNr" },
        TroubleIndentFoldOpen                      = { link = "TroubleIndent" },
        TroubleIndentTop                           = { link = "TroubleIndent" },
        TroubleIndentMiddle                        = { link = "TroubleIndent" },
        TroubleIndentLast                          = { link = "TroubleIndent" },
        TroubleIndentWs                            = { link = "TroubleIndent" },
        TroubleIconArray                           = { link = "@punctuation.bracket" },
        TroubleIconBoolean                         = { link = "@boolean" },
        TroubleIconClass                           = { link = "@type" },
        TroubleIconConstant                        = { link = "@constant" },
        TroubleIconConstructor                     = { link = "@constructor" },
        TroubleIconEnum                            = { link = "@lsp.type.enum" },
        TroubleIconEnumMember                      = { link = "@lsp.type.enumMember" },
        TroubleIconEvent                           = { link = "Special" },
        TroubleIconField                           = { link = "@variable.member" },
        TroubleIconFile                            = { link = "Normal" },
        TroubleIconFunction                        = { link = "@function" },
        TroubleIconInterface                       = { link = "@lsp.type.interface" },
        TroubleIconKey                             = { link = "@lsp.type.keyword" },
        TroubleIconMethod                          = { link = "@function.method" },
        TroubleIconModule                          = { link = "@module" },
        TroubleIconNamespace                       = { link = "@module" },
        TroubleIconNull                            = { link = "@constant.builtin" },
        TroubleIconNumber                          = { link = "@number" },
        TroubleIconObject                          = { link = "@constant" },
        TroubleIconOperator                        = { link = "@operator" },
        TroubleIconPackage                         = { link = "@module" },
        TroubleIconProperty                        = { link = "@property" },
        TroubleIconString                          = { link = "@string" },
        TroubleIconStruct                          = { link = "@lsp.type.struct" },
        TroubleIconTypeParameter                   = { link = "@lsp.type.typeParameter" },
        TroubleIconVariable                        = { link = "@variable" },

        -- Which key.
        WhichKey                                   = { fg = colors.cyan },
        WhichKeyGroup                              = { fg = colors.blue },
        WhichKeyDesc                               = { fg = colors.magenta },
        WhichKeySeparator                          = { fg = colors.base01 },
        WhichKeyBorder                             = { fg = colors.base02, bg = colors.bg_float },
        WhichKeyValue                              = { fg = colors.violet500 },
      }

      for group, hl in pairs(groups) do
          vim.api.nvim_set_hl(0, group, hl)
      end
    '';
  in {
    hm.xdg.configFile."nvim/colors/stylix.lua".text = colorschemeLua;
    hm.xdg.configFile."nvim/colors/stylix-lualine-theme.lua".text = lualineStylix;
  };
}
