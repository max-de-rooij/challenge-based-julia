# Part 1: Factorials
function my_factorial(n)
    result = 1
    for i in 1:n
        result *= i
    end
    return result
end

# Part 2: Fibonacci Sequence
function fibonacci(n)
    a, b = 0, 1
    for _ in 1:n
        a, b = b, a + b
    end
    return a
end

# Part 3: Estimating pi with Monte Carlo

# for this task, we will need to use random numbers
using Random

function monte_carlo_pi(number_of_samples)
    k = 0
    for _ in 1:number_of_samples
        x = 2*rand() - 1
        y = 2*rand() - 1
        if x^2 + y^2 <= 1.0
            k += 1
        end
    end
    return (4.0 * k) / number_of_samples
end