function get_position (box)
    local pos = {}
    for coord in string.gmatch(box, "%d+") do
        table.insert(pos, tonumber(coord))
    end
    return pos
end

function get_distance (a, b)
    local distance = 0
    for index=1,#a do
        local difference = a[index] - b[index]
        distance = distance + difference * difference
    end
    return distance
end

function get_key (a, b)
    if a < b then
        return a .. "_" .. b
    end
    return b .. "_" .. a
end

local boxes = {}
local distances = {}
for line in io.lines("day_8_input.txt") do
    local pos = get_position(line)
    for _, box in pairs(boxes) do
        local other_pos = get_position(box)
        local distance = get_distance(pos, other_pos)
        local junctions = get_key(line, box)
        table.insert(distances, {distance, junctions})
    end
    table.insert(boxes, line)
end

table.sort(distances, function (a, b) return a[1] < b[1] end)

local circuits = {}
for _, d in pairs(distances) do
    local junctions = d[2]
    local matched = {}
    local j = {}
    for junction in string.gmatch(junctions, "[^_]+") do
        table.insert(j, junction)
        for i, circuit in pairs(circuits) do
            if circuit[junction] then
                matched[junction] = i
            end
        end
    end

    if matched[j[1]] and matched[j[2]] then
        for k, v in pairs(circuits[matched[j[2]]]) do
            circuits[matched[j[1]]][k] = v
        end
        if matched[j[1]] ~= matched[j[2]] then
            table.remove(circuits, matched[j[2]])
        end
    elseif matched[j[1]] then
        circuits[matched[j[1]]][j[2]] = true
    elseif matched[j[2]] then
        circuits[matched[j[2]]][j[1]] = true
    else
        table.insert(circuits, {[j[1]]=true; [j[2]]=true})
    end

    local size = 0
    for _, _ in pairs(circuits[1]) do
        size = size + 1
    end
    if size == #boxes then
        print(d[1], d[2])
        break
    end
end
