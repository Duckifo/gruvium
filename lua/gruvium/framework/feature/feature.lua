local Class = require("gruvium.framework.class")
local Highlight = require("gruvium.framework.highlight")

-- An environment for each feature that includes special
-- functions, to monitor and modify calls to environment
-- functions.
-- TODO: document these.
---@alias gruvium.Feature.callback.env {
--- option: fun(id: string, value: any),
--- set: fun(map: table<string, vim.api.keyset.highlight>),
--- remove: fun(map: string[]),
--- merge: fun(map: table<string, vim.api.keyset.highlight>)
---}

---@alias gruvium.Feature.callback 
--- fun(v: any, env: gruvium.Feature.callback.env)

---@class (exact) gruvium.Feature.params
---@field id          string
---@field callback    gruvium.Feature.callback
---@field constraint  gruvium.Constraint
---@field group       gruvium.Group
---@field description string?
---@field default     any

-- TODO: document this class.
---@class gruvium.Feature: gruvium.Class
---@field id          string
---@field default     any
---@field group       gruvium.Group
---@field description string?
---
--- An constraint object that validates values for the
--- feature.
---@field constraint  gruvium.Constraint
---
--- A callback to apply the feature.
---@field callback    gruvium.Feature.callback
---
---@field New fun(self: self, params: gruvium.Feature.params): self
local Feature = Class.Define("Feature")

function Feature:Init(params)
    self.id = params.id
    self.default = params.default
    self.description = params.description
    self.callback = params.callback
    self.group = params.group
    self.constraint = params.constraint
end

-- Creates a new environment table based of the id of the
-- instance. 
---@private
---@return gruvium.Feature.callback.env
function Feature:CreateEnvironment()
    -- TODO: track states over object, to find conflicting
    -- calls. This is also why this is a method and not a
    -- independent function.
    return {
        option = function(id, value)
            vim.g["gruvium_"..id] = vim.g["gruvium_"..id] or value
        end,
        set = Highlight.Context,
        merge = Highlight.ContextMerge,
        remove = Highlight.ContextRemove
    } ---@type gruvium.Feature.callback.env
end

-- Gets the user option from vim global index, alternatively
-- returns default if no user option set.
function Feature:GetValue()
    return vim.g["gruvium_"..self.id] or self.default
end

-- Applies the instance by running the feature callback.
-- Returns pcall-style status from the callback function.
---@return boolean, any, ...any
---@overload fun(): true, nil
---@overload fun(): false, string
function Feature:Apply()
    local value = self:GetValue()

    -- validate value.
    if not self.constraint:Validate(value) then
        return false, string.format("Expected %s got %s",
            self.constraint:DescribeExpected(), vim.inspect(value)
        )
    end

    local environment = self:CreateEnvironment()
    return pcall(self.callback, value, environment)
end

return Feature
