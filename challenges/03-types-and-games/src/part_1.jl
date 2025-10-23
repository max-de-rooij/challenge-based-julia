abstract type Shape end

struct Rectangle <: Shape
    width::Float64
    height::Float64
end

Square(height) = Rectangle(height, height)



