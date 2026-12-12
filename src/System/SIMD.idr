module System.SIMD

import System.FFI
import public System.SIMD.Types
import System.SIMD.Prim

%default total

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
addU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
addU32 d a b n = primIO (prim__addU32 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
subU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
subU32 d a b n = primIO (prim__subU32 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
addU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
addU8 d a b n = primIO (prim__addU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
subU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
subU8 d a b n = primIO (prim__subU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
andU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
andU8 d a b n = primIO (prim__andU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
orU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
orU8 d a b n = primIO (prim__orU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
xorU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
xorU8 d a b n = primIO (prim__xorU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
eqU8 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
eqU8 d a b n = primIO (prim__eqU8 d a b n)

||| Raw pointers: caller guarantees bounds, lifetime and aliasing.
export
eqU32 : AnyPtr -> AnyPtr -> AnyPtr -> Bits64 -> IO ()
eqU32 d a b n = primIO (prim__eqU32 d a b n)

||| Computes the sum of an array of unsigned 32-bit integers using
||| an unsigned 64-bit accumulator.
|||
||| Arithmetic wraps modulo 2^64. An empty array produces zero.
|||
||| The caller must ensure that the pointer references a valid
||| array containing at least the supplied number of elements.
|||
export
sumU32 : AnyPtr -> Bits64 -> IO Bits64
sumU32 a n = primIO (prim__sumU32 a n)

||| Searches an array of bytes for the first occurrence of a given
||| byte.
|||
||| Returns the zero-based index of the first matching byte, or the
||| supplied array length if no matching byte is found.
|||
||| The caller must ensure that the pointer references a valid
||| array containing at least the supplied number of bytes.
|||
export
findByte : AnyPtr -> Bits64 -> Bits8 -> IO Bits64
findByte a n v = primIO (prim__findByte a n v)

||| Counts the occurrences of a given byte in an array of bytes.
|||
||| Returns zero if no matching bytes are found or if the array is
||| empty.
|||
||| The caller must ensure that the pointer references a valid
||| array containing at least the supplied number of bytes.
|||
export
countByte : AnyPtr -> Bits64 -> Bits8 -> IO Bits64
countByte a n v = primIO (prim__countByte a n v)
