#ifndef A76MUL_COVERAGE_FIELD_H
#define A76MUL_COVERAGE_FIELD_H

#include <stdint.h>

#define FIELD_MUL 1
#define FIELD_MUL_U64 2
#define FIELD_SQR 3
#define FIELD_MADD 4
#define FIELD_OPERATION FIELD_MUL_U64
#define FIELD_COEFFICIENTS 1
#define KERNEL fe17t2p664m1_mul_u64

enum {
    FOLD_BIT = 664, MODULUS_FACTOR = 17, FIELD_BITS = 669,
    FIELD_LIMBS = 11, ELEMENTS_PER_CALL = 1,
    ELEMENT_LIMBS = FIELD_COEFFICIENTS * FIELD_LIMBS,
    OPERAND_LIMBS = ELEMENTS_PER_CALL * ELEMENT_LIMBS
};

typedef uint64_t field_element[FIELD_LIMBS];
typedef uint64_t operand[OPERAND_LIMBS];

#if FIELD_OPERATION == FIELD_MUL_U64
#define KERNEL_PARAMETERS uint64_t out[OPERAND_LIMBS], const uint64_t a[OPERAND_LIMBS], uint64_t b
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)[0]
#elif FIELD_OPERATION == FIELD_SQR
#define KERNEL_PARAMETERS uint64_t out[OPERAND_LIMBS], const uint64_t a[OPERAND_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a)
#elif FIELD_OPERATION == FIELD_MADD
#define KERNEL_PARAMETERS uint64_t out[OPERAND_LIMBS], const uint64_t a[OPERAND_LIMBS], \
    const uint64_t b[OPERAND_LIMBS], const uint64_t c[OPERAND_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b), (c)
#else
#define KERNEL_PARAMETERS uint64_t out[OPERAND_LIMBS], const uint64_t a[OPERAND_LIMBS], \
    const uint64_t b[OPERAND_LIMBS]
#define KERNEL_ARGS(out, a, b, c) (out), (a), (b)
#endif

void KERNEL(KERNEL_PARAMETERS);
typedef void (*kernel_function)(KERNEL_PARAMETERS);

static const field_element modulus = {
    UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX,
    UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX,
    ((uint64_t)MODULUS_FACTOR << (FOLD_BIT % 64)) - 1
};

static inline int at_least_modulus(const uint64_t a[FIELD_LIMBS]) {
    const unsigned top = FIELD_LIMBS - 1;
    if (a[top] != modulus[top])
        return a[top] > modulus[top];
    for (unsigned i = 0; i < top; ++i)
        if (a[i] != UINT64_MAX)
            return 0;
    return 1;
}

static inline void subtract_words(uint64_t result[FIELD_LIMBS],
                                  const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS]) {
    uint64_t borrow = 0;
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        __uint128_t subtrahend = (__uint128_t)b[i] + borrow;
        uint64_t word = a[i];
        result[i] = word - (uint64_t)subtrahend;
        borrow = word < subtrahend;
    }
}

static inline void canonical_input(uint64_t a[FIELD_LIMBS]) {
    a[FIELD_LIMBS - 1] &= (UINT64_C(1) << (FIELD_BITS % 64)) - 1;
    if (at_least_modulus(a))
        subtract_words(a, a, modulus);
}

static inline uint64_t random_word(uint64_t *state) {
    uint64_t x = *state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    *state = x;
    return x;
}

static inline void random_operand(operand a, uint64_t *state) {
    for (unsigned i = 0; i < OPERAND_LIMBS; ++i)
        a[i] = random_word(state);
    for (unsigned i = 0; i < OPERAND_LIMBS; i += FIELD_LIMBS)
        canonical_input(a + i);
}

#endif
