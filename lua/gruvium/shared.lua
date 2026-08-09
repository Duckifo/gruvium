local Shared = {}

-- Uses vim.notify to notice the user a warning with passed
-- message.
---@param message string
function Shared.Warn(message)
    vim.notify("gruvium [WARNING]: "..message, vim.log.levels.WARN)
end


-- Table utilities.
Shared.table = {}

-- Flatten the passed key - value table to an array of only
-- the values.
---@generic T
---@param ... T[]
---@return T[]
function Shared.table.MergeArrays(...)
    local out = {}
    for _, t in ipairs({...}) do
        for _, v in ipairs(t) do
            out[#out+1] = v
        end
    end
    return out
end

return Shared
