#define _POSIX_C_SOURCE 200809L
#include "simd.h"
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec+t.tv_nsec/1e9; }
int main(void) {
    const unsigned n=1u<<20, repeats=200;
    uint32_t *a=malloc(n*sizeof *a), *b=malloc(n*sizeof *b), *d=malloc(n*sizeof *d);
    if(!a||!b||!d) { free(a); free(b); free(d); return 1; }
    for(unsigned i=0;i<n;++i) { a[i]=i; b[i]=i+1; }
    simd_add_u32(d,a,b,n);
    double start=now();
    for(unsigned r=0;r<repeats;++r) simd_add_u32(d,a,b,n);
    double elapsed=now()-start;
    printf("backend=%u elapsed=%.6f s logical GB/s=%.3f checksum=%llu\n",simd_backend(),elapsed,12.0*n*repeats/elapsed/1e9,(unsigned long long)simd_sum_u32(d,n));
    free(a); free(b); free(d);
}
