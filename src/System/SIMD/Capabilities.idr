module System.SIMD.Capabilities

import public System.SIMD.Types
import System.SIMD.Prim

%default total

||| Returns the backend with which the underlying native SIMD
||| library was compiled.
|||
||| This does not necessarily indicate that native SIMD instructions
||| are available on the host processor.
|||
export
backend : IO Backend
backend = do
  b <- primIO prim__backend
  pure $ case b of
    0 => Scalar
    1 => SIMDe
    x => Unknown x

||| Returns the ABI version of the underlying native SIMD library.
|||
||| This can be used to determine compatibility between the Idris
||| bindings and the loaded shared library.
|||
export
abiVersion : IO Bits32
abiVersion = primIO prim__abiVersion
