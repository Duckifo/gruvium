--[[ context.lua

    This file defines all neovim color groups, treesitter
    capture groups and supported plugin color groups. Organized
    into three chapters:
        §1 Generic setup for all languages.
        §2 Language specific overrides.
        §3 Features.

    (Search for `§n` to find said chapter)
]]

local colors = require("gruvium.palette").colors()
local feat = require("gruvium.feature").feature

local hltools = require("gruvium.highlights")
local context = hltools.context
local contextMerge = hltools.contextMerge
local contextRemove = hltools.contextRemove
local contextGet = hltools.get
local undefined = hltools.undefined

-- §1 Generic setup for all languages. {{{

-- vim
context {
    -- Core editor surface
    Normal = { bg = colors.surface, fg = colors.text },
    NormalNC = { link = "Normal" },
    EndOfBuffer = { fg = colors.text_blend },
    NonText = { fg = colors.text_blend },
    Whitespace = { fg = colors.text_blend },
    Special = { fg = colors.primary, bg=colors.surface_primary },

    -- Status line
    StatusLine = { fg=colors.text_muted, bg=colors.surface_hard },
    StatusLineNC = { link="StatusLine" }, StatusLineTerm = { link="StatusLine" },
    StatusLineTermNC = { link="StatusLineNC" },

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

    ColorColumn = { bg = colors.surface_hard },
    QuickFixLine = { fg = colors.text, bg = colors.surface_primary },

    -- Line numbers & columns
    LineNr = { fg = colors.text_blend },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },

    SignColumn = { fg = colors.text_blend, bg = colors.surface_hard },
    FoldColumn = { link = "SignColumn" },

    -- Folds
    Folded = { fg = colors.text_blend },

    -- Windows & splits
    WinSeparator = { fg = colors.text },

    -- Messages & command area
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
    Label = { link = "@keyword" }, -- TODO: can link to something else?
    Operator = { link = "@operator" },
    Exeption = { link = "@keyword.exeption" },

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
}



-- treesitter
context {
    -- variable
    ["@variable"] = { fg=colors.text_soft },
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
    ["@function.call"] = { fg=colors.text_soft },

    ["@function.builtin"] = { fg=colors.text, bold=true },
    ["@function.macro"] = { link="@function.call" },
    ["@function.method"] = { link="@function" },
    ["@function.method.call"] = { link="@function.call" },

    ["@constructor"] = { link="@text" },
    ["@operator"] = { fg=colors.text_soft },

    -- keywords
    ["@keyword"] = { fg=colors.text },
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
    ["@comment"] = { fg=colors.text_muted },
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



-- treesitter lsp
context {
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

-- §2 Language specific overrides. {{{

-- c/c++: {{{
context {
    ["@keyword.directive.c"] = { fg=colors.primary },
    ["@keyword.directive.cpp"] = { fg=colors.primary },
    ["@keyword.directive.define.c"] = { fg=colors.primary },
    ["@keyword.directive.define.cpp"] = { fg=colors.primary },
    ["@keyword.import.c"] = { link="@keyword.directive.c" },
    ["@keyword.import.cpp"] = { link="@keyword.directive.c" },
}
-- }}}

-- }}}

-- §3 Features. {{{
--[[ 
    Features are additions to the base colorscheme. Features
    includes option and plugin customizations to the user.
    Features are implemented using the `feat()` function to
    get proper auto documentation.
 
    Contributing to configuration features:

        1. Create a new feature with the `feat()` function.
        See implementation for details.
            
        2. Avoid hard coding values to an extent. The static
        context defines the base for what features build
        upon. Use helper functions like `contextMerge()` and
        `contextGet()`.
]]

-- TODO: make C-like language preprocceses primary feat.
-- e.g. GLSL.

feat {
    id = "plugin_netrw",
    default = true,
    callback = function(v)
        if not v then return end

        context {
            netrwDir = { link = "Directory" },
            netrwComment = { link = "@comment" },
            netrwLink = { fg=colors.primary, italic = true },
        }
    end
}

feat {
    id = "plugin_lualine",
    default = true,
    callback = function(v)
        if not v then return end

        context {
            LualineDiffAdd = {fg = colors.secondary},
            LualineDiffChange = {fg = colors.primary},
            LualineDiffDelete = {fg = colors.error}
        }

        -- Set the lualine theme.
        require("lualine").setup { options = { theme = "gruvium" } }
    end
}

feat {
    id = "plugin_render_markdowan_nvim",
    default = true,
    accepted = { true, false },
    callback = function(v)
        if not v then return end
        
        -- TODO: add cool headings
    end
}


-- disable lsp strings to get string injections
feat {
    id = "lsp_strings",
    default = false,
    accepted = { true, false },

    callback = function (v)
        if not v then
            contextRemove { "@lsp.type.string" }
        else
            context { ["@lsp.type.string"] = { link = "@string" } }
        end
    end
}

-- disable lsp comment definitions, to get comment notations.
feat {
    id = "lsp_comments",
    default = false,
    accepted = { true, false },

    callback = function (v)
        if not v then
            contextRemove { "@lsp.type.comment" }
        else
            context { ["@lsp.type.comment"] = { link = "@comment" } }
        end
    end
}


feat {
    id = "string_italic",
    default = true,
    accepted = {true, false},
    
    callback = function(v)
        contextMerge {
            ["@string"] = {italic=v}
        }
    end
}

feat {
    id = "string_background",
    desc = "When true strings have a green background.",
    default = true,
    accepted = {true, false},
    
    callback = function(v)
        contextMerge {
            ["@string"] = {
                bg = v and colors.surface_secondary or undefined,
            }
        }
    end
}

feat {
    id = "comment_italic",
    desc = "Enables italic comments.",
    default = true,
    accepted = {true, false},
    
    callback = function(v)
        contextMerge {
            ["@comment"] = {italic=v}
        }
    end
}

feat {
    id = "comment_highlight",
    desc = "Highlights comments.",
    default = false,
    accepted = {true, false},

    callback = function(v)
        contextMerge {
            ["@comment"] = { fg = v and colors.warning or nil },
        }
    end
}

feat {
    id = "function_definition_background",
    default = false,
    accepted = {true, false},
    callback = function(v)
        contextMerge {
            ["@function"] = { bg = v and colors.surface_primary or undefined }
        }
    end
}

feat {
    id = "function_call_style",
    default = "text",
    accepted = { 
        {"colored", desc = "Matches calls to function defnitions."},
        {"text", desc = "Don't highlight function calls." }
    },

    callback = function(v)
        contextMerge {
            ["@function.call"] = { 
                link = v == "colored" and "@function" or nil,
                fg = v == "text" and colors.text_soft or nil
            }
        } 
    end
}


feat {
    id = "selection_background",
    default = "reverse",
    accepted = { 
        { "reverse", desc = "Reverses the background." }, 
        { "primary", desc = "Uses the primary color (aka blue)." } 
    },

    callback = function(mode)
        local addition = {}

        if mode == "reverse" then
            addition = { reverse = true, bg = nil }
        elseif mode == "primary" then
            addition = { bg = colors.surface_primary, reverse = false }
        end
        
        contextMerge {
            ["Visual"] = addition
        }
    end
}


-- Change the left side column background
feat {
    id = "statuscolumn_background_color",

    default = "blend",
    accepted = { 
        "soft", 
        "hard",
        { "blend", desc = "The deafault background color." }
    },

    callback = function(mode)
        local surface

        if mode == "soft" then
            surface = colors.surface_soft
        elseif mode == "hard" then
            surface = colors.surface_hard
        elseif mode == "blend" then
            surface = colors.surface
        end

        contextMerge {
            LineNr = { bg = surface },
            FoldColumn = { bg = surface },
            SignColumn = { bg = surface }
        }
    end
}


feat {
    id = "diagnostics_background",
    desc = [[ The diagnostics background style. ]],
    default = "blend",

    accepted = {
        { "none", desc = "Removes the diagnostic background compleatly." },
        { "blend", desc = "Blends the background color and the diagnostics color." },
        { "strong", desc = "Uses the brightest colors as background.." }
    },

    callback = function(v, opts)
        if v == "none" then
            for _, group in ipairs({
                "DiagnosticUnderlineHint",
                "DiagnosticUnderlineInfo",
                "DiagnosticUnderlineWarn",
                "DiagnosticUnderlineError",
            }) do
                contextMerge { [group] = { bg = undefined } }
            end
            return
        elseif v == "blend" then
            contextMerge {
                DiagnosticUnderlineHint = { bg = colors.surface_primary },
                DiagnosticUnderlineInfo = { bg = colors.surface_primary },
                DiagnosticUnderlineWarn = { bg = colors.surface_warning},
                DiagnosticUnderlineError = { bg = colors.surface_error },
            }
        elseif v == "strong" then
            contextMerge {
                DiagnosticUnderlineHint = { bg = colors.primary, fg=colors.surface },
                DiagnosticUnderlineInfo = { bg = colors.primary, fg=colors.surface },
                DiagnosticUnderlineWarn = { bg = colors.warning, fg=colors.surface},
                DiagnosticUnderlineError = { bg = colors.error, fg=colors.surface},
            }
        end

    end
}


feat {
    id = "diagnostics_underline",
    desc = [[ The diagnostic underline style. ]],
    default = "none",
    accepted = {
        { "none", desc = "Removes the diagnostic underline compleatly." },
        { "underline", desc = "Underlines diagnostics with the usuall straight underline." },
        { "undercurl", desc = "Undercurls diagnostics with the squigely line." }
    },

    callback = function(v)
        for _, group in ipairs({
            "DiagnosticUnderlineHint",
            "DiagnosticUnderlineInfo",
            "DiagnosticUnderlineWarn",
            "DiagnosticUnderlineError",
        }) do
            contextMerge { [group] = { 
                underline = v == "underline",
                undercurl = v == "undercurl"
            } }
        end
    end
}

-- }}}

-- vim: set fdm=marker :
