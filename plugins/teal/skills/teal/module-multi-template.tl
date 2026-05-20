-- Multi-concept Teal module.
-- Use when several closely related records share one domain concept.
-- For multiple records, constructors stay on each record (`Region.new`,
-- `Regions.new`) rather than the module table, to avoid awkward names like
-- `regions.new_region`.
--
-- Caller:
--     local regions = require("regions")
--     local type Region  = regions.Region
--     local type Regions = regions.Regions
--
--     local r  = regions.Region.new(1, 10)
--     local rs = regions.Regions.new({ r })
--     rs:includes_line(5)

local record Region
    start_line: integer
    end_line: integer
end

local record Regions
    regions: {Region}
end

local regions = {
    Region = Region,
    Regions = Regions,
}

function Region.new(start_line: integer, end_line: integer): Region
    local self: Region = setmetatable({}, {__index = Region})
    self.start_line = start_line
    self.end_line = end_line
    return self
end

function Region:includes_line(line_number: integer): boolean
    return line_number >= self.start_line and line_number <= self.end_line
end

function Regions.new(list: {Region}): Regions
    local self: Regions = setmetatable({}, {__index = Regions})
    self.regions = list
    return self
end

function Regions:includes_line(line_number: integer): boolean
    for _, region in ipairs(self.regions) do
        if region:includes_line(line_number) then
            return true
        end
    end
    return false
end

function regions.overlaps(
    a_first: integer, a_last: integer, b_first: integer, b_last: integer
): boolean
    return a_first <= b_last and b_first <= a_last
end

return regions
