#define _GNU_SOURCE
#include "multiply.h"
#include <errno.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

struct counter_read { uint64_t value, enabled, running; };

static inline void pin_cpu(void) {
    const char *s = getenv("CPU");
    int cpu = s ? atoi(s) : 1;
    if (cpu < 0 || cpu >= CPU_SETSIZE) { fprintf(stderr,"Invalid CPU\n"); exit(1); }
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (sched_setaffinity(0, sizeof set, &set)) { perror("sched_setaffinity"); exit(1); }
    printf("CPU=%d\n", cpu);
}

static inline int open_cycles(void) {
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

static inline uint64_t ns_now(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &t)) { perror("clock_gettime"); exit(1); }
    return (uint64_t)t.tv_sec * UINT64_C(1000000000) + t.tv_nsec;
}

static inline struct counter_read read_cycles(int fd) {
    struct counter_read r;
    if (read(fd, &r, sizeof r) != sizeof r) { perror("read perf cycles"); exit(1); }
    return r;
}

static inline void cycles_begin(int fd) {
    if (ioctl(fd, PERF_EVENT_IOC_ENABLE, 0)) {
        perror("enable perf cycles"); exit(1);
    }
}

static inline void cycles_end(int fd) {
    if (ioctl(fd, PERF_EVENT_IOC_DISABLE, 0)) { perror("disable perf cycles"); exit(1); }
}

/* Reject multiplexing and unavailable pinned events rather than scaling. */
static inline double cycles_delta(struct counter_read a, struct counter_read b) {
    uint64_t enabled = b.enabled - a.enabled, running = b.running - a.running;
    if (!running || running != enabled) {
        fprintf(stderr, "Invalid perf sample: enabled=%llu running=%llu\n",
                (unsigned long long)enabled, (unsigned long long)running);
        exit(1);
    }
    return (double)(b.value - a.value);
}

#include <inttypes.h>

#ifndef ARTIFACT
#define ARTIFACT "unspecified"
#endif

static uint64_t aa[256][LIMBS],bb[256][LIMBS],out[2*LIMBS];
static volatile uint64_t sink;
typedef void (*multiply)(uint64_t *,const uint64_t *,const uint64_t *);

/* Every function uses the same indirect call, batch, and input traversal. */
__attribute__((noinline)) static void batch(multiply fn, unsigned long n) {
    __asm__ volatile("" : "+r"(fn));
    for(unsigned long i=0;i<n;++i) fn(out,aa[i&255],bb[i&255]);
    sink^=out[0];
}

__attribute__((noinline)) static void empty(uint64_t *r,const uint64_t *a,const uint64_t *b) {
    __asm__ volatile("" : : "r"(r),"r"(a),"r"(b) : "memory");
}

/* The dependent ADD chain is used only when opening the PMU event fails. */
__attribute__((noinline)) static void add_chain(unsigned long n) {
    uint64_t v=7,k=UINT64_C(0x9e3779b97f4a7c15);
    __asm__ volatile("1:\n .rept 256\n add %0, %0, %2\n .endr\n"
                     "subs %1, %1, #1\n b.ne 1b\n"
                     : "+r"(v),"+r"(n) : "r"(k) : "cc");
    sink^=v;
}

static int compare(const void *a,const void *b) {
    double x=*(const double *)a,y=*(const double *)b;
    return (x>y)-(x<y);
}

static int compare_raw(const void *a,const void *b) {
    uint64_t x=*(const uint64_t *)a,y=*(const uint64_t *)b;
    return (x>y)-(x<y);
}

static void report(const char *name,multiply fn,int fd,unsigned reps,unsigned long n,double add_ns) {
    double values[101],times[101];
    uint64_t raw[101];
    batch(fn,20000);
    for(unsigned k=0;k<reps;++k) {
        struct counter_read before={0},after={0};
        if(fd>=0) { before=read_cycles(fd); cycles_begin(fd); }
        uint64_t start=ns_now();
        batch(fn,n);
        uint64_t stop=ns_now();
        if(fd>=0) { cycles_end(fd); after=read_cycles(fd); }
        times[k]=(stop-start)/(double)n;
        values[k]=fd>=0 ? cycles_delta(before,after)/(double)n : times[k]/add_ns;
        if(fd>=0) raw[k]=after.value-before.value;
    }
    qsort(values,reps,sizeof *values,compare); qsort(times,reps,sizeof *times,compare);
    unsigned p90=(unsigned)((reps-1)*0.9);
    printf("%s %s min=%.3f median=%.3f p90=%.3f ns/call=%.3f reps=%u calls=%lu\n",
           name,fd>=0?"hardware_cycles/call":"estimated_cycles/call",
           values[0],values[reps/2],values[p90],times[reps/2],reps,n);
    if(fd>=0) {
        qsort(raw,reps,sizeof *raw,compare_raw);
        printf("%s raw_median_cycles=%" PRIu64 " calls=%lu sample_rank=%u\n",
               name,raw[reps/2],n,reps/2+1);
    }
}

int main(void) {
    pin_cpu();
    unsigned reps=31; unsigned long n=67108864UL / BITS;
    const char *s=getenv("REPS"); if(s) reps=(unsigned)strtoul(s,NULL,10);
    s=getenv("CALLS"); if(s) n=strtoul(s,NULL,10);
    if(reps<3 || reps>101 || n<1000) { fprintf(stderr,"Require 3<=REPS<=101 and CALLS>=1000\n"); return 1; }
    uint64_t x=UINT64_C(0x243f6a8885a308d3);
    for(unsigned i=0;i<256;++i) for(unsigned j=0;j<LIMBS;++j) {
        x^=x<<13; x^=x>>7; x^=x<<17; aa[i][j]=x;
        x^=x<<13; x^=x>>7; x^=x<<17; bb[i][j]=x;
    }
    int fd=open_cycles();
    double add_ns=0;
    if(fd<0) {
        int reason=errno;
        printf("backend=ADD-calibrated fallback reason=%s\n",strerror(reason));
        double samples[15];
        for(unsigned i=0;i<15;++i) {
            uint64_t start=ns_now(); add_chain(20000); uint64_t stop=ns_now();
            samples[i]=(stop-start)/(20000.0*256);
        }
        qsort(samples,15,sizeof *samples,compare); add_ns=samples[7];
        printf("ADD ns/op=%.6f assumption=one dependent ADD represents one cycle\n",add_ns);
    } else printf("backend=Linux perf_event_open PERF_COUNT_HW_CPU_CYCLES user-only pinned unscaled\n");
    printf("artifact=%s workload=256 deterministic input pairs; call and loop overhead included\n",ARTIFACT);
    report("empty",empty,fd,reps,n,add_ns);
    report("C_schoolbook",schoolbook,fd,reps,n,add_ns);
    report("candidate",FUNCTION,fd,reps,n,add_ns);
    printf("checksum=%016" PRIx64 "\n",sink);
    if(fd>=0) close(fd);
    return 0;
}
