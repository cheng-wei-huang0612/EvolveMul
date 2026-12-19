#include "field.h"

#ifdef M4_E_CORE
#include "m4_pmu.h"
#endif
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);

struct guarded {
    uint64_t before;
    operand words;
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

static void check(const operand a, const operand b, unsigned out_slot, unsigned b_slot) {
    operand initial_out;
    memset(initial_out, 0xff, sizeof initial_out);
    const uint64_t *initial[] = {initial_out, a, b};
    struct guarded buffers[3];
    for (unsigned i = 0; i < 3; ++i) {
        buffers[i].before = buffers[i].after = guard;
        memcpy(buffers[i].words, initial[i], sizeof(operand));
    }
    MONTMUL4(buffers[out_slot].words, buffers[1].words, buffers[b_slot].words);
    for (unsigned slot = 0; slot < BATCH_SIZE; ++slot) {
        const unsigned offset = slot * FP2_LIMBS;
        const uint64_t *result = buffers[out_slot].words + offset;
        fp2_element expected;
        reference(expected, a + offset, initial[b_slot] + offset);
        if (memcmp(expected, result, sizeof expected) ||
            at_least_modulus(result) || at_least_modulus(result + FIELD_LIMBS)) {
            fprintf(stderr, "FAIL arithmetic at batch %lu, product %u, buffers out=%u b=%u\n",
                    cases, slot, out_slot, b_slot);
            for (unsigned i = 0; i < FP2_LIMBS; ++i)
                fprintf(stderr, "limb %u a=%016" PRIx64 " b=%016" PRIx64
                        " got=%016" PRIx64 " expected=%016" PRIx64 "\n",
                        i, a[offset + i], initial[b_slot][offset + i], result[i], expected[i]);
            exit(1);
        }
    }
    for (unsigned i = 0; i < 3; ++i) {
        if (buffers[i].before != guard || buffers[i].after != guard ||
            (i != out_slot && memcmp(buffers[i].words, initial[i], sizeof(operand)))) {
            fprintf(stderr, "FAIL guard or input preservation at batch %lu, buffer %u\n", cases, i);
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
    const operand a = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12};
    const operand b = {13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24};
    operand out;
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
    MONTMUL4(out, a, b);
    ABI_BARRIER();
#undef ABI_BARRIER
    if (g19 != 19 || g20 != 20 || g21 != 21 || g22 != 22 || g23 != 23 ||
        g24 != 24 || g25 != 25 || g26 != 26 || g27 != 27 || g28 != 28 ||
        d8 != 8 || d9 != 9 || d10 != 10 || d11 != 11 || d12 != 12 || d13 != 13 || d14 != 14 || d15 != 15) {
        fputs("FAIL callee-saved register preservation\n", stderr);
        exit(1);
    }
}

static void check_units(void) {
    const field_element radix_residue = MONTGOMERY_ONE;
    fp2_element one = {0}, imaginary_one = {0};
    operand a = {0}, b = {0}, expected = {0}, out;
    memcpy(one, radix_residue, sizeof radix_residue);
    memcpy(imaginary_one + FIELD_LIMBS, radix_residue, sizeof radix_residue);

    /* i*i, a lifted 1*i, 0*1 and 1*1 with a lifted right operand. */
    memcpy(a, imaginary_one, sizeof imaginary_one);
    memcpy(b, imaginary_one, sizeof imaginary_one);
    subtract_words(expected, modulus, radix_residue);

    memcpy(a + FP2_LIMBS, one, sizeof one);
    lift_coefficient(a + FP2_LIMBS);
    memcpy(b + FP2_LIMBS, imaginary_one, sizeof imaginary_one);
    lift_coefficient(b + FP2_LIMBS + FIELD_LIMBS);
    memcpy(expected + FP2_LIMBS, imaginary_one, sizeof imaginary_one);

    memcpy(b + 2 * FP2_LIMBS, one, sizeof one);

    memcpy(a + 3 * FP2_LIMBS, one, sizeof one);
    memcpy(b + 3 * FP2_LIMBS, one, sizeof one);
    lift_coefficient(b + 3 * FP2_LIMBS);
    memcpy(expected + 3 * FP2_LIMBS, one, sizeof one);

    MONTMUL4(out, a, b);
    if (memcmp(out, expected, sizeof out)) {
        fputs("FAIL Montgomery unit batch\n", stderr);
        exit(1);
    }
    ++cases;
}

static void check_endpoints(void) {
    enum { COUNT = 8, PAIRS = COUNT * COUNT };
    field_element edges[COUNT] = {{0}, {1}};
    const field_element two = {2};
    subtract_words(edges[2], modulus, two);
    subtract_words(edges[3], modulus, edges[1]);
    for (unsigned i = 0; i < COUNT / 2; ++i)
        add_words(edges[i + COUNT / 2], edges[i], modulus);

    fp2_element elements[PAIRS];
    for (unsigned i = 0; i < PAIRS; ++i) {
        memcpy(elements[i], edges[i / COUNT], sizeof(field_element));
        memcpy(elements[i] + FIELD_LIMBS, edges[i % COUNT], sizeof(field_element));
    }
    for (unsigned left = 0; left < PAIRS; ++left) {
        for (unsigned right = 0; right < PAIRS; right += BATCH_SIZE) {
            operand a, b;
            for (unsigned slot = 0; slot < BATCH_SIZE; ++slot) {
                memcpy(a + slot * FP2_LIMBS, elements[(left + slot) % PAIRS], sizeof(fp2_element));
                memcpy(b + slot * FP2_LIMBS, elements[right + slot], sizeof(fp2_element));
            }
            check(a, b, 0, 2);
            check_aliases(a, b);
        }
    }
}

static void check_single_bits(void) {
    const unsigned input_bits = FIELD_BITS + 1;
    for (unsigned left = 0; left < input_bits; ++left) {
        for (unsigned right = 0; right < input_bits; right += BATCH_SIZE) {
            operand a = {0}, b = {0};
            for (unsigned slot = 0; slot < BATCH_SIZE && right + slot < input_bits; ++slot) {
                unsigned bit = right + slot;
                unsigned offset = slot * FP2_LIMBS;
                a[offset + (left % 2) * FIELD_LIMBS + left / 64] = UINT64_C(1) << (left % 64);
                b[offset + (bit % 2) * FIELD_LIMBS + bit / 64] = UINT64_C(1) << (bit % 64);
            }
            check(a, b, 0, 2);
        }
    }
}

int main(void) {
#ifdef M4_E_CORE
    struct counters before[2];
    m4_request_qos();
    read_counters(before);
#endif
    check_abi();
    check_units();
    check_endpoints();
    check_single_bits();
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
            for (unsigned offset = 0; offset < OPERAND_LIMBS; offset += FIELD_LIMBS) {
                canonical_input(a + offset);
                lift_coefficient(a + offset);
            }
        }
        check(a, b, 0, 2);
        if (i < 1024)
            check_aliases(a, b);
    }
#ifdef M4_E_CORE
    struct counters delta;
    if (!m4_target_delta(before, &delta)) {
        fputs("Correctness run did not stay on the E-core performance level\n", stderr);
        return 75;
    }
    puts("E-core PMU residency verified for the full correctness suite");
#endif
    printf("PASS %lu batches (%lu products; independent schoolbook and limb-by-limb REDC, aliases and guards). "
           "AAPCS64 GPR and D-register checks passed\n", cases, BATCH_SIZE * cases);
    return 0;
}
