local transform = require("gruvium.framework.colorspace.transform")
local palette = {}

---@class (exact) gruvium.palette 
---@field text string
---@field text_soft string
---@field text_hard string
---@field text_muted string
---@field text_blend string
---
---@field surface string
---@field surface_soft string
---@field surface_hard string
---@field surface_primary string
---@field surface_secondary string
---@field surface_tertiary string
---@field surface_warning string
---@field surface_error string
---
---@field primary string
---@field secondary string
---@field tertiary string
---
---@field warning string
---@field error string

---@return gruvium.palette
function palette.dark()
    local primary = "#83a598"
    local secondary = "#b9bb26"
    local tertiary = "#d3869b"
    local warning = "#fe8019"
    local error = "#fb4934"
    local background = "#282828"

    -- Weights for interpolation between foreground
    -- and background color in OkLch color space.
    local weights = {
        L = 0.7,
        c = 0.85,
        h = 0.25
    }

    ---@type gruvium.palette
    return {
        text = "#ebdbb2",
        text_hard = "#fbf1c7",
        text_soft = "#c7b794",
        text_muted = "#928374",
        text_blend = "#665c54",

        surface = background,
        surface_soft = "#32302f",
        surface_hard = "#1d2021",
        surface_primary = transform.shift(primary, background, weights),
        surface_secondary = transform.shift(secondary, background, weights),
        surface_tertiary = transform.shift(tertiary, background, weights),
        surface_warning = transform.shift(warning, background, weights),
        surface_error = transform.shift(error, background, weights),

        primary = primary,
        secondary = secondary,
        tertiary = tertiary,

        warning = warning,
        error = error,
    }
end

---@return gruvium.palette
function palette.light()
    local primary = "#83a598"
    local secondary = "#b9bb26"
    local tertiary = "#d3869b"
    local warning = "#fe8019"
    local error = "#fb4934"
    local background = "#fbf1c7"

    -- Weights for interpolation between foreground
    -- and background color in OkLch color space.
    local weights = {
        L = 0.9,
        c = 0.55,
        h = 0.7
    }

    ---@type gruvium.palette
    return {
        text = "#3c3836",
        text_hard = "#282828",
        text_soft = "#504945",
        text_muted = "#928374",
        text_blend = "#bdae93",

        surface = background,
        surface_soft = "#f2e5bc",
        surface_hard = "#f9f5d7",
        surface_primary = transform.shift(primary, background, weights),
        surface_secondary = transform.shift(secondary, background, weights),
        surface_tertiary = transform.shift(tertiary, background, weights),
        surface_warning = transform.shift(warning, background, weights),
        surface_error = transform.shift(error, background, weights),

        primary = primary,
        secondary = secondary,
        tertiary = tertiary,

        warning = warning,
        error = error,
    }
end

-- Returns the right palette according to neovim's
-- background option.
---@return gruvium.palette
function palette.colors()
    if vim.o.background == "dark" then
        return palette.dark()
    else
        return palette.light()
    end
end

return palette
