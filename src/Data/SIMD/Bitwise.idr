module Data.SIMD.Bitwise

import Data.C.Array
import System.SIMD.Prim
import System.SIMD.Types

%default total

||| Computes the element-wise bitwise AND of two C arrays of
||| unsigned 8-bit integers, storing the results in the destination
||| array.
|||
||| A bit in a destination element is set if and only if the
||| corresponding bits in both source elements are set.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place bitwise AND. Partially overlapping
||| arrays are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
andU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
andU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__andU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Computes the element-wise bitwise OR of two C arrays of
||| unsigned 8-bit integers, storing the results in the destination
||| array.
|||
||| A bit in a destination element is set if and only if at least
||| one of the corresponding bits in the source elements is set.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place bitwise OR. Partially overlapping
||| arrays are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
orU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
orU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__orU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Computes the element-wise bitwise XOR of two C arrays of
||| unsigned 8-bit integers, storing the results in the destination
||| array.
|||
||| A bit in a destination element is set if and only if the
||| corresponding bits in the source elements differ.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place bitwise XOR. Partially overlapping
||| arrays are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
xorU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
xorU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__xorU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t
