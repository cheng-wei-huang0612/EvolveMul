#include "multiply.h"
#include <gmp.h>

_Static_assert(GMP_NUMB_BITS == 64, "GMP must use 64-bit limbs without nails");

/* The complete product, including leading zero limbs, is always required. */
void reference(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
               const uint64_t b[LIMBS])
{
    mpn_mul_n(out, a, b, LIMBS);
}
