#ifndef EVOLVEMUL_SAT64_FIELD_H
#define EVOLVEMUL_SAT64_FIELD_H

#include <stdint.h>

#define FIELD_DEGREE 12
#define FIELD_SQUARE 0
enum { FIELD_BITS = 381, FIELD_LIMBS = 6,
       ELEMENT_LIMBS = FIELD_DEGREE * FIELD_LIMBS };
typedef uint64_t field_t[FIELD_LIMBS];
typedef uint64_t element_t[ELEMENT_LIMBS];

#ifndef KERNEL
#define KERNEL febls12_m0xd201000000010000_fp12_montmul
#endif
void KERNEL(uint64_t out[ELEMENT_LIMBS], const uint64_t a[ELEMENT_LIMBS],
            const uint64_t b[ELEMENT_LIMBS]);
typedef void (*kernel_function)(uint64_t out[ELEMENT_LIMBS], const uint64_t a[ELEMENT_LIMBS],
            const uint64_t b[ELEMENT_LIMBS]);

static const field_t MODULUS = {
    UINT64_C(0xb9feffffffffaaab), UINT64_C(0x1eabfffeb153ffff), UINT64_C(0x6730d2a0f6b0f624),
    UINT64_C(0x64774b84f38512bf), UINT64_C(0x4b1ba7b6434bacd7), UINT64_C(0x1a0111ea397fe69a),
};

static const field_t MONT_ONE = {
    UINT64_C(0x760900000002fffd), UINT64_C(0xebf4000bc40c0002), UINT64_C(0x5f48985753c758ba),
    UINT64_C(0x77ce585370525745), UINT64_C(0x5c071a97a256ec6d), UINT64_C(0x15f65ec3fa80e493),
};

static const field_t MONT_R_INV = {
    UINT64_C(0xf4d38259380b4820), UINT64_C(0x7fe11274d898fafb), UINT64_C(0x343ea97914956dc8),
    UINT64_C(0x1797ab1458a88de9), UINT64_C(0xed5e64273c4f538b), UINT64_C(0x14fec701e8fb0ce9),
};

static inline int field_compare(const field_t a, const field_t b) {
    for (unsigned j = FIELD_LIMBS; j-- > 0;) {
        if (a[j] != b[j])
            return a[j] > b[j] ? 1 : -1;
    }
    return 0;
}

static inline void field_subtract(field_t out, const field_t a, const field_t b) {
    uint64_t borrow = 0;
    for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
        uint64_t left = a[j];
        __uint128_t right = (__uint128_t)b[j] + borrow;
        out[j] = left - (uint64_t)right;
        borrow = left < right;
    }
}

static inline uint64_t random_word(uint64_t *state) {
    uint64_t word = *state;
    word ^= word << 13;
    word ^= word >> 7;
    word ^= word << 17;
    *state = word;
    return word;
}

static inline void random_element(element_t out, uint64_t *state) {
    for (unsigned coefficient = 0; coefficient < FIELD_DEGREE; ++coefficient) {
        uint64_t *component = out + coefficient * FIELD_LIMBS;
        do {
            for (unsigned j = 0; j < FIELD_LIMBS; ++j)
                component[j] = random_word(state);
            component[FIELD_LIMBS - 1] &= UINT64_MAX >> (64 * FIELD_LIMBS - FIELD_BITS);
        } while (field_compare(component, MODULUS) >= 0);
    }
}

#endif
