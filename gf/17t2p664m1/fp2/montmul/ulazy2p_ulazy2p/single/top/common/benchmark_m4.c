#define _DARWIN_C_SOURCE
#include "field.h"
#include "m4_pmu.h"

#include <errno.h>
#include <inttypes.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#if defined(SQUARE)
typedef square_function kernel_function;
typedef fp2_element bench_operand;
#define fill_operand random_element
#elif defined(MONTMUL4)
typedef operand bench_operand;
#define fill_operand random_operand
#else
typedef fp2_element bench_operand;
#define fill_operand random_element
#endif

static struct {
    bench_operand a;
#ifndef SQUARE
    bench_operand b;
#endif
} inputs[256];
static bench_operand out;
static volatile uint64_t sink;
static int feedback;

static uint64_t rejected;
static uint64_t wrong_core;

struct mark {
    uint64_t ns;
    struct counters counts[2];
};

struct timing {
    double ns;
    double cycles;
    uint64_t instructions;
};

static uint64_t now_ns(void) {
    return clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
}

static struct mark start_measurement(void) {
    struct mark mark = {0};
    read_counters(mark.counts);
    mark.ns = now_ns();
    return mark;
}

static struct timing end_measurement(struct mark before, unsigned long operations) {
    uint64_t elapsed = now_ns() - before.ns;
    struct timing result = {.ns = elapsed / (double)operations};
    struct counters delta;
    if (m4_target_delta(before.counts, &delta))
        result.cycles = delta.cycles / (double)operations;
    result.instructions = delta.instructions;
    return result;
}

static int accept_pmu(struct timing sample, uint64_t expected) {
    if (sample.cycles > 0) {
        uint64_t delta = sample.instructions > expected ? sample.instructions - expected
                                                       : expected - sample.instructions;
        uint64_t tolerance = expected / 1000 > 128 ? expected / 1000 : 128;
        if (delta <= tolerance)
            return 1;
    } else
        ++wrong_core;
    ++rejected;
    return 0;
}

__attribute__((noinline)) static void batch(kernel_function kernel, unsigned long calls) {
    __asm__ volatile("" : "+r"(kernel));
    for (unsigned long i = 0; i < calls; ++i) {
#ifdef SQUARE
        kernel(out, inputs[i & 255].a);
#else
        kernel(out, inputs[i & 255].a, inputs[i & 255].b);
#endif
    }
    sink ^= out[0];
}

__attribute__((noinline)) static void feedback_batch(kernel_function kernel, unsigned long calls) {
    __asm__ volatile("" : "+r"(kernel));
    for (unsigned long i = 0; i < calls; ++i) {
#ifdef SQUARE
        kernel(out, out);
#else
        kernel(out, out, inputs[i & 255].b);
#endif
    }
    sink ^= out[0];
}

static void run_batch(kernel_function kernel, unsigned long calls) {
    if (feedback) {
        memcpy(out, inputs[0].a, sizeof out);
        feedback_batch(kernel, calls);
    } else {
        batch(kernel, calls);
    }
}

static int compare_instructions(const void *left, const void *right) {
    uint64_t a = ((const struct timing *)left)->instructions;
    uint64_t b = ((const struct timing *)right)->instructions;
    return (a > b) - (a < b);
}

static struct timing time_calls(kernel_function kernel, unsigned long calls, uint64_t *expected) {
    uint64_t original_rejections = rejected;
    uint64_t original_wrong_core = wrong_core;
    uint64_t begin = now_ns();
    struct timing sample = {0};
    struct timing initial[9];
    unsigned initial_count = 0;
    unsigned attempt = 0;
    for (; attempt < 4096 && (attempt < 64 || now_ns() - begin < UINT64_C(3000000000)); ++attempt) {
        if (feedback)
            memcpy(out, inputs[0].a, sizeof out);
        struct mark before = start_measurement();
        if (feedback)
            feedback_batch(kernel, calls);
        else
            batch(kernel, calls);
        sample = end_measurement(before, calls);
        if (!*expected && sample.cycles > 0) {
            // One isolated retired-instruction spike should not seed the filter.
            initial[initial_count++] = sample;
            if (initial_count < sizeof initial / sizeof *initial)
                continue;
            qsort(initial, initial_count, sizeof *initial, compare_instructions);
            for (unsigned i = 1; i + 1 < initial_count; ++i) {
                uint64_t center = initial[i].instructions;
                uint64_t tolerance = center / 1000 > 128 ? center / 1000 : 128;
                if (center - initial[i - 1].instructions <= tolerance &&
                    initial[i + 1].instructions - center <= tolerance) {
                    *expected = center;
                    break;
                }
            }
            initial_count = 0;
            continue;
        }
        if (accept_pmu(sample, *expected))
            return sample;
    }
    fprintf(stderr, M4_CORE_NAME " timing failed after %u attempts, last instructions=%" PRIu64
            ", expected=%" PRIu64 ", rejected core=%" PRIu64 ", rejected retired=%" PRIu64 "\n",
            attempt, sample.instructions, *expected, wrong_core - original_wrong_core,
            rejected - original_rejections - (wrong_core - original_wrong_core));
    exit(1);
}

#ifdef SQUARE
__attribute__((noinline)) static void empty(bench_operand r, const bench_operand a) {
    __asm__ volatile("" : : "r"(r), "r"(a) : "memory");
}
#else
__attribute__((noinline)) static void empty(bench_operand r, const bench_operand a,
                                            const bench_operand b) {
    __asm__ volatile("" : : "r"(r), "r"(a), "r"(b) : "memory");
}
#endif


static void settle_core(void) {
    uint64_t begin = now_ns();
    unsigned streak = 0;
    while (now_ns() - begin < UINT64_C(3000000000)) {
        struct counters before[2], delta;
        read_counters(before);
        run_batch(empty, 20000);
        streak = m4_target_delta(before, &delta) ? streak + 1 : 0;
        if (streak >= 5 && now_ns() - begin >= UINT64_C(100000000))
            return;
    }
    fputs("Could not warm up the requested " M4_CORE_NAME "\n", stderr);
    exit(1);
}

static int compare(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static void report(const char *name, kernel_function kernel, unsigned reps, unsigned long calls) {
    double cycles[101], elapsed[101];
    uint64_t expected = 0;
    run_batch(kernel, 20000);
    for (unsigned i = 0; i < reps; ++i) {
        struct timing sample = time_calls(kernel, calls, &expected);
        elapsed[i] = sample.ns;
        cycles[i] = sample.cycles;
    }
    qsort(elapsed, reps, sizeof *elapsed, compare);
    qsort(cycles, reps, sizeof *cycles, compare);
    printf("%s PMU-cycles/call min=%.6f median=%.6f p90=%.6f "
           "ns/call=%.6f instructions/call=%.6f reps=%u calls=%lu\n",
           name, cycles[0], cycles[reps / 2], cycles[(reps - 1) * 9 / 10],
           elapsed[reps / 2], expected / (double)calls, reps, calls);
}

static unsigned long setting(const char *key, unsigned long fallback,
                             unsigned long min, unsigned long max) {
    const char *text = getenv(key);
    if (!text) return fallback;
    char *end;
    errno = 0;
    unsigned long n = strtoul(text, &end, 10);
    if (errno || end == text || *end || *text == '-' || n < min || n > max) {
        fprintf(stderr, "Invalid %s\n", key);
        exit(1);
    }
    return n;
}

#ifdef M4_MATCHED
#include "m4_entries.h"

static void compare_archives(unsigned reps, unsigned long calls) {
    enum { COUNT = sizeof entries / sizeof entries[0] };
    unsigned order[COUNT];
    uint64_t expected[COUNT] = {0};
    uint64_t state = UINT64_C(0x294c710b6a81263f);
    for (unsigned i = 0; i < COUNT; ++i) {
        order[i] = i;
        run_batch(entries[i].function, 20000);
    }
    kernel_function ref = entries[REFERENCE_INDEX].function;
    for (unsigned round = 0; round < reps; ++round) {
        for (unsigned n = COUNT; n > 1; --n) {
            unsigned j = random_word(&state) % n;
            unsigned tmp = order[n - 1];
            order[n - 1] = order[j];
            order[j] = tmp;
        }
        for (unsigned i = 0; i < COUNT; ++i) {
            unsigned k = order[i];
            struct timing first = time_calls(ref, calls, &expected[REFERENCE_INDEX]);
            struct timing candidate = time_calls(entries[k].function, calls, &expected[k]);
            struct timing last = time_calls(ref, calls, &expected[REFERENCE_INDEX]);
            printf("pmu-sample %u %s %.9f %.9f %.9f %.9f %.9f %.9f %" PRIu64 "\n",
                   round, entries[k].hash, first.cycles, candidate.cycles, last.cycles,
                   first.ns, candidate.ns, last.ns, candidate.instructions);
        }
    }
}
#endif

int main(void) {
    unsigned reps = (unsigned)setting("REPS", 31, 3, 101);
    unsigned long calls = setting("CALLS", 200000, 1000, ~0UL);
    feedback = (int)setting("FEEDBACK", 0, 0, 1);
    m4_request_qos();
    uint64_t state = UINT64_C(0x243f6a8885a308d3);
    for (unsigned i = 0; i < 256; ++i) {
        fill_operand(inputs[i].a, &state);
#ifndef SQUARE
        fill_operand(inputs[i].b, &state);
#endif
    }
    puts("backend=" M4_CORE_NAME " PMU (thread_selfcounts), elapsed=CLOCK_MONOTONIC_RAW");
    if (feedback)
        puts("workload=in-place feedback, output feeds the next call");
    settle_core();
    report("empty", empty, reps, calls);
#ifdef M4_MATCHED
    compare_archives(reps, calls);
#else
    report("candidate", M4_TARGET, reps, calls);
#endif
    printf("rejected-intervals=%" PRIu64 "\n", rejected);
    printf("rejected-core=%" PRIu64 " rejected-retired=%" PRIu64 "\n",
           wrong_core, rejected - wrong_core);
    printf("checksum=%016" PRIx64 "\n", sink);
    return 0;
}
