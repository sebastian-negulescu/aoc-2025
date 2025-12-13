local problems = {}
local operators = {}

local lines = {}
for line in io.lines("day_6_input.txt") do
    table.insert(lines, line)
end

local operator_line = lines[#lines]
table.remove(lines, #lines)

operator_line = string.reverse(operator_line)
for operator in string.gmatch(operator_line, "[%*%+]") do
    table.insert(operators, operator)
end

local problem_index = 1

for col=string.len(lines[1]),1,-1 do
    local rotated_line = ""
    for row=1,#lines do
        rotated_line = rotated_line .. string.sub(lines[row],col,col)
    end
    if not string.match(rotated_line, "%d+") then
        problem_index = problem_index + 1
    else
        if problem_index > #problems then
            table.insert(problems, {})
        end
        for coefficient in string.gmatch(rotated_line, "%d+") do
            table.insert(problems[problem_index], tonumber(coefficient))
        end
    end
end

local answers = {}
for index, problem in pairs(problems) do
    local operator = operators[index]
    local operator_function = nil
    local result = nil
    if operator == "*" then
        operator_function = function (a, b) return a * b end
        result = 1
    elseif operator == "+" then
        operator_function = function (a, b) return a + b end
        result = 0
    end
    assert(operator_function)

    for _, coefficient in pairs(problem) do
        result = operator_function(result, coefficient)
    end

    print(result)
    table.insert(answers, result)
end

local sum = 0
for _, answer in pairs(answers) do
    sum = sum + answer
end

print(sum)
