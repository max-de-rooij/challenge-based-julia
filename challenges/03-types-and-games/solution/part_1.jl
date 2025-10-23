abstract type Shape end

struct Rectangle <: Shape
    width::Float64
    height::Float64
end

Square(height) = Rectangle(height, height)

function area(r::Rectangle)
    return r.width * r.height
end

function perimeter(r::Rectangle)
    return 2 * (r.width + r.height)
end

struct Circle <: Shape
    radius::Float64
end

function area(c::Circle)
    return π * c.radius^2
end

function perimeter(c::Circle)
    return 2 * π * c.radius
end

struct Triangle <: Shape
    a::Float64
    b::Float64
    c::Float64
end

function area(t::Triangle)
    s = (t.a + t.b + t.c) / 2
    return sqrt(s * (s - t.a) * (s - t.b) * (s - t.c))
end

function perimeter(t::Triangle)
    return t.a + t.b + t.c
end

