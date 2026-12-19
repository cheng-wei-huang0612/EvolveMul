#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { DIGITS = 2 * FIELD_LIMBS, WIDE_DIGITS = 2 * DIGITS };
typedef uint32_t wide_product[WIDE_DIGITS];

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);

struct guarded {
    uint64_t before;
    operand words;
    uint64_t after;
};

static void schoolbook(wide_product out, const uint64_t *a, const uint64_t *b) {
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

static void reduce(uint64_t *r, const wide_product wide) {
    memset(r, 0, sizeof(field_element));
    for (int bit = 2 * FIELD_BITS; bit >= 0; --bit) {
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

/* Fp2 uses four independent products and bitwise remainders. */
static void reference_element(uint64_t *r, const uint64_t *a, const uint64_t *b) {
    wide_product even, odd, coefficient;
    schoolbook(even, a, b);
    if (COEFFICIENTS == 1) {
        reduce(r, even);
        return;
    }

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
}

static void check(const operand a, const operand b, unsigned out_slot, unsigned b_slot) {
    operand initial_out, expected;
    memset(initial_out, 0xff, sizeof initial_out);
    const uint64_t *initial[] = {initial_out, a, b};
    /* Offset the operand by eight bytes to exercise the minimum ABI alignment. */
    _Alignas(16) struct guarded buffers[3];
    for (unsigned i = 0; i < 3; ++i) {
        buffers[i].before = buffers[i].after = guard;
        memcpy(buffers[i].words, initial[i], sizeof(operand));
    }
    for (unsigned i = 0; i < OPERAND_LIMBS; i += ELEMENT_LIMBS)
        reference_element(expected + i, a + i, initial[b_slot] + i);

    FIELD_SYMBOL(buffers[out_slot].words, buffers[1].words, buffers[b_slot].words);
    const uint64_t *result = buffers[out_slot].words;
    for (unsigned i = 0; i < OPERAND_LIMBS; ++i) {
        if (result[i] != expected[i]) {
            fprintf(stderr, "FAIL arithmetic at case %lu, slots out=%u b=%u, limb %u: "
                    "got=%016" PRIx64 " expected=%016" PRIx64 "\n",
                    cases, out_slot, b_slot, i, result[i], expected[i]);
            exit(1);
        }
    }
    for (unsigned i = 0; i < OPERAND_LIMBS; i += FIELD_LIMBS) {
        if (at_least_modulus(result + i)) {
            fprintf(stderr, "FAIL noncanonical coefficient at case %lu, limb %u\n", cases, i);
            exit(1);
        }
    }
    for (unsigned i = 0; i < 3; ++i) {
        if (buffers[i].before != guard || buffers[i].after != guard ||
            (i != out_slot && memcmp(buffers[i].words, initial[i], sizeof(operand)))) {
            fprintf(stderr, "FAIL guard or input preservation at case %lu, slot=%u\n", cases, i);
            exit(1);
        }
    }
    ++cases;
}

static void check_aliases(const operand a, const operand b) {
    check(a, b, 1, 2);
    check(a, b, 2, 2);
    check(a, b, 0, 1);
    check(a, b, 1, 1);
}

static void check_abi(void) {
    uint64_t state = UINT64_C(0x510e527fade682d1);
    operand a, b, out;
    random_operand(a, &state);
    random_operand(b, &state);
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
    FIELD_SYMBOL(out, a, b);
    ABI_BARRIER();
#undef ABI_BARRIER
    if (g19 != 19 || g20 != 20 || g21 != 21 || g22 != 22 || g23 != 23 ||
        g24 != 24 || g25 != 25 || g26 != 26 || g27 != 27 || g28 != 28 ||
        d8 != 8 || d9 != 9 || d10 != 10 || d11 != 11 || d12 != 12 || d13 != 13 || d14 != 14 || d15 != 15) {
        fputs("FAIL callee-saved register preservation\n", stderr);
        exit(1);
    }
}

static void check_edges(void) {
    if (COEFFICIENTS == 2) {
        operand imaginary_unit = {0}, expected = {0}, result;
        for (unsigned i = 0; i < OPERAND_LIMBS; i += ELEMENT_LIMBS) {
            imaginary_unit[i + FIELD_LIMBS] = 1;
            memcpy(expected + i, modulus, sizeof(field_element));
            --expected[i];
        }
        FIELD_SYMBOL(result, imaginary_unit, imaginary_unit);
        if (memcmp(result, expected, sizeof result)) {
            fputs("FAIL i squared\n", stderr);
            exit(1);
        }
        ++cases;
    }

    const field_element fixed[] = {
        {0}, {1}, {2}, {MODULUS_FACTOR - 1}, {MODULUS_FACTOR}, {MODULUS_FACTOR + 1},
        {UINT64_MAX}, {UINT64_MAX - 1}, {UINT64_C(0x8000000000000000)},
    };
    field_element edges[3 * MODULUS_FACTOR + 2 * FIELD_LIMBS + 12] = {{0}};
    memcpy(edges, fixed, sizeof fixed);
    unsigned count = sizeof fixed / sizeof fixed[0];
    for (unsigned i = 1; i <= 2; ++i) {
        memcpy(edges[count], modulus, sizeof(field_element));
        edges[count++][0] -= i;
    }
    /* Test both sides of each multiple of 2^FOLD_BIT below the modulus. */
    for (unsigned factor = 1; factor < MODULUS_FACTOR; ++factor) {
        uint64_t top = (uint64_t)factor << (FOLD_BIT % 64);
        memcpy(edges[count], modulus, sizeof(field_element));
        edges[count++][FIELD_LIMBS - 1] = top - 1;
        edges[count++][FIELD_LIMBS - 1] = top;
        edges[count][0] = 1;
        edges[count++][FIELD_LIMBS - 1] = top;
    }
    for (unsigned word = 0; word < FIELD_LIMBS; ++word) {
        unsigned high_bit = word == FIELD_LIMBS - 1 ? (FIELD_BITS - 1) % 64 : 63;
        edges[count++][word] = modulus[word];
        edges[count++][word] = (UINT64_C(1) << high_bit) | 1;
    }
    for (unsigned lo = 0; lo < count; ++lo) {
        for (unsigned hi = 0; hi < count; ++hi) {
            operand a, b;
            for (unsigned c = 0; c < ELEMENTS_PER_CALL * COEFFICIENTS; ++c) {
                unsigned left = (lo + 7 * c) % count;
                unsigned right = (hi + 13 * c) % count;
                memcpy(a + c * FIELD_LIMBS, edges[left], sizeof(field_element));
                memcpy(b + c * FIELD_LIMBS, edges[right], sizeof(field_element));
            }
            check(a, b, 0, 2);
            check_aliases(a, b);
        }
    }
    for (unsigned a_bit = 0; a_bit < FIELD_BITS; ++a_bit) {
        for (unsigned b_bit = 0; b_bit < FIELD_BITS; ++b_bit) {
            operand a = {0}, b = {0};
            for (unsigned lane = 0; lane < ELEMENTS_PER_CALL; ++lane) {
                unsigned offset = lane * ELEMENT_LIMBS;
                unsigned x = (a_bit + 23 * lane) % FIELD_BITS;
                unsigned y = (b_bit + 37 * lane) % FIELD_BITS;
                unsigned ca = (a_bit + lane) % COEFFICIENTS;
                unsigned cb = (b_bit + lane) % COEFFICIENTS;
                a[offset + ca * FIELD_LIMBS + x / 64] = UINT64_C(1) << (x % 64);
                b[offset + cb * FIELD_LIMBS + y / 64] = UINT64_C(1) << (y % 64);
            }
            check(a, b, 0, 2);
        }
    }
}

int main(void) {
    check_abi();
    check_edges();
    uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
    const char *setting = getenv("RANDOM_CASES");
    unsigned long count = setting ? strtoul(setting, NULL, 10) : 200000;
    for (unsigned long i = 0; i < count; ++i) {
        operand a, b;
        random_operand(a, &state);
        random_operand(b, &state);
        if (i % 4 == 0) {
            for (unsigned j = 0; j < OPERAND_LIMBS; ++j)
                a[j] |= UINT64_C(0xffffffff00000000);
            for (unsigned j = 0; j < OPERAND_LIMBS; j += FIELD_LIMBS)
                canonical_input(a + j);
        }
        check(a, b, 0, 2);
        if (i < 1024)
            check_aliases(a, b);
    }
    printf("PASS %lu calls (%lu products, radix-2^32 reference, bitwise remainders, aliases, guards); "
           "AAPCS64 GPR and D-register checks passed\n", cases, cases * ELEMENTS_PER_CALL);
    return 0;
}
