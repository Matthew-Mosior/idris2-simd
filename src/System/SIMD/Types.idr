module System.SIMD.Types

%default total

||| Errors that may occur when performing dependently typed SIMD
||| operations.
|||
public export
data SIMDError : Type where
  ||| The size of an array exceeds the supported byte-length limit.
  LengthOverflow : SIMDError

public export
Show SIMDError where
  show LengthOverflow = "Array exceeds supported byte count"

||| The backend with which the underlying native SIMD library was
||| compiled.
|||
||| This describes the compile-time backend selection rather than
||| the SIMD instruction sets available on the host processor.
|||
public export
data Backend : Type where
  ||| Operations are implemented using ordinary C loops without
  ||| explicit SIMD intrinsics.
  |||
  ||| The C compiler may still automatically vectorize operations.
  Scalar : Backend
  ||| Operations are implemented using portable SIMD intrinsics
  ||| provided by SIMDe.
  |||
  ||| Native instructions are used where supported, with portable
  ||| implementations available as fallbacks.
  SIMDe : Backend
  ||| An unrecognized backend identifier returned by the underlying
  ||| native SIMD library.
  Unknown : Bits8 -> Backend

public export
Show Backend where
  show Scalar = "scalar"
  show SIMDe = "simde"
  show (Unknown n) = "unknown (" ++ show n ++ ")"

||| cptr currently uses 32-bit byte sizes for allocation. Check before
||| narrowing. This does not validate the provenance of an existing array.
|||
export
checkedCount : Nat -> Nat -> Maybe Bits64
checkedCount bytes n =
  if bytes * n <= 4294967295 then Just (cast n) else Nothing
