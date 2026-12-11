#ifndef EVOLVEMUL_WIDE_MULTIPLY_H
#define EVOLVEMUL_WIDE_MULTIPLY_H

#include <stdint.h>

#if !defined(BITS) || !defined(FUNCTION)
#error Define BITS and FUNCTION for the selected multiplication kernel
#endif

enum { LIMBS = BITS / 64, PRODUCT_LIMBS = 2 * LIMBS };

void FUNCTION(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
              const uint64_t b[LIMBS]);
void schoolbook(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
                const uint64_t b[LIMBS]);

#endif
