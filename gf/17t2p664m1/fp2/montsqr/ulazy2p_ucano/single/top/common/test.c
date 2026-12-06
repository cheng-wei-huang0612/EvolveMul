#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);

struct guarded {
    uint64_t before;
    fp2_element words;
    uint64_t after;
};

static int compare_words(const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS]) {
    for (unsigned i = FIELD_LIMBS; i-- > 0;) {
        if (a[i] != b[i])
            return a[i] > b[i] ? 1 : -1;
    }
    return 0;
}

/* Independent schoolbook product and limb-by-limb REDC with -p[0]^-1 = 1. */
static void reference_mul(uint64_t out[FIELD_LIMBS], const uint64_t a[FIELD_LIMBS],
                          const uint64_t b[FIELD_LIMBS]) {
    uint64_t work[2 * FIELD_LIMBS + 1] = {0};
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
            __uint128_t sum = (__uint128_t)a[i] * b[j] + work[i + j] + carry;
            work[i + j] = (uint64_t)sum;
            carry = (uint64_t)(sum >> 64);
        }
        work[i + FIELD_LIMBS] = carry;
    }

    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        const uint64_t multiplier = work[i];
        uint64_t carry = 0;
        for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
            __uint128_t sum = (__uint128_t)multiplier * modulus[j] + work[i + j] + carry;
            work[i + j] = (uint64_t)sum;
            carry = (uint64_t)(sum >> 64);
        }
        for (unsigned j = i + FIELD_LIMBS; carry && j <= 2 * FIELD_LIMBS; ++j) {
            __uint128_t sum = (__uint128_t)work[j] + carry;
            work[j] = (uint64_t)sum;
            carry = (uint64_t)(sum >> 64);
        }
        if (work[i] || carry) {
            fputs("Invalid reference REDC carry\n", stderr);
            exit(1);
        }
    }
    if (work[2 * FIELD_LIMBS]) {
        fputs("Reference REDC exceeds the output width\n", stderr);
        exit(1);
    }
    memcpy(out, work + FIELD_LIMBS, sizeof(field_element));
    if (at_least_modulus(out))
        subtract_words(out, out, modulus);
}

/* Reduce four independent products, then combine their canonical residues. */
static void reference(fp2_element out, const fp2_element a, const fp2_element b) {
    field_element left, right;
    reference_mul(left, a, b);
    reference_mul(right, a + FIELD_LIMBS, b + FIELD_LIMBS);
    if (compare_words(left, right) >= 0) {
        subtract_words(out, left, right);
    } else {
        subtract_words(out, right, left);
        subtract_words(out, modulus, out);
    }

    reference_mul(left, a, b + FIELD_LIMBS);
    reference_mul(right, a + FIELD_LIMBS, b);
    add_words(out + FIELD_LIMBS, left, right);
    if (at_least_modulus(out + FIELD_LIMBS))
        subtract_words(out + FIELD_LIMBS, out + FIELD_LIMBS, modulus);
}

static void check_abi(void) {
    const fp2_element a = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12};
    fp2_element out;
    register uint64_t g19 __asm__("x19") = 19, g20 __asm__("x20") = 20;
    register uint64_t g21 __asm__("x21") = 21, g22 __asm__("x22") = 22;
    register uint64_t g23 __asm__("x23") = 23, g24 __asm__("x24") = 24;
    register uint64_t g25 __asm__("x25") = 25, g26 __asm__("x26") = 26;
    register uint64_t g27 __asm__("x27") = 27, g28 __asm__("x28") = 28;
    register uint64_t d8 __asm__("d8") = 8, d9 __asm__("d9") = 9;
    register uint64_t d10 __asm__("d10") = 10, d11 __asm__("d11") = 11;
    register uint64_t d12 __asm__("d12") = 12, d13 __asm__("d13") = 13;
    register uint64_t d14 __asm__("d14") = 14, d15 __asm__("d15") = 15;
#define ABI_BARRIER() do { \
    __asm__ volatile("" : "+r"(g19), "+r"(g20), "+r"(g21), "+r"(g22), "+r"(g23), \
        "+r"(g24), "+r"(g25), "+r"(g26), "+r"(g27), "+r"(g28) : : "memory"); \
    __asm__ volatile("" : "+w"(d8), "+w"(d9), "+w"(d10), "+w"(d11), \
        "+w"(d12), "+w"(d13), "+w"(d14), "+w"(d15) : : "memory"); \
} while (0)
    ABI_BARRIER();
    SQUARE(out, a);
    ABI_BARRIER();
#undef ABI_BARRIER
    if (g19 != 19 || g20 != 20 || g21 != 21 || g22 != 22 || g23 != 23 ||
        g24 != 24 || g25 != 25 || g26 != 26 || g27 != 27 || g28 != 28 ||
        d8 != 8 || d9 != 9 || d10 != 10 || d11 != 11 || d12 != 12 || d13 != 13 || d14 != 14 || d15 != 15) {
        fputs("FAIL callee-saved register preservation\n", stderr);
        exit(1);
    }
}

static void check_square(const fp2_element a) {
    fp2_element expected;
    struct guarded in = {guard, {0}, guard}, out = {guard, {0}, guard};
    memcpy(in.words, a, sizeof(in.words));
    reference(expected, a, a);
    SQUARE(out.words, in.words);
    if (memcmp(out.words, expected, sizeof(expected)) ||
        memcmp(in.words, a, sizeof(in.words)) ||
        in.before != guard || in.after != guard || out.before != guard || out.after != guard) {
        fprintf(stderr, "Separate-buffer square failed on case %lu\n", cases);
        exit(1);
    }
    SQUARE(in.words, in.words);
    if (memcmp(in.words, expected, sizeof(expected)) || in.before != guard || in.after != guard) {
        fprintf(stderr, "In-place square failed on case %lu\n", cases);
        exit(1);
    }
    ++cases;
}

int main(void) {
    
    check_abi();
    const field_element edge[] = {
        {UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0x0000000000000001), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0x0000000000000002), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0xfffffffffffffffd), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x0000000010ffffff)},
        {UINT64_C(0xfffffffffffffffe), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x0000000010ffffff)},
        {UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x0000000010ffffff)},
        {UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000011000000)},
        {UINT64_C(0xfffffffffffffffc), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x0000000021ffffff)},
        {UINT64_C(0xfffffffffffffffd), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x0000000021ffffff)},
        {UINT64_C(0x0000000f0f0f0f0f), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000001000000)},
        {UINT64_C(0x0000000f0f0f0f0e), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000012000000)}
    };
    const size_t edge_count = sizeof edge / sizeof edge[0];
    fp2_element input;
    for (size_t i = 0; i < edge_count; ++i) {
        memcpy(input, edge[i], sizeof(field_element));
        for (size_t j = 0; j < edge_count; ++j) {
            memcpy(input + FIELD_LIMBS, edge[j], sizeof(field_element));
            check_square(input);
        }
    }
    for (unsigned bit = 0; bit <= FIELD_BITS; ++bit) {
        const unsigned index = bit / 64;
        const uint64_t digit = UINT64_C(1) << (bit % 64);
        memset(input, 0, sizeof(input));
        input[index] = digit;
        memcpy(input + FIELD_LIMBS, edge[8], sizeof(field_element));
        check_square(input);
        memcpy(input, edge[8], sizeof(field_element));
        memset(input + FIELD_LIMBS, 0, sizeof(field_element));
        input[FIELD_LIMBS + index] = digit;
        check_square(input);
    }
    uint64_t state = UINT64_C(0xaf73b030c48e316d);
    const char *setting = getenv("RANDOM_CASES");
    const unsigned long random_cases = setting ? strtoul(setting, NULL, 10) : 65536;
    for (unsigned long i = 0; i < random_cases; ++i) {
        random_element(input, &state);
        check_square(input);
    }
    printf("PASS %lu squares, each separate and in place, plus callee-saved registers\n", cases);
}
