module Main

import Data.C.Array
import Data.C.Deref
import Data.C.SizeOf
import Data.SIMD
import Profile
import System

%default total

--------------------------------------------------------------------------------
--          Types
--------------------------------------------------------------------------------

data Implementation = ScalarArray | BulkSIMD

record Buffers (n : Nat) where
  constructor MkBuffers
  lhs : CArray World n Bits32
  rhs : CArray World n Bits32
  dst : CArray World n Bits32

--------------------------------------------------------------------------------
--          Array Views
--------------------------------------------------------------------------------

||| Creates a non-owning view of a single array element.
|||
||| The caller must guarantee that the index is within bounds
||| and that the underlying array remains allocated.
%inline
view : CArray s n Bits32 -> Bits32 -> CArray s 1 Bits32
view arr i =
  unsafeWrap $ prim__inc_ptr (unsafeUnwrap arr) i 4

--------------------------------------------------------------------------------
--          Initialization
--------------------------------------------------------------------------------

||| Initializes the input arrays with non-zero values.
initialize : Nat
          -> Bits32
          -> CArray s n Bits32
          -> CArray s n Bits32
          -> F1' s
initialize Z     _ a b t = () # t
initialize (S k) i a b t =
  let () # t := Data.C.Array.set (view a i) FZ i t
      () # t := Data.C.Array.set (view b i) FZ (i + 1) t
   in initialize k (i + 1) a b t

--------------------------------------------------------------------------------
--          Allocation
--------------------------------------------------------------------------------

||| Allocates and initializes the profiling environment.
allocate : (n : Nat) -> IO (Buffers n)
allocate n =
  runIO $ \t =>
    let a  # t := Data.C.Array.calloc1 Bits32 n t
        b  # t := Data.C.Array.calloc1 Bits32 n t
        d  # t := Data.C.Array.calloc1 Bits32 n t
        () # t := initialize n 0 a b t
     in MkBuffers a b d # t

||| Releases the profiling environment.
release : Buffers n -> IO ()
release (MkBuffers a b d) =
  runIO $ \t =>
    let () # t := Data.C.Array.free1 a t
        () # t := Data.C.Array.free1 b t
     in Data.C.Array.free1 d t

--------------------------------------------------------------------------------
--          CArray
--------------------------------------------------------------------------------

||| Adds two arrays element by element using cptr.
addCArray : Nat
         -> Bits32
         -> CArray s n Bits32
         -> CArray s n Bits32
         -> CArray s n Bits32
         -> F1' s
addCArray Z     _ d a b t = () # t
addCArray (S k) i d a b t =
  let x  # t := Data.C.Array.get (view a i) FZ t
      y  # t := Data.C.Array.get (view b i) FZ t
      () # t := Data.C.Array.set (view d i) FZ (x + y) t
   in addCArray k (i + 1) d a b t

--------------------------------------------------------------------------------
--          Operations
--------------------------------------------------------------------------------

||| Executes one complete array addition.
runOnce : {n : Nat}
       -> Implementation
       -> Buffers n
       -> IO (Either String ())
runOnce ScalarArray (MkBuffers a b d) =
  runIO $ \t =>
    let () # t := addCArray n 0 d a b t
     in Right () # t

runOnce BulkSIMD (MkBuffers a b d) =
  runIO $ \t =>
    case addU32 d a b t of
      Left  _  # t => Left "SIMD addition failed" # t
      Right () # t => Right () # t

--------------------------------------------------------------------------------
--          Verification
--------------------------------------------------------------------------------

||| Verifies every element against its expected value.
verify : Nat
      -> Bits32
      -> CArray s n Bits32
      -> F1 s Bool
verify Z     _ arr t = True # t
verify (S k) i arr t =
  let x # t := Data.C.Array.get (view arr i) FZ t
   in if x == i + (i + 1)
         then verify k (i + 1) arr t
         else False # t

||| Verifies an implementation independently of profiling.
check : (n : Nat) -> Implementation -> IO Bool
check n impl = do
  buffers <- allocate n
  result  <- runOnce impl buffers
  valid   <- runIO $ verify n 0 buffers.dst

  release buffers

  case result of
    Left  _  => pure False
    Right () => pure valid

||| Verifies both implementations at the given array size.
checkSize : Nat -> IO ()
checkSize n = do
  scalarValid <- check n ScalarArray
  simdValid   <- check n BulkSIMD

  if scalarValid && simdValid
     then pure ()
     else do
       putStrLn ("Verification failed: " ++ show n)
       exitFailure

--------------------------------------------------------------------------------
--          Benchmarkable
--------------------------------------------------------------------------------

||| Creates a benchmark with allocation and cleanup outside
||| the measured portion of the computation.
benchmark : Implementation -> (n : Nat) -> Benchmarkable String
benchmark impl n =
  MkBenchmarkable
    { allocEnv      = \_ => allocate n
    , cleanEnv      = \_, buffers => release buffers
    , runRepeatedly = \buffers, reps =>
                         repeatedly reps (runOnce impl buffers)
    , cpuOnly       = False
    }

--------------------------------------------------------------------------------
--          Benchmarks
--------------------------------------------------------------------------------

||| Array lengths used by the profiling application.
sizes : List Nat
sizes =
  [ 16
  , 32
  , 64
  , 128
  , 256
  , 512
  , 1024
  , 2048
  , 4096
  , 8192
  , 16384
  , 65536
  , 262144
  , 1048576
  ]

||| Constructs benchmarks for a particular array length.
benchSize : Nat -> Benchmark String
benchSize n =
  Group (show n)
    [ Single "CArray" (benchmark ScalarArray n)
    , Single "SIMD"   (benchmark BulkSIMD n)
    ]

||| All SIMD benchmarks.
bench : Benchmark String
bench =
  Group "SIMD"
    [ Group "Arithmetic"
        [ Group "addU32" (map benchSize sizes)
        ]
    ]

--------------------------------------------------------------------------------
--          Main
--------------------------------------------------------------------------------

main : IO ()
main = do
  mode <- backend
  putStrLn ("Backend: " ++ show mode)
  traverse_ checkSize sizes
  putStrLn "Verification: PASSED"
  putStrLn ""
  runDefault (const True) Table id bench
