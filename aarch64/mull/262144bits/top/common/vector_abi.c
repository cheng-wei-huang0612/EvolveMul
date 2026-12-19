#include <stdint.h>
#include <stdio.h>

#ifndef BITS
#define BITS 1024
#endif
#ifndef FUNCTION
#define FUNCTION mul1024
#endif

void FUNCTION(uint64_t *, const uint64_t *, const uint64_t *);

int main(void) {
    static uint64_t a[BITS/64] = {1}, b[BITS/64] = {3}, out[BITS/32];
    register uint64_t v8 __asm__("d8")=8, v9 __asm__("d9")=9;
    register uint64_t v10 __asm__("d10")=10, v11 __asm__("d11")=11;
    register uint64_t v12 __asm__("d12")=12, v13 __asm__("d13")=13;
    register uint64_t v14 __asm__("d14")=14, v15 __asm__("d15")=15;
    __asm__ volatile("" : "+w"(v8),"+w"(v9),"+w"(v10),"+w"(v11),
                     "+w"(v12),"+w"(v13),"+w"(v14),"+w"(v15) : : "memory");
    FUNCTION(out,a,b);
    __asm__ volatile("" : "+w"(v8),"+w"(v9),"+w"(v10),"+w"(v11),
                     "+w"(v12),"+w"(v13),"+w"(v14),"+w"(v15) : : "memory");
    if(v8!=8 || v9!=9 || v10!=10 || v11!=11 || v12!=12 || v13!=13 || v14!=14 || v15!=15) {
        fputs("FAIL D8-D15 ABI preservation\n",stderr);
        return 1;
    }
    puts("PASS D8-D15 ABI preservation");
    return 0;
}
