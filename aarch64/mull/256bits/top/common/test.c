#include <stdint.h>
void mul256(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);
void mul256_c(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint64_t state = UINT64_C(0x1f83d9abfb41bd6b);
static uint64_t random64(void) {
    state ^= state >> 12; state ^= state << 25; state ^= state >> 27;
    return state * UINT64_C(2685821657736338717);
}

/* Independent radix-2^32 reference: every intermediate fits in uint64_t. */
static void reference(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]) {
    uint32_t aa[8], bb[8], r[16] = {0};
    for (unsigned i=0; i<4; ++i) {
        aa[2*i]=(uint32_t)a[i]; aa[2*i+1]=(uint32_t)(a[i]>>32);
        bb[2*i]=(uint32_t)b[i]; bb[2*i+1]=(uint32_t)(b[i]>>32);
    }
    for (unsigned i=0; i<8; ++i) {
        uint64_t carry=0;
        for (unsigned j=0; j<8; ++j) {
            uint64_t p=(uint64_t)aa[i]*bb[j]+r[i+j]+carry;
            r[i+j]=(uint32_t)p; carry=p>>32;
        }
        r[i+8]=(uint32_t)carry;
    }
    for (unsigned i=0; i<8; ++i) out[i]=(uint64_t)r[2*i]|((uint64_t)r[2*i+1]<<32);
}

static unsigned long cases;

static void check_abi(void) {
    uint64_t a[4]={1,2,3,4},b[4]={5,6,7,8},r[8];
    register uint64_t v19 __asm__("x19")=19, v20 __asm__("x20")=20;
    register uint64_t v21 __asm__("x21")=21, v22 __asm__("x22")=22;
    register uint64_t v23 __asm__("x23")=23, v24 __asm__("x24")=24;
    register uint64_t v25 __asm__("x25")=25, v26 __asm__("x26")=26;
    register uint64_t v27 __asm__("x27")=27, v28 __asm__("x28")=28;
    __asm__ volatile("" : "+r"(v19),"+r"(v20),"+r"(v21),"+r"(v22),"+r"(v23),
                     "+r"(v24),"+r"(v25),"+r"(v26),"+r"(v27),"+r"(v28) : : "memory");
    mul256(r,a,b);
    __asm__ volatile("" : "+r"(v19),"+r"(v20),"+r"(v21),"+r"(v22),"+r"(v23),
                     "+r"(v24),"+r"(v25),"+r"(v26),"+r"(v27),"+r"(v28) : : "memory");
    if(v19!=19 || v20!=20 || v21!=21 || v22!=22 || v23!=23 ||
       v24!=24 || v25!=25 || v26!=26 || v27!=27 || v28!=28) {
        fprintf(stderr,"FAIL callee-saved GPR preservation\n"); exit(1);
    }
}

static void check(const uint64_t a[4], const uint64_t b[4]) {
    const uint64_t guard=UINT64_C(0x6a09e667f3bcc909);
    uint64_t expected[8], result[10], baseline[8], acopy[4], bcopy[4];
    memcpy(acopy,a,sizeof acopy); memcpy(bcopy,b,sizeof bcopy);
    for (unsigned i=0;i<10;++i) result[i]=guard;
    reference(expected,a,b);
    mul256(result+1,a,b);
    mul256_c(baseline,a,b);
    if (memcmp(expected,result+1,sizeof expected) || memcmp(expected,baseline,sizeof expected)
        || result[0]!=guard || result[9]!=guard
        || memcmp(a,acopy,sizeof acopy) || memcmp(b,bcopy,sizeof bcopy)) {
        fprintf(stderr,"FAIL case %lu\n",cases);
        for (unsigned i=0;i<4;++i) fprintf(stderr,"a[%u]=%016" PRIx64 " b[%u]=%016" PRIx64 "\n",i,a[i],i,b[i]);
        for (unsigned i=0;i<8;++i) fprintf(stderr,"r[%u]=%016" PRIx64 " expected=%016" PRIx64 "\n",i,result[i+1],expected[i]);
        exit(1);
    }
    ++cases;
}

int main(void) {
    check_abi();
    uint64_t edges[40][4]={{0}};
    unsigned n=1;
    const uint64_t patterns[]={0,1,2,UINT64_MAX,UINT64_MAX-1,
        UINT64_C(0x8000000000000000),UINT64_C(0x7fffffffffffffff),
        UINT64_C(0xaaaaaaaaaaaaaaaa),UINT64_C(0x5555555555555555)};
    for(unsigned p=0;p<sizeof patterns/sizeof patterns[0];++p) {
        for(unsigned j=0;j<4;++j) edges[n][j]=patterns[p];
        ++n;
    }
    for(unsigned i=0;i<4;++i) {
        edges[n++][i]=UINT64_MAX;
        edges[n++][i]=1;
        for(unsigned j=0;j<=i;++j) edges[n][j]=UINT64_MAX;
        ++n;
    }
    for(unsigned i=0;i<n;++i) for(unsigned j=0;j<n;++j) check(edges[i],edges[j]);
    for(unsigned i=0;i<256;++i) for(unsigned j=0;j<256;++j) {
        uint64_t a[4]={0},b[4]={0};
        a[i/64]=UINT64_C(1)<<(i%64); b[j/64]=UINT64_C(1)<<(j%64);
        check(a,b);
    }
    unsigned long count=200000;
    const char *s=getenv("RANDOM_CASES");
    if(s) count=strtoul(s,NULL,10);
    for(unsigned long i=0;i<count;++i) {
        uint64_t a[4],b[4];
        for(unsigned j=0;j<4;++j) { a[j]=random64(); b[j]=random64(); }
        if(i%4==0) for(unsigned j=0;j<4;++j) a[j]|=UINT64_C(0xffffffff00000000);
        if(i%4==1) for(unsigned j=0;j<4;++j) b[j]&=UINT64_C(0x00000000ffffffff);
        check(a,b);
        if(i<1000) check(b,a);
    }
    printf("PASS %lu cases; independent radix-2^32 reference; guards and inputs intact\n",cases);
    return 0;
}
