#ifndef IDRIS2_SIMD_H
#define IDRIS2_SIMD_H
#include <stdint.h>
/* n is an element count. Exact in-place aliasing is supported; partial
 * overlap is forbidden. Buffers must be live and correctly aligned for
 * their element type. No pointer is dereferenced when n == 0. */
void simd_add_u32(uint32_t *dst, const uint32_t *lhs, const uint32_t *rhs, uint64_t n);
void simd_sub_u32(uint32_t *dst, const uint32_t *lhs, const uint32_t *rhs, uint64_t n);
void simd_add_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_sub_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_and_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_or_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_xor_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_eq_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n);
void simd_eq_u32(uint32_t *dst, const uint32_t *lhs, const uint32_t *rhs, uint64_t n);
uint64_t simd_sum_u32(const uint32_t *src, uint64_t n);
uint64_t simd_find_byte(const uint8_t *src, uint64_t n, uint8_t needle);
uint64_t simd_count_byte(const uint8_t *src, uint64_t n, uint8_t needle);
/* 0 = scalar build, 1 = SIMDe portable build (not a CPU feature probe). */
uint8_t simd_backend(void);
uint32_t simd_abi_version(void);
#endif
