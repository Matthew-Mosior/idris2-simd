module Main

import Data.C.Array
import Data.C.Deref
import Data.C.SizeOf
import Data.SIMD
import System

%default total

check : Bool
check = run1 $ \t =>
  let a # t := Data.C.Array.calloc1 Bits32 4 t
      b # t := Data.C.Array.calloc1 Bits32 4 t
      d # t := Data.C.Array.calloc1 Bits32 4 t
      () # t := Data.C.Array.set a FZ 4294967295 t
      () # t := Data.C.Array.set b FZ 2 t
      res # t := addU32 d a b t
      v # t := Data.C.Array.get d FZ t
      () # t := Data.C.Array.free1 a t
      () # t := Data.C.Array.free1 b t
      () # t := Data.C.Array.free1 d t
   in (case res of Right () => v == 1; Left _ => False) # t

main : IO ()
main = if check then pure () else exitFailure
