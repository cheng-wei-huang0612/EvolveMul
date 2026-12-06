#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { WIDE_LIMBS = 2 * FIELD_LIMBS };
typedef uint64_t wide_product[WIDE_LIMBS];

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);

struct guarded {
    uint64_t before;
    operand words;
    uint64_t after;
};

static void schoolbook(wide_product out, const uint64_t *a, const uint64_t *b, unsigned b_words) {
    memset(out, 0, sizeof(wide_product));
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < b_words; ++j) {
            __uint128_t acc = (__uint128_t)a[i] * b[j] + out[i + j] + carry;
            out[i + j] = (uint64_t)acc;
            carry = (uint64_t)(acc >> 64);
        }
        out[i + b_words] = carry;
    }
}

static void reduce_bits(uint64_t *out, const wide_product wide) {
    /* The top FIELD_BITS-1 bits are already a remainder. Copy that prefix
       before the bitwise scan. Two complete products fit in 2*FIELD_BITS+1 bits. */
    enum { SCAN_BITS = FIELD_BITS + 2, START = SCAN_BITS / 64, SHIFT = SCAN_BITS % 64 };
    for (unsigned i = 0; i < FIELD_LIMBS; ++i)
        out[i] = (wide[START + i] >> SHIFT) | (wide[START + i + 1] << (64 - SHIFT));

    for (unsigned bit = SCAN_BITS; bit-- > 0;) {
        uint64_t next = (wide[bit / 64] >> (bit % 64)) & 1;
        for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
            uint64_t carry = out[i] >> 63;
            out[i] = (out[i] << 1) | next;
            next = carry;
        }
        if (at_least_modulus(out))
            subtract_words(out, out, modulus);
    }
}

static inline void add_wide(wide_product out, const uint64_t *a, unsigned words) {
    uint64_t carry = 0;
    for (unsigned i = 0; i < WIDE_LIMBS; ++i) {
        __uint128_t sum = (__uint128_t)out[i] + (i < words ? a[i] : 0) + carry;
        out[i] = (uint64_t)sum;
        carry = (uint64_t)(sum >> 64);
    }
}

#if FIELD_COEFFICIENTS == 2
static int wide_less(const wide_product a, const wide_product b) {
    for (unsigned i = WIDE_LIMBS; i-- > 0;)
        if (a[i] != b[i])
            return a[i] < b[i];
    return 0;
}

static void subtract_wide(wide_product out, const wide_product a, const wide_product b) {
    uint64_t borrow = 0;
    for (unsigned i = 0; i < WIDE_LIMBS; ++i) {
        __uint128_t subtrahend = (__uint128_t)b[i] + borrow;
        uint64_t word = a[i];
        out[i] = word - (uint64_t)subtrahend;
        borrow = word < subtrahend;
    }
}

static void reference_fp2(uint64_t *out, const uint64_t *a, const uint64_t *b) {
    wide_product left, right;
    schoolbook(left, a, b, FIELD_LIMBS);
    schoolbook(right, a + FIELD_LIMBS, b + FIELD_LIMBS, FIELD_LIMBS);
    const int negative = wide_less(left, right);
    subtract_wide(left, negative ? right : left, negative ? left : right);
    reduce_bits(out, left);
    const field_element zero = {0};
    if (negative && memcmp(out, zero, sizeof zero))
        subtract_words(out, modulus, out);

    schoolbook(left, a, b + FIELD_LIMBS, FIELD_LIMBS);
    schoolbook(right, a + FIELD_LIMBS, b, FIELD_LIMBS);
    add_wide(left, right, WIDE_LIMBS);
    reduce_bits(out + FIELD_LIMBS, left);
}
#endif

static void reference(operand out, const operand a, const operand b, const operand c) {
#if FIELD_COEFFICIENTS == 2
    (void)c;
    for (unsigned i = 0; i < OPERAND_LIMBS; i += ELEMENT_LIMBS)
        reference_fp2(out + i, a + i, b + i);
#else
    wide_product product;
#if FIELD_OPERATION == FIELD_SQR
    b = a;
#endif
    schoolbook(product, a, b, FIELD_OPERATION == FIELD_MUL_U64 ? 1 : FIELD_LIMBS);
#if FIELD_OPERATION == FIELD_MADD
    add_wide(product, c, FIELD_LIMBS);
#else
    (void)c;
#endif
    reduce_bits(out, product);
#endif
}

static void check(const operand a, const operand b, const operand c,
                  unsigned out_slot, unsigned b_slot, unsigned c_slot) {
    operand initial_out, expected;
    memset(initial_out, 0xff, sizeof initial_out);
    const uint64_t *initial[] = {initial_out, a, b, c};
    /* The first operand begins eight bytes into a 16-byte-aligned array. */
    _Alignas(16) struct guarded buffers[4];
    for (unsigned i = 0; i < 4; ++i) {
        buffers[i].before = buffers[i].after = guard;
        memcpy(buffers[i].words, initial[i], sizeof(operand));
    }
    reference(expected, a, initial[b_slot], initial[c_slot]);
    KERNEL(KERNEL_ARGS(buffers[out_slot].words, buffers[1].words,
                       buffers[b_slot].words, buffers[c_slot].words));
    const uint64_t *result = buffers[out_slot].words;
    if (memcmp(expected, result, sizeof expected)) {
        fprintf(stderr, "FAIL arithmetic at call %lu, slots out=%u b=%u c=%u\n",
                cases, out_slot, b_slot, c_slot);
        for (unsigned i = 0; i < OPERAND_LIMBS; ++i)
            fprintf(stderr, "limb %u a=%016" PRIx64 " b=%016" PRIx64 " c=%016" PRIx64
                    " got=%016" PRIx64 " expected=%016" PRIx64 "\n",
                    i, a[i], initial[b_slot][i], initial[c_slot][i], result[i], expected[i]);
        exit(1);
    }
    for (unsigned i = 0; i < OPERAND_LIMBS; i += FIELD_LIMBS)
        if (at_least_modulus(result + i)) {
            fprintf(stderr, "FAIL noncanonical coefficient at call %lu, limb %u\n", cases, i);
            exit(1);
        }
    for (unsigned i = 0; i < 4; ++i)
        if (buffers[i].before != guard || buffers[i].after != guard ||
            (i != out_slot && memcmp(buffers[i].words, initial[i], sizeof(operand)))) {
            fprintf(stderr, "FAIL guard or input preservation at call %lu, slot %u\n", cases, i);
            exit(1);
        }
    ++cases;
}

static void check_aliases(const operand a, const operand b, const operand c) {
#if FIELD_OPERATION == FIELD_MADD
    /* Enumerate the possible exact-equality partitions of a, b, c and out. */
    for (unsigned b_slot = 1; b_slot <= 2; ++b_slot) {
        for (unsigned c_slot = 1; c_slot <= 3; ++c_slot) {
            if (b_slot == 1 && c_slot == 2)
                continue;
            if (b_slot != 2 || c_slot != 3)
                check(a, b, c, 0, b_slot, c_slot);
            check(a, b, c, 1, b_slot, c_slot);
            if (b_slot != 1)
                check(a, b, c, b_slot, b_slot, c_slot);
            if (c_slot != 1 && c_slot != b_slot)
                check(a, b, c, c_slot, b_slot, c_slot);
        }
    }
#else
    check(a, b, c, 1, 2, 3);
#if FIELD_OPERATION == FIELD_MUL
    check(a, b, c, 2, 2, 3);
    check(a, b, c, 0, 1, 3);
    check(a, b, c, 1, 1, 3);
#endif
#endif
}

static void check_abi(void) {
    const operand a = {1, 2, 3, 4}, b = {5, 6, 7, 8}, c = {9, 10, 11, 12};
    operand out;
    (void)b;
    (void)c;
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
    KERNEL(KERNEL_ARGS(out, a, b, c));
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
#if FIELD_COEFFICIENTS == 2
    operand unit = {0}, expected = {0}, result;
    for (unsigned i = 0; i < OPERAND_LIMBS; i += ELEMENT_LIMBS) {
        unit[i + FIELD_LIMBS] = 1;
        memcpy(expected + i, modulus, sizeof(field_element));
        --expected[i];
    }
    KERNEL(result, unit, unit);
    if (memcmp(expected, result, sizeof result)) {
        fputs("FAIL i squared\n", stderr);
        exit(1);
    }
    ++cases;
#endif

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
    for (unsigned factor = 1; factor < MODULUS_FACTOR; ++factor) {
        uint64_t top = (uint64_t)factor << (FOLD_BIT % 64);
        memcpy(edges[count], modulus, sizeof(field_element));
        edges[count++][FIELD_LIMBS - 1] = top - 1;
        edges[count++][FIELD_LIMBS - 1] = top;
        edges[count][0] = 1;
        edges[count++][FIELD_LIMBS - 1] = top;
    }
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        const unsigned high_bit = i == FIELD_LIMBS - 1 ? (FIELD_BITS - 1) % 64 : 63;
        edges[count++][i] = modulus[i];
        edges[count++][i] = (UINT64_C(1) << high_bit) | 1;
    }
    for (unsigned left = 0; left < count; ++left) {
        for (unsigned right = 0; right < count; ++right) {
            operand a, b, c;
            for (unsigned i = 0; i < OPERAND_LIMBS / FIELD_LIMBS; ++i) {
                memcpy(a + i * FIELD_LIMBS, edges[(left + 7 * i) % count], sizeof(field_element));
                memcpy(b + i * FIELD_LIMBS, edges[(right + 13 * i) % count], sizeof(field_element));
                memcpy(c + i * FIELD_LIMBS, edges[(left + right + 19 * i) % count],
                       sizeof(field_element));
            }
            check(a, b, c, 0, 2, 3);
            if (left == right)
                check_aliases(a, b, c);
        }
    }
#if FIELD_OPERATION == FIELD_MADD
    operand max;
    memcpy(max, modulus, sizeof max);
    --max[0];
    check(max, max, max, 0, 2, 3);
    check_aliases(max, max, max);
#endif

    const unsigned right_bits = FIELD_OPERATION == FIELD_SQR ? 1 :
                                FIELD_OPERATION == FIELD_MUL_U64 ? 64 : FIELD_BITS;
    const operand zero = {0};
    for (unsigned left = 0; left < FIELD_BITS; ++left) {
        for (unsigned right = 0; right < right_bits; ++right) {
            operand a = {0}, b = {0};
            for (unsigned slot = 0; slot < ELEMENTS_PER_CALL; ++slot) {
                unsigned x = (left + 23 * slot) % FIELD_BITS;
                unsigned y = (right + 37 * slot) % right_bits;
                unsigned ca = (left + slot) % FIELD_COEFFICIENTS;
                unsigned cb = (right + slot) % FIELD_COEFFICIENTS;
                a[slot * ELEMENT_LIMBS + ca * FIELD_LIMBS + x / 64] = UINT64_C(1) << (x % 64);
                b[slot * ELEMENT_LIMBS + cb * FIELD_LIMBS + y / 64] = UINT64_C(1) << (y % 64);
            }
            check(a, b, zero, 0, 2, 3);
        }
    }
}

int main(void) {
    check_abi();
    check_edges();
    uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
    const char *setting = getenv("RANDOM_CASES");
    const unsigned long count = setting ? strtoul(setting, NULL, 10) : 200000;
    for (unsigned long i = 0; i < count; ++i) {
        operand a, b, c;
        random_operand(a, &state);
        random_operand(b, &state);
        random_operand(c, &state);
        if (FIELD_OPERATION == FIELD_MUL_U64)
            b[0] = random_word(&state);
        if (i % 4 == 0) {
            for (unsigned j = 0; j < OPERAND_LIMBS; ++j)
                a[j] |= UINT64_C(0xffffffff00000000);
            for (unsigned j = 0; j < OPERAND_LIMBS; j += FIELD_LIMBS)
                canonical_input(a + j);
        }
        check(a, b, c, 0, 2, 3);
        if (i < 1024)
            check_aliases(a, b, c);
    }
    printf("PASS %lu calls (%lu operations, uint128 schoolbook, bitwise remainder, aliases and guards). "
           "AAPCS64 GPR and D-register checks passed\n", cases, cases * ELEMENTS_PER_CALL);
    return 0;
}
