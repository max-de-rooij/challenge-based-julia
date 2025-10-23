using Random, ProgressMeter

# --- Types -----------------------------------------------------------

const EMPTY = 0
const PLAYER1 = 1
const PLAYER2 = 2

abstract type Strategy end

struct RandomStrategy <: Strategy 
    rng::AbstractRNG
end

mutable struct Player
    id::Int
    pieces_left::Int
    strategy::Strategy
end

mutable struct GameState
    board::Matrix{Int}       # 6x6 board
    players::Vector{Player}
    current_player::Int
end


# --- Utility functions ----------------------------------------------

function inbounds(i, j)
    return 1 ≤ i ≤ 6 && 1 ≤ j ≤ 6
end

function adjacent_cells(i, j)
    [(i+di, j+dj) for di in -1:1, dj in -1:1 if !(di == 0 && dj == 0)]
end

function copy_state(state::GameState)
    GameState(copy(state.board),
              [Player(p.id, p.pieces_left, p.strategy) for p in state.players],
              state.current_player)
end

# --- Game logic ------------------------------------------------------

function boop!(state::GameState, i::Int, j::Int)
    board = state.board
    for (x, y) in adjacent_cells(i, j)
        inbounds(x, y) || continue
        piece = board[x, y]
        piece == EMPTY && continue

        # compute new location
        dx, dy = x - i, y - j
        nx, ny = x + dx, y + dy

        if !inbounds(nx, ny)
            # off the board: return piece to owner's pool
            board[x, y] = EMPTY
            state.players[piece].pieces_left += 1
        elseif board[nx, ny] == EMPTY
            # free cell: move piece
            board[nx, ny] = piece
            board[x, y] = EMPTY
        end
    end
end

function check_victory(board::Matrix{Int})
    lines = []

    # horizontal, vertical
    for i in 1:6, j in 1:4
        push!(lines, board[i, j:j+2])
        push!(lines, board[j:j+2, i])
    end

    # diagonals
    for i in 1:4, j in 1:4
        push!(lines, [board[i+k, j+k] for k in 0:2])
        push!(lines, [board[i+2-k, j+k] for k in 0:2])
    end

    for line in lines
        if all(==(PLAYER1), line)
            return PLAYER1
        elseif all(==(PLAYER2), line)
            return PLAYER2
        end
    end

    return EMPTY
end


# --- Move generation -------------------------------------------------

function available_moves(state::GameState, player::Player)
    board = state.board
    empty_cells = [(i, j) for i in 1:6, j in 1:6 if board[i, j] == EMPTY]

    if player.pieces_left > 0
        return empty_cells, :place
    else
        # must move an existing piece
        own_pieces = [(i, j) for i in 1:6, j in 1:6 if board[i, j] == player.id]
        return [(from, to) for from in own_pieces for to in empty_cells], :move
    end
end


# --- Strategy behavior ----------------------------------------------

function select_move(strategy::RandomStrategy, state::GameState, player::Player)
    moves, mode = available_moves(state, player)
    return isempty(moves) ? nothing : (rand(strategy.rng, moves), mode)
end


# --- Game progression ------------------------------------------------

function take_turn!(state::GameState)
    player = state.players[state.current_player]
    move, mode = select_move(player.strategy, state, player) |> x -> x === nothing ? (nothing, nothing) : x

    move === nothing && return false

    if mode == :place
        i, j = move
        state.board[i, j] = player.id
        player.pieces_left -= 1
        boop!(state, i, j)
    elseif mode == :move
        (from, to) = move
        (fi, fj), (ti, tj) = from, to
        state.board[fi, fj] = EMPTY
        state.board[ti, tj] = player.id
        boop!(state, ti, tj)
    end

    winner = check_victory(state.board)
    if winner != EMPTY
        #println("Player $winner wins!")
        return true
    end

    state.current_player = 3 - state.current_player  # toggle between 1 and 2
    return false
end


# --- Simulation ------------------------------------------------------

function play_game(; rng=Random.GLOBAL_RNG)

    p1 = Player(PLAYER1, 6, RandomStrategy(rng))
    p2 = Player(PLAYER2, 6, RandomStrategy(rng))
    board = fill(EMPTY, 6, 6)
    state = GameState(board, [p1, p2], 1)

    turn = 1
    while turn ≤ 200
            # println("Turn $turn:")
            # display(state.board)
        if take_turn!(state)
            # display(state.board)
            return state
        end
        turn += 1
    end

    #println("Draw!")
    return state
end


# run 100000 random games
function simulate_games(n::Int, seed::Int=42)
    results = Dict(PLAYER1 => 0, PLAYER2 => 0, EMPTY => 0)
    Random.seed!(seed)
    @showprogress for _ in 1:n
        state = play_game()
        results[check_victory(state.board)] += 1
    end
    return results
end


results = simulate_games(100000)
println("After 100000 games:")
println("Player 1 wins: ", results[PLAYER1])
println("Player 2 wins: ", results[PLAYER2])
println("Draws: ", results[EMPTY])
