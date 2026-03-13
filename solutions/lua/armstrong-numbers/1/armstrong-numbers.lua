local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
    -- Handle edge cases
    if number < 0 then
        return false
    end

    local num_str = tostring(number)
    local len = #num_str
    local sum = 0

    for i = 1, len do
        local digit = tonumber(num_str:sub(i, i))
        sum = sum + digit ^ len
    end

    return sum == number
end

return ArmstrongNumbers