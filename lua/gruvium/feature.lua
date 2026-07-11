local Shared = require("gruvium.shared")
local FeatureModule = {}

---@type table<string, gruvium.featureEntry>
FeatureModule.registry = {}

local function failed_to_load_feature_warn(feature, reason)
    vim.notify("gruvium: failed to load feature `"..feature.."`. Reason: "..reason, vim.log.levels.WARN)
end

--- Retrieves the option by id, falls back on default if
--- option not set.
---@generic T
---@param id      string
---@param default T
function FeatureModule.get_option(id, default)
    local option = vim.g["gruvium_"..id]
    if option == nil then
        option = default
    end
    return option
end

--- Normalizes all value entries to include the essential
--- metadata keys. Makes raw string values into entry
--- values.
---@generic any
---@param accepted (any | gruvium.acceptedValueEntry)[]
---@return gruvium.acceptedValueEntry[]
local function normalize_accepted_values(accepted)
    local out = {}
    for _, value in ipairs(accepted) do
        local final
        if type(value) == "table" then
            final = value
        elseif type(value) == "string" then
            final = { value }
        end

        -- TODO: check value
        table.insert(out, final)
    end
    return out
end

--- Flattens all entries in accepted values, removing tables
--- with metadata just and replacing them with just the
--- value.
---@generic any
---@param accepted (any | gruvium.acceptedValueEntry)[]
---@return any[]
local function flatten_accepted_values(accepted)
    local out = {}
    for _, value in ipairs(accepted) do
        local final
        if type(value) == "table" then
            final = value[1]
        else
            final = value
        end

        -- TODO: check value
        table.insert(out, final)
    end
    return out
end

---@class (exact) gruvium.acceptedValueEntry
---@field [1] any value
---@field desc string?

---@class gruvium.featureEntry
---@field id string
---@field default any
---@field accepted gruvium.acceptedValueEntry[]
---@field desc string?

---@class (exact) gruvium.feature.opts : gruvium.featureEntry
---@field accepted (any | gruvium.acceptedValueEntry)[]?
---@field callback fun(v: any)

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
        
        * `accepted` (optional): A set of accepted values. If empty any value is 
        deemed acceptable. Consists of either only the raw value or the raw value in a
        table at [1] + metadata, such as `desc`. 

        * `desc` (optional): A short description of what the feature does.
]]
---@param opts Partial<gruvium.feature.opts>
function FeatureModule.feature(opts)
    local id = Shared.expect(opts.id, "string")
    local callback = Shared.expect(opts.callback, "function")
    local option = FeatureModule.get_option(id, opts.default)

    local accepted_values
    if opts.accepted then
        accepted_values = normalize_accepted_values(opts.accepted)
        local flat_accepted_values = flatten_accepted_values(opts.accepted)

        local option_is_accepted = vim.list_contains(flat_accepted_values, option)
        if not option_is_accepted then
            local human_readable_accepted_table = vim.inspect(flat_accepted_values):gsub("{","("):gsub("}",")"):gsub(",", " |")
            failed_to_load_feature_warn(id, ("Invalid option for feature `%s`. Expected `%s` got `%s`."):format(id, human_readable_accepted_table, tostring(option))) 
            return
        end
    end
    

    local success, err = pcall(callback, option)
    if not success then 
        failed_to_load_feature_warn(id, "Caught error in feature callback.\n"..err)
        return
    end

    ---@type gruvium.featureEntry<any>
    local entry = {
        id = id,
        desc = opts.desc,
        default = opts.default,
        accepted = accepted_values or {},
    }
    FeatureModule.registry[entry.id] = entry
end

--- Returns a sorted array of feature entries by id.
---@return gruvium.featureEntry[]
function FeatureModule.sortedRegistry()
    local out = {}

    for _, entry in pairs(FeatureModule.registry) do
        table.insert(out, entry)
    end

    table.sort(out, function(a, b)
        return a.id < b.id
    end)

    return out
end

return FeatureModule
