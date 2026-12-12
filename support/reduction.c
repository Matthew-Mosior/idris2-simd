#include "simd.h"
#include "internal.h"

uint64_t simd_sum_u32(const uint32_t *src, uint64_t n) {
    uint64_t i = 0, sum = 0;
#ifdef SIMD_USE_SIMDE
    simde__m128i lo = simde_mm_setzero_si128(), hi = lo;
    const simde__m128i zero = lo;
    for (; n-i >= 4; i += 4) {
        simde__m128i v = simde_mm_loadu_si128(src+i);
        lo = simde_mm_add_epi64(lo, simde_mm_unpacklo_epi32(v,zero));
        hi = simde_mm_add_epi64(hi, simde_mm_unpackhi_epi32(v,zero));
    }
    uint64_t lanes[2];
    simde_mm_storeu_si128(lanes, simde_mm_add_epi64(lo,hi));
    sum = lanes[0] + lanes[1];
#endif
    for (; i<n; ++i) sum += src[i];
    return sum;
}
