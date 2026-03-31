local Shared = require("gruvium.shared")
local M = {}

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
function M.feature(opts)
    local id = Shared.expect(opts.id, "string")
    local callback = Shared.expect(opts.callback, "function")
    local default = opts.default
    -- local desc = opts.desc or ""

    local option = vim.g["gruvium_"..id]
    option = option == nil and default or option

    local success, err = pcall(callback, option)
    if success then return end

    vim.notify("gruvium: failed to load feature `"..id.."`. Error: "..err, vim.log.levels.WARN)
end

return M
