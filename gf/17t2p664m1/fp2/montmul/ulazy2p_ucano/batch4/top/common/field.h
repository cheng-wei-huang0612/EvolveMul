#ifndef FE17T2P664M1_XP2A1_MONTMUL4_ULAZY2P_UCANO_FIELD_H
#define FE17T2P664M1_XP2A1_MONTMUL4_ULAZY2P_UCANO_FIELD_H

#include <stdint.h>

enum {
    FIELD_BITS = 669, FIELD_LIMBS = 11, FP2_LIMBS = 2 * FIELD_LIMBS,
    BATCH_SIZE = 4, OPERAND_LIMBS = BATCH_SIZE * FP2_LIMBS
};
typedef uint64_t field_element[FIELD_LIMBS];
typedef uint64_t fp2_element[FP2_LIMBS];
typedef uint64_t operand[OPERAND_LIMBS];

#define MONTMUL4 fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano
#define MONTGOMERY_ONE { \
    UINT64_C(0x0000000f0f0f0f0f), UINT64_C(0x0000000000000000), \
    UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), \
    UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), \
    UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), \
    UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), \
    UINT64_C(0x0000000001000000), \
}

/* Four consecutive Fp2 elements with R = 2^704, inputs in [0, 2p) and outputs in [0, p). */
void MONTMUL4(operand out, const operand a, const operand b);
typedef void (*kernel_function)(operand out, const operand a, const operand b);

static const field_element modulus = {
    UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff),
    UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff),
    UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff),
    UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff),
    UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff),
    UINT64_C(0x0000000010ffffff),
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
    a[FIELD_LIMBS - 1] &= ((UINT64_C(1) << (FIELD_BITS - 64 * (FIELD_LIMBS - 1))) - 1);
    if (at_least_modulus(a))
        subtract_words(a, a, modulus);
}

static inline void add_words(uint64_t out[FIELD_LIMBS],
                             const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS]) {
    uint64_t carry = 0;
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        __uint128_t sum = (__uint128_t)a[i] + b[i] + carry;
        out[i] = (uint64_t)sum;
        carry = (uint64_t)(sum >> 64);
    }
}

static inline void lift_coefficient(uint64_t a[FIELD_LIMBS]) {
    add_words(a, a, modulus);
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
    for (unsigned offset = 0; offset < OPERAND_LIMBS; offset += FIELD_LIMBS) {
        canonical_input(a + offset);
        if (random_word(state) & 1)
            lift_coefficient(a + offset);
    }
}

#endif
