#define _GNU_SOURCE
#include "multiply.h"
#include <errno.h>
#include <inttypes.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

static uint64_t random_state = UINT64_C(0x1f83d9abfb41bd6b);
static unsigned long cases;

static uint64_t random_word(void)
{
    random_state ^= random_state >> 12;
    random_state ^= random_state << 25;
    random_state ^= random_state >> 27;
    return random_state * UINT64_C(2685821657736338717);
}

/* Independent radix-2^32 oracle with 64-bit products and carry. */
static void radix32(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
                    const uint64_t b[LIMBS])
{
    static uint32_t left[PRODUCT_LIMBS], right[PRODUCT_LIMBS];
    static uint32_t product[2 * PRODUCT_LIMBS];
    memset(product, 0, sizeof product);
    for (unsigned i = 0; i < LIMBS; ++i) {
        left[2 * i] = (uint32_t)a[i];
        left[2 * i + 1] = (uint32_t)(a[i] >> 32);
        right[2 * i] = (uint32_t)b[i];
        right[2 * i + 1] = (uint32_t)(b[i] >> 32);
    }
    for (unsigned i = 0; i < PRODUCT_LIMBS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < PRODUCT_LIMBS; ++j) {
            uint64_t sum = (uint64_t)left[i] * right[j] + product[i + j] + carry;
            product[i + j] = (uint32_t)sum;
            carry = sum >> 32;
        }
        product[i + PRODUCT_LIMBS] = (uint32_t)carry;
    }
    for (unsigned i = 0; i < PRODUCT_LIMBS; ++i)
        out[i] = (uint64_t)product[2 * i] | ((uint64_t)product[2 * i + 1] << 32);
}

/* Radix-2^64 schoolbook baseline; each temporary sum fits in 128 bits. */
static void radix64(uint64_t out[PRODUCT_LIMBS], const uint64_t a[LIMBS],
                    const uint64_t b[LIMBS])
{
    memset(out, 0, sizeof(uint64_t) * PRODUCT_LIMBS);
    for (unsigned i = 0; i < LIMBS; ++i) {
        uint64_t carry = 0;
        for (unsigned j = 0; j < LIMBS; ++j) {
            __uint128_t product = (__uint128_t)a[i] * b[j] + out[i + j] + carry;
            out[i + j] = (uint64_t)product;
            carry = (uint64_t)(product >> 64);
        }
        out[i + LIMBS] = carry;
    }
}

static void check_abi(void)
{
    static uint64_t a[LIMBS], b[LIMBS], out[PRODUCT_LIMBS];
    for (unsigned i = 0; i < LIMBS; ++i) {
        a[i] = i + 1;
        b[i] = i + 17;
    }
    register uint64_t r19 __asm__("x19") = 19, r20 __asm__("x20") = 20;
    register uint64_t r21 __asm__("x21") = 21, r22 __asm__("x22") = 22;
    register uint64_t r23 __asm__("x23") = 23, r24 __asm__("x24") = 24;
    register uint64_t r25 __asm__("x25") = 25, r26 __asm__("x26") = 26;
    register uint64_t r27 __asm__("x27") = 27, r28 __asm__("x28") = 28;
    __asm__ volatile("" : "+r"(r19), "+r"(r20), "+r"(r21), "+r"(r22), "+r"(r23),
                          "+r"(r24), "+r"(r25), "+r"(r26), "+r"(r27), "+r"(r28) : : "memory");
    FUNCTION(out, a, b);
    __asm__ volatile("" : "+r"(r19), "+r"(r20), "+r"(r21), "+r"(r22), "+r"(r23),
                          "+r"(r24), "+r"(r25), "+r"(r26), "+r"(r27), "+r"(r28) : : "memory");
    if (r19 != 19 || r20 != 20 || r21 != 21 || r22 != 22 || r23 != 23 ||
        r24 != 24 || r25 != 25 || r26 != 26 || r27 != 27 || r28 != 28) {
        fputs("FAIL x19-x28 ABI preservation\n", stderr);
        exit(EXIT_FAILURE);
    }
}

static void compare_product(const char *name, const uint64_t *actual, const uint64_t *expected)
{
    for (unsigned i = 0; i < PRODUCT_LIMBS; ++i) {
        if (actual[i] != expected[i]) {
            fprintf(stderr, "%s case %lu, limb %u: %016" PRIx64 " != %016" PRIx64 "\n",
                    name, cases, i, actual[i], expected[i]);
            exit(EXIT_FAILURE);
        }
    }
}

static void check(const uint64_t *a, const uint64_t *b, const uint64_t *expected)
{
    const uint64_t guard = UINT64_C(0x6a09e667f3bcc909);
    static uint64_t actual[PRODUCT_LIMBS + 2], left[LIMBS], right[LIMBS];
    memcpy(left, a, sizeof left);
    memcpy(right, b, sizeof right);
    for (unsigned i = 0; i < PRODUCT_LIMBS + 2; ++i)
        actual[i] = guard;
    FUNCTION(actual + 1, left, right);
    compare_product("Assembly", actual + 1, expected);
    if (actual[0] != guard || actual[PRODUCT_LIMBS + 1] != guard ||
        memcmp(left, a, sizeof left) || memcmp(right, b, sizeof right)) {
        fprintf(stderr, "FAIL input preservation or output guards in case %lu\n", cases);
        exit(EXIT_FAILURE);
    }
    ++cases;
}

static void check_reference(const uint64_t *a, const uint64_t *b, bool commute)
{
    static uint64_t expected[PRODUCT_LIMBS];
    reference(expected, a, b);
    check(a, b, expected);
    if (commute)
        check(b, a, expected);
}

static void check_boundaries(void)
{
    static const uint64_t patterns[] = {
        0, 1, UINT64_MAX, UINT64_MAX - 1, UINT64_C(0x8000000000000000),
        UINT64_C(0x7fffffffffffffff), UINT64_C(0xaaaaaaaaaaaaaaaa),
        UINT64_C(0x5555555555555555)
    };
    enum { PATTERNS = sizeof patterns / sizeof *patterns, BLOCK_LIMBS = 256,
           BLOCKS = LIMBS / BLOCK_LIMBS };
    static uint64_t edges[PATTERNS + 1 + 2 * (BLOCKS - 1)][LIMBS];
    unsigned count = 0;
    for (unsigned i = 0; i < PATTERNS; ++i, ++count)
        for (unsigned j = 0; j < LIMBS; ++j)
            edges[count][j] = patterns[i];
    // The coefficients (2, 1, 0, 0) produce zero at the Toom point -2.
    memset(edges[count], 0, sizeof edges[count]);
    edges[count][0] = 2;
    edges[count++][LIMBS / 4] = 1;
    for (unsigned split = BLOCK_LIMBS; split < LIMBS; split += BLOCK_LIMBS) {
        for (unsigned i = 0; i < LIMBS; ++i) {
            edges[count][i] = i < split ? UINT64_MAX : 0;
            edges[count + 1][i] = i < split ? 0 : UINT64_MAX;
        }
        count += 2;
    }
    for (unsigned i = 0; i < count; ++i)
        for (unsigned j = 0; j < count; ++j)
            check_reference(edges[i], edges[j], false);
}

static void check_bits(void)
{
    // Each case has one set bit per input and one set bit in the product.
    static uint64_t a[LIMBS], b[LIMBS], expected[PRODUCT_LIMBS];
    // Test both ends of each limb in four pairings.
    const unsigned bit_offsets[] = {0, 63};
    for (unsigned limb = 0; limb < LIMBS; ++limb) {
        for (unsigned bit = 0; bit < sizeof bit_offsets / sizeof *bit_offsets; ++bit) {
            unsigned i = 64 * limb + bit_offsets[bit];
            unsigned partners[] = {i, BITS - 1 - i, (i + BITS / 2) % BITS, BITS - 1};
            a[limb] = UINT64_C(1) << bit_offsets[bit];
            for (unsigned k = 0; k < sizeof partners / sizeof *partners; ++k) {
                unsigned j = partners[k], exponent = i + j;
                b[j / 64] = UINT64_C(1) << (j % 64);
                expected[exponent / 64] = UINT64_C(1) << (exponent % 64);
                check(a, b, expected);
                expected[exponent / 64] = 0;
                b[j / 64] = 0;
            }
            a[limb] = 0;
        }
    }
}

static unsigned char *guarded_pages(size_t page, size_t writable)
{
    unsigned char *mapping = mmap(NULL, writable + 2 * page, PROT_NONE,
                                  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (mapping == MAP_FAILED ||
        mprotect(mapping + page, writable, PROT_READ | PROT_WRITE)) {
        perror("create guard pages");
        exit(EXIT_FAILURE);
    }
    return mapping;
}

static void check_guard_pages(void)
{
    long page_size = sysconf(_SC_PAGESIZE);
    static uint64_t a[LIMBS], b[LIMBS], expected[PRODUCT_LIMBS];
    if (page_size <= 0) {
        fputs("Unable to determine the system page size\n", stderr);
        exit(EXIT_FAILURE);
    }
    size_t page = (size_t)page_size;
    for (unsigned i = 0; i < LIMBS; ++i) {
        a[i] = random_word();
        b[i] = random_word();
    }
    // Cross-check GMP on this dense pair before using it for the full corpus.
    static uint64_t baseline[PRODUCT_LIMBS];
    reference(expected, a, b);
    radix32(baseline, a, b);
    compare_product("C radix-2^32", baseline, expected);
    radix64(baseline, a, b);
    compare_product("C radix-2^64", baseline, expected);
    for (unsigned ends = 0; ends < 8; ++ends) {
        const size_t sizes[] = {sizeof expected, sizeof a, sizeof b};
        size_t spans[3];
        unsigned char *maps[3], *buffers[3];
        for (unsigned i = 0; i < 3; ++i) {
            // Put the buffer against either guard, even when it spans multiple pages.
            spans[i] = ((sizes[i] + page - 1) / page) * page;
            maps[i] = guarded_pages(page, spans[i]);
            buffers[i] = maps[i] + page + ((ends & (1u << i)) ? spans[i] - sizes[i] : 0);
        }
        memcpy(buffers[1], a, sizeof a);
        memcpy(buffers[2], b, sizeof b);
        memset(buffers[0], 0xa5, sizeof expected);
        if (mprotect(maps[1] + page, spans[1], PROT_READ) ||
            mprotect(maps[2] + page, spans[2], PROT_READ)) {
            perror("protect input pages");
            exit(EXIT_FAILURE);
        }
        FUNCTION((uint64_t *)buffers[0], (const uint64_t *)buffers[1],
                 (const uint64_t *)buffers[2]);
        compare_product("Guard-page placement", (const uint64_t *)buffers[0], expected);
        for (unsigned i = 0; i < 3; ++i)
            munmap(maps[i], spans[i] + 2 * page);
        ++cases;
    }
}

static unsigned long random_cases(void)
{
    const char *value = getenv("RANDOM_CASES");
    if (!value)
        return 2048;
    char *end;
    errno = 0;
    unsigned long count = strtoul(value, &end, 10);
    if (errno || end == value || *end || strspn(value, "0123456789") != strlen(value)) {
        fputs("RANDOM_CASES must be a nonnegative integer\n", stderr);
        exit(EXIT_FAILURE);
    }
    return count;
}

int main(void)
{
    unsigned long count = random_cases();
    check_abi();
    check_guard_pages();
    check_boundaries();
    check_bits();
    for (unsigned long i = 0; i < count; ++i) {
        static uint64_t a[LIMBS], b[LIMBS];
        for (unsigned j = 0; j < LIMBS; ++j) {
            a[j] = random_word();
            b[j] = random_word();
        }
        if (i % 8 < 2) {
            // Equal adjacent blocks give an exact zero at the Toom point -1.
            const unsigned block = LIMBS / 4;
            uint64_t *operand = i % 8 == 0 ? a : b;
            memcpy(operand + block, operand, sizeof a / 4);
            memcpy(operand + 3 * block, operand + 2 * block, sizeof a / 4);
        }
        check_reference(a, b, i < 256);
    }
    printf("PASS %lu cases; GMP mpn_mul_n, C radix-2^32 and radix-2^64 cross-check, sparse products, guard pages, and x19-x28 ABI\n",
           cases);
    return 0;
}
