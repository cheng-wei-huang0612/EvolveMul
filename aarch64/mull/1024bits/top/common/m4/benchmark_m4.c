/* Native independent calls. Pass only intervals spent on the requested cluster. */
#define _DARWIN_C_SOURCE
#include "m4_pmu.h"
#include <errno.h>
#include <inttypes.h>
#include <time.h>

enum { N = BITS / 64, BANK = 256 };
typedef void (*product)(uint64_t *, const uint64_t *, const uint64_t *);
extern void FUNCTION(uint64_t *, const uint64_t *, const uint64_t *);

static struct { uint64_t a[N], b[N]; } inputs[BANK];
static uint64_t out[2*N];
static volatile uint64_t sink;
static unsigned wrong_core, wrong_count;

static uint64_t word(uint64_t *s) {
    *s ^= *s >> 12;
    *s ^= *s << 25;
    *s ^= *s >> 27;
    return *s * UINT64_C(2685821657736338717);
}

static uint64_t now_ns(void) {
    return clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
}

static unsigned long setting(const char *key, unsigned long fallback,
                             unsigned long lo, unsigned long hi) {
    const char *s = getenv(key);
    if (!s) return fallback;
    char *end;
    errno = 0;
    unsigned long n = strtoul(s, &end, 10);
    if (errno || end == s || *end || strspn(s, "0123456789") != strlen(s) || n < lo || n > hi) {
        fprintf(stderr, "Invalid %s\n", key);
        exit(2);
    }
    return n;
}

__attribute__((noinline)) static void empty(uint64_t *r, const uint64_t *a, const uint64_t *b) {
    __asm__ volatile("" :: "r"(r), "r"(a), "r"(b) : "memory");
}

__attribute__((noinline)) static void batch(product kernel, unsigned long calls) {
    __asm__ volatile("" : "+r"(kernel));
    for (unsigned long i = 0; i < calls; ++i)
        kernel(out, inputs[i & (BANK-1)].a, inputs[i & (BANK-1)].b);
    sink = out[0];
}

/* QoS requests do not guarantee which cluster executes a thread. */
static void settle(void) {
    uint64_t start = now_ns();
    unsigned streak = 0;
    while (now_ns() - start < UINT64_C(3000000000)) {
        struct counters before[2], delta;
        read_counters(before);
        batch(empty, 20000);
        streak = m4_target_delta(before, &delta) ? streak + 1 : 0;
        if (streak >= 5 && now_ns() - start >= UINT64_C(100000000)) return;
    }
    fputs("Could not settle on " M4_CORE_NAME "\n", stderr);
    exit(75);
}

struct sample {
    uint64_t cycles, ns, inst;
};

static int cmp64(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

static int cmp_cycles(const void *a, const void *b) {
    return cmp64(&((const struct sample *)a)->cycles, &((const struct sample *)b)->cycles);
}

static struct sample measure(product kernel, unsigned long calls, uint64_t expected) {
    uint64_t start = now_ns();
    for (unsigned attempt = 0; attempt < 4096 && (attempt < 16 ||
                  now_ns() - start < UINT64_C(3000000000)); ++attempt) {
        struct counters before[2], d;
        read_counters(before);
        uint64_t t = now_ns();
        batch(kernel, calls);
        uint64_t elapsed = now_ns() - t;
        if (!m4_target_delta(before, &d)) {
            ++wrong_core;
            continue;
        }
        uint64_t diff = d.instructions > expected ? d.instructions - expected : expected - d.instructions;
        if (expected && diff > 128 && diff > expected / 1000) {
            ++wrong_count;
            continue;
        }
        return (struct sample){d.cycles, elapsed, d.instructions};
    }
    fputs("Unable to get a clean " M4_CORE_NAME " PMU interval\n", stderr);
    exit(75);
}

static void report(const char *name, product kernel, unsigned reps, unsigned long calls) {
    struct sample samples[101];
    uint64_t ns[101], initial[9];
    batch(kernel, calls < 20000 ? calls : 20000);
    for (unsigned i = 0; i < 9; ++i)
        initial[i] = measure(kernel, calls, 0).inst;
    qsort(initial, 9, sizeof *initial, cmp64);
    for (unsigned i = 0; i < reps; ++i) {
        samples[i] = measure(kernel, calls, initial[4]);
        ns[i] = samples[i].ns;
    }
    qsort(samples, reps, sizeof *samples, cmp_cycles);
    qsort(ns, reps, sizeof *ns, cmp64);
    const struct sample m = samples[reps/2];
    const double n = (double)calls;
    printf("%s PMU-cycles/call min=%.6f median=%.6f p90=%.6f "
           "ns/call=%.6f instructions/call=%.6f reps=%u calls=%lu\n",
           name, samples[0].cycles/n, m.cycles/n, samples[(reps-1)*9/10].cycles/n,
           ns[reps/2]/n, m.inst/n, reps, calls);
    printf("%s median-sample cycles=%" PRIu64 " instructions=%" PRIu64 "\n",
           name, m.cycles, m.inst);
}

int main(void) {
    const unsigned reps = (unsigned)setting("REPS", 51, 3, 101);
    const unsigned long calls = setting("CALLS", DEFAULT_CALLS, BANK, 1000000000UL);
    m4_request_qos();
    uint64_t state = UINT64_C(0x243f6a8885a308d3);
    for (unsigned i = 0; i < BANK; ++i)
        for (unsigned j = 0; j < N; ++j) {
            inputs[i].a[j] = word(&state);
            inputs[i].b[j] = word(&state);
        }
    puts("backend=" M4_CORE_NAME " PMU (thread_selfcounts), elapsed=CLOCK_MONOTONIC_RAW");
    settle();
    report("empty", empty, reps, calls);
    report("candidate", FUNCTION, reps, calls);
    uint64_t checksum = sink;
    for (unsigned i = 1; i < 2*N; ++i)
        checksum = (checksum * UINT64_C(1099511628211)) ^ out[i];
    printf("rejected-core=%u rejected-retired=%u checksum=%016" PRIx64 "\n",
           wrong_core, wrong_count, checksum);
    return 0;
}
