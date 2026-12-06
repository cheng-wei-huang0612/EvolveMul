#include <stdint.h>
void mul256(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);
void mul256_c(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);

#include <string.h>

/* A conventional radix-2^64 row-wise schoolbook baseline. */
__attribute__((noinline))
void mul256_c(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]) {
    uint64_t r[8] = {0};
    for (unsigned i = 0; i < 4; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < 4; ++j) {
            __uint128_t p = (__uint128_t)a[i] * b[j] + r[i+j] + carry;
            r[i+j] = (uint64_t)p;
            carry = (uint64_t)(p >> 64);
        }
        r[i+4] = carry;
    }
    memcpy(out, r, sizeof r);
}
