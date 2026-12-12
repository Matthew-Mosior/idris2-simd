module System.SIMD.Prim

import System.FFI

%default total

||| Adds two arrays of unsigned 32-bit integers element-wise,
||| storing the results in the destination array.
|||
||| Arithmetic wraps modulo 2^32.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_add_u32, simd-idris"
prim__addU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Subtracts the elements of the second array from those of the
||| first, storing the unsigned 32-bit results in the destination
||| array.
|||
||| Arithmetic wraps modulo 2^32.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_sub_u32, simd-idris"
prim__subU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Adds two arrays of unsigned 8-bit integers element-wise,
||| storing the results in the destination array.
|||
||| Arithmetic wraps modulo 2^8.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_add_u8, simd-idris"
prim__addU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Subtracts the elements of the second array from those of the
||| first, storing the unsigned 8-bit results in the destination
||| array.
|||
||| Arithmetic wraps modulo 2^8.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_sub_u8, simd-idris"
prim__subU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Computes the element-wise bitwise AND of two arrays of unsigned
||| 8-bit integers, storing the results in the destination array.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_and_u8, simd-idris"
prim__andU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Computes the element-wise bitwise OR of two arrays of unsigned
||| 8-bit integers, storing the results in the destination array.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_or_u8, simd-idris"
prim__orU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Computes the element-wise bitwise XOR of two arrays of unsigned
||| 8-bit integers, storing the results in the destination array.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_xor_u8, simd-idris"
prim__xorU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Compares two arrays of unsigned 8-bit integers for element-wise
||| equality, storing the resulting masks in the destination array.
|||
||| Equal elements produce an all-bits-set mask (255), while unequal
||| elements produce a zero mask.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_eq_u8, simd-idris"
prim__eqU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Compares two arrays of unsigned 32-bit integers for element-wise
||| equality, storing the resulting masks in the destination array.
|||
||| Equal elements produce an all-bits-set mask (4294967295), while
||| unequal elements produce a zero mask.
|||
||| Arguments are the destination pointer, the two source pointers,
||| and the number of elements to process.
|||
export
%foreign "C:simd_eq_u32, simd-idris"
prim__eqU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> PrimIO ()

||| Computes the sum of an array of unsigned 32-bit integers using
||| an unsigned 64-bit accumulator.
|||
||| Arithmetic wraps modulo 2^64. An empty array produces zero.
|||
||| Arguments are the source pointer and the number of elements to
||| process.
|||
export
%foreign "C:simd_sum_u32, simd-idris"
prim__sumU32 : AnyPtr -> Bits64 -> PrimIO Bits64

||| Searches an array of bytes for the first occurrence of a given
||| byte.
|||
||| Returns the zero-based index of the first matching byte, or the
||| length of the array if no matching byte is found.
|||
||| Arguments are the source pointer, the number of bytes to search,
||| and the byte to search for.
|||
export
%foreign "C:simd_find_byte, simd-idris"
prim__findByte : AnyPtr -> Bits64 -> Bits8 -> PrimIO Bits64

||| Counts the occurrences of a given byte in an array of bytes.
|||
||| Returns zero if no matching bytes are found or if the array is
||| empty.
|||
||| Arguments are the source pointer, the number of bytes to search,
||| and the byte to count.
|||
export
%foreign "C:simd_count_byte, simd-idris"
prim__countByte : AnyPtr -> Bits64 -> Bits8 -> PrimIO Bits64

||| Returns the numeric identifier of the backend with which the
||| underlying native SIMD library was compiled.
|||
||| A value of zero indicates the scalar backend, while a value of
||| one indicates the SIMDe backend.
|||
export
%foreign "C:simd_backend, simd-idris"
prim__backend : PrimIO Bits8

||| Returns the ABI version of the underlying native SIMD library.
|||
export
%foreign "C:simd_abi_version, simd-idris"
prim__abiVersion : PrimIO Bits32
