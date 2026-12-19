#define _GNU_SOURCE
#include "field.h"
#include "settings.h"

#include <inttypes.h>
#include <limits.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <stdint.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

#ifndef ARTIFACT
#define ARTIFACT "unspecified"
#endif

enum { INPUT_SETS = 256, MAX_SAMPLES = 101, WARMUP_CALLS = 20000 };
struct counter_read { uint64_t value, enabled, running; };
struct operands {
    element_t a;
#if !FIELD_SQUARE
    element_t b;
#endif
};

static struct operands inputs[INPUT_SETS];
static element_t out;
static volatile uint64_t sink;

static void die(const char *message) {
    perror(message);
    exit(EXIT_FAILURE);
}

static void pin_cpu(void) {
    unsigned cpu = (unsigned)setting("CPU", 1, 0, CPU_SETSIZE - 1);
    cpu_set_t cpus;
    CPU_ZERO(&cpus);
    CPU_SET(cpu, &cpus);
    if (sched_setaffinity(0, sizeof(cpus), &cpus))
        die("sched_setaffinity");
    printf("CPU=%u\n", cpu);
}

static int open_cycles(void) {
    struct perf_event_attr attr = {0};
    attr.size = sizeof(attr);
    attr.type = PERF_TYPE_HARDWARE;
    attr.config = PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled = 1;
    attr.exclude_kernel = 1;
    attr.exclude_hv = 1;
    attr.pinned = 1;
    attr.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd = (int)syscall(__NR_perf_event_open, &attr, 0, -1, -1, 0);
    if (fd < 0)
        die("perf_event_open hardware cycles");
    return fd;
}

static struct counter_read read_cycles(int fd) {
    struct counter_read counter;
    ssize_t count = read(fd, &counter, sizeof(counter));
    if (count < 0)
        die("read perf cycles");
    if ((size_t)count != sizeof(counter)) {
        fputs("Short read from the pinned event\n", stderr);
        exit(EXIT_FAILURE);
    }
    return counter;
}

static uint64_t cycles_delta(struct counter_read before, struct counter_read after) {
    uint64_t enabled = after.enabled - before.enabled;
    uint64_t running = after.running - before.running;
    if (!running || running != enabled || after.value <= before.value) {
        fprintf(stderr, "Invalid perf sample: enabled=%" PRIu64 " running=%" PRIu64 "\n",
                enabled, running);
        exit(EXIT_FAILURE);
    }
    return after.value - before.value;
}

static void set_cycles(int fd, unsigned long command) {
    if (ioctl(fd, command, 0))
        die("perf counter ioctl");
}

static uint64_t ns_now(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &t))
        die("clock_gettime");
    return (uint64_t)t.tv_sec * UINT64_C(1000000000) + t.tv_nsec;
}

/* The same indirect call site includes call and output writeback costs. */
__attribute__((noinline)) static void batch(kernel_function kernel, unsigned long calls) {
    __asm__ volatile("" : "+r"(kernel));
    for (unsigned long i = 0; i < calls; ++i) {
        const struct operands *v = &inputs[i % INPUT_SETS];
#if FIELD_SQUARE
        kernel(out, v->a);
#else
        kernel(out, v->a, v->b);
#endif
    }
    sink ^= out[0];
}

#if FIELD_SQUARE
static void empty(element_t out, const element_t a) {
    __asm__ volatile("" : : "r"(out), "r"(a) : "memory");
}
#else
static void empty(element_t out, const element_t a, const element_t b) {
    __asm__ volatile("" : : "r"(out), "r"(a), "r"(b) : "memory");
}
#endif

static int compare_samples(const void *a, const void *b) {
    double left = *(const double *)a, right = *(const double *)b;
    return (left > right) - (left < right);
}

static void report(const char *label, kernel_function kernel, int fd,
                   unsigned reps, unsigned long calls) {
    double cycles[MAX_SAMPLES], times[MAX_SAMPLES];
    batch(kernel, WARMUP_CALLS);
    for (unsigned sample = 0; sample < reps; ++sample) {
        struct counter_read before = read_cycles(fd);
        set_cycles(fd, PERF_EVENT_IOC_ENABLE);
        uint64_t start = ns_now();
        batch(kernel, calls);
        uint64_t elapsed = ns_now() - start;
        set_cycles(fd, PERF_EVENT_IOC_DISABLE);
        times[sample] = elapsed / (double)calls;
        cycles[sample] = cycles_delta(before, read_cycles(fd)) / (double)calls;
    }
    qsort(cycles, reps, sizeof(*cycles), compare_samples);
    qsort(times, reps, sizeof(*times), compare_samples);
    unsigned p90 = 9 * (reps - 1) / 10;
    printf("%s hardware_cycles/call min=%.3f median=%.3f p90=%.3f ns/call=%.3f reps=%u calls=%lu\n",
           label, cycles[0], cycles[reps / 2], cycles[p90], times[reps / 2], reps, calls);
}

int main(void) {
    pin_cpu();
    unsigned reps = (unsigned)setting("REPS", 31, 3, MAX_SAMPLES);
    unsigned long calls = setting("CALLS", 200000, 1000, ULONG_MAX);
    uint64_t state = UINT64_C(0x243f6a8885a308d3);
    for (unsigned i = 0; i < INPUT_SETS; ++i) {
        random_element(inputs[i].a, &state);
#if !FIELD_SQUARE
        random_element(inputs[i].b, &state);
#endif
    }

    int fd = open_cycles();
    puts("backend=Linux perf_event_open PERF_COUNT_HW_CPU_CYCLES user-only pinned unscaled");
    printf("artifact=%s workload=256 deterministic operand sets, including call and loop overhead\n", ARTIFACT);
    report("empty", empty, fd, reps, calls);
    report("candidate", KERNEL, fd, reps, calls);
    printf("checksum=%016" PRIx64 "\n", sink);
    close(fd);
    return EXIT_SUCCESS;
}
