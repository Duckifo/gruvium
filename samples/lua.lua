local function fib(n)
    if (n <= 0) then return 1 end
    return fib(n - 1) + fib(n - 2)
end

print("5th fibinacci number:", fib(5))
