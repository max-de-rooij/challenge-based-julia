# Challenge-Based Julia
Learning Julia - the challenge-based way!

## Why?
Learning by doing is often more effective than passive reading or watching tutorials. This repository provides a series of challenges that will help you learn Julia through practical experience. Challenges range from beginner to advanced levels, covering various aspects of the Julia programming language.

## The first challenge: install Julia
To get started, your first challenge is to install Julia on your machine. Julia has a very nice installer called `juliaup` that makes it easy to install and manage Julia versions. Find the instructions [here](https://julialang.org/install/).

## How challenges work
You can find the challenges in the `challenges` directory. Each challenge is contained in its own folder, with a README file that describes the challenge and what you need to do to complete it. A challenge may look like this:

```
challenges/
└── sample_challenge/
    ├── README.md
    ├── main.jl
    └── hints/
        └── hint1.md
    └── solution/
        └── main.jl
```

### Description of files:
- `README.md`: Describes the challenge and what you need to do.
- `main.jl`: The main file where you will write your solution.
- `hints/`: A directory containing hints to help you if you get stuck.
- `solution/`: A directory containing the official solution for reference.

## Starting a challenge
> [!HINT]
> If you've never worked with Julia before, I recommend starting with the first challenge [`challenges/01-hello-julia`](challenges/01-hello-julia), instead of following the instructions below. The first challenge will provide you with a little more guidance on how to get started with Julia.

To start working on a challenge, follow these steps:
1. Open the challenge-based-julia folder as your main workspace in your Julia IDE.
2. Activate the project by running `pkg activate .` in the Julia REPL. (All projects share the same environment)
3. Read the `README.md` file to understand the challenge requirements.
4. Write your solution in the `main.jl` file.
5. Check the `solution/` folder to see the official solution.
6. If you get stuck, check the hints in the `hints/` directory.
