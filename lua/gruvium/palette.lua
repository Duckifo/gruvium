local transform = require("gruvium.colorspace.transform")
local palette = {}

-- TODO: cache palettes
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
        c = 0.8,
        h = 0.25
    }

    return {
        text = "#ebdbb2",
        text_hard = "#fbf1c7",
        text_soft = "#d5c4a1",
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

function palette.colors()
    return palette.dark()
end

return palette
