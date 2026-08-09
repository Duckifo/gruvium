local FeatureModule = require("gruvium.framework.feature")
local Constr = FeatureModule.Contraints
local Group = FeatureModule.Group

local undefined = require("gruvium.framework.highlight").undefined
local colors = require("gruvium.palette").colors()

--- An collection of groups.
local Groups = {}

Groups.preset = Group:New(
    "Presets",
    "Builtin presets to properties.",
    1000 -- importance
)

-- {{{ Styling
Groups.style = Group:New(
    "Styling",
    "Styling properties.",
    100 -- importance
)

FeatureModule.RegisterFeature {
    id = "bracket_style",
    default = "muted",
    group = Groups.style,

    constraint = Constr.Enum:New {
        "muted",
        "soft"
    },

    callback = function(v, env)
        env.merge {
            ["@punctuation.bracket"] = {
                fg = v == "highlight" and colors.text_soft or 
                     v == "muted" and colors.text_muted or nil,
            }
        }
    end
}

FeatureModule.RegisterFeature {
    id = "selection_style",
    default = "reverse",
    group = Groups.style,

    constraint = Constr.Enum:New {
        { "reverse", desc = "Reverses the background of selections." },
        { "primary", desc = "Uses the primary color (blue) as backgroun." },
        { "light", desc = "Uses a lightish color as background." }
    },

    callback = function(v, env)
        env.merge {
            ["Visual"] = {
                reverse = (v == "reverse"),
                bg = (
                    v == "reverse" and undefined or
                    v == "primary" and colors.surface_primary or
                    v == "light"    and colors.text_blend or nil
                )
            }
        }
    end
}


FeatureModule.RegisterFeature {
    id = "function_definition_style",
    default = "foreground",
    group = Groups.style,

    constraint = Constr.Enum:New {
        { "normal", desc = "Doesn't highlight function definition." },
        { "foreground", desc = "Highlights function calls." },
        { "background", desc = "Leaves function calls same as text." },
        { "reverse", desc = "Leaves function calls same as text." }
    },

    callback = function(v, env)
        env.merge {
            ["@function"] = {
                fg = v == "normal" and colors.text_soft or 
                     v == "reverse" and colors.surface    or
                     (v == "foreground" or v == "background") and colors.primary 
                     or nil,
                bg = v == "background" and colors.surface_primary or
                     v == "reverse" and colors.primary 
                     or undefined
            }
        }
    end
}


FeatureModule.RegisterFeature {
    id = "function_call_style",
    default = "normal",
    group = Groups.style,

    constraint = Constr.Enum:New {
        { "highlight", desc = "Highlights function calls." },
        { "match", desc = "Match function calls to function definitions." },
        { "normal", desc = "Leaves function calls same as text." }
    },

    callback = function(v, env)
        env.merge {
            ["@function.call"] = { 
                link = v == "match" and "@function" or nil,
                fg =   v == "normal" and colors.text_soft or 
                       v == "highlight" and colors.primary or nil
            }
        }
    end
}

FeatureModule.RegisterFeature {
    id = "string_italic",
    default = false,
    group = Groups.style,
    constraint = Constr.UndocumentedBoolean,

    callback = function(v, env)
        env.merge { ["@string"] = { italic = v } }
    end
}

FeatureModule.RegisterFeature {
    id = "string_background",
    default = true,
    group = Groups.style,
    constraint = Constr.UndocumentedBoolean,

    description = [[
    Whether strings should include the background highlight
    or not.
    ]],

    callback = function(v, env)
        env.merge { ["@string"] = {
            bg = v and colors.surface_secondary or undefined
        }} 
    end
}

FeatureModule.RegisterFeature {
    id = "comment_italic",
    group = Groups.style,
    default = true,
    constraint = Constr.UndocumentedBoolean,

    description = [[
    Whether comments should be italic or not.
    ]],

    callback = function(v, env)
        env.merge { ["@comment"] = { italic = v } }
    end
}

FeatureModule.RegisterFeature {
    id = "comment_background",
    group = Groups.style,
    default = "normal",

    constraint = Constr.Enum:New {
        { "normal", desc = "Uses the normal background color." },
        { "highlight", desc = "Uses an highlighted background color." },
    },

    description = [[
    An highlighted comment means that the comment will take
    more space, be more noticable. If you think comments tell 
    more or better then code enable comment highlights.
    ]],

    callback = function(v, env)
        env.merge { ["@comment"] = 
            { bg = v == "highlight" and colors.surface_warning or undefined } 
        }
    end
}


FeatureModule.RegisterFeature {
    id = "comment_foreground",
    group = Groups.style,
    default = "muted",

    constraint = Constr.Enum:New {
        { "muted", "Blends comments into the background." }, 
        { "normal", "Makes comments much more noticable." },
        { "highlight", "Highlights comments to make them stand out." }
    },

    callback = function (v, env)
        env.merge {
            ["@comment"] = {
                fg = (
                    v == "muted" and colors.text_muted or 
                    v == "normal" and colors.text or
                    v == "highlight" and colors.warning or nil
                )
            }
        }
    end
}


FeatureModule.RegisterFeature {
    id = "statuscolumn_background",
    default = "normal",
    group = Groups.style,
    constraint = Constr.Enum:New {
        "soft",
        "hard",
        "normal"
    },

    callback = function(v, env)
        local surface = (
            v == "soft" and colors.surface_soft or
            v == "hard" and colors.surface_hard or
            v == "normal" and colors.surface or nil
        )

        env.merge {
            LineNr = { bg = surface },
            FoldColumn = { bg = surface },
            SignColumn = { bg = surface }
        }
    end
}

FeatureModule.RegisterFeature {
    id = "diagnostics_background",
    default = "blend",
    group = Groups.style,

    constraint = Constr.Enum:New {
        { "none", desc = "Removes the diagnostic background compleatly." },
        { "blend", desc = "Blends the background color and the diagnostics color." },
        { "strong", desc = "Uses the brightest colors as background.." }
    },

    callback = function(v, env)
        if v == "none" then
            for _, group in ipairs({
                "DiagnosticUnderlineHint",
                "DiagnosticUnderlineInfo",
                "DiagnosticUnderlineWarn",
                "DiagnosticUnderlineError",
            }) do
                env.merge { [group] = { bg = undefined } }
            end
            return
        elseif v == "blend" then
            env.merge {
                DiagnosticUnderlineHint = { bg = colors.surface_primary },
                DiagnosticUnderlineInfo = { bg = colors.surface_primary },
                DiagnosticUnderlineWarn = { bg = colors.surface_warning},
                DiagnosticUnderlineError = { bg = colors.surface_error },
            }
        elseif v == "strong" then
            env.merge {
                DiagnosticUnderlineHint = { bg = colors.primary, fg=colors.surface },
                DiagnosticUnderlineInfo = { bg = colors.primary, fg=colors.surface },
                DiagnosticUnderlineWarn = { bg = colors.warning, fg=colors.surface},
                DiagnosticUnderlineError = { bg = colors.error, fg=colors.surface},
            }
        end
    end
}


FeatureModule.RegisterFeature {
    id = "diagnostic_underline",
    default = "none",
    group = Groups.style,
    constraint = Constr.Enum:New {
        { "none", desc = "Removes the diagnostic underline compleatly." },
        { "underline", desc = "Underlines diagnostics with the usuall straight underline." },
        { "undercurl", desc = "Undercurls diagnostics with the squigely line." }
    },

    callback = function (v, env)
        for _, group in ipairs({
            "DiagnosticUnderlineHint",
            "DiagnosticUnderlineInfo",
            "DiagnosticUnderlineWarn",
            "DiagnosticUnderlineError"
        }) do
            env.merge {
                [group] = {
                    underline = v == "underline",
                    undercurl = v == "undercurl"
                }
            }
        end
    end
}

-- }}}

-- {{{ Patches
Groups.patch = Group:New(
    "Patches",
    "Patches that fixes certain behavior.",
    10
)

FeatureModule.RegisterFeature {
    id = "lsp_comments",
    default = false,
    group = Groups.patch,
    constraint = Constr.UndocumentedBoolean,

    description = [[
    Semantic tokens often have priority over normal
    treesitter queries, this also inclues queries like TODO,
    FIX, etc. When dissabled gives priority of comments back
    to treesitter.
    ]],

    callback = function(v, env)
        if v then
            env.set { ["@lsp.type.comment"] = { link = "@comment" } }
        else
            env.remove { "@lsp.type.comment" }
        end
    end
}

FeatureModule.RegisterFeature {
    id = "lsp_strings",
    default = false,
    group = Groups.patch,
    constraint = Constr.UndocumentedBoolean,

    description = [[
    Semantic tokens often have priority over normal
    treesitter queries, this also inclues language
    injection. When dissabled gives priority of strings back
    to treesitter.
    ]],

    callback = function(v, env)
        if v then
            env.set { ["@lsp.type.comment"] = { link = "@comment" } }
        else
            env.remove { "@lsp.type.comment" }
        end
    end
}
-- }}}

-- {{{ Plugins
Groups.plugin = Group:New(
    "Plugin Intergration",
    "Properties and conditions for supported plugins.",
    50
)

FeatureModule.RegisterFeature {
    id = "lualine",
    default = true,
    group = Groups.plugin,
    constraint = Constr.UndocumentedBoolean,

    callback = function(v, env)
        if not v then return end

        env.set {
            LualineDiffAdd = {fg = colors.secondary},
            LualineDiffChange = {fg = colors.primary},
            LualineDiffDelete = {fg = colors.error}
        }

        -- Set the lualine theme to gruvium.
        local success, lualine = pcall(require, "lualine")
        if success then lualine.setup { options = { theme = "gruvium" } } end
    end
}

-- }}}
