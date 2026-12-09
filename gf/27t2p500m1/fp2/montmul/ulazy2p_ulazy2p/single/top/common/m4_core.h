#ifndef FP2_M4_CORE_H
#define FP2_M4_CORE_H

#if defined(M4_VALIDATE_P_CORE) || defined(M4_VALIDATE_CORE)
#include "m4_pmu.h"

static void m4_test_setup(void) {
    m4_request_qos();
}

static void wait_for_target_core(struct counters counts[static 2]) {
    /* Give the scheduler time to return the test thread to the requested core. */
    uint64_t warm = 1;
    unsigned streak = 0;
    for (unsigned attempt = 0; attempt < 8192; ++attempt) {
        struct counters delta;
        read_counters(counts);
        for (unsigned i = 0; i < 500000; ++i)
            __asm__ volatile("add %0, %0, #1" : "+r"(warm));
        streak = m4_target_delta(counts, &delta) ? streak + 1 : 0;
        if (streak == 5) {
            read_counters(counts);
            return;
        }
    }
    fputs("Correctness warm-up could not settle on " M4_CORE_NAME "\n", stderr);
    exit(75);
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
        wait_for_target_core(block->before);
    else
        read_counters(block->before);
    return 1;
}

static void test_block_finish(struct test_block *block, unsigned long *cases) {
    struct counters delta;
    if (m4_target_delta(block->before, &delta)) {
        block->accepted = 1;
        return;
    }
    if (++block->retries > 12) {
        fputs(M4_CORE_NAME " validation exhausted the retries for one correctness block\n", stderr);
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
