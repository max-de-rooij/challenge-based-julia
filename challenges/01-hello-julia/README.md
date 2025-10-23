# Challenge 1: Hello Julia (difficulty: Very Easy)
Welcome to your first Julia challenge! The perfect calm start to your Julia journey.

## Part 1: Activating the Project
In Julia, projects help manage dependencies and keep your work organized. Projects can be managed by the built-in package manager, `Pkg`. First of all, let's open the Julia REPL (Read-Eval-Print Loop) by typing `julia` in your terminal or command prompt.

Julia has four REPL modes; the default mode is the Julia mode, where you can type and execute Julia code. To switch to the package manager mode, press `]`. You should see the prompt change from `julia>` to `(@v1.x) pkg>`, where `v1.x` indicates your current Julia version. You are now in the package manager mode.

To activate the project for the challenges, type the following command in the package manager mode:

```
pkg> activate .
```

This command tells Julia to use the current directory (denoted by `.`) as the active project. You should see a message indicating that the project has been activated. 

If you now return to the Julia mode by pressing the Backspace or Ctrl+C key, you will see that the prompt has changed to reflect the activated project:

```
(challenge-based-julia) julia>
```

> [!TIP]
> VSCode may also manage the project used for running a file, which can be separate from the REPL project, you can click in the bottom left corner on `Julia env: v1.x` and select `challenge-based-julia` to ensure both the REPL and the file run in the same project.

## Part 2: Writing Your First Julia Code
Now that you have activated the project, it's time to write your first Julia code! Open the `main.jl` file in your favorite text editor or IDE. You should see a comment at the top of the file explaining what you need to do. Your task is to print "Hello, Julia!" to the console.

The solution is in the `solution` folder to check your work after you have completed the challenge.