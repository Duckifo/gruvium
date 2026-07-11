local Shared = {}

-- Checks that obj is of passed type/s. If it is then function
-- returns obj otherwise throws error.
---@generic T
---@param obj T?
---@param t type | type[]
---@return T - ?
function Shared.expect(obj,t)
    local success = false

    if type(t) == "table" then
        if vim.tbl_contains(t, type(obj)) then
            success = true
        end
    else
        if t == type(obj) then
            success = true
        end
    end

    if success then return obj end
    error(
        "gruvium: Invalid parameter passed. Expected `"..t..
        "`, got `"..type(obj).."`",
        1
    )
end

return Shared
