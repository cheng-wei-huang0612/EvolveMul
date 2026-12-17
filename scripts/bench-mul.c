/* Benchmark equal-width products with a shared Pi 5 hardware-counter workload. */
#define _GNU_SOURCE
#include <errno.h>
#include <stddef.h>
#include <stdint.h>
#if defined(BENCH_EVOLVEMUL) + defined(BENCH_GMP) + defined(BENCH_S2N) + defined(BENCH_FLINT) != 1
#error "Select one library to benchmark"
#endif
#ifdef BENCH_GMP
#include <gmp.h>
#define MUL_N mpn_mul_n
#define MUL_N_NAME "mpn_mul_n"
#elif defined(BENCH_S2N)
#include <s2n-bignum.h>
#elif defined(BENCH_FLINT)
#include <flint/mpn_extras.h>
#define MUL_N flint_mpn_mul_n
#define MUL_N_NAME "flint_mpn_mul_n"
#endif
#include <linux/perf_event.h>
#include <limits.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>

enum { limbs = BITS / 64, min_random_checks = 256, max_samples = 101 };
typedef uint64_t operand[limbs];
enum {
    default_input_bytes = 64 * 1024,
    default_pairs = default_input_bytes / (2 * sizeof(operand))
};
_Static_assert(default_pairs > 0, "At least one input pair must fit in the default budget");
#if BITS == 131072
enum { default_reps = 31, default_calls = 512, min_calls = 256, warmup_calls = 1024 };
#else
enum { default_reps = 51, default_calls = 1000000, min_calls = 1000, warmup_calls = 20000 };
#endif

typedef void (*multiply)(uint64_t *, const uint64_t *, const uint64_t *);

struct implementation {
    const char *name;
    multiply run;
};

void REFERENCE(uint64_t out[2 * limbs], const uint64_t a[limbs],
               const uint64_t b[limbs]);

static operand *left, *right;
static unsigned pairs;
static uint64_t output[2 * limbs];
static volatile uint64_t checksum;

static unsigned long setting(const char *name, unsigned long fallback,
                             unsigned long min, unsigned long max)
{
    const char *value = getenv(name);
    if (!value) {
        return fallback;
    }
    char *end;
    errno = 0;
    unsigned long parsed = strtoul(value, &end, 10);
    if (errno || *value < '0' || *value > '9' || *end ||
        parsed < min || parsed > max) {
        fprintf(stderr, "%s must be an integer between %lu and %lu\n",
                name, min, max);
        exit(EXIT_FAILURE);
    }
    return parsed;
}

static void pin_cpu(unsigned cpu)
{
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (sched_setaffinity(0, sizeof set, &set) != 0) {
        perror("sched_setaffinity");
        exit(EXIT_FAILURE);
    }
}

static int open_cycles(void)
{
    struct perf_event_attr event = {0};
    event.size = sizeof event;
    event.type = PERF_TYPE_HARDWARE;
    event.config = PERF_COUNT_HW_CPU_CYCLES;
    event.disabled = 1;
    event.exclude_kernel = 1;
    event.exclude_hv = 1;
    event.pinned = 1;
    event.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED |
                        PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd = (int)syscall(__NR_perf_event_open, &event, 0, -1, -1, 0);
    if (fd < 0) {
        perror("perf_event_open: user-mode hardware cycles required");
        exit(EXIT_FAILURE);
    }
    return fd;
}

#if defined(BENCH_EVOLVEMUL)
void KERNEL(uint64_t out[2 * limbs], const uint64_t a[limbs],
            const uint64_t b[limbs]);

static const struct implementation choices[] = {{"EvolveMul", KERNEL}};
#elif defined(BENCH_S2N)
__attribute__((noinline))
static void s2n_generic(uint64_t *out, const uint64_t *a, const uint64_t *b)
{
    bignum_mul(2 * limbs, out, limbs, a, limbs, b);
}

#if BITS == 1024 || BITS == 2048
__attribute__((noinline))
static void s2n_karatsuba(uint64_t *out, const uint64_t *a, const uint64_t *b)
{
#if BITS == 1024
    static _Alignas(64) uint64_t scratch[32];
    bignum_kmul_16_32(out, a, b, scratch);
#else
    static _Alignas(64) uint64_t scratch[96];
    bignum_kmul_32_64(out, a, b, scratch);
#endif
}
#endif

static const struct implementation choices[] = {
#if BITS == 256
    {"bignum_mul_4_8", bignum_mul_4_8},
    {"bignum_mul_4_8_alt", bignum_mul_4_8_alt},
#elif BITS == 512
    {"bignum_mul_8_16", bignum_mul_8_16},
    {"bignum_mul_8_16_alt", bignum_mul_8_16_alt},
#elif BITS == 1024
    {"bignum_kmul_16_32", s2n_karatsuba},
#elif BITS == 2048
    {"bignum_kmul_32_64", s2n_karatsuba},
#endif
    {"bignum_mul", s2n_generic},
};
#elif defined(BENCH_GMP) || defined(BENCH_FLINT)
_Static_assert(GMP_NUMB_BITS == 64, "GMP must use full-width 64-bit limbs");
_Static_assert(_Generic((mp_limb_t)0, uint64_t: 1, default: 0),
               "GMP limbs must be compatible with uint64_t");

__attribute__((noinline))
static void multiply_equal_width(uint64_t *out, const uint64_t *a, const uint64_t *b)
{
    MUL_N(out, a, b, limbs);
}

static const struct implementation choices[] = {{MUL_N_NAME, multiply_equal_width}};
#endif

enum { choice_count = sizeof choices / sizeof choices[0] };

__attribute__((noinline))
static void batch(multiply fn, unsigned long calls)
{
    __asm__ volatile("" : "+r"(fn));
    // Traverse whole or partial passes without a division on every call.
    const operand *a = left, *b = right;
    const unsigned count = pairs;
    while (calls) {
        unsigned long n = calls < count ? calls : count;
        for (unsigned long i = 0; i < n; ++i) {
            fn(output, a[i], b[i]);
        }
        calls -= n;
    }
    checksum ^= output[0];
}

struct cycle_sample { uint64_t cycles, enabled, running; };

static struct cycle_sample read_cycles(int fd)
{
    struct cycle_sample result;
    if (read(fd, &result, sizeof result) != (ssize_t)sizeof result) {
        fputs("Unable to read the pinned hardware cycle counter\n", stderr);
        exit(EXIT_FAILURE);
    }
    return result;
}

static double measure(int fd, multiply fn, unsigned long calls)
{
    struct cycle_sample before = read_cycles(fd);
    if (ioctl(fd, PERF_EVENT_IOC_ENABLE, 0) != 0) {
        perror("enable perf cycles");
        exit(EXIT_FAILURE);
    }
    batch(fn, calls);
    if (ioctl(fd, PERF_EVENT_IOC_DISABLE, 0) != 0) {
        perror("disable perf cycles");
        exit(EXIT_FAILURE);
    }
    struct cycle_sample after = read_cycles(fd);
    uint64_t running = after.running - before.running;
    if (!running || running != after.enabled - before.enabled ||
        after.cycles <= before.cycles) {
        fputs("Invalid or multiplexed hardware cycle sample\n", stderr);
        exit(EXIT_FAILURE);
    }
    return (double)(after.cycles - before.cycles) / (double)calls;
}

static uint64_t next_word(uint64_t *state)
{
    *state ^= *state << 13;
    *state ^= *state >> 7;
    *state ^= *state << 17;
    return *state;
}

static void check_product(const uint64_t *a, const uint64_t *b, unsigned index)
{
    uint64_t expected[2 * limbs], result[2 * limbs];
    REFERENCE(expected, a, b);
    for (unsigned i = 0; i < choice_count; ++i) {
        memset(result, 0xa5, sizeof result);
        choices[i].run(result, a, b);
        if (memcmp(expected, result, sizeof expected)) {
            fprintf(stderr, "%d-bit %s mismatch on case %u\n",
                    BITS, choices[i].name, index);
            exit(EXIT_FAILURE);
        }
    }
}

static unsigned init_inputs(unsigned long calls)
{
    pairs = (unsigned)setting("PAIRS", default_pairs, 1, UINT_MAX - 3);
    if (pairs > calls) {
        fprintf(stderr, "Each timed sample uses only the first %lu of %u pairs.\n", calls, pairs);
        // Neither warmup nor timing can visit inputs past the longest batch.
        unsigned long longest = calls > warmup_calls ? calls : warmup_calls;
        if (pairs > longest) {
            pairs = (unsigned)longest;
        }
    }
    size_t bytes = 2 * sizeof(operand) * pairs;
    left = aligned_alloc(64, bytes);
    if (!left) {
        perror("allocate benchmark inputs");
        exit(EXIT_FAILURE);
    }
    right = left + pairs;
    fprintf(stderr, "%d bits: %u input pairs (%zu bytes)\n", BITS, pairs, bytes);

    // Check every timed pair and retain the original random corpus for small pools.
    unsigned checks = pairs < min_random_checks ? min_random_checks : pairs;
    operand extra_a, extra_b;
    uint64_t state = UINT64_C(0x243f6a8885a308d3);
    for (unsigned i = 0; i < checks; ++i) {
        uint64_t *a = i < pairs ? left[i] : extra_a;
        uint64_t *b = i < pairs ? right[i] : extra_b;
        for (unsigned j = 0; j < limbs; ++j) {
            a[j] = next_word(&state);
            b[j] = next_word(&state);
        }
        check_product(a, b, i);
    }
    uint64_t zero[limbs] = {0}, one[limbs] = {1}, max[limbs];
    for (unsigned i = 0; i < limbs; ++i) {
        max[i] = UINT64_MAX;
    }
    check_product(zero, max, checks);
    check_product(one, max, checks + 1);
    check_product(max, max, checks + 2);
    return checks + 3;
}

static int compare(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static double median(double *samples, unsigned count)
{
    qsort(samples, count, sizeof *samples, compare);
    return 0.5 * (samples[count / 2] + samples[(count - 1) / 2]);
}

static const struct implementation *select_implementation(int fd, unsigned long calls)
{
    if (choice_count == 1) {
        return &choices[0];
    }
    enum { screen_reps = 7 };
    double results[choice_count][screen_reps];
    unsigned long screen_calls = calls < 100000 ? calls : 100000;
    for (unsigned i = 0; i < choice_count; ++i) {
        batch(choices[i].run, warmup_calls);
    }
    for (unsigned sample = 0; sample < screen_reps; ++sample) {
        for (unsigned offset = 0; offset < choice_count; ++offset) {
            unsigned i = (sample + offset) % choice_count;
            results[i][sample] = measure(fd, choices[i].run, screen_calls);
        }
    }
    unsigned best = 0;
    double best_cycles = 0.0;
    for (unsigned i = 0; i < choice_count; ++i) {
        double cycles = median(results[i], screen_reps);
        fprintf(stderr, "%d-bit screen %s %.3f cycles/call\n",
                BITS, choices[i].name, cycles);
        if (i == 0 || cycles < best_cycles) {
            best = i;
            best_cycles = cycles;
        }
    }
    return &choices[best];
}

int main(void)
{
    unsigned cpu = (unsigned)setting("CPU", 1, 0, CPU_SETSIZE - 1);
    unsigned reps = (unsigned)setting("REPS", default_reps, 3, max_samples);
    unsigned long calls = setting("CALLS", default_calls, min_calls, ULONG_MAX);
    pin_cpu(cpu);
#ifdef BENCH_FLINT
    if (strcmp(FLINT_VERSION, flint_version) != 0) {
        fprintf(stderr, "FLINT headers %s differ from the linked FLINT %s\n", FLINT_VERSION, flint_version);
        return EXIT_FAILURE;
    }
    flint_set_num_threads(1);
#endif
    unsigned checks = init_inputs(calls);
    int fd = open_cycles();
    const struct implementation *selected = select_implementation(fd, calls);
    batch(selected->run, warmup_calls);

    double samples[max_samples];
    for (unsigned i = 0; i < reps; ++i) {
        samples[i] = measure(fd, selected->run, calls);
    }
    close(fd);
    free(left);
    printf("%8d %24.3f %10u", BITS, median(samples, reps), checks);
#ifdef BENCH_S2N
    printf("  %s", selected->name);
#endif
    putchar('\n');
    return 0;
}
