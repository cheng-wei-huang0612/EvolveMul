#ifndef FE3T2P324M1_XP2A1_MONTSQR_ULAZY2P_ULAZY2P_FIELD_H
#define FE3T2P324M1_XP2A1_MONTSQR_ULAZY2P_ULAZY2P_FIELD_H

#include <stdint.h>

enum { FIELD_BITS = 326, LAZY_BITS = FIELD_BITS + 1, FIELD_LIMBS = 6, FP2_LIMBS = 2 * FIELD_LIMBS };
typedef uint64_t field_element[FIELD_LIMBS];
typedef uint64_t fp2_element[FP2_LIMBS];

#define SQUARE fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
#define SQUARE_NAME "fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p"
void SQUARE(uint64_t out[FP2_LIMBS], const uint64_t a[FP2_LIMBS]);
typedef void (*square_function)(uint64_t out[FP2_LIMBS], const uint64_t a[FP2_LIMBS]);

static const field_element modulus = {
    UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47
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
    a[FIELD_LIMBS - 1] &= UINT64_C(0x3f);
    if (at_least_modulus(a))
        subtract_words(a, a, modulus);
}

static inline void lift_coefficient(uint64_t a[FIELD_LIMBS]) {
    uint64_t carry = 0;
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        __uint128_t sum = (__uint128_t)a[i] + modulus[i] + carry;
        a[i] = (uint64_t)sum;
        carry = (uint64_t)(sum >> 64);
    }
}

static inline uint64_t random_word(uint64_t *state) {
    uint64_t x = *state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    *state = x;
    return x;
}

static inline void random_element(fp2_element a, uint64_t *state) {
    for (unsigned i = 0; i < FP2_LIMBS; ++i)
        a[i] = random_word(state);
    for (unsigned offset = 0; offset < FP2_LIMBS; offset += FIELD_LIMBS) {
        canonical_input(a + offset);
        if (random_word(state) & 1)
            lift_coefficient(a + offset);
    }
}

#endif
