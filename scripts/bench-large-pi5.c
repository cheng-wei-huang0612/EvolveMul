/* Compare three complete products on the same checked operand bank. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <linux/perf_event.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <gmp.h>
#include <s2n-bignum.h>

enum { N = BITS / 64, PAIRS = 256, CALLS = 8, SAMPLES = PAIRS / CALLS, LIBS = 3 };
_Static_assert(BITS == 262144 || BITS == 524288 || BITS == 1048576, "Unexpected width");
_Static_assert(GMP_NUMB_BITS == 64, "Full 64-bit GMP limbs required");
typedef uint64_t operand[N];
typedef uint64_t product[2 * N];
typedef void (*multiply)(uint64_t *, const uint64_t *, const uint64_t *);
extern void KERNEL(uint64_t *, const uint64_t *, const uint64_t *);
static _Alignas(64) operand a[PAIRS], b[PAIRS];
static _Alignas(64) product out;
static volatile uint64_t sink;

static void gmp_product(uint64_t *z, const uint64_t *x, const uint64_t *y)
{
    mpn_mul_n(z, x, y, N);
}

static void s2n_product(uint64_t *z, const uint64_t *x, const uint64_t *y)
{
    bignum_mul(2 * N, z, N, x, N, y);
}

static const multiply routines[LIBS] = {KERNEL, gmp_product, s2n_product};
static const char *const names[LIBS] = {"EvolveMul", "GMP", "s2n-bignum"};

static void check_inputs(void)
{
    static operand x, y;
    static product expected;
    for (unsigned i = 0; i < PAIRS + 3; ++i) {
        if (fread(x, sizeof x, 1, stdin) != 1 ||
            fread(y, sizeof y, 1, stdin) != 1 ||
            fread(expected, sizeof expected, 1, stdin) != 1) {
            fprintf(stderr, "Incomplete reference case %u\n", i);
            exit(EXIT_FAILURE);
        }
        /* Keep only the random pairs. The three edge cases come first. */
        unsigned slot = i < 3 ? 0 : i - 3;
        memcpy(a[slot], x, sizeof x);
        memcpy(b[slot], y, sizeof y);
        for (unsigned lib = 0; lib < LIBS; ++lib) {
            memset(out, 0xa5, sizeof out);
            routines[lib](out, a[slot], b[slot]);
            if (memcmp(out, expected, sizeof out) ||
                memcmp(a[slot], x, sizeof x) || memcmp(b[slot], y, sizeof y)) {
                fprintf(stderr, "%d bits, %s failed case %u\n", BITS, names[lib], i);
                exit(EXIT_FAILURE);
            }
        }
    }
    if (getchar() != EOF || ferror(stdin)) {
        fputs("Invalid end of reference stream\n", stderr);
        exit(EXIT_FAILURE);
    }
    printf("%d bits PASS %d full products per library\n", BITS, PAIRS + 3);
}

__attribute__((noinline))
static void batch(multiply fn, unsigned first)
{
    __asm__ volatile("" : "+r"(fn));
    for (unsigned j = first; j < first + CALLS; ++j)
        fn(out, a[j], b[j]);
    sink ^= out[0];
}

struct counter { uint64_t cycles, enabled, running; };

static double measure(int fd, multiply fn, unsigned first)
{
    struct counter before, after;
    if (read(fd, &before, sizeof before) != sizeof before ||
        ioctl(fd, PERF_EVENT_IOC_ENABLE, 0) != 0) {
        perror("start PMU sample");
        exit(EXIT_FAILURE);
    }
    batch(fn, first);
    if (ioctl(fd, PERF_EVENT_IOC_DISABLE, 0) != 0 ||
        read(fd, &after, sizeof after) != sizeof after) {
        perror("stop PMU sample");
        exit(EXIT_FAILURE);
    }
    if (after.cycles <= before.cycles || after.running <= before.running ||
        after.running - before.running != after.enabled - before.enabled) {
        fputs("Invalid or multiplexed sample\n", stderr);
        exit(EXIT_FAILURE);
    }
    return (after.cycles - before.cycles) / (double)CALLS;
}

static int compare(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

int main(void)
{
    setvbuf(stdout, NULL, _IOLBF, 0);
    struct perf_event_attr event = {
        .size = sizeof event, .type = PERF_TYPE_HARDWARE,
        .config = PERF_COUNT_HW_CPU_CYCLES, .disabled = 1, .pinned = 1,
        .exclude_kernel = 1, .exclude_hv = 1,
        .read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING
    };
    int fd = syscall(SYS_perf_event_open, &event, 0, -1, -1, 0);
    if (fd < 0) {
        perror("perf_event_open");
        return EXIT_FAILURE;
    }
    check_inputs();
    for (unsigned lib = 0; lib < LIBS; ++lib)
        batch(routines[lib], 0);

    /* Use all six orders, then a forward and reverse pair in the last two rounds. */
    static const unsigned order[][LIBS] = {
        {0, 1, 2}, {2, 1, 0}, {1, 2, 0}, {0, 2, 1}, {2, 0, 1}, {1, 0, 2}
    };
    double samples[LIBS][SAMPLES];
    unsigned wins[LIBS] = {0};
    for (unsigned i = 0; i < SAMPLES; ++i) {
        for (unsigned k = 0; k < LIBS; ++k) {
            unsigned lib = order[i % 6][k];
            samples[lib][i] = measure(fd, routines[lib], i * CALLS);
        }
        for (unsigned lib = 0; lib < LIBS; ++lib)
            wins[lib] += samples[lib][i] < samples[(lib + 1) % LIBS][i] &&
                         samples[lib][i] < samples[(lib + 2) % LIBS][i];
    }
    close(fd);
    printf("%d bits, %d samples x %d calls, user-mode hardware cycles/call\n",
           BITS, SAMPLES, CALLS);
    for (unsigned lib = 0; lib < LIBS; ++lib) {
        double *v = samples[lib];
        qsort(v, SAMPLES, sizeof *v, compare);
        printf("%s min=%.3f median=%.3f max=%.3f wins=%u/%d\n", names[lib], v[0],
               (v[SAMPLES / 2 - 1] + v[SAMPLES / 2]) * 0.5, v[SAMPLES - 1], wins[lib], SAMPLES);
    }
    return 0;
}
