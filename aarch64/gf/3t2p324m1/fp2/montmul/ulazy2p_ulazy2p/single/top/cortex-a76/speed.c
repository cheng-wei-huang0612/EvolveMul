#define _GNU_SOURCE
#include "field.h"

#include <errno.h>
#ifdef MATCH
#include <dlfcn.h>
#endif
#include <inttypes.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

#ifndef ARTIFACT
#define ARTIFACT "unspecified"
#endif

struct counter_read { uint64_t value, enabled, running; };
struct operands { fp2_element a, b; };

static struct operands inputs[256];
static fp2_element out;
static volatile uint64_t sink;

static void pin_cpu(void) {
    const char *setting = getenv("CPU");
    int cpu = setting ? atoi(setting) : 1;
    if (cpu < 0 || cpu >= CPU_SETSIZE) {
        fputs("Invalid CPU\n", stderr);
        exit(1);
    }
    cpu_set_t cpus;
    CPU_ZERO(&cpus);
    CPU_SET(cpu, &cpus);
    if (sched_setaffinity(0, sizeof cpus, &cpus)) {
        perror("sched_setaffinity");
        exit(1);
    }
    printf("CPU=%d\n", cpu);
}

static int open_cycles(void) {
    struct perf_event_attr attr = {0};
    attr.size = sizeof attr;
    attr.type = PERF_TYPE_HARDWARE;
    attr.config = PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled = 1;
    attr.exclude_kernel = 1;
    attr.exclude_hv = 1;
    attr.pinned = 1;
    attr.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    return (int)syscall(__NR_perf_event_open, &attr, 0, -1, -1, 0);
}

static struct counter_read read_cycles(int fd) {
    struct counter_read reading;
    if (read(fd, &reading, sizeof reading) != sizeof reading) {
        perror("read perf cycles");
        exit(1);
    }
    return reading;
}

static double cycles_delta(struct counter_read before, struct counter_read after) {
    uint64_t enabled = after.enabled - before.enabled;
    uint64_t running = after.running - before.running;
    if (!running || running != enabled) {
        fprintf(stderr, "Invalid perf sample: enabled=%" PRIu64 " running=%" PRIu64 "\n",
                enabled, running);
        exit(1);
    }
    return (double)(after.value - before.value);
}

static void set_cycles(int fd, unsigned long command) {
    if (ioctl(fd, command, 0)) {
        perror("perf counter ioctl");
        exit(1);
    }
}

static uint64_t ns_now(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &t)) {
        perror("clock_gettime");
        exit(1);
    }
    return (uint64_t)t.tv_sec * UINT64_C(1000000000) + t.tv_nsec;
}

/* Use the same indirect call site for the candidate and the empty function. */
__attribute__((noinline)) static void batch(kernel_function kernel, unsigned long calls) {
    __asm__ volatile("" : "+r"(kernel));
    for (unsigned long i = 0; i < calls; ++i) {
        const struct operands *v = &inputs[i & 255];
        kernel(out, v->a, v->b);
    }
    sink ^= out[0];
}

__attribute__((noinline)) static void empty(fp2_element out, const fp2_element a, const fp2_element b) {
    __asm__ volatile("" : : "r"(out), "r"(a), "r"(b) : "memory");
}

/* The dependent ADD chain is used only when opening the PMU event fails. */
__attribute__((noinline)) static void add_chain(unsigned long n) {
    uint64_t v = 7, k = UINT64_C(0x9e3779b97f4a7c15);
    __asm__ volatile("1:\n .rept 256\n add %0, %0, %2\n .endr\n"
                     "subs %1, %1, #1\n b.ne 1b\n"
                     : "+r"(v), "+r"(n) : "r"(k) : "cc");
    sink ^= v;
}

static int compare_samples(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static double calibrate_add(void) {
    double samples[15];
    for (unsigned i = 0; i < 15; ++i) {
        uint64_t start = ns_now();
        add_chain(20000);
        samples[i] = (ns_now() - start) / (20000.0 * 256);
    }
    qsort(samples, 15, sizeof *samples, compare_samples);
    printf("ADD ns/op=%.6f assumption=one dependent ADD represents one cycle\n", samples[7]);
    return samples[7];
}

static void report(const char *label, kernel_function kernel, int fd,
                   unsigned reps, unsigned long calls, double add_ns) {
    double cycles[101], times[101];
    batch(kernel, 20000);
    for (unsigned sample = 0; sample < reps; ++sample) {
        struct counter_read before = {0};
        if (fd >= 0) {
            before = read_cycles(fd);
            set_cycles(fd, PERF_EVENT_IOC_ENABLE);
        }
        uint64_t start = ns_now();
        batch(kernel, calls);
        uint64_t elapsed = ns_now() - start;
        if (fd >= 0)
            set_cycles(fd, PERF_EVENT_IOC_DISABLE);
        times[sample] = elapsed / (double)calls;
        cycles[sample] = fd >= 0 ? cycles_delta(before, read_cycles(fd)) / calls : times[sample] / add_ns;
    }
    qsort(cycles, reps, sizeof *cycles, compare_samples);
    qsort(times, reps, sizeof *times, compare_samples);
    unsigned p90 = (unsigned)((reps - 1) * 0.9);
    printf("%s %s min=%.3f median=%.3f p90=%.3f ns/call=%.3f reps=%u calls=%lu\n",
           label, fd >= 0 ? "hardware_cycles/call" : "estimated_cycles/call",
           cycles[0], cycles[reps / 2], cycles[p90], times[reps / 2], reps, calls);
}

#ifdef MATCH
static kernel_function load(const char *path, const char *symbol) {
    void *handle = dlopen(path, RTLD_NOW | RTLD_LOCAL);
    if (handle == NULL) {
        fprintf(stderr, "%s\n", dlerror());
        exit(1);
    }
    void *function = dlsym(handle, symbol);
    if (function == NULL) {
        fprintf(stderr, "%s\n", dlerror());
        exit(1);
    }
    return (kernel_function)function;
}

int main(int argc, char **argv) {
    if (argc != 5) {
        fputs("Expected control path, control symbol, candidate path and candidate symbol\n", stderr);
        return 1;
    }
#else
int main(void) {
#endif
    pin_cpu();
    const char *rep_setting = getenv("REPS"), *call_setting = getenv("CALLS");
    unsigned reps = rep_setting ? (unsigned)strtoul(rep_setting, NULL, 10) : 31;
    unsigned long calls = call_setting ? strtoul(call_setting, NULL, 10) : 200000;
    if (reps < 3 || reps > 101 || calls < 1000) {
        fputs("Require 3<=REPS<=101 and CALLS>=1000\n", stderr);
        return 1;
    }
    uint64_t state = UINT64_C(0x243f6a8885a308d3);
    for (unsigned i = 0; i < 256; ++i) {
        random_element(inputs[i].a, &state);
        random_element(inputs[i].b, &state);
    }
    int fd = open_cycles();
    double add_ns = 0;
    if (fd < 0) {
        printf("backend=ADD-calibrated fallback reason=%s\n", strerror(errno));
        add_ns = calibrate_add();
    } else {
        puts("backend=Linux perf_event_open PERF_COUNT_HW_CPU_CYCLES user-only pinned unscaled");
    }
    printf("artifact=%s workload=256 deterministic pairs with independently lifted coefficients, call and loop overhead included\n",
           ARTIFACT);
    report("empty", empty, fd, reps, calls, add_ns);
#ifdef MATCH
    kernel_function control = load(argv[1], argv[2]);
    kernel_function candidate = load(argv[3], argv[4]);
    report("control-before", control, fd, reps, calls, add_ns);
    report("candidate", candidate, fd, reps, calls, add_ns);
    report("control-after", control, fd, reps, calls, add_ns);
#else
    report("candidate", fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p, fd, reps, calls, add_ns);
#endif
    printf("checksum=%016" PRIx64 "\n", sink);
    if (fd >= 0)
        close(fd);
    return 0;
}
