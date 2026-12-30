using CommonWorldInvalidations
using Test

# Methods a package may define for its own types without an ambiguity with Base
module StandIn
    struct MyArray{T, N} <: AbstractArray{T, N} end
    Base.view(x::MyArray, idx...) = x

    struct MyVector{T} <: AbstractVector{T} end
    Base.isless(::AbstractVector, ::MyVector) = true

    struct MyPermutation <: AbstractVector{Int} end
    Base.permute!(x::AbstractVector, ::MyPermutation) = x

    struct MySigned <: Signed end
    Base.convert(::Type{MySigned}, ::Integer) = MySigned()

    struct MyUnsigned <: Unsigned end
    Base.convert(::Type{T}, ::MyUnsigned) where {T <: Integer} = one(T)
    Base.convert(::Type{MyUnsigned}, x::MyUnsigned) = x
    Base.convert(::Type{MySigned}, ::MyUnsigned) = MySigned()
end

@testset "No ambiguities with methods of packages" begin
    @test Test.detect_ambiguities(StandIn, CommonWorldInvalidations) == []
end
