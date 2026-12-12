#include "simd.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>
static uint32_t seed = 42;
static uint32_t rnd(void) { seed = seed * 1664525u + 1013904223u; return seed; }
#define CHECK(fn, expr, T) do { \
    memset(d, 0xa5, sizeof(d)); \
    fn(d+1,a+1,b+1,n); \
    for (unsigned i=1;i<=n;++i) assert(d[i] == (T)(expr)); \
    T guard; memset(&guard,0xa5,sizeof guard); \
    assert(d[0]==guard && d[n+1]==guard); \
} while (0)
int main(void) {
    for (unsigned n=0;n<=128;++n) {
        { uint32_t a[130],b[130],d[130]; uint64_t sum=0;
          for(unsigned i=0;i<130;++i) { a[i]=rnd(); b[i]=rnd(); }
          a[1]=UINT32_MAX; b[1]=1; b[2]=a[2];
          CHECK(simd_add_u32,a[i]+b[i],uint32_t);
          CHECK(simd_sub_u32,a[i]-b[i],uint32_t);
          CHECK(simd_eq_u32,a[i]==b[i]?UINT32_MAX:0,uint32_t);
          for(unsigned i=1;i<=n;++i) sum+=a[i];
          assert(simd_sum_u32(a+1,n)==sum);
          simd_add_u32(a+1,a+1,b+1,n);
          if(n) assert(a[1]==0);
        }
        { uint8_t a[130],b[130],d[130];
          for(unsigned i=0;i<130;++i) { a[i]=(uint8_t)(rnd()>>24); b[i]=(uint8_t)(rnd()>>24); }
          a[1]=255; b[1]=1; b[2]=a[2];
          CHECK(simd_add_u8,a[i]+b[i],uint8_t);
          CHECK(simd_sub_u8,a[i]-b[i],uint8_t);
          CHECK(simd_and_u8,a[i]&b[i],uint8_t);
          CHECK(simd_or_u8,a[i]|b[i],uint8_t);
          CHECK(simd_xor_u8,a[i]^b[i],uint8_t);
          CHECK(simd_eq_u8,a[i]==b[i]?255:0,uint8_t);
          for(unsigned needle=0;needle<256;++needle) {
              uint64_t first=n,count=0;
              for(unsigned i=0;i<n;++i) if(a[i+1]==needle) { if(first==n) first=i; ++count; }
              assert(simd_find_byte(a+1,n,(uint8_t)needle)==first);
              assert(simd_count_byte(a+1,n,(uint8_t)needle)==count);
          }
        }
    }
    simd_add_u32(NULL,NULL,NULL,0);
    assert(simd_find_byte(NULL,0,0)==0);
    assert(simd_sum_u32(NULL,0)==0);
    assert(simd_abi_version()==1);
    puts("C tests passed");
}
