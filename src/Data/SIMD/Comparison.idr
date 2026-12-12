module Data.SIMD.Comparison

import Data.C.Array
import System.SIMD.Prim
import System.SIMD.Types

%default total

||| Compares two C arrays of unsigned 8-bit integers for element-wise
||| equality, storing the resulting masks in the destination array.
|||
||| Equal elements produce an all-bits-set mask (255), while unequal
||| elements produce a zero mask.
|||
||| The resulting masks can be used directly in subsequent bitwise
||| operations without converting them to Boolean values.
|||
||| This operation compares every pair of corresponding elements.
||| It does not terminate early upon encountering unequal elements
||| and does not determine equality of the arrays as a whole.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place comparison. Partially overlapping arrays
||| are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
eqU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
eqU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__eqU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Compares two C arrays of unsigned 32-bit integers for
||| element-wise equality, storing the resulting masks in the
||| destination array.
|||
||| Equal elements produce an all-bits-set mask (4294967295), while
||| unequal elements produce a zero mask.
|||
||| The resulting masks can be used directly in subsequent bitwise
||| operations without converting them to Boolean values.
|||
||| This operation compares every pair of corresponding elements.
||| It does not terminate early upon encountering unequal elements
||| and does not determine equality of the arrays as a whole.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place comparison. Partially overlapping arrays
||| are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
eqU32 : {n : Nat}
  -> CArray s n Bits32 -> CArray s n Bits32 -> CArray s n Bits32
  -> F1 s (Either SIMDError ())
eqU32 dst lhs rhs t =
  case checkedCount 4 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__eqU32 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t
