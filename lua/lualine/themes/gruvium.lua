-- lualine theme intergration for gruvium theme.
-- See link for more information on lualine themes:
-- <https://github.com/nvim-lualine/lualine.nvim/wiki/Writing-a-theme>

local colors = require("gruvium.palette").colors()
local gruvium = {
    normal = {
        a = { bg=colors.text_muted, fg=colors.surface_soft, gui="bold" },
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
    insert = {
        a = { bg=colors.secondary, fg=colors.surface_secondary, gui="bold"},
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
    visual = {
        a = { bg=colors.primary, fg=colors.surface_primary, gui="bold" },
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
    replace = {
        a = { bg=colors.tertiary, fg=colors.surface_tertiary, gui="bold" },
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
    command = {
        a = { bg=colors.warning, fg=colors.surface_warning, gui="bold" },
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
    inactive = {
        a = { bg=colors.text_soft, fg=colors.surface },
        b = { bg=colors.surface_soft, fg=colors.text_soft },
        c = { bg=colors.surface_hard, fg=colors.text_muted },
    },
}

-- require("lualine").setup { options = { theme = gruvium } }
return gruvium
