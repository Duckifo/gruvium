--[[ context.lua

    This file defines all neovim color groups, treesitter
    capture groups and supported plugin color groups. Organized
    into three chapters:
        §1 Generic setup for all languages.
        §2 Language specific overrides.
        §3 Features.

    (Search for `§n` to find said chapter)
]]

local shared = require("gruvium.shared")
local palette = require("gruvium.palette")
local colors = palette.dark()


-- Gets vim highlight by id
local function get(id)
    return vim.api.nvim_get_hl(0, { name = id, link = false })
end

-- Merges two highlights. Takes highlight-name or table.
local function merge(h1,h2)
    if type(h1) == "string" then h1 = get(h1) or {} end
    if type(h2) == "string" then h2 = get(h2) or {} end

    return vim.tbl_extend("force", h1, h2)
end

-- apply passed capture map to vim
local function context(map)
    for capture, highlight in pairs(map) do
        vim.api.nvim_set_hl(0, capture, highlight)
    end
end

-- merge each capture with existing definition
-- and apply to vim
local function context_merge(map)
    for capture, highlight in pairs(map) do
        vim.api.nvim_set_hl(0, capture, merge(capture, highlight))
    end
end

--[[ feat({opts})

    Implement a optional feature of the colorscheme (e.g. italic strings).
    That can be toggled via `vim.g.gruvium_<id>`. Function takes arguments
    in a table, there are three required fields and one optional:

        * `id`: the feature identifier / name. Determines the 
        corresponding global option (e.g. `vim.g.gruvium_<id>`).

        * `default`: the default value passed to the `callback` if
        user hasn't set the option.

        * `callback`: Always called with a value (either `default` or
        user-provided). Apply the feature using this value.

        * `desc` (optional): A short description of what the feature does.
]]
---@param opts {id: string, desc:string?, default:any, callback:fun(v:any) }
local function feat(opts)
    local id = shared.expect(opts.id, "string")
    local callback = shared.expect(opts.callback, "function")
    local default = opts.default
    -- local desc = opts.desc or ""

    local option = vim.g["gruvium_"..id]
    option = option == nil and default or option

    local success, err = pcall(callback, option)
    if success then return end

    vim.notify("gruvium: failed to load feature `"..id.."`. Error: "..err, vim.log.levels.WARN)
end


-- §1 Generic setup for all languages. {{{

-- vim
context {
    -- Core editor surface
    Normal = { bg = colors.surface },
    NormalNC = { link = "Normal" },
    EndOfBuffer = { fg = colors.text_blend },
    NonText = { fg = colors.text_blend },
    Whitespace = { fg = colors.text_blend },
    Special = { fg = colors.primary, bg=colors.surface_primary },

    -- Status line
    StatusLine = { fg=colors.text_muted, bg=colors.surface_hard },
    StatusLineNC = { link="StatusLine" },
    StatusLineTerm = { link="StatusLine" },
    StatusLineTermNC = { link="StatusLineNC" },

    -- TODO: tab line

    -- Cursor & position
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

    SignColumn = { fg = colors.text_blend },
    FoldColumn = { link = "SignColumn" },

    -- Folds
    Folded = { fg = colors.text_soft, bg = colors.surface_hard },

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
    ["@markup.strong"] = { bold=true },
    ["@markup.italic"] = { italic=true },
    ["@markup.strikethrough"] = { strikethrough=true },
    ["@markup.underline"] = { underline=true },

    ["@markup.heading"] = { fg=colors.primary, bg=colors.surface_primary },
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
    ["@markup.link.label"] = { fg=colors.primary },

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
    ["@text.uri"] = { fg=colors.text_hard, underline=true },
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

    ["@lsp.typemod.function.declaration"] = { link="@function" },
    ["@lsp.typemod.function.definition"] = { link="@function" },
    ["@lsp.typemod.method.declaration"] = { link="@function" },
    ["@lsp.typemod.method.definition"] = { link="@function" },
}

-- }}}

-- §2 Language specific overrides. {{{
--[[

    Contributing to language specific overrides:
        1. Find or create the entry for language in the 
        `language_overrides` table.
        2. Add treesitter overrides, make sure to suffix capture
        names with the language (e.g., `@function.lua`).
]]

local language_overrides = {}
language_overrides.c = {
    ["@keyword.directive.c"] = { fg=colors.primary },
    ["@keyword.directive.define.c"] = { fg=colors.primary },
    ["@keyword.import.c"] = { link="@keyword.directive.c" },
}

for _, o in pairs(language_overrides) do
    context(o)
end

-- }}}

--§3 Features. {{{
--[[ 
    Features are, as the name suggests, additions to the 
    base colorscheme. Features includes option and plugin
    customizations to the user.
 
    Contributing to configuration features:
        1. Create a new feature with the `feat()` function. See
        implementation at top of file for details.

        2. Be aware that your feature could overlap with the static
        highlight bindings. The static bindings should be neutral. 
        Thus resolve potential conflicts by editing the static 
        bindings to be neutral state.

        3. Features may also overlap with each other. Avoid hardcoding
        values - use the `merge()` (or `context_merge()`) function instead 
        to extend existing highlight definitions. Refer to its implementation 
        (top of file) for details.

        * Look at some of the features below.
]]

-- featuring: plugin
-- plugin: netrw
-- example: 
--  ...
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
            LualineDiffAdded = {fg = colors.secondary},
            LualineDiffChanged = {fg = colors.primary},
            LualineDiffRemoved = {fg = colors.error}
        }
    end
}


-- disable lsp comment definitions, to get comment notations.
feat {
    id = "disable_lsp_comments",
    default = true,

    callback = function(v)
        if not v then return end

        context {
            -- clear the lsp comment capture
            ["@lsp.type.comment"] = {},
        }
    end
}


feat {
    id = "string_italic",
    desc = "Enables italic strings.",
    default = true,
    
    callback = function(v)
        context_merge {
            ["@string"] = {italic=v}
        }
    end
}

feat {
    id = "comment_italic",
    desc = "Enables italic comments.",
    default = true,
    
    callback = function(v)
        context_merge {
            ["@comment"] = {italic=v}
        }
    end
}

feat {
    id = "comment_highlight",
    desc = "Highlights comments",
    default = false,

    callback = function(v)
        context_merge {
            ["@comment"] = { fg = v and colors.warning or nil },
        }
    end
}

feat {
    id = "selection_background",
    desc = "Selection background [reverse, primary]",
    default = "reverse",

    callback = function(mode)
        local addition

        if mode == "reverse" then
            addition = { reverse = true }
        elseif mode == "primary" then
            addition = { bg = colors.surface_primary }
        else
            error("Invalid selection option.")
        end
        
        context_merge {
            ["Visual"] = addition
        }
    end
}

-- }}}

-- vim: set fdm=marker:
