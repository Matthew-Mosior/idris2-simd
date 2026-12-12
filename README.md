# idris2-simd

Portable bulk SIMD operations for Idris2, backed by
[SIMDe](https://github.com/simd-everywhere/simde) and a scalar fallback.
The library works directly with foreign arrays from
[idris2-cptr](https://github.com/stefan-hoeck/idris2-cptr), using linear
state tokens to sequence operations without copying the input buffers.

## Features

- Portable 128-bit SIMD kernels with scalar tail handling.
- Equal-length, element-typed arrays in the high-level API.
- One foreign call per bulk operation.
- Modular unsigned arithmetic, bitwise operations and equality masks.
- Widened summation, first-byte search and byte counting.
- Scalar reference backend, C correctness tests and benchmark programs.
- Compile-time backend selection and ABI version reporting.

## Architecture

```mermaid
flowchart TD
    A[Data.SIMD] --> B[Typed CArray operations]
    B --> C[System.SIMD.Prim]
    D[System.SIMD raw IO API] --> C
    C --> E[simd-idris C library]
    E --> F[SIMDe kernels]
    E --> G[Scalar fallback]
    H[System.SIMD.Capabilities] --> C
```

## Building

Requirements: Idris2 with Chez, pack, a C11 compiler, GNU make, and SIMDe
headers (unless building the scalar backend). Linux and macOS are the
initial build targets. Install SIMDe with `apt install libsimde-dev` on
Debian/Ubuntu or `brew install simde` on macOS, or place an upstream SIMDe
checkout on the include path.

```sh
make -C support test-c
make -C support install
pack build simd
pack test simd
```

For a nonstandard header location, set `CPATH` to the directory containing
`simde/`. The pack collection must contain compatible `cptr` and `ref1`
packages. No collection is pinned in this initial release.

To build without SIMDe:

```sh
make -C support BACKEND=scalar test-c
BACKEND=scalar pack build simd
BACKEND=scalar pack test simd
```

The native sources and Makefile reside in `support/`. Run the commands
above from the repository root. The package hooks install the shared library in `lib/`, following the
cptr packaging convention. If the loader cannot find the library when
running directly, add the absolute `lib` directory to `LD_LIBRARY_PATH`
(Linux) or `DYLD_LIBRARY_PATH` (macOS). Pack-managed library staging and
Idris compilation have not yet been verified in this environment.

## API

| Module | Operations |
| --- | --- |
| `Data.SIMD.Arithmetic` | `addU8`, `subU8`, `addU32`, `subU32` |
| `Data.SIMD.Bitwise` | `andU8`, `orU8`, `xorU8` |
| `Data.SIMD.Comparison` | `eqU8`, `eqU32` |
| `Data.SIMD.Reduction` | `sumU32` |
| `Data.SIMD.Search` | `findByte`, `countByte` |
| `System.SIMD` | Raw pointer operations in IO |
| `System.SIMD.Capabilities` | `backend`, `abiVersion` |
| `System.SIMD.Types` | `SIMDError`, `Backend`, `checkedCount` |

Import `Data.SIMD` for the high-level operations.

For example:

```idris
import Data.C.Array
import Data.SIMD

addArrays : {n : Nat}
  -> CArray s n Bits32 -> CArray s n Bits32 -> CArray s n Bits32
  -> F1 s (Either SIMDError ())
addArrays = addU32
```

The destination is the first argument. The arrays have identical lengths
and element types. The operation returns `Left LengthOverflow` without
performing an FFI call if the byte count exceeds the current cptr
32-bit allocation limit. Search returns `Right Nothing` if no match is
found, or `Right (Just index)` using zero-based indexing. The raw C API
uses the element count as its not-found sentinel.

### Semantics and safety

Unsigned addition and subtraction wrap modulo the element width.
Equality writes all-one lanes for equal elements and zero otherwise.
`sumU32` widens into 64 bits, with modular 64-bit semantics for raw calls.
The typed layer's length bound prevents overflow of this widened sum.
Empty arrays are permitted and are not dereferenced.

Arrays are borrowed, as this library does not allocate, free, or retain
foreign storage.

The caller must ensure valid allocation, initialization,
proper element alignment, and lifetime. Exact destination/source aliasing
is allowed, partially overlapping buffers are not supported. State tokens
sequence operations but do not themselves enforce unique pointer ownership
or prevent concurrent access from other threads.

Do not use these kernels on freed, forged, or concurrently mutated arrays.
The typed wrappers do not validate pointer provenance or detect overlap.

### Backend selection

The initial backend uses SIMDe SSE2-style 128-bit operations, which can
map to native x86 SSE2, ARM NEON or portable implementations. `backend`
reports the compiled implementation, not the CPU's available ISA features.
Runtime AVX2/AVX-512 dispatch is intentionally deferred, `dispatch.c`
currently reports the build selection. Avoid building with `-march=native`
when distributing binaries for machines with different CPU capabilities.

## Testing and profiling

```sh
make -C support BACKEND=scalar test-c
make -C support BACKEND=simde test-c
pack test simd
make -C support BACKEND=scalar bench-c
make -C support BACKEND=simde bench-c
pack build simd-profile
```

The C tests check all exported kernels against scalar expressions, with
lengths from 0 to 128, guard values, offset pointers, wraparound, search
misses, and exact aliasing. The Idris test is an initial integration smoke
test. The profiling programs reside in `profile/`. The C benchmark reports elapsed time, logical bandwidth and a
checksum, the Idris benchmark can be timed externally with `hyperfine`.
For a truly non-vectorized scalar baseline, clean first with `make -C support clean` and pass compiler
flags such as GCC's `-fno-tree-vectorize` or Clang's
`-fno-vectorize -fno-slp-vectorize` in `CFLAGS`.
