# Challenge 3: Types and Games (difficulty: Medium)
In this challenge, you will explore Julia's type system, create a simple game, and create a simulator for a fun strategic game.

In this challenge, the separate parts are independently located in the `src/part_1.jl`, `src/part_2.jl`, and `src/part_3.jl` files.

## Part 1: Types
Instead of object-oriented programming (common to Python, Java, C++, etc.), Julia uses multiple dispatch and a rich type system to achieve polymorphism and code organization. 

In the `main.jl` file, you'll find an abstract type `Shape`, a concrete type `Rectangle`, and a `Square` function that creates a square as a special case of a rectangle.

We want functions `area` and `perimeter`, which compute the area and perimeter of a given shape. We also want this to work for a `Circle` type, and a `Triangle` type, which you will need to define yourself.

## Part 2: Guess the Number Game
Create a simple "Guess the Number" game where the computer randomly selects a number between 1 and 100, and the player has to guess it. After each guess, the program should inform the player whether their guess was too low, too high, or correct. The game continues until the player guesses the correct number. Keep track of the number of attempts and display it when the player wins.

## Part 3: Simulate the game "Boop"
"Boop" is a strategic game played on a 6x6 grid between two players. The easy version of the game works as follows:
- Each player has 6 pieces, initially placed off the board.
- Players take turns placing one piece on any empty cell of the grid.
- If a player places a piece adjacent (horizontally, vertically, or diagonally) to another piece (either their own or the opponent's), the adjacent piece is "booped" one cell away from the newly placed piece in the direction away from the newly placed piece.
- If another piece blocks the booped piece's movement, the booped piece does not move, and remains in its position. 
- If the booped piece would move off the board, it is removed from the game, and back into the player's pool of pieces.
- The game ends if one player has three pieces in a row (horizontally, vertically, or diagonally) on the board.
- If a player has no pieces left, they may remove one of their pieces from the board, and place it elsewhere on the board instead of placing a new piece.

Use Julia's type system to generate a simulation of this game. Each player's moves should be chosen based on a Strategy type, which determines how they select their moves based on the current board state.

Initially, you can implement `RandomStrategy`, in which the player randomly places their piece on any empty cell. If a player has no pieces left, they randomly select one of their pieces on the board to move to a random empty cell.

An additional challenge would be to implement a slightly smarter strategy, such as `BlockOpponent`, which is the same as the `RandomStrategy`, but if the opponent is one move away from winning (i.e. has two pieces in a row, and an empty square next to it), it blocks that move instead of placing randomly. If there are multiple blocking moves, it selects one at random. If there are no blocking moves, it behaves like the `RandomStrategy`.

### Part 3b: Hard version of the game "Boop"
_For this part, no solution is provided, as it is an optional challenge._

The hard version of Boop introduces an additional complexity. As soon as a player has three pieces in a row, these three pieces are upgraded to a "Queen" piece (so now the player has three regular pieces, and three Queen pieces). The Queen pieces are removed from the board into the player's pool of pieces, and can be placed back on the board like regular pieces.

A queen piece cannot be booped by a regular piece (only a queen can boop another queen). A queen piece can boop any adjacent piece. If this player has three in a row with a combination of regular and queen pieces, all pieces in that row are removed to the player's pool, and regular pieces are upgraded to queens if possible (so if there are two regular pieces and one queen piece in the row, both regular pieces are upgraded to queens). 

The game ends when a player has three queen pieces in a row.
