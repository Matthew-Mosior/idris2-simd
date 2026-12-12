module Data.SIMD.Arithmetic

import Data.C.Array
import System.SIMD.Prim
import System.SIMD.Types

%default total

||| Adds two C arrays of unsigned 32-bit integers element-wise,
||| storing the results in the destination array.
|||
||| Arithmetic wraps modulo 2^32. Overflow does not result in
||| an error or saturation.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place addition. Partially overlapping arrays
||| are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
addU32 : {n : Nat}
  -> CArray s n Bits32 -> CArray s n Bits32 -> CArray s n Bits32
  -> F1 s (Either SIMDError ())
addU32 dst lhs rhs t =
  case checkedCount 4 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__addU32 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Subtracts the elements of the second C array from those of the
||| first, storing the unsigned 32-bit results in the destination
||| array.
|||
||| Arithmetic wraps modulo 2^32. Underflow does not result in
||| an error or saturation.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place subtraction. Partially overlapping
||| arrays are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
subU32 : {n : Nat}
  -> CArray s n Bits32 -> CArray s n Bits32 -> CArray s n Bits32
  -> F1 s (Either SIMDError ())
subU32 dst lhs rhs t =
  case checkedCount 4 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__subU32 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Adds two C arrays of unsigned 8-bit integers element-wise,
||| storing the results in the destination array.
|||
||| Arithmetic wraps modulo 2^8. Overflow does not result in
||| an error or saturation.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place addition. Partially overlapping arrays
||| are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
addU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
addU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__addU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t

||| Subtracts the elements of the second C array from those of the
||| first, storing the unsigned 8-bit results in the destination
||| array.
|||
||| Arithmetic wraps modulo 2^8. Underflow does not result in
||| an error or saturation.
|||
||| All three arrays must have the same length and belong to the
||| same state region, as enforced by their types.
|||
||| The destination array may exactly alias either source array,
||| allowing for in-place subtraction. Partially overlapping
||| arrays are not supported.
|||
||| Returns `LengthOverflow` if the byte length of the arrays
||| exceeds the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| No additional arrays are allocated.
|||
export
subU8 : {n : Nat}
  -> CArray s n Bits8 -> CArray s n Bits8 -> CArray s n Bits8
  -> F1 s (Either SIMDError ())
subU8 dst lhs rhs t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let () # t := ffi (prim__subU8 (unsafeUnwrap dst)
                          (unsafeUnwrap lhs) (unsafeUnwrap rhs) k) t
       in Right () # t
