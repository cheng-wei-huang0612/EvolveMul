#include "multiply.h"
#include <string.h>

/* Radix-2^64 schoolbook baseline; each temporary sum fits in 128 bits. */
__attribute__((noinline))
void schoolbook(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
                const uint64_t b[LIMBS])
{
    uint64_t result[PRODUCT_LIMBS] = {0};
    for (unsigned i = 0; i < LIMBS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < LIMBS; ++j) {
            __uint128_t product = (__uint128_t)a[i] * b[j] + result[i + j] + carry;
            result[i + j] = (uint64_t)product;
            carry = (uint64_t)(product >> 64);
        }
        result[i + LIMBS] = carry;
    }
    memcpy(out, result, sizeof result);
}
