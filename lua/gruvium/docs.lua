-- gruvium/docs.lua
--
-- This module generate feature vimdocs based of the
-- registered features. 
local doc = {}
doc.ident = "gruvium-auto"
doc.width = 67

local featureMod = require("gruvium.feature")

-- {{{ Helper functions

local function stringSplit(inputstr, sep)
    if sep == nil then
        sep = "%s"
    end
    local t = {}
    for str in string.gmatch(inputstr, "([^" .. sep .. "]+)") do
        table.insert(t, str)
    end
    return t
end

local function stringInsert(s, i, a)
    return s:sub(1,i)..a..s:sub(i+1)
end

local function linesJoin(lines)
    local out = ""
    for _, line in ipairs(lines) do
        out = out .. line .. "\n"
    end
    return out
end

-- Append and suffix the star (`*`) character to the passed
-- string.
local function star(s)
    return "*" .. s .. "*"
end

-- Align respective parameter to the extreme left and -right.
local function expand(left, right)
    local pad = doc.width - #left - #right
    if pad < 1 then pad = 1 end
    return left .. string.rep(" ", pad) .. right
end

local function indent(s, map)
    local lines = type(s) == table 
        and s 
        or  stringSplit(s, "\n")

    local indent = 0
    for i=1, #lines do
        indent = map[i] or indent
        lines[i] = stringInsert(lines[i], 0, (" "):rep(indent))      
    end

    return linesJoin(lines)
end

-- Returns a trimmed paragraph and folded version of the passed string.
local function paragraph(s, firstmargin, latemargin)
    firstmargin = firstmargin or 0
    latemargin = latemargin or firstmargin

    local trimmed = s:gsub("[\n%s]+", " ") 
    trimmed = s:sub(1,1):match("%s") and trimmed:sub(2) or trimmed
    trimmed = s:sub(#trimmed, #trimmed):match("%s") and trimmed:sub(1, #trimmed-1) or trimmed

    if #trimmed < doc.width - firstmargin then return trimmed end

    local i = 2
    local last_wrap, last_word = 1, i  
    local folded = trimmed

    while i < #trimmed do
        if folded:sub(i,i):match("%s") then
            last_word = i
        end

        local j = i - last_wrap
        local width = last_wrap == 1 and doc.width - firstmargin or doc.width - latemargin
        if j > width then
            folded = stringInsert(folded, last_word, "\n")
            last_wrap = last_word
        end

        i = i + 1
    end

    return folded
end


--- Extends the table with respective passed tables.
local function extend(t, ...)
    for _, t2 in ipairs({...}) do
        for _, v in ipairs(t2) do
            table.insert(t, v)
        end
    end
    return t
end



local function separator(s)
    return { (s or "="):rep(doc.width) }
end-- }}}

-- {{{ Document functions
local function header()
    return {expand(
        star(doc.ident..".txt"),
        "Generated feature docs for gruvium."
    ), ""}
end

local function footer()
    return { "", " vim:tw=78:ts=8:noet:ft=help:norl: " }
end


local function features()
    local entries = featureMod.sortedRegistry()
    local heading = separator("=")
    extend(heading, {
        expand("", star(doc.ident.."-features")),
        "",
        indent(paragraph([[ 
        Features are a options that changes behavoir and or visuals of gruvium-colorscheme
         via vims global state. Each feature has an ID which can be sufixed to `gruvium_<ID>`
         To find the feature global index: `:let g:gruvium_<id> = <accepted-value>`. Bellow is a table 
         an auto generated table of all avalable features.
        ]], 2), {2}),
        "", ""
    })

    for _, entry in pairs(entries) do
        extend(heading, separator("-"))
        local body = {
            expand("", star(doc.ident.."-features."..entry.id)),
            expand("   Id: "..entry.id," <".."gruvium_"..entry.id..">"),
            "   Default: `"..tostring(entry.default).."`",
        }

        if entry.desc then
            table.insert(body, 
            "   Description: "..indent(paragraph(entry.desc, 18, 6), { 0, 6 }))
        end

        if #entry.accepted ~= 0 then
            table.insert(body, 
            "   Accepted-Values:")
            for _, value in ipairs(entry.accepted) do
                local ind = 10+tostring(value[1]):len()+3
                extend(body, { 
            "       `"..tostring(value[1]).."`" .. (value.desc ~= nil and " - "..indent(paragraph(value.desc, ind, 8), {0, 8}) or ""),
                })
            end
        end
       
        table.insert(body, "")
        table.insert(body, "")
        extend(heading, body)
    end

    return heading
end

--}}}

--- Parses the registered feature entries, formats it, and
--- writes the results to the passed file location.
--- @param outpath string
function doc.makeVimdocs(outpath)
    local sample = {}
    extend(sample, header())
    extend(sample, features())
    extend(sample, footer())

    local out = linesJoin(sample)

    local f = assert(io.open(outpath, "w"), "Failed to open file at '"..outpath.."'.")
    f:write(out)
    f:close()

    print("gruvium-docs: Successfully wrote generated documentation to '"..outpath.."'")
end

return doc
