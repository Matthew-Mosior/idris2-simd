module Data.SIMD.Reduction

import Data.C.Array
import System.SIMD.Prim
import System.SIMD.Types

%default total

||| Computes the sum of a C array of unsigned 32-bit integers using
||| an unsigned 64-bit accumulator.
|||
||| All elements are widened to 64 bits before accumulation,
||| preventing overflow at the width of the source elements.
|||
||| An empty array produces zero.
|||
||| Returns `LengthOverflow` if the byte length of the array exceeds
||| the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| The contents of the source array are not modified.
|||
export
sumU32 : {n : Nat} -> CArray s n Bits32 -> F1 s (Either SIMDError (Bits64))
sumU32 arr t =
  case checkedCount 4 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let v # t := ffi (prim__sumU32 (unsafeUnwrap arr) k) t
       in Right v # t
