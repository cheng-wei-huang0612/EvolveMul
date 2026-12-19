#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { DIGITS = 2 * FIELD_LIMBS, WIDE_DIGITS = 2 * DIGITS };
typedef uint32_t wide_product[WIDE_DIGITS];

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);
static field_element inverse_radix = {1};

struct guarded {
    uint64_t before;
    fp2_element words;
    uint64_t after;
};

static void schoolbook(wide_product out, const uint64_t a[FIELD_LIMBS], const uint64_t b[FIELD_LIMBS]) {
    uint32_t aa[DIGITS], bb[DIGITS];
    memset(out, 0, sizeof(wide_product));
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        aa[2 * i] = (uint32_t)a[i];
        aa[2 * i + 1] = (uint32_t)(a[i] >> 32);
        bb[2 * i] = (uint32_t)b[i];
        bb[2 * i + 1] = (uint32_t)(b[i] >> 32);
    }
    for (unsigned i = 0; i < DIGITS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < DIGITS; ++j) {
            uint64_t sum = (uint64_t)aa[i] * bb[j] + out[i + j] + carry;
            out[i + j] = (uint32_t)sum;
            carry = sum >> 32;
        }
        out[i + DIGITS] = (uint32_t)carry;
    }
}

static int wide_less(const wide_product a, const wide_product b) {
    for (unsigned i = WIDE_DIGITS; i-- > 0;)
        if (a[i] != b[i])
            return a[i] < b[i];
    return 0;
}

static void reduce(field_element r, const wide_product wide) {
    memset(r, 0, sizeof(field_element));
    /* Each wide coefficient has at most one bit beyond two lazy inputs. */
    for (int bit = 2 * LAZY_BITS; bit >= 0; --bit) {
        uint64_t next = (wide[bit / 32] >> (bit % 32)) & 1;
        for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
            uint64_t top = r[i] >> 63;
            r[i] = (r[i] << 1) | next;
            next = top;
        }
        if (at_least_modulus(r))
            subtract_words(r, r, modulus);
    }
}

/* Compute 2^-384 mod p by halving 1 modulo p, independently of the assembly. */
static void init_inverse_radix(void) {
    for (unsigned bit = 0; bit < 64 * FIELD_LIMBS; ++bit) {
        uint64_t carry = 0;
        if (inverse_radix[0] & 1) {
            for (unsigned word = 0; word < FIELD_LIMBS; ++word) {
                __uint128_t sum = (__uint128_t)inverse_radix[word] + modulus[word] + carry;
                inverse_radix[word] = (uint64_t)sum;
                carry = (uint64_t)(sum >> 64);
            }
        }
        for (unsigned word = FIELD_LIMBS; word-- > 0;) {
            uint64_t next = inverse_radix[word] & 1;
            inverse_radix[word] = (inverse_radix[word] >> 1) | (carry << 63);
            carry = next;
        }
    }
}

/* Form four wide products, reduce both coefficients, and multiply by the inverse. */
static void reference(fp2_element r, const fp2_element a, const fp2_element b) {
    wide_product even, odd, coefficient;
    schoolbook(even, a, b);
    schoolbook(odd, a + FIELD_LIMBS, b + FIELD_LIMBS);
    int negative = wide_less(even, odd);
    const uint32_t *larger = negative ? odd : even;
    const uint32_t *smaller = negative ? even : odd;
    uint64_t borrow = 0;
    for (unsigned i = 0; i < WIDE_DIGITS; ++i) {
        uint64_t subtrahend = (uint64_t)smaller[i] + borrow;
        coefficient[i] = (uint32_t)(larger[i] - subtrahend);
        borrow = larger[i] < subtrahend;
    }
    reduce(r, coefficient);
    const field_element zero = {0};
    if (negative && memcmp(r, zero, sizeof zero))
        subtract_words(r, modulus, r);

    schoolbook(even, a, b + FIELD_LIMBS);
    schoolbook(odd, a + FIELD_LIMBS, b);
    uint64_t carry = 0;
    for (unsigned i = 0; i < WIDE_DIGITS; ++i) {
        uint64_t sum = (uint64_t)even[i] + odd[i] + carry;
        coefficient[i] = (uint32_t)sum;
        carry = sum >> 32;
    }
    reduce(r + FIELD_LIMBS, coefficient);
    for (unsigned offset = 0; offset < FP2_LIMBS; offset += FIELD_LIMBS) {
        schoolbook(coefficient, r + offset, inverse_radix);
        reduce(r + offset, coefficient);
    }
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
    init_inverse_radix();
    check_abi();
    const field_element edge[] = {
        {UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0x0000000000000001), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0x0000000000000002), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000)},
        {UINT64_C(0xfffffffffffffffd), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x000000000000002f)},
        {UINT64_C(0xfffffffffffffffe), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x000000000000002f)},
        {UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x000000000000002f)},
        {UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000030)},
        {UINT64_C(0xfffffffffffffffc), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x000000000000005f)},
        {UINT64_C(0xfffffffffffffffd), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0xffffffffffffffff), UINT64_C(0x000000000000005f)},
        {UINT64_C(0x0555555555555555), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000010)},
        {UINT64_C(0x0555555555555554), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000000), UINT64_C(0x0000000000000040)}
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
