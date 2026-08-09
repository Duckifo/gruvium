-- gruvium/mappings.lua ~
-- This file includes static bindings for all vim-UI and
-- tree-sitter queries. Language specific bindings are at
-- the bottom of the file.

local Highlight = require("gruvium.framework.highlight")
local Set = Highlight.Context
local colors = require("gruvium.palette").colors()

-- {{{ Core editor
Set {
    -- Core editor surface
    Normal = { bg = colors.surface, fg = colors.text },
    NormalNC = { link = "Normal" },
    EndOfBuffer = { fg = colors.text_blend },
    NonText = { fg = colors.text_blend },
    Whitespace = { fg = colors.text_blend },
    Special = { fg = colors.primary },

    -- Status line
    StatusLine = { fg=colors.surface_hard, bg=colors.text_soft },
    StatusLineNC = { fg=colors.text, bg=colors.surface_soft }, 
    StatusLineTerm = { link="StatusLine" },
    StatusLineTermNC = { link="StatusLineNC" },

    -- Tabline
    -- TODO: remove personal scheme.
    TabLine = { fg=colors.text_muted, bg=colors.surface_hard, undercurl = true },
    TabLineFill = { link = "LineNr" },
    TabLineSel = { fg=colors.text, bg=colors.surface, bold = true},

    -- Cursor & position
    Cursor = { reverse = true },
    CursorLine = { bg = colors.surface_soft },
    CursorColumn = { link = "CursorLine" },
    TermCursor = { bg = colors.text, fg = colors.surface },

    -- Selection & search
    Visual = {}, -- gets assigned by feature later
    VisualNOS = { link = "Visual" },

    Search = { fg = colors.tertiary, bg = colors.surface_tertiary },
    CurSearch = { fg = colors.text, bg = colors.surface_tertiary },
    IncSearch = { link = "Search" },
    Substitute = { link = "Search" },

    -- Line numbers & columns
    LineNr = { fg = colors.text_blend },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },

    SignColumn = { fg = colors.text_blend },
    FoldColumn = { link = "SignColumn" },
     
    -- Folds
    Folded = { fg = colors.text_blend },

    -- Windows & splits
    WinSeparator = { fg = colors.text_muted },

    -- Messages & command area
    -- TODO: check bindings, feature?
    MsgArea = { fg = colors.text },
    MsgSeparator = { fg = colors.surface, bg = colors.text },
    MoreMsg = { fg = colors.text },
    ErrorMsg = { fg = colors.error },
    WarningMsg = { fg = colors.warning },
    ModeMsg = { fg = colors.text },
    Question = { fg = colors.text, bg = colors.surface_primary },

    -- Directory & titles
    Directory = { fg = colors.primary },
    Title = { fg = colors.text_hard, bold = true },

    -- Diff & Git signs
    Added = { link = "@diff.plus" },
    Removed = { link = "@diff.minus" },
    Changed = { link = "@diff.delta" },

    DiffAdd = { link = "@diff.plus" },
    DiffDelete = { link = "@diff.minus" },
    DiffChange = { link = "@diff.delta" },
    DiffText = { fg = colors.text },

    GitAdd = { link = "@diff.plus" },
    GitChange = { link = "@diff.delta" },
    GitDelete = { link = "@diff.minus" },

    -- Floating windows
    NormalFloat = { bg = colors.surface_hard, fg = colors.text_soft },
    FloatBorder = { link = "NormalFloat" },
    FloatTitle = { fg = colors.text, bold = true },
    FloatFooter = { link = "FloatTitle" },

    -- Snippets
    SnippetTabstop = { bg = colors.surface_primary },

    -- Special / invisible chars
    Conceal = { fg = colors.text_blend },
    SpecialKey = { fg = colors.text_blend },

    -- Popup menu (completion)
    Pmenu = { fg = colors.text },
    PmenuSel = { fg = colors.surface, bg = colors.text },
    PmenuKind = { link = "Pmenu" },
    PmenuKindSel = { link = "PmenuSel" },
    PmenuExtra = { link = "Pmenu" },
    PmenuExtraSel = { link = "PmenuSel" },
    PmenuSbar = { link = "Pmenu" },
    PmenuThumb = { fg = colors.text, bg = colors.surface_soft },
    PmenuMatch = { fg = colors.text, bold = true },
    PmenuMatchSel = { fg = colors.surface, bold = true },

    -- Command-line completion
    WildMenu = { fg = colors.surface, bg = colors.text },

    -- Vim syntax
    Identifier = { link = "@variable" },
    Function = { link = "@function" },

    Keyword = { link = "@keyword" },
    Statement = { link = "@keyword" },
    Conditional = { link = "@keyword.conditional" },
    Repeat = { link = "@keyword.repeat" },
    Operator = { link = "@operator" },
    Exeption = { link = "@keyword.exeption" },
    Label = { link = "@label" },

    Type = { link = "@type" },
    Storageclass = { link = "@type" }, -- TODO: can link to somehting else?
    Structure = { link = "@type" },
    Typedef = { link = "@type" },

    String = { link = "@string" },
    Character = { link = "@character" },
    Number = { link = "@number" },
    Float = { link = "@number.float" },
    Constant = { link = "@constant" },
    Boolean = { link = "@boolean" },

    MatchParen = { fg = colors.tertiary },
    Delimiter = { link = "@punctuation.delimiter" },

    PreProc = { fg = colors.primary },

    Comment = { link = "@comment" },
    -- TODO: define todo, fix, etc :)
    
    -- vim Diagnostics
    DiagnosticError = { fg=colors.error },
    DiagnosticWarn = { fg=colors.warning },
    DiagnosticHint = { fg=colors.primary },
    DiagnosticInfo = { link = "DiagnosticHint" },

    DiagnosticVirtualTextError = { link="DiagnosticError" },
    DiagnosticVirtualTextWarn = { link="DiagnosticWarn" },
    DiagnosticVirtualTextHint = { link="DiagnosticHint" },
    DiagnosticVirtualTextInfo = { link = "DiagnosticInfo" },

    DiagnosticUnderlineError = { underline=true, bg=colors.surface_error },
    DiagnosticUnderlineWarn = { underline=true, bg=colors.surface_warning },
    DiagnosticUnderlineHint = { underline=true, bg=colors.surface_primary },
    DiagnosticUnderlineInfo = { link = "DiagnosticUnderlineHint" },

    DiagnosticSignError = { fg=colors.error, bg=colors.surface_error },
    DiagnosticSignWarn = { fg=colors.warning, bg=colors.surface_warning },
    DiagnosticSignHint = { fg=colors.primary, bg=colors.surface_primary },
    DiagnosticSignInfo = { link = "DiagnosticSignHint" },

    -- Misc.
    ColorColumn = { bg = colors.surface_hard },
    QuickFixLine = { fg = colors.text, bg = colors.surface_primary },
}
-- }}}

-- {{{ Treesitter
Set {
    -- variable
    ["@variable"] = { fg=colors.text },
    ["@variable.builtin"] = { link="@variable" },
    ["@variable.parameter"] = { link="@variable" },
    ["@variable.parameter.builtin"] = { link="@variable" },
    ["@variable.member"] = { link="@text" },

    ["@constant"] = { link="@text" },
    ["@constant.builtin"] = { link="@varieble.builtin" },
    ["@constant.macro"] = { link="@text" },

    ["@module"] = { fg=colors.text, italic=true },
    ["@module.builtin"] = { link="@module" },

    -- literals
    ["@string"] = { fg=colors.secondary, bg=colors.surface_secondary },
    ["@string.documentation"] = { link="@comment" },
    ["@string.regexp"] = { link="@string" },
    ["@string.escape"] = { fg=colors.text_soft, bg=colors.surface_secondary },
    ["@string.special"] = { link="@string" },
    ["@string.special.symbol"] = { link="@string" },
    ["@string.special.path"] = { link="@string" },
    ["@string.special.url"] = { fg=colors.secondary, bg=colors.surface_secondary, underline=true },

    ["@character"] = { fg=colors.secondary, bg=colors.surface_secondary },
    ["@character.special"] = { link="@character" },

    ["@boolean"] = { fg=colors.tertiary  },
    ["@number"] = { fg=colors.tertiary },
    ["@number.float"] = { link = "@number" },

    -- objects
    ["@type"] = { fg=colors.text, italic=true },
    ["@type.builtin"] = { link = "@type" },
    ["@type.definition"] = { link = "@type" },

    ["@attribute"] = { fg=colors.tertiary },
    ["@attribute.builtin"] = { link="@attribute" },
    ["@property"] = { link="@text" },

    -- function
    ["@function"] = { fg=colors.primary, bg=colors.surface_primary },
    ["@function.call"] = { fg=colors.text },

    ["@function.builtin"] = { fg=colors.text, bold=true },
    ["@function.macro"] = { link="@function.call" },
    ["@function.method"] = { link="@function" },
    ["@function.method.call"] = { link="@function.call" },

    ["@constructor"] = { link="@text" },
    ["@operator"] = { fg=colors.text_soft },

    -- keywords
    ["@keyword"] = { fg=colors.text_muted },
    ["@keyword.coroutine"] = { link="@keyword" },
    ["@keyword.function"] = { link="@keyword" },
    ["@keyword.operator"] = { link="@keyword" },
    ["@keyword.import"] = { link="@keyword" },
    ["@keyword.type"] = { link="@keyword" },
    ["@keyword.modifier"] = { link="@keyword" },
    ["@keyword.repeat"] = { link="@keyword" },
    ["@keyword.return"] = { link="@keyword" },
    ["@keyword.debug"] = { link="@keyword" },
    ["@keyword.exception"] = { link="@keyword" },
    ["@keyword.conditional"] = { link="@keyword" },
    ["@keyword.conditional.ternary"] = { link="@keyword" },
    ["@keyword.directive"] = { link="@keyword" },
    ["@keyword.directive.define"] = { link="@keyword" },

    ["@punctuation"] = { fg=colors.text_soft },
    ["@punctuation.delimiter"] = { link="@punctuation" },
    ["@punctuation.bracket"] = { link="@punctuation" },
    ["@punctuation.special"] = { link="@punctuation.bracket" },

    -- comment
    ["@comment"] = { fg=colors.text_soft },
    ["@comment.documentation"] = { link="@comment" },

    ["@comment.error"] = { fg=colors.error, reverse=true, bold = true},
    ["@comment.warning"] = { fg=colors.warning, reverse=true, bold = true },
    ["@comment.todo"] = { fg=colors.primary, reverse=true, bold = true },
    ["@comment.note"] = { fg=colors.tertiary, reverse=true, bold = true },

    -- markup
    ["@label"] = { fg = colors.tertiary },

    ["@markup.strong"] = { bold=true },
    ["@markup.italic"] = { italic=true },
    ["@markup.strikethrough"] = { strikethrough=true },
    ["@markup.underline"] = { underline=true },

    ["@markup.heading"] = { fg=colors.primary, bold = true },
    ["@markup.heading.1"] = { link="@markup.heading" },
    ["@markup.heading.2"] = { link="@markup.heading" },
    ["@markup.heading.3"] = { link="@markup.heading" },
    ["@markup.heading.4"] = { link="@markup.heading" },
    ["@markup.heading.5"] = { link="@markup.heading" },
    ["@markup.heading.6"] = { link="@markup.heading" },

    ["@markup.qoute"] = { fg=colors.text_muted },
    ["@markup.math"] = { fg=colors.tertiary, bg=colors.surface_tertiary },

    ["@markup.link"] = { link="@text.url" },
    ["@markup.link.url"] = { link="@markup.link" },
    ["@markup.link.label"] = { link="@label" },

    ["@markup.raw"] = { fg=colors.secondary },
    ["@markup.raw.block"] = { link = "@markup.raw" },

    ["@markup.list"] = { fg=colors.primary },
    ["@markup.list.checked"] = { fg=colors.primary, bg=colors.surface_primary },
    ["@markup.list.unchecked"] = { fg=colors.primary },

    -- diff and tags
    ["@diff.plus"] = { bg=colors.surface_secondary },
    ["@diff.minus"] = { bg=colors.surface_tertiary },
    ["@diff.delta"] = { bg=colors.surface_primary },

    -- text
    ["@text"] = { fg=colors.text },
    ["@text.url"] = { fg=colors.text_hard, undercurl=true },
    ["@text.uri"] = { link = "@text.url" },
}

Set {
    ["@lsp.type.class"] = { link="@type" },
    ["@lsp.type.comment"] = { link="@comment" },
    ["@lsp.type.decorator"] = { link="@attribute" }, -- look into
    ["@lsp.type.enum"] = { link="@type" },
    ["@lsp.type.enumMember"] = { link="@constant" },
    ["@lsp.type.event"] = { link="@type" },
    ["@lsp.type.function"] = { link="@function.call" },
    ["@lsp.type.interface"] = { link="@type" },
    ["@lsp.type.keyword"] = { link="@keyword" },
    ["@lsp.type.macro"] = { link="@constant.macro" },
    ["@lsp.type.method"] = { link="@function.method.call" },
    ["@lsp.type.modifier"] = { link="@keyword.modifier" },
    ["@lsp.type.namespace"] = { link="@module" },
    ["@lsp.type.number"] = { link="@number" },
    ["@lsp.type.operator"] = { link="@operator" },
    ["@lsp.type.parameter"] = { link="@variable.parameter" },
    ["@lsp.type.property"] = { link="@property" },
    ["@lsp.type.regexp"] = { link="@string.regexp" },
    ["@lsp.type.string"] = { link="@string" },
    ["@lsp.type.struct"] = { link="@type" },
    ["@lsp.type.type"] = { link="@type" },
    ["@lsp.type.typeParameter"] = { link="@lsp.type.type" },
    ["@lsp.type.variable"] = { link="@variable" },

    ["@lsp.typemod.keyword.documentation"] = { link="@comment" },

    ["@lsp.typemod.function.declaration"] = { link="@function" },
    ["@lsp.typemod.function.definition"] = { link="@function" },
    ["@lsp.typemod.method.declaration"] = { link="@function" },
    ["@lsp.typemod.method.definition"] = { link="@function" },
}
-- }}}

-- {{{ Language specific

-- {{{ C and C++
Set {
    -- Makes preprocessors highlighted in blue.
    ["@keyword.directive.c"] = { fg=colors.primary },
    ["@keyword.directive.cpp"] = { fg=colors.primary },
    ["@keyword.directive.define.c"] = { fg=colors.primary },
    ["@keyword.directive.define.cpp"] = { fg=colors.primary },
    ["@keyword.import.c"] = { link="@keyword.directive.c" },
    ["@keyword.import.cpp"] = { link="@keyword.directive.c" },
}
-- }}}

-- {{{ Lua
Set {
    ["@constructor.lua"] = { link = "@punctuation.bracket" }
}
-- }}}

-- }}}
