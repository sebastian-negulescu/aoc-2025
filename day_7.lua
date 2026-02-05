local lines = {}
for line in io.lines("day_7_input.txt") do
    table.insert(lines, line)
end

local start_pos = string.find(lines[1], "S")
table.remove(lines, 1)

local beams = {[start_pos] = 1}

function get_update_value (new_beams, beam, value)
    if new_beams[beam] then
        return new_beams[beam] + value
    end
    return value
end

for _, line in pairs(lines) do
    local new_beams = {}
    for beam, value in pairs(beams) do
        if string.sub(line, beam, beam) == "^" then
            if beam > 1 then
                new_beams[beam - 1] = get_update_value(new_beams, beam - 1, value)
            end
            if beam < string.len(line) then
                new_beams[beam + 1] = get_update_value(new_beams, beam + 1, value)
            end
        else
            new_beams[beam] = get_update_value(new_beams, beam, value)
        end
    end
    beams = new_beams
end

local paths = 0
for _, value in pairs(beams) do
    paths = paths + value
end

print(paths)
