dir_to_sign = {
    ["L"] = -1;
    ["R"] = 1;
}

lock = 50
tally = 0

for line in io.lines("day_1_input.txt") do
    local dir = dir_to_sign[string.sub(line, 1, 1)]
    local len = tonumber(string.sub(line, 2))
    was_zero = lock == 0
    lock = lock + dir * len
    overflow = math.floor(lock / 100)
    underflow = false
    if lock < 0 then
        overflow = -1 * overflow
        underflow = true
    end
    lock = lock % 100
    zero = lock == 0
    if was_zero then
        if overflow > 0 and underflow then
            overflow = overflow - 1
        end
    end
    if zero then
        if overflow == 0 or underflow then
            overflow = overflow + 1
        end
    end
    tally = tally + overflow
    print(lock, tally, was_zero, overflow)
end
