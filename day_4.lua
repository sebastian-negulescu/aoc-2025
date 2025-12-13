local warehouse = {}

for line in io.lines("day_4_input.txt") do
    table.insert(warehouse, line)
end

local total_count = 0
local modified = true
while modified do
    modified = false
    for r, warehouse_row in pairs(warehouse) do
        for c=1,string.len(warehouse_row) do
            local spot = string.sub(warehouse_row, c, c)
            local count = 0
            if spot == "@" then
                for r_mod=r-1,r+1 do
                    if warehouse[r_mod] then
                        for c_mod=c-1,c+1 do
                            local p = string.sub(warehouse[r_mod], c_mod, c_mod)
                            if p == "@" then
                                count = count + 1
                            end
                        end
                    end
                end
                if count < 5 then
                    total_count = total_count + 1
                    warehouse[r] = string.sub(warehouse[r], 1, c - 1) .. "." .. string.sub(warehouse[r], c + 1, string.len(warehouse[r]))
                    modified = true
                end
            end
        end
    end
end

print(total_count)
