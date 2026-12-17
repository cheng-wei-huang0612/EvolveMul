#ifndef MULL_M4_PMU_H
#define MULL_M4_PMU_H

#include <pthread/qos.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* XNU bsd/sys/resource_private.h reports one counter pair per performance level. */
enum { THSC_CPI_PER_PERF_LEVEL = 2, PERFORMANCE = 0, EFFICIENCY = 1 };
struct counters {
    uint64_t instructions;
    uint64_t cycles;
};
extern int thread_selfcounts(uint32_t kind, void *dst, size_t size);

#ifdef M4_E_CORE
enum { TARGET_CORE = EFFICIENCY, OTHER_CORE = PERFORMANCE };
#define M4_CORE_NAME "E-core"
#define M4_CORE_QOS QOS_CLASS_BACKGROUND
#else
enum { TARGET_CORE = PERFORMANCE, OTHER_CORE = EFFICIENCY };
#define M4_CORE_NAME "P-core"
#define M4_CORE_QOS QOS_CLASS_USER_INTERACTIVE
#endif

static inline void m4_request_qos(void) {
    int error = pthread_set_qos_class_self_np(M4_CORE_QOS, 0);
    if (error) {
        fprintf(stderr, "Setting " M4_CORE_NAME " QoS: %s\n", strerror(error));
        exit(1);
    }
}

static inline void read_counters(struct counters counts[static 2]) {
    if (thread_selfcounts(THSC_CPI_PER_PERF_LEVEL, counts, 2 * sizeof *counts) != 0) {
        perror("thread_selfcounts");
        exit(1);
    }
}

static inline int m4_target_delta(const struct counters before[static 2],
                                  struct counters *delta) {
    struct counters after[2];
    read_counters(after);
    for (unsigned core = 0; core < 2; ++core) {
        if (after[core].cycles < before[core].cycles ||
            after[core].instructions < before[core].instructions) {
            fputs("thread_selfcounts returned decreasing counters\n", stderr);
            exit(1);
        }
        after[core].cycles -= before[core].cycles;
        after[core].instructions -= before[core].instructions;
    }
    *delta = after[TARGET_CORE];
    return delta->cycles && delta->instructions &&
           !after[OTHER_CORE].cycles && !after[OTHER_CORE].instructions;
}

#endif
