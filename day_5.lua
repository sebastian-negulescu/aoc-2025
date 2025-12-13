local lines = {}
for line in io.lines("day_5_input.txt") do
    table.insert(lines, line)
end

local ranges = {}

local line_index = 1
while lines[line_index] ~= "" do
    local range = lines[line_index]
    local sep = string.find(range, "-")

    local s = tonumber(string.sub(range, 1, sep - 1))
    local e = tonumber(string.sub(range, sep + 1, string.len(range)))
    table.insert(ranges, {s, e})

    line_index = line_index + 1
end

table.sort(ranges, function (a, b) return a[1] < b[1] end)

local range_index = 1
while range_index < #ranges do
    if ranges[range_index][2] >= ranges[range_index + 1][1] then
        ranges[range_index][2] = math.max(ranges[range_index][2], ranges[range_index + 1][2])
        table.remove(ranges, range_index + 1)
    else
        range_index = range_index + 1
    end
end

local count = 0
for _, range in pairs(ranges) do
    count = count + range[2] - range[1] + 1
end
print(string.format("%.0f", count))
