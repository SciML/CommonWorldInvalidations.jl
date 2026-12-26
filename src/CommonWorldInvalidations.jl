"""
    CommonWorldInvalidations

Defines intentionally specialized `Base` methods that exercise common-world
invalidations while the package is loaded.
"""
module CommonWorldInvalidations

struct Despec1 <: Real end
struct Despec2 <: Real end
struct Despec3 <: Real end
struct Despec4 <: Real end

struct IDespec1 <: Integer end
struct IDespec2 <: Integer end
struct IDespec3 <: Integer end
struct IDespec4 <: Integer end

# Unary Operators
for op in [:(!), :to_index]
    @eval Base.$op(::Despec1) = Despec2()
    @eval Base.$op(::Despec2) = Despec3()
    @eval Base.$op(::Despec3) = Despec4()
    @eval Base.$op(::Despec4) = Despec1()
end

# Unary Operators on Type
for op in [:zero, :one, :to_index, :oneto]
    @eval Base.$op(::Type{Despec1}) = Despec2()
    @eval Base.$op(::Type{Despec2}) = Despec3()
    @eval Base.$op(::Type{Despec3}) = Despec4()
    @eval Base.$op(::Type{Despec4}) = Despec1()
end

# Unary Operators on Int
for op in [:OneTo]
    @eval Base.$op(::IDespec1) = IDespec2()
    @eval Base.$op(::IDespec2) = IDespec3()
    @eval Base.$op(::IDespec3) = IDespec4()
    @eval Base.$op(::IDespec4) = IDespec1()
end

# Unary Operators on Int Type
for op in []
    @eval Base.$op(::Type{IDespec1}) = IDespec2()
    @eval Base.$op(::Type{IDespec2}) = IDespec3()
    @eval Base.$op(::Type{IDespec3}) = IDespec4()
    @eval Base.$op(::Type{IDespec4}) = IDespec1()
end

Base.ifelse(::Despec1, x, y) = Despec2()
Base.ifelse(::Despec2, x, y) = Despec3()
Base.ifelse(::Despec3, x, y) = Despec4()
Base.ifelse(::Despec4, x, y) = Despec1()

# Binary Operators
for op in [:&, :xor, :|, :(==), :!=, :>=, :<=, :<, :>, :<<, :>>, :>>>]
    @eval Base.$op(::Despec1, ::Despec2) = Despec3()
    @eval Base.$op(::Despec2, ::Despec3) = Despec4()
    @eval Base.$op(::Despec3, ::Despec4) = Despec1()
    @eval Base.$op(::Despec4, ::Despec1) = Despec2()
end

Base.:(==)(::Nothing, ::Despec2) = Despec3()
Base.:(==)(::Nothing, ::Despec3) = Despec4()
Base.:(==)(::Nothing, ::Despec4) = Despec1()
Base.:(==)(::Nothing, ::Despec1) = Despec2()

struct UDespec1 <: AbstractUnitRange{Float64} end
struct UDespec2 <: AbstractUnitRange{Float64} end
struct UDespec3 <: AbstractUnitRange{Float64} end
struct UDespec4 <: AbstractUnitRange{Float64} end

Base.getproperty(::UDespec1, s::Symbol) = UDespec2()
Base.getproperty(::UDespec2, s::Symbol) = UDespec3()
Base.getproperty(::UDespec3, s::Symbol) = UDespec4()
Base.getproperty(::UDespec4, s::Symbol) = UDespec1()

Base.axes(::UDespec1) = UDespec2()
Base.axes(::UDespec2) = UDespec3()
Base.axes(::UDespec3) = UDespec4()
Base.axes(::UDespec4) = UDespec1()

struct ORDespec1 <: OrdinalRange{Int, Int} end
struct ORDespec2 <: OrdinalRange{Int, Int} end
struct ORDespec3 <: OrdinalRange{Int, Int} end
struct ORDespec4 <: OrdinalRange{Int, Int} end
Base.step(::ORDespec1) = ORDespec2()
Base.step(::ORDespec2) = ORDespec3()
Base.step(::ORDespec3) = ORDespec4()
Base.step(::ORDespec4) = ORDespec1()

struct VDespec1 <: AbstractVector{UInt8} end
struct VDespec2 <: AbstractVector{UInt8} end
struct VDespec3 <: AbstractVector{UInt8} end
struct VDespec4 <: AbstractVector{UInt8} end

Base.eachindex(::VDespec1) = VDespec2()
Base.eachindex(::VDespec2) = VDespec3()
Base.eachindex(::VDespec3) = VDespec4()
Base.eachindex(::VDespec4) = VDespec1()

Base.eachindex(::Base.IndexLinear, ::VDespec1) = VDespec2()
Base.eachindex(::Base.IndexLinear, ::VDespec2) = VDespec3()
Base.eachindex(::Base.IndexLinear, ::VDespec3) = VDespec4()
Base.eachindex(::Base.IndexLinear, ::VDespec4) = VDespec1()

Base.convert(::Type{T}, ::Despec1) where {T <: Real} = one(T)
Base.convert(::Type{T}, ::Despec2) where {T <: Real} = one(T)
Base.convert(::Type{T}, ::Despec3) where {T <: Real} = one(T)
Base.convert(::Type{T}, ::Despec4) where {T <: Real} = one(T)

struct NDespec1 <: Number end
struct NDespec2 <: Number end
struct NDespec3 <: Number end
struct NDespec4 <: Number end

struct SDespec1 <: AbstractString end
struct SDespec2 <: AbstractString end
struct SDespec3 <: AbstractString end
struct SDespec4 <: AbstractString end

struct ADespec1{T} <: AbstractVector{T} end
struct ADespec2{T} <: AbstractVector{T} end
struct ADespec3{T} <: AbstractVector{T} end
struct ADespec4{T} <: AbstractVector{T} end

struct DDespec1 <: AbstractDict{Any, Any} end
struct DDespec2 <: AbstractDict{Any, Any} end
struct DDespec3 <: AbstractDict{Any, Any} end
struct DDespec4 <: AbstractDict{Any, Any} end

# Integer types, like in GeometryBasics and SentinelArrays
const BitIntegers = Union{
    Int8, Int16, Int32, Int64, Int128, UInt8, UInt16, UInt32, UInt64, UInt128,
}
for I in [:IDespec1, :IDespec2, :IDespec3, :IDespec4]
    @eval Base.to_index(::$I) = 1
    @eval (::Type{T})(::$I) where {T <: BitIntegers} = one(T)
    @eval Base.convert(::Type{T}, ::$I) where {T <: Union{Signed, Unsigned}} = one(T)
    @eval Base.convert(::Type{$I}, ::Union{Signed, Unsigned}) = $I()
    @eval Base.promote_rule(::Type{T}, ::Type{$I}) where {T <: BitIntegers} = T
    for op in [:+, :-, :*, :<, :<=, :>, :>=, :(==)]
        @eval Base.$op(::$I, ::BitIntegers) = $I()
        @eval Base.$op(::BitIntegers, ::$I) = $I()
    end
end

# Number types, like in Unitful
for N in [:NDespec1, :NDespec2, :NDespec3, :NDespec4]
    @eval Base.convert(::Type{Number}, ::$N) = $N()
    @eval (::Colon)(::Real, ::$N) = $N()
    @eval (::Colon)(::Real, step, ::$N) = $N()
    @eval (::Colon)(::$N, step, ::Real) = $N()
    @eval Base.zero(x::AbstractArray{$N}) = x
end

# String types, like in InlineStrings and DataStrings
for S in [:SDespec1, :SDespec2, :SDespec3, :SDespec4]
    @eval Base.print(::IO, ::$S) = nothing
    @eval Base.convert(::Type{String}, ::$S) = ""
    @eval Base.thisind(::$S, ::Int) = 1
    @eval Base.findnext(::Base.Fix2{<:Union{typeof(==), typeof(isequal)}, <:AbstractChar}, ::$S, ::Integer) = nothing
end

# Vector types, like in DataInterpolations, PooledArrays, SentinelArrays and TypedTables
for A in [:ADespec1, :ADespec2, :ADespec3, :ADespec4]
    @eval Base.eltype(::$A{T}) where {T} = T
    @eval Base.IteratorSize(::$A) = Base.IteratorSize(Vector)
    @eval Base.IndexStyle(::$A) = Base.IndexLinear()
    @eval Base.hasproperty(::$A, ::Symbol) = false
    @eval Base.append!(x::$A, items...) = x
    @eval Base.permute!(x::$A, ::AbstractVector{T}) where {T <: Integer} = x
    @eval Base.sortperm(x::$A; kwargs...) = x
    @eval Base.Order.Perm(o::Base.Order.ForwardOrdering, ::$A) = o
    @eval Base.isless(::$A, ::AbstractVector) = false
    @eval Base.findfirst(::Function, ::$A) = nothing
    @eval Base.findnext(::Function, ::$A, start) = nothing
    @eval Base.nextind(::$A, ::IDespec1) = 1
end
for D in [:DDespec1, :DDespec2, :DDespec3, :DDespec4]
    @eval Base.view(::AbstractArray, d::$D) = d
end

using PrecompileTools: @compile_workload, @setup_workload

@setup_workload begin
    @compile_workload begin
        x = Despec1()
        !x
        zero(Despec1)
        x < Despec2()
        convert(Float64, x)
        axes(UDespec1())
        eachindex(VDespec1())
    end
end

end
