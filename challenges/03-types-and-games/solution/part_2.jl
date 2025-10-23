using Random

function play()
    # Generate a random number between 1 and 100
    secret_number = rand(1:100)
    attempts = 0
    println("Welcome to the Guess the Number Game!")
    println("I have selected a number between 1 and 100. Can you guess it?")
    guessed = false
    while !guessed
        print("Your guess: ")
        guess = tryparse(Int, readline())

        if guess === nothing
            println("Please enter a number!")
            continue
        end
        attempts += 1
        
        if guess < secret_number
            println("Too low! Try again.")
        elseif guess > secret_number
            println("Too high! Try again.")
        else
            println("Congratulations! You've guessed the number $secret_number in $attempts attempts.")
            guessed = true
        end
    end
end

# Start the game
play()