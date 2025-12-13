local problems = {}
local operators = {}

for line in io.lines("day_6_input.txt") do
    local problem = 1
    for token in string.gmatch(line, "%d+") do
        if problem > #problems then
            table.insert(problems, {})
        end
        table.insert(problems[problem], token)
        problem = problem + 1
    end

    local operator = 1
    for token in string.gmatch(line, "[%*%+]") do
        table.insert(operators, token)
        operator = operator + 1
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
