module CommonWorldInvalidationsSparseArraysExt

import CommonWorldInvalidations
using SparseArrays: AbstractSparseVector
import SparseArrays

struct SVDespec1 <: AbstractSparseVector{UInt8, UInt8} end
struct SVDespec2 <: AbstractSparseVector{UInt8, UInt8} end
struct SVDespec3 <: AbstractSparseVector{UInt8, UInt8} end
struct SVDespec4 <: AbstractSparseVector{UInt8, UInt8} end

Base.size(::SVDespec1) = (1,)
Base.size(::SVDespec2) = (2,)
Base.size(::SVDespec3) = (3,)
Base.size(::SVDespec4) = (4,)

SparseArrays.nonzeroinds(::SVDespec1) = CommonWorldInvalidations.VDespec1()
SparseArrays.nonzeroinds(::SVDespec2) = CommonWorldInvalidations.VDespec2()
SparseArrays.nonzeroinds(::SVDespec3) = CommonWorldInvalidations.VDespec3()
SparseArrays.nonzeroinds(::SVDespec4) = CommonWorldInvalidations.VDespec4()

SparseArrays.nonzeros(::SVDespec1) = CommonWorldInvalidations.VDespec1()
SparseArrays.nonzeros(::SVDespec2) = CommonWorldInvalidations.VDespec2()
SparseArrays.nonzeros(::SVDespec3) = CommonWorldInvalidations.VDespec3()
SparseArrays.nonzeros(::SVDespec4) = CommonWorldInvalidations.VDespec4()

end
