-- This module includes tools to modify the vim highlights.
local hltools = {}

-- An unique identifier used to mark a field undefined instead of nil, as nil
-- wouldn't be detectable.
hltools.undefined = {} ---@as nil

-- Gets vim highlight by id.
---@param id string
---@return vim.api.keyset.highlight
function hltools.get(id)
    return vim.api.nvim_get_hl(0, { name = id, link = false }) ---@as vim.api.keyset.highlight
end

-- Force merges respective highlights. Takes highlight capture id or highlight table.
---@param h1 string | vim.api.keyset.highlight
---@param h2 string | vim.api.keyset.highlight
function hltools.merge(h1,h2)
    if type(h1) == "string" then h1 = hltools.get(h1) or {} end
    if type(h2) == "string" then h2 = hltools.get(h2) or {} end

    return vim.tbl_extend("force", h1, h2)
end


-- Applies passed capture map to neovim's highlight context.
---@param map table<string, vim.api.keyset.highlight>
function hltools.context(map)
    for capture, highlight in pairs(map) do
        vim.api.nvim_set_hl(0, capture, highlight)
    end
end


-- Removes all the passed highlight groups from neovim's
-- highlight context.
---@param groups string[]
function hltools.contextRemove(groups)
    for _, capture in ipairs(groups) do
        vim.api.nvim_set_hl(0, capture, {})
    end
end


-- Merge each capture with existing definition and apply to
-- neovim's highlight context. Supports the undefined
-- identifier to mark fields to remove in the merge.
---@param map table<string, vim.api.keyset.highlight>
function hltools.contextMerge(map)
    for capture, fields in pairs(map) do
        local highlight = hltools.get(capture)

        for field, value in pairs(fields) do
            if value == hltools.undefined then
                -- Remove the field as its marked undefined.
                highlight[field] = nil
                fields[field] = nil
            end
        end

        vim.api.nvim_set_hl(0, capture, hltools.merge(highlight, fields))
    end
end

-- Removes the fields from respective capture passed in the
-- context map. ! Though preferred to use contextMerge with
-- with the undefined identifier instead of this function. !
---@param map table<string, string[]>
function hltools.contextRemoveFields(map)
    for capture, fields in pairs(map) do
        local highlight = hltools.get(capture)

        for _, field in ipairs(fields) do
            highlight[field] = nil
        end

        vim.api.nvim_set_hl(0, capture, highlight)
    end
end

return hltools
