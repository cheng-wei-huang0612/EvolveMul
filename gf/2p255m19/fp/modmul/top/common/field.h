#ifndef FE25519_TEST_FIELD_H
#define FE25519_TEST_FIELD_H

#include <stdint.h>

typedef uint64_t field_element[4];

#define FIELD_MUL 1
#define FIELD_MUL_U64 2
#define FIELD_SQR 3
#define FIELD_MADD 4

#if FIELD_OPERATION == FIELD_MUL
#define KERNEL fe25519_mul
#define KERNEL_PARAMETERS uint64_t out[4], const uint64_t a[4], const uint64_t b[4]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)
#elif FIELD_OPERATION == FIELD_MUL_U64
#define KERNEL fe25519_mul_u64
#define KERNEL_PARAMETERS uint64_t out[4], const uint64_t a[4], uint64_t b
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)[0]
#elif FIELD_OPERATION == FIELD_SQR
#define KERNEL fe25519_sqr
#define KERNEL_PARAMETERS uint64_t out[4], const uint64_t a[4]
#define KERNEL_ARGS(out, a, b, c) (out), (a)
#elif FIELD_OPERATION == FIELD_MADD
#define KERNEL fe25519_madd
#define KERNEL_PARAMETERS uint64_t out[4], const uint64_t a[4], const uint64_t b[4], const uint64_t c[4]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b), (c)
#else
#error Specify FIELD_OPERATION
#endif

void KERNEL(KERNEL_PARAMETERS);
typedef void (*kernel_function)(KERNEL_PARAMETERS);

static const field_element modulus = {
    UINT64_MAX - 18, UINT64_MAX, UINT64_MAX, UINT64_C(0x7fffffffffffffff)
};

static inline int at_least_modulus(const uint64_t a[4]) {
    return a[3] > modulus[3] || (a[3] == modulus[3] &&
        a[2] == modulus[2] && a[1] == modulus[1] && a[0] >= modulus[0]);
}

static inline void subtract_modulus(uint64_t a[4]) {
    uint64_t borrow = 0;
    for (unsigned i = 0; i < 4; ++i) {
        __uint128_t subtrahend = (__uint128_t)modulus[i] + borrow;
        uint64_t word = a[i];
        a[i] = word - (uint64_t)subtrahend;
        borrow = word < subtrahend;
    }
}

static inline void canonical_input(uint64_t a[4]) {
    a[3] &= modulus[3];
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

static inline void random_element(uint64_t a[4], uint64_t *state) {
    for (unsigned i = 0; i < 4; ++i)
        a[i] = random_word(state);
    canonical_input(a);
}

#endif
