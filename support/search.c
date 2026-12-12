#include "simd.h"
#include "internal.h"

uint64_t simd_find_byte(const uint8_t *src, uint64_t n, uint8_t needle) {
    uint64_t i = 0, count = 0;
#ifdef SIMD_USE_SIMDE
    simde__m128i target = simde_mm_set1_epi8((int8_t)needle);
    for (; n-i >= 16; i += 16) {
        unsigned mask = (unsigned)simde_mm_movemask_epi8(
            simde_mm_cmpeq_epi8(simde_mm_loadu_si128(src+i),target));
        if (mask) {
            unsigned bit = 0;
            while (!(mask & 1u)) { mask >>= 1; ++bit; }
            return i + bit;
        }
    }
#endif
    (void)count;
    for (; i<n; ++i) if (src[i] == needle) return i;
    return n;
}

uint64_t simd_count_byte(const uint8_t *src, uint64_t n, uint8_t needle) {
    uint64_t i = 0, count = 0;
#ifdef SIMD_USE_SIMDE
    simde__m128i target = simde_mm_set1_epi8((int8_t)needle);
    for (; n-i >= 16; i += 16) {
        unsigned mask = (unsigned)simde_mm_movemask_epi8(
            simde_mm_cmpeq_epi8(simde_mm_loadu_si128(src+i),target));
        while (mask) { mask &= mask - 1; ++count; }
    }
#endif
    for (; i<n; ++i) if (src[i] == needle) ++count;
    return count;
}
