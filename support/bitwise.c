#include "simd.h"
#include "internal.h"

void simd_and_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n) {
    uint64_t i = 0;
#ifdef SIMD_USE_SIMDE
    for (; n - i >= 16; i += 16) {
        simde__m128i x = simde_mm_loadu_si128(lhs + i);
        simde__m128i y = simde_mm_loadu_si128(rhs + i);
        simde_mm_storeu_si128(dst + i, simde_mm_and_si128(x, y));
    }
#endif
    for (; i < n; ++i) {
        uint8_t a = lhs[i], b = rhs[i];
        dst[i] = (uint8_t)(a & b);
    }
}

void simd_or_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n) {
    uint64_t i = 0;
#ifdef SIMD_USE_SIMDE
    for (; n - i >= 16; i += 16) {
        simde__m128i x = simde_mm_loadu_si128(lhs + i);
        simde__m128i y = simde_mm_loadu_si128(rhs + i);
        simde_mm_storeu_si128(dst + i, simde_mm_or_si128(x, y));
    }
#endif
    for (; i < n; ++i) {
        uint8_t a = lhs[i], b = rhs[i];
        dst[i] = (uint8_t)(a | b);
    }
}

void simd_xor_u8(uint8_t *dst, const uint8_t *lhs, const uint8_t *rhs, uint64_t n) {
    uint64_t i = 0;
#ifdef SIMD_USE_SIMDE
    for (; n - i >= 16; i += 16) {
        simde__m128i x = simde_mm_loadu_si128(lhs + i);
        simde__m128i y = simde_mm_loadu_si128(rhs + i);
        simde_mm_storeu_si128(dst + i, simde_mm_xor_si128(x, y));
    }
#endif
    for (; i < n; ++i) {
        uint8_t a = lhs[i], b = rhs[i];
        dst[i] = (uint8_t)(a ^ b);
    }
}
