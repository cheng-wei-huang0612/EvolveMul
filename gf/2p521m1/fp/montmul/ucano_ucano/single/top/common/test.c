#include "field.h"
#include "settings.h"

#include <inttypes.h>
#include <limits.h>
#include <stdbool.h>
#include <string.h>

enum { DIGITS = 2 * FIELD_LIMBS, WIDE_DIGITS = 2 * DIGITS };
typedef uint32_t wide_t[WIDE_DIGITS];

static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);
static unsigned long cases;
static field_t inverse_radix = {1};

struct guarded {
    _Alignas(16) uint64_t before;
    element_t words;
    uint64_t after;
};

_Static_assert(sizeof(uint64_t) == 8, "Guarded limbs require eight-byte words");
uint64_t abi_check(element_t out, const element_t a, const element_t b);

static void fail(const char *message) {
    fprintf(stderr, "FAIL %s (after %lu cases)\n", message, cases);
    exit(EXIT_FAILURE);
}

/* A radix-2^32 schoolbook multiply independent of the assembly. */
static void schoolbook(wide_t out, const field_t a, const field_t b) {
    uint32_t aa[DIGITS], bb[DIGITS];
    memset(out, 0, sizeof(wide_t));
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

/* Long division keeps a remainder below p, so shifting needs at most 2p-1. */
static void reduce(field_t out, const wide_t wide) {
    memset(out, 0, sizeof(field_t));
    for (unsigned bit = WIDE_DIGITS * 32; bit-- > 0;) {
        uint64_t carry = (wide[bit / 32] >> (bit % 32)) & 1;
        for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
            uint64_t next = out[j] >> 63;
            out[j] = (out[j] << 1) | carry;
            carry = next;
        }
        /* The shifted remainder may have one bit above the limb array.
           In that case subtracting p modulo R consumes this carry. */
        if (carry || field_compare(out, MODULUS) >= 0)
            field_subtract(out, out, MODULUS);
    }
}

static void radix_constants(void) {
    const wide_t radix = {[DIGITS] = 1};
    field_t one;
    reduce(one, radix);
    if (field_compare(one, MONT_ONE))
        fail("Montgomery one constant");
    /* Modular halving of 1 gives R^-1 without invoking Montgomery reduction. */
    for (unsigned bit = 0; bit < 64 * FIELD_LIMBS; ++bit) {
        uint64_t high = 0;
        if (inverse_radix[0] & 1) {
            uint64_t carry = 0;
            for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
                __uint128_t sum = (__uint128_t)inverse_radix[j] + MODULUS[j] + carry;
                inverse_radix[j] = (uint64_t)sum;
                carry = (uint64_t)(sum >> 64);
            }
            high = carry << 63;
        }
        for (unsigned j = FIELD_LIMBS; j-- > 0;) {
            uint64_t next = inverse_radix[j] << 63;
            inverse_radix[j] = (inverse_radix[j] >> 1) | high;
            high = next;
        }
    }
    if (field_compare(inverse_radix, MONT_R_INV))
        fail("Montgomery radix inverse constant");
}

#if FIELD_DEGREE == 2
static bool wide_less(const wide_t a, const wide_t b) {
    for (unsigned j = WIDE_DIGITS; j-- > 0;)
        if (a[j] != b[j])
            return a[j] < b[j];
    return false;
}

static void wide_subtract(wide_t out, const wide_t a, const wide_t b) {
    uint64_t borrow = 0;
    for (unsigned j = 0; j < WIDE_DIGITS; ++j) {
        uint64_t right = (uint64_t)b[j] + borrow;
        out[j] = (uint32_t)(a[j] - right);
        borrow = a[j] < right;
    }
    if (borrow)
        fail("reference wide subtraction bound");
}

static void wide_add(wide_t out, const wide_t a, const wide_t b) {
    uint64_t carry = 0;
    for (unsigned j = 0; j < WIDE_DIGITS; ++j) {
        uint64_t sum = (uint64_t)a[j] + b[j] + carry;
        out[j] = (uint32_t)sum;
        carry = sum >> 32;
    }
    if (carry)
        fail("reference wide addition bound");
}
#endif

static void reference(element_t out, const element_t a, const element_t b) {
    wide_t product;
#if FIELD_DEGREE == 2
    wide_t left, right;
    const field_t zero = {0};
    /* Multiply directly in the polynomial basis with i^2 = -1. */
    schoolbook(left, a, b);
    schoolbook(right, a + FIELD_LIMBS, b + FIELD_LIMBS);
    bool negative = wide_less(left, right);
    wide_subtract(product, negative ? right : left, negative ? left : right);
    reduce(out, product);
    if (negative && field_compare(out, zero))
        field_subtract(out, MODULUS, out);

    schoolbook(left, a, b + FIELD_LIMBS);
    schoolbook(right, a + FIELD_LIMBS, b);
    wide_add(product, left, right);
    reduce(out + FIELD_LIMBS, product);
#else
    schoolbook(product, a, b);
    reduce(out, product);
#endif
    for (unsigned coefficient = 0; coefficient < FIELD_DEGREE; ++coefficient) {
        uint64_t *c = out + coefficient * FIELD_LIMBS;
        schoolbook(product, c, inverse_radix);
        reduce(c, product);
    }
}

static void invoke(element_t out, const element_t a, const element_t b) {
#if FIELD_SQUARE
    (void)b;
    KERNEL(out, a);
#else
    KERNEL(out, a, b);
#endif
}

static void check(const element_t a, const element_t b, const element_t expected,
                  unsigned out_index, unsigned b_index) {
    const uint64_t *initial[] = {NULL, a, b};
    struct guarded buffers[3];
    for (unsigned j = 0; j < 3; ++j) {
        buffers[j].before = guard + j;
        buffers[j].after = ~(guard + j);
        if (initial[j])
            memcpy(buffers[j].words, initial[j], sizeof(element_t));
        else
            memset(buffers[j].words, 0xff, sizeof(element_t));
    }

    const uint64_t *result = buffers[out_index].words;
    invoke(buffers[out_index].words, buffers[1].words, buffers[b_index].words);
    for (unsigned j = 0; j < FIELD_DEGREE; ++j)
        if (field_compare(result + j * FIELD_LIMBS, MODULUS) >= 0)
            fail("canonical output");
    if (memcmp(result, expected, sizeof(element_t))) {
        fprintf(stderr, "Alias slots out=%u a=1 b=%u\n", out_index, b_index);
        for (unsigned j = 0; j < ELEMENT_LIMBS; ++j)
            fprintf(stderr, "limb %u: a=%016" PRIx64 " b=%016" PRIx64
                    " expected=%016" PRIx64 " got=%016" PRIx64 "\n",
                    j, a[j], (b_index == 1 ? a : b)[j], expected[j], result[j]);
        fail("arithmetic");
    }
    for (unsigned j = 0; j < 3; ++j) {
        if (buffers[j].before != guard + j || buffers[j].after != ~(guard + j))
            fail("buffer guard");
        if (j != out_index && initial[j] && memcmp(initial[j], buffers[j].words, sizeof(element_t)))
            fail("input preservation");
    }
    ++cases;
}

static void check_pair(const element_t a, const element_t b, bool aliases) {
    element_t expected;
#if FIELD_SQUARE
    reference(expected, a, a);
    check(a, a, expected, 0, 1);
    if (aliases)
        check(a, a, expected, 1, 1);
    (void)b;
#else
    reference(expected, a, b);
    check(a, b, expected, 0, 2);
    if (aliases) {
        check(a, b, expected, 1, 2);
        check(a, b, expected, 2, 2);
        reference(expected, a, a);
        check(a, b, expected, 0, 1);
        check(a, b, expected, 1, 1);
    }
#endif
}

static void identities(const field_t p_minus_one) {
    element_t one = {0};
    memcpy(one, MONT_ONE, sizeof(field_t));
    element_t out;
    if (abi_check(out, one, one) || memcmp(out, one, sizeof(element_t)))
        fail("AAPCS64 x19-x29, d8-d15, stack canary or Montgomery identity");
    ++cases;

#if FIELD_DEGREE == 2
    element_t imaginary_unit = {0}, expected = {0};
    memcpy(imaginary_unit + FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    field_subtract(expected, MODULUS, MONT_ONE);
    check(imaginary_unit, imaginary_unit, expected, 0, 1);
    check(imaginary_unit, imaginary_unit, expected, 1, 1);

    /* The subtraction paths reach 1 and 2p-1. The sum reaches 2p-2. */
    element_t real_max = {0}, imaginary_max = {0}, both_max = {0};
    memcpy(real_max, p_minus_one, sizeof(field_t));
    memcpy(imaginary_max + FIELD_LIMBS, p_minus_one, sizeof(field_t));
    memcpy(both_max, p_minus_one, sizeof(field_t));
    memcpy(both_max + FIELD_LIMBS, p_minus_one, sizeof(field_t));
    check_pair(real_max, both_max, true);
    check_pair(imaginary_max, both_max, true);
    check_pair(both_max, both_max, true);
#endif
#if !FIELD_SQUARE
    element_t raw = {0};
    memcpy(raw, p_minus_one, sizeof(field_t));
    check(raw, one, raw, 0, 2);
    check(one, raw, raw, 1, 2);
#elif FIELD_DEGREE == 1
    (void)p_minus_one;
#endif
}

static void check_edges(void) {
    const field_t raw_one = {1};
    field_t edges[6 + 3 * (FIELD_LIMBS - 1)] = {{0}};
    memcpy(edges[1], raw_one, sizeof(field_t));
    memcpy(edges[2], MONT_ONE, sizeof(field_t));
    field_subtract(edges[3], MODULUS, raw_one);
    field_subtract(edges[4], edges[3], raw_one);

    // Squaring p - sqrt(R) gives a Montgomery result of one. Its REDC
    // intermediate is p + 1, exercising the final subtraction of p.
    field_t radix_root = {0};
    radix_root[FIELD_LIMBS / 2] = UINT64_C(1) << (32 * (FIELD_LIMBS % 2));
    field_subtract(edges[5], MODULUS, radix_root);
    unsigned count = 6;
    for (unsigned j = 1; j < FIELD_LIMBS; ++j) {
        edges[count + 1][j] = 1;
        edges[count + 2][j] = 1;
        edges[count + 2][0] = 1;
        field_subtract(edges[count], edges[count + 1], raw_one);
        count += 3;
    }
    identities(edges[3]);

    for (unsigned i = 0; i < count; ++i) {
        for (unsigned j = 0; j < (FIELD_SQUARE && FIELD_DEGREE == 1 ? 1 : count); ++j) {
            element_t a = {0}, b = {0};
            memcpy(a, edges[i], sizeof(field_t));
            memcpy(b, edges[j], sizeof(field_t));
#if FIELD_DEGREE == 2
            memcpy(a + FIELD_LIMBS, edges[j], sizeof(field_t));
            memcpy(b + FIELD_LIMBS, edges[count - 1 - i], sizeof(field_t));
#endif
            check_pair(a, b, true);
        }
    }

    for (unsigned coefficient = 0; coefficient < FIELD_DEGREE; ++coefficient) {
        for (unsigned bit = 0; bit < FIELD_BITS; ++bit) {
            element_t a = {0}, b = {0};
            a[coefficient * FIELD_LIMBS + bit / 64] = UINT64_C(1) << (bit % 64);
            for (unsigned j = 0; j < FIELD_DEGREE; ++j)
                memcpy(b + j * FIELD_LIMBS, edges[3], sizeof(field_t));
            check_pair(a, b, false);
        }
    }
}

int main(void) {
    radix_constants();
    check_edges();
    uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
    unsigned long random_cases = setting("RANDOM_CASES", 65536, 0, ULONG_MAX - 16384);
    for (unsigned long i = 0; i < random_cases; ++i) {
        element_t a, b = {0};
        random_element(a, &state);
#if !FIELD_SQUARE
        random_element(b, &state);
#endif
        check_pair(a, b, i < 1024);
    }
    printf("PASS %lu cases (radix-2^32 schoolbook, ordinary modular reduction, "
           "independent radix inverse, aliases and guards). AAPCS64 checks passed.\n", cases);
    return EXIT_SUCCESS;
}
