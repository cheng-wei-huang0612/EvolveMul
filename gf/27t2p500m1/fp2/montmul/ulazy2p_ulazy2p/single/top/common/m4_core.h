#ifndef FP2_M4_CORE_H
#define FP2_M4_CORE_H

#ifdef M4_VALIDATE_P_CORE
#include <pthread/qos.h>

enum { THSC_CPI_PER_PERF_LEVEL = 2, PERFORMANCE = 0, EFFICIENCY = 1 };
struct counters {
    uint64_t instructions;
    uint64_t cycles;
};

extern int thread_selfcounts(uint32_t kind, void *dst, size_t size);

static void read_core_counters(struct counters counts[static 2]) {
    if (thread_selfcounts(THSC_CPI_PER_PERF_LEVEL, counts, 2 * sizeof *counts) != 0) {
        perror("thread_selfcounts");
        exit(1);
    }
}

static void m4_test_setup(void) {
    int error = pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);
    if (error) {
        fprintf(stderr, "Cannot request user-interactive QoS: %s\n", strerror(error));
        exit(1);
    }
}

static void wait_for_p_core(struct counters counts[static 2]) {
    /* Give the scheduler time to move the test thread back to a P-core. */
    uint64_t warm = 1;
    for (unsigned attempt = 0; attempt < 100; ++attempt) {
        struct counters next[2];
        read_core_counters(counts);
        for (unsigned i = 0; i < 500000; ++i)
            __asm__ volatile("add %0, %0, #1" : "+r"(warm));
        read_core_counters(next);
        if (next[PERFORMANCE].instructions > counts[PERFORMANCE].instructions &&
            next[EFFICIENCY].instructions == counts[EFFICIENCY].instructions) {
            memcpy(counts, next, sizeof next);
            return;
        }
    }
    fputs("Retrying correctness test after P-core warm-up could not settle\n", stderr);
    exit(75);
}

static int m4_test_clean(const struct counters before[static 2]) {
    struct counters after[2];
    read_core_counters(after);
    if (after[PERFORMANCE].instructions <= before[PERFORMANCE].instructions ||
        after[EFFICIENCY].instructions != before[EFFICIENCY].instructions) {
        fprintf(stderr, "Retrying correctness test after core migration (P instructions=%" PRIu64
                        ", E instructions=%" PRIu64 ")\n",
                after[PERFORMANCE].instructions - before[PERFORMANCE].instructions,
                after[EFFICIENCY].instructions - before[EFFICIENCY].instructions);
        return 0;
    }
    return 1;
}

struct test_block {
    struct counters before[2];
    unsigned long saved_cases;
    unsigned retries;
    int accepted;
};

static int test_block_begin(struct test_block *block) {
    if (block->accepted)
        return 0;
    if (block->retries)
        wait_for_p_core(block->before);
    else
        read_core_counters(block->before);
    return 1;
}

static void test_block_finish(struct test_block *block, unsigned long *cases) {
    if (m4_test_clean(block->before)) {
        block->accepted = 1;
        return;
    }
    if (++block->retries > 12) {
        fputs("P-core validation exhausted the retries for one correctness block\n", stderr);
        exit(75);
    }
    *cases = block->saved_cases;
}

/* A replayed block recreates its inputs and counts only the accepted attempt. */
#define TEST_BLOCK(case_count) \
    for (struct test_block block = {.saved_cases = (case_count)}; \
         test_block_begin(&block); test_block_finish(&block, &(case_count)))

static unsigned long test_block_end_index(unsigned long first, unsigned long total) {
    enum { MAX_RANDOM_INPUTS = 256 };
    return total - first > MAX_RANDOM_INPUTS ? first + MAX_RANDOM_INPUTS : total;
}
#else
static inline void m4_test_setup(void) {}

#define TEST_BLOCK(case_count) \
    for (int once = 1; once; once = 0)

static inline unsigned long test_block_end_index(unsigned long first, unsigned long total) {
    (void)first;
    return total;
}
#endif

#endif
