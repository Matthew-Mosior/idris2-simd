#include "simd.h"
uint8_t simd_backend(void) {
#ifdef SIMD_USE_SIMDE
    return 1;
#else
    return 0;
#endif
}
