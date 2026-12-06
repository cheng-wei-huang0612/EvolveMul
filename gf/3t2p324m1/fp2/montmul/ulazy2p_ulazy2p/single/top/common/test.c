#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "m4_core.h"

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

/* Reduce a lazy result by at most one p and independently check its range. */
static int matches_result(const fp2_element result, const fp2_element expected) {
    for (unsigned offset = 0; offset < FP2_LIMBS; offset += FIELD_LIMBS) {
        field_element residue;
        const uint64_t *coefficient = result + offset;
        if (at_least_modulus(coefficient)) {
            subtract_words(residue, coefficient, modulus);
            if (at_least_modulus(residue))
                return 0;
            coefficient = residue;
        }
        if (memcmp(coefficient, expected + offset, sizeof residue))
            return 0;
    }
    return 1;
}

static void check(const fp2_element a, const fp2_element b, unsigned out_slot, unsigned b_slot) {
    fp2_element initial_out;
    memset(initial_out, 0xff, sizeof initial_out);
    const uint64_t *initial[] = {initial_out, a, b};
    struct guarded buffers[3];
    fp2_element expected;
    for (unsigned i = 0; i < 3; ++i) {
        buffers[i].before = buffers[i].after = guard;
        memcpy(buffers[i].words, initial[i], sizeof(fp2_element));
    }
    reference(expected, a, initial[b_slot]);
    const uint64_t *result = buffers[out_slot].words;
    fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(
        buffers[out_slot].words, buffers[1].words, buffers[b_slot].words);
    if (!matches_result(result, expected)) {
        fprintf(stderr, "FAIL arithmetic at case %lu, slots out=%u b=%u\n", cases, out_slot, b_slot);
        for (unsigned i = 0; i < FP2_LIMBS; ++i) {
            fprintf(stderr, "limb %u a=%016" PRIx64 " b=%016" PRIx64
                    " got=%016" PRIx64 " expected=%016" PRIx64 "\n",
                    i, a[i], initial[b_slot][i], result[i], expected[i]);
        }
        exit(1);
    }
    for (unsigned i = 0; i < 3; ++i) {
        if (buffers[i].before != guard || buffers[i].after != guard ||
            (i != out_slot && memcmp(buffers[i].words, initial[i], sizeof(fp2_element)))) {
            fprintf(stderr, "FAIL guard or input preservation at case %lu, slot=%u\n", cases, i);
            exit(1);
        }
    }
    ++cases;
}

static void check_aliases(const fp2_element a, const fp2_element b) {
    check(a, b, 1, 2);
    check(a, b, 2, 2);
    check(a, b, 0, 1);
    check(a, b, 1, 1);
}

static void check_abi(void) {
    const fp2_element a = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12};
    const fp2_element b = {13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24};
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
    uint64_t sp_before, sp_after, fp_before, fp_after;
    __asm__ volatile("mov %0, sp\n\tmov %1, x29" : "=r"(sp_before), "=r"(fp_before) : : "memory");
    ABI_BARRIER();
    fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(out, a, b);
    ABI_BARRIER();
#undef ABI_BARRIER
    __asm__ volatile("mov %0, sp\n\tmov %1, x29" : "=r"(sp_after), "=r"(fp_after) : : "memory");
    if (sp_before != sp_after || fp_before != fp_after || (sp_after & 15)) {
        fputs("FAIL stack or frame pointer preservation\n", stderr);
        exit(1);
    }
    if (g19 != 19 || g20 != 20 || g21 != 21 || g22 != 22 || g23 != 23 ||
        g24 != 24 || g25 != 25 || g26 != 26 || g27 != 27 || g28 != 28 ||
        d8 != 8 || d9 != 9 || d10 != 10 || d11 != 11 || d12 != 12 || d13 != 13 || d14 != 14 || d15 != 15) {
        fputs("FAIL callee-saved register preservation\n", stderr);
        exit(1);
    }
}

static void check_montgomery_edges(void) {
    const wide_product radix = {[DIGITS] = 1};
    fp2_element one = {0}, i = {0}, minus_one = {0}, known;
    reduce(one, radix);
    memcpy(i + FIELD_LIMBS, one, sizeof(field_element));
    subtract_words(minus_one, modulus, one);
    fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(known, i, i);
    if (!matches_result(known, minus_one)) {
        fputs("FAIL Montgomery i squared\n", stderr);
        exit(1);
    }
    ++cases;

    const fp2_element mixed = {37, 0, UINT64_MAX, 1, 0, 47, [FIELD_LIMBS] = UINT64_MAX};
    fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(known, mixed, one);
    if (!matches_result(known, mixed)) {
        fputs("FAIL Montgomery one\n", stderr);
        exit(1);
    }
    ++cases;

    fp2_element lifted;
    memcpy(lifted, mixed, sizeof lifted);
    for (unsigned offset = 0; offset < FP2_LIMBS; offset += FIELD_LIMBS) {
        lift_coefficient(lifted + offset);
        lift_coefficient(one + offset);
    }
    fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(known, lifted, one);
    if (!matches_result(known, mixed)) {
        fputs("FAIL Montgomery one with lifted representatives\n", stderr);
        exit(1);
    }
    ++cases;

    /* The positive Gauss lift gives real dividends 2p and 2p+R in these cases. */
    const fp2_element zero = {0};
    const fp2_element unit_imag = {[FIELD_LIMBS] = 1};
    const fp2_element radix_half = {[3] = 1};
    const fp2_element radix_half_plus_i = {[3] = 1, [FIELD_LIMBS] = 1};
    check(unit_imag, zero, 0, 2);
    check(radix_half_plus_i, radix_half, 0, 2);

    /* Squaring p-1 carries into bit 384 when forming the reduction multiplier. */
    const fp2_element raw_minus_one = {
        UINT64_MAX - 1, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47
    };
    check(raw_minus_one, raw_minus_one, 0, 2);
}

static void check_edges(void) {
    const field_element fixed[] = {
        {0}, {1}, {2}, {15}, {16}, {17}, {47}, {48}, {49},
        {UINT64_MAX}, {UINT64_MAX - 1}, {UINT64_C(0x8000000000000000)},
        {UINT64_MAX - 1, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47},
        {UINT64_MAX - 2, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47},
    };
    field_element edges[40] = {{0}};
    memcpy(edges, fixed, sizeof fixed);
    unsigned count = sizeof fixed / sizeof fixed[0];
    /* Cover the radix-2^324 fold boundaries and packed-limb carry transitions. */
    for (unsigned top = 16; top <= 32; top += 16) {
        memcpy(edges[count], modulus, sizeof(field_element));
        edges[count++][FIELD_LIMBS - 1] = top - 1;
        edges[count++][FIELD_LIMBS - 1] = top;
        edges[count][0] = 1;
        edges[count++][FIELD_LIMBS - 1] = top;
    }
    for (unsigned word = 0; word < FIELD_LIMBS; ++word) {
        edges[count++][word] = modulus[word];
        edges[count++][word] = (UINT64_C(1) << (word == FIELD_LIMBS - 1 ? 5 : 63)) | 1;
    }
    for (unsigned lo = 0; lo < count; ++lo) {
        TEST_BLOCK(cases) {
            for (unsigned hi = 0; hi < count; ++hi) {
                fp2_element a, b;
                memcpy(a, edges[lo], sizeof(field_element));
                memcpy(a + FIELD_LIMBS, edges[hi], sizeof(field_element));
                memcpy(b, edges[count - 1 - hi], sizeof(field_element));
                memcpy(b + FIELD_LIMBS, edges[count - 1 - lo], sizeof(field_element));
                check(a, b, 0, 2);
                check_aliases(a, b);
            }
        }
    }
    for (unsigned a_bit = 0; a_bit < LAZY_BITS; ++a_bit) {
        TEST_BLOCK(cases) {
            for (unsigned b_bit = 0; b_bit < LAZY_BITS; ++b_bit) {
                fp2_element a = {0}, b = {0};
                a[(a_bit % 2) * FIELD_LIMBS + a_bit / 64] = UINT64_C(1) << (a_bit % 64);
                b[(b_bit % 2) * FIELD_LIMBS + b_bit / 64] = UINT64_C(1) << (b_bit % 64);
                check(a, b, 0, 2);
            }
        }
    }
}

static void check_lazy_edges(void) {
    const field_element edges[] = {
        {0}, {1},
        {UINT64_MAX - 1, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47},
        {UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47},
        {[FIELD_LIMBS - 1] = 48},
        {UINT64_MAX - 3, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 95},
        {UINT64_MAX - 2, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 95},
    };
    const unsigned count = sizeof edges / sizeof edges[0];
    fp2_element operands[count * count];
    for (unsigned i = 0; i < count * count; ++i) {
        memcpy(operands[i], edges[i / count], sizeof(field_element));
        memcpy(operands[i] + FIELD_LIMBS, edges[i % count], sizeof(field_element));
    }
    for (unsigned i = 0; i < count * count; ++i) {
        TEST_BLOCK(cases) {
            for (unsigned j = 0; j < count * count; ++j) {
                check(operands[i], operands[j], 0, 2);
                check_aliases(operands[i], operands[j]);
            }
        }
    }
}

static void check_feedback(void) {
    uint64_t seed = UINT64_C(0xa54ff53a5f1d36f1);
    for (unsigned chain = 0; chain < 32; ++chain) {
        fp2_element state, expected, next, factor;
        random_element(state, &seed);
        memcpy(expected, state, sizeof expected);
        random_element(factor, &seed);
        for (unsigned step = 0; step < 16; ++step) {
            reference(next, expected, factor);
            fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(state, state, factor);
            if (!matches_result(state, next)) {
                fprintf(stderr, "FAIL lazy feedback at chain %u, step %u\n", chain, step);
                exit(1);
            }
            memcpy(expected, next, sizeof expected);
            ++cases;
        }
    }
}

int main(void) {
    m4_test_setup();
    init_inverse_radix();
    TEST_BLOCK(cases) {
        check_abi();
        check_montgomery_edges();
    }
    check_edges();
    check_lazy_edges();
    TEST_BLOCK(cases) {
        check_feedback();
    }
    uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
    const char *setting = getenv("RANDOM_CASES");
    unsigned long count = setting ? strtoul(setting, NULL, 10) : 200000;
    unsigned long first = 0;
    while (first < count) {
        const unsigned long last = test_block_end_index(first, count);
        const uint64_t saved_state = state;
        TEST_BLOCK(cases) {
            state = saved_state;
            for (unsigned long i = first; i < last; ++i) {
                fp2_element a, b;
                random_element(a, &state);
                random_element(b, &state);
                if (i % 4 == 0) {
                    for (unsigned j = 0; j < FP2_LIMBS; ++j)
                        a[j] |= UINT64_C(0xffffffff00000000);
                    canonical_input(a);
                    canonical_input(a + FIELD_LIMBS);
                    lift_coefficient(a);
                    lift_coefficient(a + FIELD_LIMBS);
                }
                check(a, b, 0, 2);
                if (i < 1024)
                    check_aliases(a, b);
            }
        }
        first = last;
    }
#ifdef M4_VALIDATE_P_CORE
    puts("Native correctness core: Apple M4 P-core, zero E-core retired instructions in accepted blocks");
#endif
    printf("PASS %lu cases (radix-2^32 products, bitwise remainder, independent Montgomery inverse, alias and guard checks); "
           "AAPCS64 GPR and D-register checks passed\n", cases);
    return 0;
}
