/* Independent, native-ABI products on one Apple M4 core type. */
#define _DARWIN_C_SOURCE
#include "checktools/mull-m4/m4_pmu.h"
#include <inttypes.h>
#include <time.h>

enum { L = BITS / 64, BANK = 256, MAX_REPS = 101, CALIBRATIONS = 9 };
extern void REFERENCE(uint64_t *, const uint64_t *, const uint64_t *);

#ifdef BENCH_GMP
#include <gmp.h>
_Static_assert(GMP_NUMB_BITS == 64 && sizeof(mp_limb_t) == 8, "Expected 64-bit limbs");
typedef mp_limb_t limb;
#define PRODUCT(fn, z, a, b) fn(z, a, b, L)
#else
typedef uint64_t limb;
#ifdef BENCH_EVOLVEMUL
extern void PRODUCT_ENTRY(limb *, const limb *, const limb *);
#else
#include <s2n-bignum.h>
#endif
#ifdef GENERIC
#define PRODUCT(fn, z, a, b) fn(2 * L, z, L, a, L, b)
#elif defined(KARATSUBA)
static _Alignas(64) limb scratch[BITS == 1024 ? 32 : 96];
#define PRODUCT(fn, z, a, b) fn(z, a, b, scratch)
#else
#define PRODUCT(fn, z, a, b) fn(z, a, b)
#endif
#endif

/* Keep the public call signature, including any length or scratch arguments. */
typedef __typeof__(&PRODUCT_ENTRY) product;
static _Alignas(64) struct { limb a[L], b[L]; } inputs[BANK];
static _Alignas(64) limb out[2 * L];
static volatile uint64_t sink;
static unsigned wrong_core, wrong_count;

static uint64_t next_word(uint64_t *s)
{
    *s ^= *s >> 12;
    *s ^= *s << 25;
    *s ^= *s >> 27;
    return *s * UINT64_C(2685821657736338717);
}

static uint64_t checksum(const limb *words)
{
    uint64_t h = words[0];
    for (unsigned i = 1; i < 2 * L; ++i)
        h = (h * UINT64_C(1099511628211)) ^ words[i];
    return h;
}

static uint64_t check_products(unsigned long calls)
{
    uint64_t state = UINT64_C(0x243f6a8885a308d3), expected_sum = 0;
    uint64_t a[L], b[L], expected[2 * L];
    limb x[L], y[L], result[2 * L + 2];
    for (unsigned i = 0; i < BANK + 3; ++i) {
        for (unsigned j = 0; j < L; ++j) {
            a[j] = i < BANK ? next_word(&state) : i == BANK + 2 ? UINT64_MAX : (i == BANK + 1 && !j);
            b[j] = i < BANK ? next_word(&state) : UINT64_MAX;
        }
        REFERENCE(expected, a, b);
        memcpy(x, a, sizeof x);
        memcpy(y, b, sizeof y);
        memset(result, 0xa5, sizeof result);
        PRODUCT(PRODUCT_ENTRY, result + 1, x, y);
        if (memcmp(expected, result + 1, sizeof expected) || memcmp(x, a, sizeof x) ||
            memcmp(y, b, sizeof y) || result[0] != UINT64_C(0xa5a5a5a5a5a5a5a5) ||
            result[2 * L + 1] != UINT64_C(0xa5a5a5a5a5a5a5a5)) {
            fprintf(stderr, "%d-bit product or guard mismatch on case %u\n", BITS, i);
            exit(1);
        }
        if (i < BANK) {
            memcpy(inputs[i].a, a, sizeof a);
            memcpy(inputs[i].b, b, sizeof b);
        }
        if (i == (calls - 1) % BANK)
            expected_sum = checksum(result + 1);
    }
    return expected_sum;
}

__attribute__((noinline))
static void batch(product fn, unsigned long start, unsigned long count)
{
    __asm__ volatile("" : "+r"(fn));
    for (unsigned long i = start; i < start + count; ++i)
        PRODUCT(fn, out, inputs[i % BANK].a, inputs[i % BANK].b);
    sink = out[0];
}

static uint64_t now_ns(void)
{
    return clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
}

static void settle(void)
{
    uint64_t start = now_ns();
    unsigned streak = 0;
    while (now_ns() - start < UINT64_C(3000000000)) {
        struct counters before[2], delta;
        read_counters(before);
        for (unsigned i = 0; i < 20000; ++i)
            __asm__ volatile("" ::: "memory");
        streak = m4_target_delta(before, &delta) ? streak + 1 : 0;
        if (streak >= 5 && now_ns() - start >= UINT64_C(100000000))
            return;
    }
    fputs("Could not settle on " M4_CORE_NAME "\n", stderr);
    exit(75);
}

/* Retry the same input slice on migration or anomalous instruction counts. */
static struct counters interval(unsigned long offset, unsigned long count, uint64_t expected)
{
    uint64_t start = now_ns();
    for (unsigned attempt = 0; attempt < 4096 && (attempt < 16 ||
         now_ns() - start < UINT64_C(3000000000)); ++attempt) {
        struct counters before[2], d;
        read_counters(before);
        batch(PRODUCT_ENTRY, offset, count);
        if (!m4_target_delta(before, &d)) {
            ++wrong_core;
            continue;
        }
        uint64_t diff = d.instructions > expected ? d.instructions - expected : expected - d.instructions;
        if (expected && diff > 128 && diff > expected / 1000) {
            ++wrong_count;
            continue;
        }
        return d;
    }
    fprintf(stderr, "No clean " M4_CORE_NAME " interval at offset %lu (%u core, %u retired)\n",
            offset, wrong_core, wrong_count);
    exit(75);
}

static int cmp64(const void *a, const void *b)
{
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

static int cmp_cycles(const void *a, const void *b)
{
    return cmp64(&((const struct counters *)a)->cycles, &((const struct counters *)b)->cycles);
}

int main(void)
{
    const char *setting = getenv("REPS");
    unsigned long reps_arg = setting ? strtoul(setting, NULL, 10) : 51;
    if (reps_arg < 3 || reps_arg > MAX_REPS ||
        (setting && strspn(setting, "0123456789") != strlen(setting)))
        return 2;
    const unsigned reps = (unsigned)reps_arg;
    const unsigned long calls = CALLS;
    /* One logical sample always covers the requested number of products. */
    const unsigned long cap = BITS >= 131072 ? 16 : BITS >= 65536 ? 32 :
        BITS >= 32768 ? 128 : BITS >= 24576 ? 256 : BITS >= 16384 ? 512 : calls;
    struct counters samples[MAX_REPS] = {0};
    m4_request_qos();
    settle();
    uint64_t expected_sum = check_products(calls);
    batch(PRODUCT_ENTRY, 0, calls < 20000 ? calls : 20000);

    /* Calibrate by input slice. GMP's instruction counts can depend on the data. */
    uint64_t expected[BANK / 16 + 1] = {0};
    for (unsigned pass = 0; pass <= reps; ++pass) {
        for (unsigned long offset = 0; offset < calls; offset += cap) {
            unsigned long count = calls - offset < cap ? calls - offset : cap;
            unsigned slot = count < cap ? BANK / 16 : (offset % BANK) / cap;
            if (!expected[slot]) {
                uint64_t initial[CALIBRATIONS];
                for (unsigned j = 0; j < CALIBRATIONS; ++j)
                    initial[j] = interval(offset, count, 0).instructions;
                qsort(initial, CALIBRATIONS, sizeof *initial, cmp64);
                expected[slot] = initial[CALIBRATIONS / 2];
            }
            if (pass) {
                struct counters d = interval(offset, count, expected[slot]);
                samples[pass - 1].cycles += d.cycles;
                samples[pass - 1].instructions += d.instructions;
            }
        }
        if (pass && checksum(out) != expected_sum) {
            fputs("Timed product checksum mismatch\n", stderr);
            return 1;
        }
    }
    qsort(samples, reps, sizeof *samples, cmp_cycles);
    const struct counters m = samples[reps / 2];
    printf("backend=" M4_CORE_NAME " PMU (thread_selfcounts) reps=%u calls=%lu chunks=%lu\n",
           reps, calls, (calls + cap - 1) / cap);
    printf("candidate median-sample cycles=%" PRIu64 " instructions=%" PRIu64 "\n",
           m.cycles, m.instructions);
    printf("p10=%" PRIu64 " p90=%" PRIu64 " rejected-core=%u rejected-retired=%u checksum=%016" PRIx64 "\n",
           samples[(reps - 1) / 10].cycles, samples[(reps - 1) * 9 / 10].cycles,
           wrong_core, wrong_count, expected_sum);
    return 0;
}
