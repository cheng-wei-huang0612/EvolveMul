#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "m4_core.h"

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
    MONTMUL(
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
    MONTMUL(out, a, b);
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

static void check_units(void) {
    const field_element radix_residue = MONTGOMERY_ONE;
    fp2_element one = {0}, i = {0}, expected = {0}, out;
    memcpy(one, radix_residue, sizeof radix_residue);
    memcpy(i + FIELD_LIMBS, radix_residue, sizeof radix_residue);
    subtract_words(expected, modulus, radix_residue);
    MONTMUL(out, i, i);
    if (!matches_result(out, expected)) {
        fputs("FAIL Montgomery i squared\n", stderr);
        exit(1);
    }
    ++cases;
#if LAZY_INPUT
    lift_coefficient(one);
    lift_coefficient(i + FIELD_LIMBS);
#endif
    MONTMUL(out, one, i);
    memset(expected, 0, sizeof expected);
    memcpy(expected + FIELD_LIMBS, radix_residue, sizeof radix_residue);
    if (!matches_result(out, expected)) {
        fputs("FAIL Montgomery identity\n", stderr);
        exit(1);
    }
    ++cases;
}

static void check_endpoints(void) {
    enum { COUNT = LAZY_INPUT ? 8 : 4, PAIRS = COUNT * COUNT };
    field_element edges[COUNT] = {{0}, {1}};
    const field_element two = {2};
    subtract_words(edges[2], modulus, two);
    subtract_words(edges[3], modulus, edges[1]);
#if LAZY_INPUT
    for (unsigned i = 0; i < 4; ++i)
        add_words(edges[i + 4], edges[i], modulus);
#endif
    fp2_element elements[PAIRS];
    for (unsigned i = 0; i < PAIRS; ++i) {
        memcpy(elements[i], edges[i / COUNT], sizeof(field_element));
        memcpy(elements[i] + FIELD_LIMBS, edges[i % COUNT], sizeof(field_element));
    }
    for (unsigned i = 0; i < PAIRS; ++i) {
        TEST_BLOCK(cases) {
            for (unsigned j = 0; j < PAIRS; ++j) {
                check(elements[i], elements[j], 0, 2);
                check_aliases(elements[i], elements[j]);
            }
        }
    }
}

static void check_single_bits(void) {
    const unsigned input_bits = FIELD_BITS + LAZY_INPUT;
    for (unsigned left = 0; left < input_bits; ++left) {
        TEST_BLOCK(cases) {
            for (unsigned right = 0; right < input_bits; ++right) {
                fp2_element a = {0}, b = {0};
                a[(left % 2) * FIELD_LIMBS + left / 64] = UINT64_C(1) << (left % 64);
                b[(right % 2) * FIELD_LIMBS + right / 64] = UINT64_C(1) << (right % 64);
                check(a, b, 0, 2);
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
            MONTMUL(state, state, factor);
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
    TEST_BLOCK(cases) {
        check_abi();
        check_units();
    }
    check_endpoints();
    check_single_bits();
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
                    for (unsigned offset = 0; offset < FP2_LIMBS; offset += FIELD_LIMBS) {
                        canonical_input(a + offset);
#if LAZY_INPUT
                        lift_coefficient(a + offset);
#endif
                    }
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
    printf("PASS %lu cases (independent schoolbook and limb-by-limb REDC, aliases and guards). "
           "AAPCS64 GPR and D-register checks passed\n", cases);
    return 0;
}
