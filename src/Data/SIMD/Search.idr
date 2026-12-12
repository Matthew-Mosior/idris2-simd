module Data.SIMD.Search

import Data.C.Array
import System.SIMD.Prim
import System.SIMD.Types

%default total

||| Searches a C array of bytes for the first occurrence of a given
||| byte.
|||
||| Returns `Just` the zero-based index of the first matching byte,
||| or `Nothing` if no matching byte is found.
|||
||| Returns `LengthOverflow` if the byte length of the array exceeds
||| the supported limit.
|||
||| This operation runs in O(n) time in the worst case and uses
||| O(1) auxiliary space. The search terminates as soon as a
||| matching byte is found.
|||
||| The contents of the source array are not modified.
|||
export
findByte : {n : Nat} -> CArray s n Bits8 -> Bits8 -> F1 s (Either SIMDError (Maybe Nat))
findByte arr needle t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let v # t := ffi (prim__findByte (unsafeUnwrap arr) k needle) t
       in Right (if v == k then Nothing else Just (cast v)) # t

||| Counts the occurrences of a given byte in a C array of bytes.
|||
||| Returns zero if no matching bytes are found or if the array is
||| empty.
|||
||| Returns `LengthOverflow` if the byte length of the array exceeds
||| the supported limit.
|||
||| This operation runs in O(n) time and uses O(1) auxiliary space.
||| The contents of the source array are not modified.
|||
export
countByte : {n : Nat} -> CArray s n Bits8 -> Bits8 -> F1 s (Either SIMDError (Bits64))
countByte arr needle t =
  case checkedCount 1 n of
    Nothing => Left LengthOverflow # t
    Just k =>
      let v # t := ffi (prim__countByte (unsafeUnwrap arr) k needle) t
       in Right v # t
