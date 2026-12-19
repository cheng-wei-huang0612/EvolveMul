#ifndef FE3T2P324M1_TEST_FIELD_H
#define FE3T2P324M1_TEST_FIELD_H

#include <stdint.h>

enum { FIELD_BITS = 326, FIELD_LIMBS = 6 };
typedef uint64_t field_element[FIELD_LIMBS];

#define FIELD_MUL 1
#define FIELD_MUL_U64 2
#define FIELD_SQR 3
#define FIELD_MADD 4

#if FIELD_OPERATION == FIELD_MUL
#define KERNEL fe3t2p324m1_mul
#define KERNEL_PARAMETERS uint64_t out[FIELD_LIMBS], const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)
#elif FIELD_OPERATION == FIELD_MUL_U64
#define KERNEL fe3t2p324m1_mul_u64
#define KERNEL_PARAMETERS uint64_t out[FIELD_LIMBS], const uint64_t a[FIELD_LIMBS], uint64_t b
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)[0]
#elif FIELD_OPERATION == FIELD_SQR
#define KERNEL fe3t2p324m1_sqr
#define KERNEL_PARAMETERS uint64_t out[FIELD_LIMBS], const uint64_t a[FIELD_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a)
#elif FIELD_OPERATION == FIELD_MADD
#define KERNEL fe3t2p324m1_madd
#define KERNEL_PARAMETERS uint64_t out[FIELD_LIMBS], const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS], const uint64_t c[FIELD_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b), (c)
#else
#error Specify FIELD_OPERATION
#endif

void KERNEL(KERNEL_PARAMETERS);
typedef void (*kernel_function)(KERNEL_PARAMETERS);

static const field_element modulus = {
    UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47
};

static inline int at_least_modulus(const uint64_t a[FIELD_LIMBS]) {
    if (a[FIELD_LIMBS - 1] != modulus[FIELD_LIMBS - 1])
        return a[FIELD_LIMBS - 1] > modulus[FIELD_LIMBS - 1];
    for (unsigned i = 0; i < FIELD_LIMBS - 1; ++i)
        if (a[i] != UINT64_MAX)
            return 0;
    return 1;
}

static inline void subtract_modulus(uint64_t a[FIELD_LIMBS]) {
    uint64_t borrow = 0;
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        __uint128_t subtrahend = (__uint128_t)modulus[i] + borrow;
        uint64_t word = a[i];
        a[i] = word - (uint64_t)subtrahend;
        borrow = word < subtrahend;
    }
}

static inline void canonical_input(uint64_t a[FIELD_LIMBS]) {
    a[FIELD_LIMBS - 1] &= UINT64_C(0x3f);
    if (at_least_modulus(a))
        subtract_modulus(a);
}

static inline uint64_t random_word(uint64_t *state) {
    uint64_t x = *state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    *state = x;
    return x;
}

static inline void random_element(uint64_t a[FIELD_LIMBS], uint64_t *state) {
    for (unsigned i = 0; i < FIELD_LIMBS; ++i)
        a[i] = random_word(state);
    canonical_input(a);
}

#endif
