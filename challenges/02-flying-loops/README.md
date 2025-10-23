# Challenge 2: Flying Loops (difficulty: Easy)
Welcome to your second Julia challenge! In this challenge, you will learn about some basic mathematical operations in Julia, as well as to use loops for repetitive tasks.

## Part 1: Factorials
Write a function `my_factorial(n)` that calculates the factorial of a given number `n` using a loop. Use `@time` to measure how long it takes to compute the factorial of 10, 50, and 100. Compare the results to Julia's built-in factorial functionality. 

## Part 2: Fibonacci Sequence
The Fibonacci sequence is a well known sequence of numbers defined as follows:
- We start with two numbers: 0 and 1.
- Each subsequent number is the sum of the two preceding ones.

So, the sequence starts like this: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...

Your task is to implement a function `fibonacci(n)` that calculates the nth Fibonacci number. 

## Part 3: Estimating pi with Monte Carlo Simulation
As you know, the area of a circle with radius r is given by the formula 

```math
A = \pi r^2
```

If we inscribe a circle within a square, the area of the square is:
```math
A = (2r)^2 = 4r^2
```

If we take $r = 1$, the area of the circle is $\pi$ and the area of the square is 4. If we randomly take a point inside the square, the probability that it _also_ lies within the circle is given by the ratio of the areas:

```math
P = \frac{Area_{circle}}{Area_{square}} = \frac{\pi}{4}
```

We can estimate the value of $\pi$, by randomly sampling points within the square, and checking how many fall within the circle. Let $k$ be the number of points that fall within the circle, and $N$ be the total number of points sampled. Then we can estimate $\pi$ as follows:

```math
\pi \approx 4 \cdot \frac{k}{N}
```

Use this method to generate a function that estimates the value of $\pi$ using `N` random points. Test your function with different values of `N` (e.g., 1000, 10000, 100000) and see how the estimate improves with more points.