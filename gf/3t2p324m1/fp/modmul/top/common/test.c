#include "field.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static unsigned long cases;
static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);

struct guarded {
    uint64_t before;
    field_element words;
    uint64_t after;
};

/* Radix-2^32 schoolbook product and bitwise division by p. */
static void reference(field_element r, const field_element a,
                      const field_element b, const field_element c) {
    enum { digits = 2 * FIELD_LIMBS };
    uint32_t aa[digits], bb[digits], wide[2 * digits] = {0};
#if FIELD_OPERATION == FIELD_SQR
    b = a;
#elif FIELD_OPERATION == FIELD_MUL_U64
    const field_element word = {b[0]};
    b = word;
#endif
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        aa[2 * i] = (uint32_t)a[i];
        aa[2 * i + 1] = (uint32_t)(a[i] >> 32);
        bb[2 * i] = (uint32_t)b[i];
        bb[2 * i + 1] = (uint32_t)(b[i] >> 32);
    }
    for (unsigned i = 0; i < digits; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < digits; ++j) {
            uint64_t sum = (uint64_t)aa[i] * bb[j] + wide[i + j] + carry;
            wide[i + j] = (uint32_t)sum;
            carry = sum >> 32;
        }
        wide[i + digits] = (uint32_t)carry;
    }
#if FIELD_OPERATION == FIELD_MADD
    uint64_t carry = 0;
    for (unsigned i = 0; i < 2 * digits; ++i) {
        uint32_t addend = i < digits ? (uint32_t)(c[i / 2] >> (32 * (i % 2))) : 0;
        uint64_t sum = (uint64_t)wide[i] + addend + carry;
        wide[i] = (uint32_t)sum;
        carry = sum >> 32;
    }
#else
    (void)c;
#endif
    memset(r, 0, sizeof(field_element));
    for (int bit = 2 * FIELD_BITS - 1; bit >= 0; --bit) {
        uint64_t next = (wide[bit / 32] >> (bit % 32)) & 1;
        for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
            uint64_t top = r[i] >> 63;
            r[i] = (r[i] << 1) | next;
            next = top;
        }
        if (at_least_modulus(r))
            subtract_modulus(r);
    }
}

static void check(const field_element a, const field_element b, const field_element c,
                  unsigned out_slot, unsigned b_slot, unsigned c_slot) {
    field_element initial_out;
    memset(initial_out, 0xff, sizeof initial_out);
    const uint64_t *initial[] = {initial_out, a, b, c};
    struct guarded buffers[4];
    field_element expected;
    for (unsigned i = 0; i < 4; ++i) {
        buffers[i].before = buffers[i].after = guard;
        memcpy(buffers[i].words, initial[i], sizeof(field_element));
    }
    reference(expected, initial[1], initial[b_slot], initial[c_slot]);
    KERNEL(KERNEL_ARGS(buffers[out_slot].words, buffers[1].words,
                       buffers[b_slot].words, buffers[c_slot].words));
    const uint64_t *result = buffers[out_slot].words;
    if (memcmp(expected, result, sizeof expected) || at_least_modulus(result)) {
        fprintf(stderr, "FAIL arithmetic at case %lu, slots out=%u b=%u c=%u\n",
                cases, out_slot, b_slot, c_slot);
        for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
            fprintf(stderr, "limb %u a=%016" PRIx64 " b=%016" PRIx64 " c=%016" PRIx64
                    " got=%016" PRIx64 " expected=%016" PRIx64 "\n", i, initial[1][i],
                    initial[b_slot][i], initial[c_slot][i], result[i], expected[i]);
        }
        exit(1);
    }
    for (unsigned i = 0; i < 4; ++i) {
        if (buffers[i].before != guard || buffers[i].after != guard ||
            (i != out_slot && memcmp(buffers[i].words, initial[i], sizeof(field_element)))) {
            fprintf(stderr, "FAIL guard or input preservation at case %lu, slot=%u\n", cases, i);
            exit(1);
        }
    }
    ++cases;
}

static void check_aliases(const field_element a, const field_element b, const field_element c) {
    check(a, b, c, 1, 2, 3);
#if FIELD_OPERATION == FIELD_MUL || FIELD_OPERATION == FIELD_MADD
    check(a, b, c, 2, 2, 3);
    check(a, b, c, 0, 1, 3);
    check(a, b, c, 1, 1, 3);
#endif
#if FIELD_OPERATION == FIELD_MADD
    check(a, b, c, 3, 2, 3);
    check(a, b, c, 1, 2, 1);
    check(a, b, c, 2, 2, 2);
    check(a, b, c, 1, 1, 1);
#endif
}

static void check_abi(void) {
    const field_element a = {1, 2, 3, 4}, b = {5, 6, 7, 8}, c = {9, 10, 11, 12};
    field_element out;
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
    const field_element p_minus_one = {UINT64_MAX - 1, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47};
    const field_element fixed_edges[] = {
        {0}, {1}, {2}, {3}, {15}, {16}, {17}, {47}, {48}, {49},
        {UINT64_MAX}, {UINT64_MAX - 1}, {UINT64_C(0x8000000000000000)},
        {UINT64_MAX - 2, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 47},
        {UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX, 0},
    };
    field_element edges[48] = {{0}};
    memcpy(edges, fixed_edges, sizeof fixed_edges);
    unsigned count = sizeof fixed_edges / sizeof fixed_edges[0];
    memcpy(edges[count++], p_minus_one, sizeof p_minus_one);
    /* Values immediately below, at and above the two multiples of 2^324. */
    for (unsigned top = 16; top <= 32; top += 16) {
        memcpy(edges[count], modulus, sizeof(field_element));
        edges[count++][FIELD_LIMBS - 1] = top - 1;
        edges[count++][FIELD_LIMBS - 1] = top;
        edges[count][0] = 1;
        edges[count++][FIELD_LIMBS - 1] = top;
    }
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        edges[count++][i] = modulus[i];
        edges[count++][i] = (UINT64_C(1) << (i == FIELD_LIMBS - 1 ? 5 : 63)) | 1;
    }
    for (unsigned i = 0; i < FIELD_LIMBS; ++i) {
        edges[count][i] = UINT64_C(0xaaaaaaaaaaaaaaaa);
        edges[count + 1][i] = UINT64_C(0x5555555555555555);
    }
    count += 2;
    for (unsigned i = 0; i < count; ++i)
        canonical_input(edges[i]);

    const field_element zero = {0};
    for (unsigned i = 0; i < count; ++i) {
#if FIELD_OPERATION == FIELD_SQR
        check(edges[i], zero, zero, 0, 2, 3);
#else
        for (unsigned j = 0; j < count; ++j) {
#if FIELD_OPERATION == FIELD_MADD
            for (unsigned k = 0; k < count; ++k)
                check(edges[i], edges[j], edges[k], 0, 2, 3);
#else
            check(edges[i], edges[j], zero, 0, 2, 3);
#endif
        }
#endif
        check_aliases(edges[i], edges[count - 1 - i], p_minus_one);
    }

    for (unsigned i = 0; i < FIELD_BITS; ++i) {
        field_element a = {0};
        a[i / 64] = UINT64_C(1) << (i % 64);
#if FIELD_OPERATION == FIELD_SQR
        check(a, zero, zero, 0, 2, 3);
#else
        unsigned bits = FIELD_OPERATION == FIELD_MUL_U64 ? 64 : FIELD_BITS;
        for (unsigned j = 0; j < bits; ++j) {
            field_element b = {0};
            b[j / 64] = UINT64_C(1) << (j % 64);
            check(a, b, (i + j) % 2 ? zero : p_minus_one, 0, 2, 3);
        }
#endif
    }
}

int main(void) {
    check_abi();
    check_edges();
    uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
    const char *setting = getenv("RANDOM_CASES");
    unsigned long count = setting ? strtoul(setting, NULL, 10) : 200000;
    for (unsigned long i = 0; i < count; ++i) {
        field_element a, b, c;
        random_element(a, &state);
        random_element(b, &state);
        random_element(c, &state);
        if (i % 4 == 0) {
            for (unsigned j = 0; j < FIELD_LIMBS; ++j)
                a[j] |= UINT64_C(0xffffffff00000000);
            canonical_input(a);
        }
        if (FIELD_OPERATION == FIELD_MUL_U64)
            b[0] = random_word(&state);
        check(a, b, c, 0, 2, 3);
        if (i < 1024)
            check_aliases(a, b, c);
    }
    printf("PASS %lu cases (radix-2^32 product, bitwise remainder, alias and guard checks); AAPCS64 GPR and D-register checks passed\n",
           cases);
    return 0;
}
