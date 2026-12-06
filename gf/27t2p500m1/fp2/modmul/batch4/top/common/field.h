#ifndef A76MUL_FIELD_H
#define A76MUL_FIELD_H

#include <stdint.h>

#define FIELD_SYMBOL fe27t2p500m1_xp2a1_mul4

enum {
    FOLD_BIT = 500, MODULUS_FACTOR = 27, FIELD_BITS = 505,
    COEFFICIENTS = 2, ELEMENTS_PER_CALL = 4,
    FIELD_LIMBS = (FIELD_BITS + 63) / 64,
    ELEMENT_LIMBS = COEFFICIENTS * FIELD_LIMBS,
    OPERAND_LIMBS = ELEMENTS_PER_CALL * ELEMENT_LIMBS
};

typedef uint64_t field_element[FIELD_LIMBS];
typedef uint64_t operand[OPERAND_LIMBS];
void FIELD_SYMBOL(uint64_t out[OPERAND_LIMBS],
                  const uint64_t a[OPERAND_LIMBS], const uint64_t b[OPERAND_LIMBS]);
typedef void (*kernel_function)(uint64_t out[OPERAND_LIMBS],
                                const uint64_t a[OPERAND_LIMBS], const uint64_t b[OPERAND_LIMBS]);

static const field_element modulus = {
    UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX,
    ((uint64_t)MODULUS_FACTOR << (FOLD_BIT % 64)) - 1
};

static inline int at_least_modulus(const uint64_t a[FIELD_LIMBS]) {
    for (unsigned i = FIELD_LIMBS; i-- > 0;)
        if (a[i] != modulus[i])
            return a[i] > modulus[i];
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
