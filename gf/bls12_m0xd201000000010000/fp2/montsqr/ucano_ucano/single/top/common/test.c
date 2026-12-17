#include "field.h"
#include "settings.h"

#include <inttypes.h>
#include <limits.h>
#include <stdbool.h>
#include <string.h>

enum { DIGITS = 2 * FIELD_LIMBS, WIDE_DIGITS = 2 * DIGITS };
typedef uint32_t wide_t[WIDE_DIGITS + 1];
typedef int64_t accumulation_t[WIDE_DIGITS];

_Static_assert(FIELD_BITS == 381 && FIELD_LIMBS == 6, "BLS12-381 coefficients");
_Static_assert(FIELD_DEGREE == 1 || FIELD_DEGREE == 2 ||
               FIELD_DEGREE == 6 || FIELD_DEGREE == 12, "Unsupported field tower");

static const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);
static unsigned long cases;
static field_t inverse_radix = {1};

struct guarded {
    _Alignas(16) uint64_t words[ELEMENT_LIMBS + 4];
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

/* Ordinary long division in base B = 2^32. For x = r*B + digit,
   q = floor(x / (ceil(p/2^349) * 2^349)) underestimates floor(x/p)
   by at most two, since x < p*B and p >= 2^380. Thus x-qp < 3p < R.
   Only the 64 leading bits of x enter the quotient estimate. */
static void reduce(field_t r, const wide_t wide) {
    const uint64_t divisor = (MODULUS[5] >> 29) + 1;
    memset(r, 0, sizeof(field_t));
    for (unsigned i = WIDE_DIGITS + 1; i-- > 0;) {
        uint64_t q = ((r[5] << 3) | (r[4] >> 61)) / divisor;
        uint64_t high = wide[i], borrow = 0;
        for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
            uint64_t word = (r[j] << 32) | high;
            high = r[j] >> 32;
            __uint128_t sub = (__uint128_t)q * MODULUS[j] + borrow;
            r[j] = word - (uint64_t)sub;
            borrow = (uint64_t)(sub >> 64) + (word < (uint64_t)sub);
        }
        if (borrow != high)
            fail("reference quotient estimate");
        while (field_compare(r, MODULUS) >= 0)
            field_subtract(r, r, MODULUS);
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
        if (inverse_radix[0] & 1) {
            uint64_t carry = 0;
            for (unsigned j = 0; j < FIELD_LIMBS; ++j) {
                __uint128_t sum = (__uint128_t)inverse_radix[j] + MODULUS[j] + carry;
                inverse_radix[j] = (uint64_t)sum;
                carry = (uint64_t)(sum >> 64);
            }
            if (carry)
                fail("reference modular halving bound");
        }
        uint64_t high = 0;
        for (unsigned j = FIELD_LIMBS; j-- > 0;) {
            uint64_t next = inverse_radix[j] << 63;
            inverse_radix[j] = (inverse_radix[j] >> 1) | high;
            high = next;
        }
    }
    if (field_compare(inverse_radix, MONT_R_INV))
        fail("Montgomery radix inverse constant");
}

/* Expand each product of basis monomials directly. An exponent of u
   between zero and three contributes a sign and a coefficient index. */
static void accumulate(accumulation_t *sums, unsigned base, unsigned u,
                       const wide_t product) {
    int64_t *column = sums[base + u % 2];
    for (unsigned j = 0; j < WIDE_DIGITS; ++j)
        column[j] += u < 2 ? (int64_t)product[j] : -(int64_t)product[j];
}

static void reference(element_t out, const element_t a, const element_t b) {
    accumulation_t sums[FIELD_DEGREE] = {{0}};
    wide_t product;
    for (unsigned i = 0; i < FIELD_DEGREE; ++i) {
        for (unsigned j = 0; j < FIELD_DEGREE; ++j) {
            unsigned w = i / 6 + j / 6;
            unsigned v = (i / 2) % 3 + (j / 2) % 3 + w / 2;
            unsigned u = i % 2 + j % 2;
            unsigned base = 6 * (w % 2) + 2 * (v % 3);
            schoolbook(product, a + i * FIELD_LIMBS, b + j * FIELD_LIMBS);
            /* w^2 = v, v^3 = 1+u, u^2 = -1. */
            accumulate(sums, base, u, product);
            if (v >= 3)
                accumulate(sums, base, u + 1, product);
        }
    }
    for (unsigned i = 0; i < FIELD_DEGREE; ++i) {
        uint64_t *c = out + i * FIELD_LIMBS;
        /* Bias by 32*p*R before carrying. Even 2*12^2 products have
           magnitude below 32*p*R since 9p < R. Every signed column
           fits in 43 bits, and the extra radix digit holds the top carry. */
        for (unsigned j = 0; j < DIGITS; ++j) {
            uint32_t word = (uint32_t)(MODULUS[j / 2] >> (32 * (j % 2)));
            sums[i][DIGITS + j] += (int64_t)32 * word;
        }
        int64_t carry = 0;
        for (unsigned j = 0; j < WIDE_DIGITS; ++j) {
            int64_t sum = sums[i][j] + carry;
            product[j] = (uint32_t)sum;
            carry = (sum - product[j]) / (INT64_C(1) << 32);
        }
        if (carry < 0 || carry > UINT32_MAX)
            fail("reference signed convolution bound");
        product[WIDE_DIGITS] = (uint32_t)carry;
        reduce(c, product);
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
    uint64_t *slot[3];
    /* The three address bits sweep both legal alignments independently. */
    for (unsigned j = 0; j < 3; ++j) {
        slot[j] = buffers[j].words + 1 + ((cases >> j) & 1);
        slot[j][-1] = guard + j;
        slot[j][ELEMENT_LIMBS] = ~(guard + j);
        if (initial[j])
            memcpy(slot[j], initial[j], sizeof(element_t));
        else
            memset(slot[j], 0xff, sizeof(element_t));
    }

    const uint64_t *result = slot[out_index];
    invoke(slot[out_index], slot[1], slot[b_index]);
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
        if (slot[j][-1] != guard + j || slot[j][ELEMENT_LIMBS] != ~(guard + j))
            fail("buffer guard");
        if (j != out_index && initial[j] && memcmp(initial[j], slot[j], sizeof(element_t)))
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

#if FIELD_DEGREE >= 2
    element_t imaginary_unit = {0}, expected = {0};
    memcpy(imaginary_unit + FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    field_subtract(expected, MODULUS, MONT_ONE);
    check(imaginary_unit, imaginary_unit, expected, 0, 1);
    check(imaginary_unit, imaginary_unit, expected, 1, 1);

    /* Maximal real and imaginary coefficients exercise carry and borrow chains. */
    element_t real_max = {0}, imaginary_max = {0}, both_max = {0};
    memcpy(real_max, p_minus_one, sizeof(field_t));
    memcpy(imaginary_max + FIELD_LIMBS, p_minus_one, sizeof(field_t));
    memcpy(both_max, p_minus_one, sizeof(field_t));
    memcpy(both_max + FIELD_LIMBS, p_minus_one, sizeof(field_t));
    check_pair(real_max, both_max, true);
    check_pair(imaginary_max, both_max, true);
    check_pair(both_max, both_max, true);
#endif
#if FIELD_DEGREE >= 6
    /* v^4 = v + uv checks the cubic reduction in both operations. */
    element_t v_squared = {0}, v_plus_uv = {0};
    memcpy(v_squared + 4 * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    memcpy(v_plus_uv + 2 * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    memcpy(v_plus_uv + 3 * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    check(v_squared, v_squared, v_plus_uv, 0, 1);
    check(v_squared, v_squared, v_plus_uv, 1, 1);
#endif
#if FIELD_DEGREE == 12
    element_t w = {0}, v = {0};
    memcpy(w + 6 * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    memcpy(v + 2 * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
    check(w, w, v, 0, 1);
    check(w, w, v, 1, 1);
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
    field_t edges[5 + 3 * (FIELD_LIMBS - 1)] = {{0}};
    memcpy(edges[1], raw_one, sizeof(field_t));
    memcpy(edges[2], MONT_ONE, sizeof(field_t));
    field_subtract(edges[3], MODULUS, raw_one);
    field_subtract(edges[4], edges[3], raw_one);
    unsigned count = 5;
    for (unsigned j = 1; j < FIELD_LIMBS; ++j) {
        edges[count + 1][j] = 1;
        edges[count + 2][j] = 1;
        edges[count + 2][0] = 1;
        field_subtract(edges[count], edges[count + 1], raw_one);
        count += 3;
    }
    identities(edges[3]);
#if FIELD_DEGREE >= 6
    element_t full = {0};
    for (unsigned i = 0; i < FIELD_DEGREE; ++i)
        memcpy(full + i * FIELD_LIMBS, edges[3], sizeof(field_t));
    check_pair(full, full, true);
    for (unsigned i = 0; i < FIELD_DEGREE; ++i) {
        for (unsigned j = 0; j < FIELD_DEGREE; ++j) {
            element_t a = {0}, b = {0};
            memcpy(a + i * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
            memcpy(b + j * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
#if FIELD_SQUARE
            memcpy(a + j * FIELD_LIMBS, MONT_ONE, sizeof(field_t));
#endif
            check_pair(a, b, true);
        }
    }
#endif

    for (unsigned i = 0; i < count; ++i) {
        for (unsigned j = 0; j < (FIELD_SQUARE && FIELD_DEGREE == 1 ? 1 : count); ++j) {
            element_t a = {0}, b = {0};
            memcpy(a, edges[i], sizeof(field_t));
            memcpy(b, edges[j], sizeof(field_t));
#if FIELD_DEGREE >= 2
            memcpy(a + FIELD_LIMBS, edges[j], sizeof(field_t));
            memcpy(b + FIELD_LIMBS, edges[count - 1 - i], sizeof(field_t));
            for (unsigned k = 2; k < FIELD_DEGREE; ++k) {
                memcpy(a + k * FIELD_LIMBS, edges[(i + j + k) % count], sizeof(field_t));
                memcpy(b + k * FIELD_LIMBS, edges[(i + 3 * j + k) % count], sizeof(field_t));
            }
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
