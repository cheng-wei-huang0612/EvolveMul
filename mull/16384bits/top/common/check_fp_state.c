#include "multiply.h"
#include <stdio.h>
#include <string.h>

int main(void)
{
    uint64_t original_fpcr, original_fpsr;
    uint64_t a[LIMBS], b[LIMBS], expected[PRODUCT_LIMBS], got[PRODUCT_LIMBS];
    uint64_t state = UINT64_C(0x541fc413a561bc19);
    const uint64_t flags[] = {0, 0x91, 0x08000004, 0x0800001b};
    unsigned failures = 0;
    __asm__ volatile("mrs %0, fpcr\n\tmrs %1, fpsr" : "=r"(original_fpcr), "=r"(original_fpsr));
    for (unsigned mode = 0; mode < 4; ++mode) {
        for (unsigned test = 0; test < 4; ++test) {
            for (unsigned i = 0; i < LIMBS; ++i) {
                state ^= state << 13;
                state ^= state >> 7;
                state ^= state << 17;
                switch (test) {
                case 0:
                    a[i] = UINT64_MAX;
                    b[i] = UINT64_MAX;
                    break;
                case 1:
                    a[i] = UINT64_C(0x8000000080000000);
                    b[i] = UINT64_C(0x7fffffff7fffffff);
                    break;
                case 2:
                    a[i] = state;
                    b[i] = ~state;
                    break;
                default:
                    a[i] = state;
                    b[i] = i+1 == LIMBS ? UINT64_C(1) << 63 : 0;
                }
            }
            schoolbook(expected, a, b);
            const uint64_t round_control = (uint64_t)mode << 22;
            const uint64_t control = round_control | (test & 1 ? UINT64_C(3) << 24 : 0);
            const uint64_t status = flags[test];
            uint64_t actual_control, actual_status;
            __asm__ volatile("msr fpcr, %0\n\tmsr fpsr, %1\n\tisb"
                             :: "r"(control), "r"(status) : "memory");
            FUNCTION(got, a, b);
            __asm__ volatile("mrs %0, fpcr\n\tmrs %1, fpsr"
                             : "=r"(actual_control), "=r"(actual_status) :: "memory");
            __asm__ volatile("msr fpcr, %0\n\tmsr fpsr, %1\n\tisb"
                             :: "r"(original_fpcr), "r"(original_fpsr) : "memory");
            if (actual_control != control || actual_status != status || memcmp(got, expected, sizeof got)) {
                fprintf(stderr, "Floating-point state or product mismatch in mode %u case %u\n", mode, test);
                ++failures;
            }
        }
    }
    if (failures) {
        return 1;
    }
    puts("PASS 16 products and caller FPCR/FPSR across four rounding modes");
    return 0;
}
