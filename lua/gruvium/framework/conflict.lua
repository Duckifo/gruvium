local Class = require("gruvium.framework.class")

---@alias gruvium.ConflictFinder.conflict<T> {
--- inst: T,
--- mutations: { op: string, to: any }[]
---}

---@class gruvium.ConflictFinder: gruvium.Class

local conflicts = conflctFinder:Search()
for mutId, conflict in ipairs(conflicts) do
    local index = conflict.inst.field, conflict.inst.group
end
