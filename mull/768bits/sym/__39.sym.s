// @id: mull_768bits__39
// @tags: karatsuba, signed-radix30, odd-first, neon, manual-stack
// @parent: mull_768bits__38
// @note: Recode the unique forbidden difference before the contiguous split.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Little endian, disjoint, 8-byte aligned.
// Decode 128*a and 128*b into 26 centered digits of radix B=2^30. Write E and O
// for the even and odd polynomial products in B^2. D multiplies even minus odd.
// C[i]=E[i]+O[i]-D[i] is the cross coefficient. Set T[-1]=E[0] and
// T[i]=O[i]+E[i+1], with E[25]=0. Split every T across its two neighbors.
// The low 16 bits equal (E[0] mod B)/16384. Then 24 chunks of 60 bits begin at byte 2.
// Each chunk before carry is -D[i] plus the following vector correction:
// P[i]=E[i]+O[i]+B*(T[i] mod B)+floor(T[i-1]/B).
// The last 80 bits are Y+B*O[24], where Y=C[24]+floor(T[23]/B)
// plus the carry from the last pair. Write the low 16 bits starting
// at byte 182 and write (Y>>16) + (O[24]<<14) modulo 2^64
// at byte 184. The shifted O[24] may equal 2^64 if the last
// digits both round up. In that case the signed quotient is negative.
// Each digit has magnitude <= 2^29. E and O each have at most 13 products.
// |C|, |T| <= 26*2^58. D may wrap in its word. The complete signed chunk
// has magnitude <= 30*2^58+2^33+8 < 2^63 including the incoming carry.
//
// Save the ABI in [0,144). The frame has no scratch slots.
// For X, in each pair subtract the odd digit from the even digit.
// Each difference d lies in [-B,B]. For pairs 6 through 11
// replace (e,o)=(1*H,-1*H) by (-e,o+(1)), H=B/2.
// This preserves e+B*o exactly. CMEQ tests the entire 64-bit
// pair, and the bit selection is independent of memory addresses.
// Now -2B <= d[i+6]-d[i] <= 2B-1, including both endpoint cases.
// The final pair d[12] already fits. Use signed widening products.
// For L,H the 6- and 7-term diagonal products and Z the product
// of the differences, the central coefficients of D are L+H-Z
// plus the overlaps with the upper L and lower H. Accumulate -D.
// Pairs of the first six inputs occupy out[144,192), the other six
// out[96,144). The differences use out[48,96). The low EO transfers use out[32,48) and out[144,192).
// The constant for the biased carry can enter in either X or V.
// Switch to vector corrections at chunk 6. Start with A[0]=E[0].
// The scalar recurrence uses Y[i]=C[i]+floor(A[i]/B).
// Compute the incoming carry I[i]=O[i]+floor(Y[i]/B).
// Form A[i+1]=E[i+1]+I[i], and store Y[i] mod B plus B*A[i+1].
// Each store keeps the low 60 bits. At the transition, replace the upper part
// of T[5] by floor(A[6]/B) in the first high chunk. The low lane of the
// vector quotient must then be zero. LDR D clears the upper half of V.
// The signed A and Y are bounded in magnitude by 26*2^58+2^33+8.
// For pairs i,i+1 in [6,24) let X include the carry into i and Y
// be the raw next chunk. Put U=X+2^63 and V=Y-8 in the two lanes.
// X+2^60*Y=U+2^60*V exactly. The bounds above imply U is unsigned
// and V is signed, both 64-bit. Keep the first seven bytes of U.
// ADDS forms (U >> 56) + ((V << 4) mod 2^64). The low word supplies
// the next eight bytes. The carry into i+2 is floor(V/2^60) plus C.
// ADC consumes that flag before the next ADDS can change it.
// Some even chunks fold the previous signed quotient into one
// operand before ADC consumes the other operand and the flag.
// Take u,v as the signed low 53 bits of a and b. The low digit pair
// has value 2^7*u or 2^7*v. MUL stores the complete low word.
// SMULH on the two signed fields each scaled by 2^11, followed by
// ASR 4, returns floor(u*v/2^46). Adding E[1] gives level[1].
// The word at byte 9 starts at bit 26 of level[1].
// Bits 18..25 of level[1] supply output byte 8.
// For odd i in {1, 3, 5} let A=level[i], C=cross[i], T=E[i+1]+O[i].
// Y=C+floor(A/B), level[i+1]=T+floor(Y/B). The 64-bit word
// beginning four bits below the start of Y is
// floor(A/2^26) + 16*C + 2^34*T, taken modulo 2^64.
// ASR by 26 supplies both the preceding nibble and the scaled quotient.
// Never recover the carry from this truncated result. Use Y and T.
// In columns 2 and 4 store the low 60 bits of Y+B*T directly.
// Use the first and third words of rows6 for the top differences.
// The first native product leaves L[0] unused until forming output row 6.
// In each channel put a=lowA[0], h=highA[0], b=lowB[0], g=highB[0].
// The usual L[0]-Z[0] equals a*b-(h-a)*(g-b). Expand one difference.
// The two alternatives are a*g-h*(g-b) or h*b-(h-a)*g. Both retain
// the original six-term M[0] and have only signed 32-bit operands.
// Use the negated diagonal in X and a*g-h*(g-b) in NEON.
// Within each uninterrupted reduction, match products to the slots
// after both input definitions and before either input is overwritten.
// Preserve both lane indices, both source definitions and the sign.
// Every partial sum consumed outside its own reduction stays unchanged.
// All other intermediate additions are taken modulo 2^64.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    sub sp, sp, #144
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    ldr x<wordA>, [x1]
    ldr x<wordB>, [x2]
    lsl x<signA>, x<wordA>, #11
    lsl x<signB>, x<wordB>, #11
    mul x<intro>, x<wordA>, x<wordB>
    smulh x<introHigh>, x<signA>, x<signB>
    str x<intro>, [x0]
    ldr q<first_hi>, .Lfirst_hi
    ldr q<first_lo>, .Lfirst_lo
    ldr q<words>, [x1]
    ext v<lower>.16b, v<words>.16b, v<words>.16b, #12
    urshl v<a0>.4s, v<lower>.4s, v<first_lo>.4s
    ushl v<hi>.4s, v<words>.4s, v<first_hi>.4s
    ssra v<a0>.4s, v<hi>.4s, #2
    ldr q<words>, [x2]
    ext v<lower>.16b, v<words>.16b, v<words>.16b, #12
    urshl v<b0>.4s, v<lower>.4s, v<first_lo>.4s
    ushl v<hi>.4s, v<words>.4s, v<first_hi>.4s
    ssra v<b0>.4s, v<hi>.4s, #2
    uzp1 v<ev>.4s, v<a0>.4s, v<b0>.4s
    uzp2 v<od>.4s, v<a0>.4s, v<b0>.4s
    sub v<rows0>.4s, v<ev>.4s, v<od>.4s
    ldr q<mid_hi>, .Lmid_hi
    ldr q<mid_lo>, .Lmid_lo
    ldr q<lower>, [x1, #11]
    ldr q<upper>, [x1, #15]
    urshl v<a1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a1>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #11]
    ldr q<upper>, [x2, #15]
    urshl v<b1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b1>.4s, v<hi>.4s, #2
    uzp1 v<ev>.4s, v<a1>.4s, v<b1>.4s
    uzp2 v<od>.4s, v<a1>.4s, v<b1>.4s
    sub v<rows1>.4s, v<ev>.4s, v<od>.4s
    str q<rows0>, [x0, #144] // @slothy:writes=[m0]
    str q<rows1>, [x0, #160] // @slothy:writes=[m1]
    ldr q<lower>, [x1, #26]
    ldr q<upper>, [x1, #30]
    urshl v<a2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a2>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #26]
    ldr q<upper>, [x2, #30]
    urshl v<b2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b2>.4s, v<hi>.4s, #2
    uzp1 v<ev>.4s, v<a2>.4s, v<b2>.4s
    uzp2 v<od>.4s, v<a2>.4s, v<b2>.4s
    sub v<rows2>.4s, v<ev>.4s, v<od>.4s
    str q<rows2>, [x0, #176] // @slothy:writes=[m2]
    ldr q<lower>, [x1, #41]
    ldr q<upper>, [x1, #45]
    urshl v<olda3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<olda3>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #41]
    ldr q<upper>, [x2, #45]
    urshl v<oldb3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<oldb3>.4s, v<hi>.4s, #2
    ldr q<find>, .Lfind
    ldr q<change>, .Lswitch
    cmeq v<a3>.2d, v<olda3>.2d, v<find>.2d
    bsl v<a3>.16b, v<change>.16b, v<olda3>.16b
    cmeq v<b3>.2d, v<oldb3>.2d, v<find>.2d
    bsl v<b3>.16b, v<change>.16b, v<oldb3>.16b
    uzp1 v<ev>.4s, v<a3>.4s, v<b3>.4s
    uzp2 v<od>.4s, v<a3>.4s, v<b3>.4s
    sub v<rows3>.4s, v<ev>.4s, v<od>.4s
    str q<rows3>, [x0, #128] // @slothy:writes=[m3]
    sub v<diff>.4s, v<rows3>.4s, v<rows0>.4s
    str q<diff>, [x0, #48] // @slothy:writes=[m4]
    ldr q<lower>, [x1, #56]
    ldr q<upper>, [x1, #60]
    urshl v<olda4>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<olda4>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #56]
    ldr q<upper>, [x2, #60]
    urshl v<oldb4>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<oldb4>.4s, v<hi>.4s, #2
    cmeq v<a4>.2d, v<olda4>.2d, v<find>.2d
    bsl v<a4>.16b, v<change>.16b, v<olda4>.16b
    cmeq v<b4>.2d, v<oldb4>.2d, v<find>.2d
    bsl v<b4>.16b, v<change>.16b, v<oldb4>.16b
    uzp1 v<ev>.4s, v<a4>.4s, v<b4>.4s
    uzp2 v<od>.4s, v<a4>.4s, v<b4>.4s
    sub v<rows4>.4s, v<ev>.4s, v<od>.4s
    sub v<diff>.4s, v<rows4>.4s, v<rows1>.4s
    str q<diff>, [x0, #64] // @slothy:writes=[m5]
    ldr q<lower>, [x1, #71]
    ldr q<upper>, [x1, #75]
    urshl v<olda5>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<olda5>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #71]
    ldr q<upper>, [x2, #75]
    urshl v<oldb5>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<oldb5>.4s, v<hi>.4s, #2
    cmeq v<a5>.2d, v<olda5>.2d, v<find>.2d
    bsl v<a5>.16b, v<change>.16b, v<olda5>.16b
    cmeq v<b5>.2d, v<oldb5>.2d, v<find>.2d
    bsl v<b5>.16b, v<change>.16b, v<oldb5>.16b
    uzp1 v<ev>.4s, v<a5>.4s, v<b5>.4s
    uzp2 v<od>.4s, v<a5>.4s, v<b5>.4s
    sub v<rows5>.4s, v<ev>.4s, v<od>.4s
    stp q<rows4>, q<rows5>, [x0, #96] // @slothy:writes=[m6]
    sub v<diff>.4s, v<rows5>.4s, v<rows2>.4s
    str q<diff>, [x0, #80] // @slothy:writes=[m7]
    ldr d<ta>, [x1, #88]
    ldr d<tb>, [x2, #88]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #7
    ushr v<to>.2d, v<tails>.2d, #37
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a6>.4s, v<windows>.4s, #2
    zip2 v<b6>.2d, v<a6>.2d, v<a6>.2d
    uzp1 v<ev>.4s, v<a6>.4s, v<b6>.4s
    uzp2 v<od>.4s, v<a6>.4s, v<b6>.4s
    sub v<rows6>.4s, v<ev>.4s, v<od>.4s
    ldp w<la0>, w<la1>, [x0, #144] // @slothy:reads=[m0] @slothy:writes=[m8]
    ldp w<la2>, w<la3>, [x0, #160] // @slothy:reads=[m1] @slothy:writes=[m9]
    ldp w<la4>, w<la5>, [x0, #176] // @slothy:reads=[m2] @slothy:writes=[m10]
    ldp w<lb0>, w<lb1>, [x0, #152] // @slothy:reads=[m0] @slothy:writes=[m11]
    smsubl x<low0>, w<la0>, w<lb0>, xzr
    smsubl x<low1>, w<la0>, w<lb1>, xzr
    smsubl x<low2>, w<la1>, w<lb1>, xzr
    smsubl x<low3>, w<la2>, w<lb1>, xzr
    smsubl x<low4>, w<la3>, w<lb1>, xzr
    smsubl x<low5>, w<la4>, w<lb1>, xzr
    smsubl x<low1>, w<la1>, w<lb0>, x<low1>
    smsubl x<low2>, w<la2>, w<lb0>, x<low2>
    smsubl x<low3>, w<la3>, w<lb0>, x<low3>
    smsubl x<low4>, w<la4>, w<lb0>, x<low4>
    smsubl x<low5>, w<la5>, w<lb0>, x<low5>
    smsubl x<shared0>, w<la5>, w<lb1>, xzr
    ext v<flip_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    smull2 v<eo1>.2d, v<a0>.4s, v<flip_b0>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<flip_b0>.2s
    smull2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    smlal v<eo2>.2d, v<a1>.2s, v<b0>.2s
    str q<eo1>, [x0, #32] // @slothy:writes=[m12]
    ldp x<e1>, x<o1>, [x0, #32] // @slothy:reads=[m12] @slothy:writes=[m13]
    asr x<uv1>, x<introHigh>, #4
    add x<level1>, x<uv1>, x<e1>
    lsr x<rest>, x<level1>, #18
    str w<rest>, [x0, #8] // @slothy:writes=[m14]
    asr x<base1>, x<level1>, #26
    add x<cross1>, x<low1>, x<e1>
    add x<cross1>, x<cross1>, x<o1>
    add x<y1>, x<cross1>, x<level1>, asr #30
    ldp w<lb2>, w<lb3>, [x0, #168] // @slothy:reads=[m1] @slothy:writes=[m15]
    smsubl x<low2>, w<la0>, w<lb2>, x<low2>
    smsubl x<low3>, w<la0>, w<lb3>, x<low3>
    smsubl x<low4>, w<la1>, w<lb3>, x<low4>
    smsubl x<low5>, w<la2>, w<lb3>, x<low5>
    smsubl x<shared0>, w<la4>, w<lb2>, x<shared0>
    smsubl x<shared1>, w<la4>, w<lb3>, xzr
    smsubl x<low3>, w<la1>, w<lb2>, x<low3>
    smsubl x<low4>, w<la2>, w<lb2>, x<low4>
    smsubl x<low5>, w<la3>, w<lb2>, x<low5>
    smsubl x<shared0>, w<la3>, w<lb3>, x<shared0>
    smsubl x<shared1>, w<la5>, w<lb2>, x<shared1>
    smsubl x<shared2>, w<la5>, w<lb3>, xzr
    ext v<flip_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smull v<eo3>.2d, v<a1>.2s, v<flip_b0>.2s
    smlal2 v<eo3>.2d, v<a1>.4s, v<flip_b0>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<flip_b1>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip_b1>.4s
    smull2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a0>.2s, v<b2>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a2>.2s, v<b0>.2s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    stp q<eo2>, q<eo3>, [x0, #144] // @slothy:reads=[m8,m9,m11,m15] @slothy:writes=[m16]
    ldp x<e2>, x<o2>, [x0, #144] // @slothy:reads=[m16] @slothy:writes=[m17]
    add x<adjacent1>, x<e2>, x<o1>
    add x<level2>, x<adjacent1>, x<y1>, asr #30
    lsl x<large1>, x<adjacent1>, #34
    add x<upper1>, x<large1>, x<cross1>, lsl #4
    add x<joined>, x<base1>, x<upper1>
    str x<joined>, [x0, #9] // @slothy:reads=[m14]
    add x<cross2>, x<low2>, x<e2>
    add x<cross2>, x<cross2>, x<o2>
    add x<y2>, x<cross2>, x<level2>, asr #30
    ldp x<e3>, x<o3>, [x0, #160] // @slothy:reads=[m16] @slothy:writes=[m18]
    add x<adjacent2>, x<e3>, x<o2>
    add x<level3>, x<adjacent2>, x<y2>, asr #30
    add x<s2>, x<y2>, x<adjacent2>, lsl #30
    str x<s2>, [x0, #17] // @slothy:writes=[m19]
    asr x<base3>, x<level3>, #26
    add x<cross3>, x<low3>, x<e3>
    add x<cross3>, x<cross3>, x<o3>
    add x<y3>, x<cross3>, x<level3>, asr #30
    ldp w<lb4>, w<lb5>, [x0, #184] // @slothy:reads=[m2] @slothy:writes=[m20]
    smsubl x<low4>, w<la0>, w<lb4>, x<low4>
    smsubl x<low5>, w<la1>, w<lb4>, x<low5>
    smsubl x<shared0>, w<la2>, w<lb4>, x<shared0>
    smsubl x<shared1>, w<la2>, w<lb5>, x<shared1>
    smsubl x<shared2>, w<la4>, w<lb4>, x<shared2>
    smsubl x<shared3>, w<la5>, w<lb4>, xzr
    smsubl x<low5>, w<la0>, w<lb5>, x<low5>
    smsubl x<shared0>, w<la1>, w<lb5>, x<shared0>
    smsubl x<shared1>, w<la3>, w<lb4>, x<shared1>
    smsubl x<shared2>, w<la3>, w<lb5>, x<shared2>
    smsubl x<shared3>, w<la4>, w<lb5>, x<shared3>
    smsubl x<shared4>, w<la5>, w<lb5>, xzr
    ext v<flip_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    smull v<eo5>.2d, v<a1>.2s, v<flip_b1>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip_b1>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<flip_b0>.2s
    smlal2 v<eo5>.2d, v<a2>.4s, v<flip_b0>.4s
    smlal v<eo5>.2d, v<a0>.2s, v<flip_b2>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip_b2>.4s
    smull v<eo0>.2d, v<a0>.2s, v<b3>.2s
    smull2 v<share0>.2d, v<a1>.4s, v<b1>.4s
    smlal v<share0>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<share0>.2d, v<a0>.4s, v<b2>.4s
    smlal v<share0>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<share0>.2d, v<a2>.4s, v<b0>.4s
    smlal v<share0>.2d, v<a3>.2s, v<b3>.2s
    sub v<za0>.4s, v<a3>.4s, v<a0>.4s
    sub v<zb0>.4s, v<b3>.4s, v<b0>.4s
    smlsl v<eo0>.2d, v<a3>.2s, v<zb0>.2s
    add v<eo6>.2d, v<eo0>.2d, v<share0>.2d
    str q<eo4>, [x0, #160] // @slothy:reads=[m18] @slothy:writes=[m21]
    str q<eo5>, [x0, #176] // @slothy:reads=[m10,m20] @slothy:writes=[m22]
    ldp x<e4>, x<o4>, [x0, #160] // @slothy:reads=[m21] @slothy:writes=[m23]
    add x<adjacent3>, x<e4>, x<o3>
    add x<level4>, x<adjacent3>, x<y3>, asr #30
    lsl x<large3>, x<adjacent3>, #34
    add x<upper3>, x<large3>, x<cross3>, lsl #4
    add x<joined>, x<base3>, x<upper3>
    str x<joined>, [x0, #24] // @slothy:reads=[m19]
    add x<cross4>, x<low4>, x<e4>
    add x<cross4>, x<cross4>, x<o4>
    add x<y4>, x<cross4>, x<level4>, asr #30
    ldp x<e5>, x<o5>, [x0, #176] // @slothy:reads=[m22] @slothy:writes=[m24]
    add x<adjacent4>, x<e5>, x<o4>
    add x<level5>, x<adjacent4>, x<y4>, asr #30
    add x<s4>, x<y4>, x<adjacent4>, lsl #30
    str x<s4>, [x0, #32] // @slothy:reads=[m13] @slothy:writes=[m25]
    asr x<base5>, x<level5>, #26
    add x<cross5>, x<low5>, x<e5>
    add x<cross5>, x<cross5>, x<o5>
    add x<y5>, x<cross5>, x<level5>, asr #30
    umov x<e6>, v<eo6>.d[0]
    add x<adjacent5>, x<e6>, x<o5>
    add x<level6>, x<adjacent5>, x<y5>, asr #30
    lsl x<large5>, x<adjacent5>, #34
    add x<upper5>, x<large5>, x<cross5>, lsl #4
    add x<joined>, x<base5>, x<upper5>
    str x<joined>, [x0, #39] // @slothy:reads=[m13,m25]
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m26]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m27]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m28]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m29]
    smsubl x<shared0>, w<ha0>, w<hb0>, x<shared0>
    smsubl x<shared1>, w<ha0>, w<hb1>, x<shared1>
    smsubl x<shared2>, w<ha1>, w<hb1>, x<shared2>
    smsubl x<shared3>, w<ha2>, w<hb1>, x<shared3>
    smsubl x<shared4>, w<ha4>, w<hb0>, x<shared4>
    smsubl x<shared5>, w<ha5>, w<hb0>, xzr
    smsubl x<shared1>, w<ha1>, w<hb0>, x<shared1>
    smsubl x<shared2>, w<ha2>, w<hb0>, x<shared2>
    smsubl x<shared3>, w<ha3>, w<hb0>, x<shared3>
    smsubl x<shared4>, w<ha3>, w<hb1>, x<shared4>
    smsubl x<shared5>, w<ha4>, w<hb1>, x<shared5>
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m30]
    smsubl x<shared2>, w<ha0>, w<hb2>, x<shared2>
    smsubl x<shared3>, w<ha1>, w<hb2>, x<shared3>
    smsubl x<shared4>, w<ha2>, w<hb2>, x<shared4>
    smsubl x<shared5>, w<ha3>, w<hb2>, x<shared5>
    smsubl x<shared3>, w<ha0>, w<hb3>, x<shared3>
    smsubl x<shared4>, w<ha1>, w<hb3>, x<shared4>
    smsubl x<shared5>, w<ha2>, w<hb3>, x<shared5>
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m31]
    smsubl x<shared4>, w<ha0>, w<hb4>, x<shared4>
    smsubl x<shared5>, w<ha0>, w<hb5>, x<shared5>
    smsubl x<shared5>, w<ha1>, w<hb4>, x<shared5>
    ldp w<dza0>, w<dza1>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m32]
    ldp w<dza2>, w<dza3>, [x0, #64] // @slothy:reads=[m5] @slothy:writes=[m33]
    ldp w<dza4>, w<dza5>, [x0, #80] // @slothy:reads=[m7] @slothy:writes=[m34]
    ldp w<dzb0>, w<dzb1>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m35]
    smaddl x<low0>, w<dza0>, w<dzb0>, x<low0>
    smaddl x<low1>, w<dza0>, w<dzb1>, x<low1>
    smaddl x<low2>, w<dza1>, w<dzb1>, x<low2>
    smaddl x<low3>, w<dza2>, w<dzb1>, x<low3>
    smaddl x<low4>, w<dza3>, w<dzb1>, x<low4>
    smaddl x<low5>, w<dza4>, w<dzb1>, x<low5>
    add x<left0>, x<low0>, x<shared0>
    smaddl x<low1>, w<dza1>, w<dzb0>, x<low1>
    smaddl x<low2>, w<dza2>, w<dzb0>, x<low2>
    smaddl x<low3>, w<dza3>, w<dzb0>, x<low3>
    smaddl x<low4>, w<dza4>, w<dzb0>, x<low4>
    smaddl x<low5>, w<dza5>, w<dzb0>, x<low5>
    smaddl x<shared0>, w<dza5>, w<dzb1>, x<shared0>
    add x<left1>, x<low1>, x<shared1>
    ext v<flip_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smull v<share1>.2d, v<a2>.2s, v<flip_b1>.2s
    smlal v<share1>.2d, v<a3>.2s, v<flip_b3>.2s
    smlal2 v<share1>.2d, v<a3>.4s, v<flip_b3>.4s
    smlal v<share1>.2d, v<a1>.2s, v<flip_b2>.2s
    smlal2 v<share1>.2d, v<a2>.4s, v<flip_b1>.4s
    smlal2 v<share1>.2d, v<a1>.4s, v<flip_b2>.4s
    ext v<flip_zb0>.16b, v<zb0>.16b, v<zb0>.16b, #8
    smlsl2 v<eo1>.2d, v<za0>.4s, v<flip_zb0>.4s
    smlsl v<eo1>.2d, v<za0>.2s, v<flip_zb0>.2s
    smull2 v<share2>.2d, v<a3>.4s, v<b3>.4s
    smlal v<share2>.2d, v<a4>.2s, v<b3>.2s
    smlal2 v<share2>.2d, v<a1>.4s, v<b2>.4s
    smlal v<share2>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<share2>.2d, v<a2>.4s, v<b1>.4s
    smlal v<share2>.2d, v<a3>.2s, v<b4>.2s
    sub v<za1>.4s, v<a4>.4s, v<a1>.4s
    sub v<zb1>.4s, v<b4>.4s, v<b1>.4s
    smlsl2 v<eo2>.2d, v<za0>.4s, v<zb0>.4s
    smlsl v<eo2>.2d, v<za0>.2s, v<zb1>.2s
    smlsl v<eo2>.2d, v<za1>.2s, v<zb0>.2s
    add v<eo7>.2d, v<eo1>.2d, v<share1>.2d
    add v<eo8>.2d, v<eo2>.2d, v<share2>.2d
    ext v<joined>.16b, v<eo6>.16b, v<eo8>.16b, #8
    add v<adj6>.2d, v<eo7>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo6>.2d, v<eo7>.2d
    ext v<previous>.16b, v<ta>.16b, v<adj6>.16b, #8
    ldr q<bias>, .Lpairbias
    add v<projection6>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection6>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj6>.2d, #34
    usra v<projection6>.2d, v<bottom>.2d, #4
    str q<projection6>, [x0, #144] // @slothy:reads=[m17] @slothy:writes=[m36]
    ldp x<p6>, x<p7>, [x0, #144] // @slothy:reads=[m36] @slothy:writes=[m37]
    add x<s6>, x<left0>, x<p6>
    add x<s7>, x<left1>, x<p7>
    add x<s6>, x<s6>, x<level6>, asr #30
    asr x<quot7>, x<s7>, #60
    str x<s6>, [x0, #47] // @slothy:reads=[m13,m32] @slothy:writes=[m38]
    lsr x<portion>, x<s6>, #56
    adds x<joined>, x<portion>, x<s7>, lsl #4
    str x<joined>, [x0, #54] // @slothy:reads=[m32,m35,m38]
    ldp w<dzb2>, w<dzb3>, [x0, #72] // @slothy:reads=[m5] @slothy:writes=[m39]
    smaddl x<low2>, w<dza0>, w<dzb2>, x<low2>
    smaddl x<low3>, w<dza1>, w<dzb2>, x<low3>
    smaddl x<low4>, w<dza1>, w<dzb3>, x<low4>
    smaddl x<low5>, w<dza2>, w<dzb3>, x<low5>
    smaddl x<shared0>, w<dza3>, w<dzb3>, x<shared0>
    smaddl x<shared1>, w<dza4>, w<dzb3>, x<shared1>
    add x<left2>, x<low2>, x<shared2>
    smaddl x<low3>, w<dza0>, w<dzb3>, x<low3>
    smaddl x<low4>, w<dza2>, w<dzb2>, x<low4>
    smaddl x<low5>, w<dza3>, w<dzb2>, x<low5>
    smaddl x<shared0>, w<dza4>, w<dzb2>, x<shared0>
    smaddl x<shared1>, w<dza5>, w<dzb2>, x<shared1>
    smaddl x<shared2>, w<dza5>, w<dzb3>, x<shared2>
    add x<left3>, x<low3>, x<shared3>
    ext v<flip_b4>.16b, v<b4>.16b, v<b4>.16b, #8
    smull v<share3>.2d, v<a4>.2s, v<flip_b3>.2s
    smlal2 v<share3>.2d, v<a4>.4s, v<flip_b3>.4s
    smlal v<share3>.2d, v<a2>.2s, v<flip_b2>.2s
    smlal2 v<share3>.2d, v<a2>.4s, v<flip_b2>.4s
    smlal v<share3>.2d, v<a3>.2s, v<flip_b4>.2s
    smlal2 v<share3>.2d, v<a3>.4s, v<flip_b4>.4s
    ext v<flip_zb1>.16b, v<zb1>.16b, v<zb1>.16b, #8
    smlsl v<eo3>.2d, v<za1>.2s, v<flip_zb0>.2s
    smlsl2 v<eo3>.2d, v<za1>.4s, v<flip_zb0>.4s
    smlsl v<eo3>.2d, v<za0>.2s, v<flip_zb1>.2s
    smlsl2 v<eo3>.2d, v<za0>.4s, v<flip_zb1>.4s
    smull2 v<share4>.2d, v<a3>.4s, v<b4>.4s
    smlal v<share4>.2d, v<a3>.2s, v<b5>.2s
    smlal2 v<share4>.2d, v<a4>.4s, v<b3>.4s
    smlal v<share4>.2d, v<a4>.2s, v<b4>.2s
    smlal2 v<share4>.2d, v<a2>.4s, v<b2>.4s
    smlal v<share4>.2d, v<a5>.2s, v<b3>.2s
    sub v<za2>.4s, v<a5>.4s, v<a2>.4s
    sub v<zb2>.4s, v<b5>.4s, v<b2>.4s
    smlsl2 v<eo4>.2d, v<za0>.4s, v<zb1>.4s
    smlsl v<eo4>.2d, v<za1>.2s, v<zb1>.2s
    smlsl2 v<eo4>.2d, v<za1>.4s, v<zb0>.4s
    smlsl v<eo4>.2d, v<za0>.2s, v<zb2>.2s
    smlsl v<eo4>.2d, v<za2>.2s, v<zb0>.2s
    add v<eo9>.2d, v<eo3>.2d, v<share3>.2d
    add v<eo10>.2d, v<eo4>.2d, v<share4>.2d
    ext v<joined>.16b, v<eo8>.16b, v<eo10>.16b, #8
    add v<adj8>.2d, v<eo9>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo8>.2d, v<eo9>.2d
    ext v<previous>.16b, v<adj6>.16b, v<adj8>.16b, #8
    add v<projection8>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection8>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj8>.2d, #34
    usra v<projection8>.2d, v<bottom>.2d, #4
    str q<projection8>, [x0, #160] // @slothy:reads=[m23] @slothy:writes=[m40]
    ldp x<p8>, x<p9>, [x0, #160] // @slothy:reads=[m40] @slothy:writes=[m41]
    add x<s8>, x<left2>, x<p8>
    add x<s9>, x<left3>, x<p9>
    adc x<s8>, x<s8>, x<quot7>
    asr x<quot9>, x<s9>, #60
    str x<s8>, [x0, #62] // @slothy:reads=[m33,m35] @slothy:writes=[m42]
    lsr x<portion>, x<s8>, #56
    adds x<joined>, x<portion>, x<s9>, lsl #4
    str x<joined>, [x0, #69] // @slothy:reads=[m33,m39,m42]
    ldp w<dzb4>, w<dzb5>, [x0, #88] // @slothy:reads=[m7] @slothy:writes=[m43]
    smaddl x<low4>, w<dza0>, w<dzb4>, x<low4>
    smaddl x<low5>, w<dza0>, w<dzb5>, x<low5>
    smaddl x<shared0>, w<dza1>, w<dzb5>, x<shared0>
    smaddl x<shared1>, w<dza2>, w<dzb5>, x<shared1>
    smaddl x<shared2>, w<dza3>, w<dzb5>, x<shared2>
    smaddl x<shared3>, w<dza4>, w<dzb5>, x<shared3>
    add x<left4>, x<low4>, x<shared4>
    smaddl x<low5>, w<dza1>, w<dzb4>, x<low5>
    smaddl x<shared0>, w<dza2>, w<dzb4>, x<shared0>
    smaddl x<shared1>, w<dza3>, w<dzb4>, x<shared1>
    smaddl x<shared2>, w<dza4>, w<dzb4>, x<shared2>
    smaddl x<shared3>, w<dza5>, w<dzb4>, x<shared3>
    smaddl x<shared4>, w<dza5>, w<dzb5>, x<shared4>
    add x<left5>, x<low5>, x<shared5>
    ext v<flip_b5>.16b, v<b5>.16b, v<b5>.16b, #8
    smull v<share5>.2d, v<a4>.2s, v<flip_b4>.2s
    smlal2 v<share5>.2d, v<a4>.4s, v<flip_b4>.4s
    smlal v<share5>.2d, v<a5>.2s, v<flip_b3>.2s
    smlal2 v<share5>.2d, v<a5>.4s, v<flip_b3>.4s
    smlal v<share5>.2d, v<a3>.2s, v<flip_b5>.2s
    smlal2 v<share5>.2d, v<a3>.4s, v<flip_b5>.4s
    ext v<flip_zb2>.16b, v<zb2>.16b, v<zb2>.16b, #8
    smlsl2 v<eo5>.2d, v<za0>.4s, v<flip_zb2>.4s
    smlsl v<eo5>.2d, v<za0>.2s, v<flip_zb2>.2s
    smlsl2 v<eo5>.2d, v<za1>.4s, v<flip_zb1>.4s
    smlsl v<eo5>.2d, v<za1>.2s, v<flip_zb1>.2s
    smlsl2 v<eo5>.2d, v<za2>.4s, v<flip_zb0>.4s
    smlsl v<eo5>.2d, v<za2>.2s, v<flip_zb0>.2s
    smull2 v<eo18>.2d, v<a3>.4s, v<b5>.4s
    smlal v<eo18>.2d, v<a3>.2s, v<b6>.2s
    smlal2 v<eo18>.2d, v<a4>.4s, v<b4>.4s
    smlal v<eo18>.2d, v<a4>.2s, v<b5>.2s
    smlal2 v<eo18>.2d, v<a5>.4s, v<b3>.4s
    smlal v<eo18>.2d, v<a6>.2s, v<b3>.2s
    smlal v<eo18>.2d, v<a5>.2s, v<b4>.2s
    smlsl2 v<share0>.2d, v<za0>.4s, v<zb2>.4s
    smlsl v<share0>.2d, v<za1>.2s, v<zb2>.2s
    smlsl2 v<share0>.2d, v<za1>.4s, v<zb1>.4s
    smlsl v<share0>.2d, v<a6>.2s, v<zb0>.2s
    smlsl v<share0>.2d, v<za0>.2s, v<b6>.2s
    smlsl v<share0>.2d, v<za2>.2s, v<zb1>.2s
    smlsl2 v<share0>.2d, v<za2>.4s, v<zb0>.4s
    add v<eo11>.2d, v<eo5>.2d, v<share5>.2d
    add v<eo12>.2d, v<eo18>.2d, v<share0>.2d
    ext v<joined>.16b, v<eo10>.16b, v<eo12>.16b, #8
    add v<adj10>.2d, v<eo11>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo10>.2d, v<eo11>.2d
    ext v<previous>.16b, v<adj8>.16b, v<adj10>.16b, #8
    add v<projection10>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection10>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj10>.2d, #34
    usra v<projection10>.2d, v<bottom>.2d, #4
    str q<projection10>, [x0, #176] // @slothy:reads=[m24] @slothy:writes=[m44]
    ldp x<p10>, x<p11>, [x0, #176] // @slothy:reads=[m44] @slothy:writes=[m45]
    add x<s10>, x<left4>, x<p10>
    add x<s11>, x<left5>, x<p11>
    adc x<s10>, x<s10>, x<quot9>
    asr x<quot11>, x<s11>, #60
    str x<s10>, [x0, #77] // @slothy:reads=[m34,m39] @slothy:writes=[m46]
    lsr x<portion>, x<s10>, #56
    adds x<joined>, x<portion>, x<s11>, lsl #4
    str x<joined>, [x0, #84] // @slothy:reads=[m34,m43,m46]
    umov w<da12>, v<rows6>.s[0]
    umov w<db12>, v<rows6>.s[2]
    smaddl x<shared0>, w<da12>, w<dzb0>, x<shared0>
    smaddl x<shared0>, w<dza0>, w<db12>, x<shared0>
    smaddl x<shared1>, w<da12>, w<dzb1>, x<shared1>
    smaddl x<shared1>, w<dza1>, w<db12>, x<shared1>
    smaddl x<shared2>, w<da12>, w<dzb2>, x<shared2>
    smaddl x<shared2>, w<dza2>, w<db12>, x<shared2>
    smaddl x<shared3>, w<da12>, w<dzb3>, x<shared3>
    smaddl x<shared3>, w<dza3>, w<db12>, x<shared3>
    smaddl x<shared4>, w<da12>, w<dzb4>, x<shared4>
    smaddl x<shared4>, w<dza4>, w<db12>, x<shared4>
    smaddl x<shared5>, w<da12>, w<dzb5>, x<shared5>
    smaddl x<shared5>, w<dza5>, w<db12>, x<shared5>
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m47]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m48]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m49]
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m50]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m51]
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m52]
    orr x<ebias>, xzr, #0x8000000000000000
    orr x<obias>, xzr, #0xfffffffffffffff8
    smsubl x<high0>, w<ha0>, w<db12>, x<ebias>
    smsubl x<high0>, w<ha1>, w<hb5>, x<high0>
    smsubl x<high0>, w<ha2>, w<hb4>, x<high0>
    smsubl x<high0>, w<ha3>, w<hb3>, x<high0>
    smsubl x<high0>, w<ha5>, w<hb1>, x<high0>
    smsubl x<high0>, w<da12>, w<hb0>, x<high0>
    smsubl x<high0>, w<ha4>, w<hb2>, x<high0>
    add x<right0>, x<shared0>, x<high0>
    smsubl x<high1>, w<ha1>, w<db12>, x<obias>
    smsubl x<high1>, w<ha2>, w<hb5>, x<high1>
    smsubl x<high1>, w<ha3>, w<hb4>, x<high1>
    smsubl x<high1>, w<ha4>, w<hb3>, x<high1>
    smsubl x<high1>, w<da12>, w<hb1>, x<high1>
    smsubl x<high1>, w<ha5>, w<hb2>, x<high1>
    add x<right1>, x<shared1>, x<high1>
    smull2 v<eo19>.2d, v<a3>.4s, v<b6>.4s
    smlal v<eo19>.2d, v<a5>.2s, v<flip_b4>.2s
    smlal2 v<eo19>.2d, v<a5>.4s, v<flip_b4>.4s
    smlal v<eo19>.2d, v<a4>.2s, v<flip_b5>.2s
    smlal v<eo19>.2d, v<a6>.2s, v<flip_b3>.2s
    smlal2 v<eo19>.2d, v<a4>.4s, v<flip_b5>.4s
    smlsl2 v<share1>.2d, v<za0>.4s, v<b6>.4s
    smlsl2 v<share1>.2d, v<za1>.4s, v<flip_zb2>.4s
    smlsl v<share1>.2d, v<za1>.2s, v<flip_zb2>.2s
    smlsl2 v<share1>.2d, v<za2>.4s, v<flip_zb1>.4s
    smlsl v<share1>.2d, v<a6>.2s, v<flip_zb0>.2s
    smlsl v<share1>.2d, v<za2>.2s, v<flip_zb1>.2s
    smull2 v<eo20>.2d, v<a4>.4s, v<b5>.4s
    smlal v<eo20>.2d, v<a4>.2s, v<b6>.2s
    smlal2 v<eo20>.2d, v<a5>.4s, v<b4>.4s
    smlal v<eo20>.2d, v<a6>.2s, v<b4>.2s
    smlal v<eo20>.2d, v<a5>.2s, v<b5>.2s
    smlsl2 v<share2>.2d, v<za1>.4s, v<zb2>.4s
    smlsl v<share2>.2d, v<za1>.2s, v<b6>.2s
    smlsl2 v<share2>.2d, v<za2>.4s, v<zb1>.4s
    smlsl v<share2>.2d, v<a6>.2s, v<zb1>.2s
    smlsl v<share2>.2d, v<za2>.2s, v<zb2>.2s
    add v<eo13>.2d, v<eo19>.2d, v<share1>.2d
    add v<eo14>.2d, v<eo20>.2d, v<share2>.2d
    ext v<joined>.16b, v<eo12>.16b, v<eo14>.16b, #8
    add v<adj12>.2d, v<eo13>.2d, v<joined>.2d
    addp v<projection12>.2d, v<eo12>.2d, v<eo13>.2d
    ext v<previous>.16b, v<adj10>.16b, v<adj12>.16b, #8
    ssra v<projection12>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj12>.2d, #34
    usra v<projection12>.2d, v<bottom>.2d, #4
    str q<projection12>, [x0, #144] // @slothy:reads=[m37] @slothy:writes=[m53]
    ldp x<p12>, x<p13>, [x0, #144] // @slothy:reads=[m53] @slothy:writes=[m54]
    add x<s12>, x<right0>, x<p12>
    add x<s13>, x<right1>, x<p13>
    adc x<s12>, x<s12>, x<quot11>
    asr x<quot13>, x<s13>, #60
    str x<s12>, [x0, #92] // @slothy:reads=[m27,m43,m49] @slothy:writes=[m55]
    lsr x<portion>, x<s12>, #56
    adds x<joined>, x<portion>, x<s13>, lsl #4
    str x<joined>, [x0, #99] // @slothy:reads=[m27,m30,m49,m50,m55]
    smsubl x<high2>, w<ha2>, w<db12>, x<ebias>
    smsubl x<high2>, w<ha3>, w<hb5>, x<high2>
    smsubl x<high2>, w<ha4>, w<hb4>, x<high2>
    smsubl x<high2>, w<da12>, w<hb2>, x<high2>
    smsubl x<high2>, w<ha5>, w<hb3>, x<high2>
    add x<right2>, x<shared2>, x<high2>
    smsubl x<high3>, w<ha3>, w<db12>, x<obias>
    smsubl x<high3>, w<da12>, w<hb3>, x<high3>
    smsubl x<high3>, w<ha4>, w<hb5>, x<high3>
    smsubl x<high3>, w<ha5>, w<hb4>, x<high3>
    add x<right3>, x<shared3>, x<high3>
    smull2 v<eo21>.2d, v<a4>.4s, v<b6>.4s
    smlal2 v<eo21>.2d, v<a5>.4s, v<flip_b5>.4s
    smlal v<eo21>.2d, v<a6>.2s, v<flip_b4>.2s
    smlal v<eo21>.2d, v<a5>.2s, v<flip_b5>.2s
    smlsl2 v<share3>.2d, v<za1>.4s, v<b6>.4s
    smlsl2 v<share3>.2d, v<za2>.4s, v<flip_zb2>.4s
    smlsl v<share3>.2d, v<a6>.2s, v<flip_zb1>.2s
    smlsl v<share3>.2d, v<za2>.2s, v<flip_zb2>.2s
    smull2 v<eo22>.2d, v<a5>.4s, v<b5>.4s
    smlal v<eo22>.2d, v<a6>.2s, v<b5>.2s
    smlal v<eo22>.2d, v<a5>.2s, v<b6>.2s
    smlsl v<share4>.2d, v<a6>.2s, v<zb2>.2s
    smlsl v<share4>.2d, v<za2>.2s, v<b6>.2s
    smlsl2 v<share4>.2d, v<za2>.4s, v<zb2>.4s
    add v<eo15>.2d, v<eo21>.2d, v<share3>.2d
    add v<eo16>.2d, v<eo22>.2d, v<share4>.2d
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    addp v<projection14>.2d, v<eo14>.2d, v<eo15>.2d
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    ssra v<projection14>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj14>.2d, #34
    usra v<projection14>.2d, v<bottom>.2d, #4
    str q<projection14>, [x0, #160] // @slothy:reads=[m41] @slothy:writes=[m56]
    ldp x<p14>, x<p15>, [x0, #160] // @slothy:reads=[m56] @slothy:writes=[m57]
    add x<s14>, x<right2>, x<p14>
    add x<s15>, x<right3>, x<p15>
    adc x<s14>, x<s14>, x<quot13>
    str x<s14>, [x0, #107] // @slothy:reads=[m28,m30,m50,m51] @slothy:writes=[m58]
    lsr x<portion>, x<s14>, #56
    adds x<joined>, x<portion>, x<s15>, lsl #4
    str x<joined>, [x0, #114] // @slothy:reads=[m28,m31,m51,m52,m58]
    smsubl x<high4>, w<da12>, w<hb4>, x<ebias>
    smsubl x<high4>, w<ha4>, w<db12>, x<high4>
    smsubl x<high4>, w<ha5>, w<hb5>, x<high4>
    add x<right4>, x<shared4>, x<high4>
    smsubl x<high5>, w<da12>, w<hb5>, x<obias>
    smsubl x<high5>, w<ha5>, w<db12>, x<high5>
    add x<right5>, x<shared5>, x<high5>
    smull v<eo23>.2d, v<a6>.2s, v<flip_b5>.2s
    smlal2 v<eo23>.2d, v<a5>.4s, v<b6>.4s
    smlsl v<share5>.2d, v<a6>.2s, v<flip_zb2>.2s
    smlsl2 v<share5>.2d, v<za2>.4s, v<b6>.4s
    add v<eo17>.2d, v<eo23>.2d, v<share5>.2d
    ext v<joined>.16b, v<eo16>.16b, v<eo18>.16b, #8
    add v<adj16>.2d, v<eo17>.2d, v<joined>.2d
    addp v<projection16>.2d, v<eo16>.2d, v<eo17>.2d
    ext v<previous>.16b, v<adj14>.16b, v<adj16>.16b, #8
    ssra v<projection16>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj16>.2d, #34
    usra v<projection16>.2d, v<bottom>.2d, #4
    str q<projection16>, [x0, #176] // @slothy:reads=[m45] @slothy:writes=[m59]
    ldp x<p16>, x<p17>, [x0, #176] // @slothy:reads=[m59] @slothy:writes=[m60]
    add x<pre16>, x<right4>, x<s15>, asr #60
    add x<s17>, x<right5>, x<p17>
    adc x<s16>, x<pre16>, x<p16>
    str x<s16>, [x0, #122] // @slothy:reads=[m26,m31,m47,m52] @slothy:writes=[m61]
    lsr x<portion>, x<s16>, #56
    adds x<joined>, x<portion>, x<s17>, lsl #4
    str x<joined>, [x0, #129] // @slothy:reads=[m26,m29,m47,m48,m61]
    ext v<joined>.16b, v<eo18>.16b, v<eo20>.16b, #8
    add v<adj18>.2d, v<eo19>.2d, v<joined>.2d
    addp v<projection18>.2d, v<eo18>.2d, v<eo19>.2d
    ext v<previous>.16b, v<adj16>.16b, v<adj18>.16b, #8
    ssra v<projection18>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj18>.2d, #34
    usra v<projection18>.2d, v<bottom>.2d, #4
    str q<projection18>, [x0, #144] // @slothy:reads=[m54] @slothy:writes=[m62]
    ldp x<p18>, x<p19>, [x0, #144] // @slothy:reads=[m62] @slothy:writes=[m63]
    add x<pre18>, x<high0>, x<s17>, asr #60
    add x<s19>, x<high1>, x<p19>
    adc x<s18>, x<pre18>, x<p18>
    str x<s18>, [x0, #137] // @slothy:reads=[m29,m48,m63] @slothy:writes=[m64]
    lsr x<portion>, x<s18>, #56
    adds x<joined>, x<portion>, x<s19>, lsl #4
    str x<joined>, [x0, #144] // @slothy:reads=[m63,m64]
    ext v<joined>.16b, v<eo20>.16b, v<eo22>.16b, #8
    add v<adj20>.2d, v<eo21>.2d, v<joined>.2d
    addp v<projection20>.2d, v<eo20>.2d, v<eo21>.2d
    ext v<previous>.16b, v<adj18>.16b, v<adj20>.16b, #8
    ssra v<projection20>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj20>.2d, #34
    usra v<projection20>.2d, v<bottom>.2d, #4
    str q<projection20>, [x0, #160] // @slothy:reads=[m57] @slothy:writes=[m65]
    ldp x<p20>, x<p21>, [x0, #160] // @slothy:reads=[m65] @slothy:writes=[m66]
    add x<pre20>, x<high2>, x<s19>, asr #60
    add x<s21>, x<high3>, x<p21>
    adc x<s20>, x<pre20>, x<p20>
    str x<s20>, [x0, #152] // @slothy:reads=[m63] @slothy:writes=[m67]
    lsr x<portion>, x<s20>, #56
    adds x<joined>, x<portion>, x<s21>, lsl #4
    str x<joined>, [x0, #159] // @slothy:reads=[m66,m67]
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    ext v<joined>.16b, v<eo22>.16b, v<eo24>.16b, #8
    add v<adj22>.2d, v<eo23>.2d, v<joined>.2d
    addp v<projection22>.2d, v<eo22>.2d, v<eo23>.2d
    ext v<previous>.16b, v<adj20>.16b, v<adj22>.16b, #8
    ssra v<projection22>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj22>.2d, #34
    usra v<projection22>.2d, v<bottom>.2d, #4
    str q<projection22>, [x0, #176] // @slothy:reads=[m60] @slothy:writes=[m68]
    ldp x<p22>, x<p23>, [x0, #176] // @slothy:reads=[m68] @slothy:writes=[m69]
    add x<pre22>, x<high4>, x<s21>, asr #60
    add x<s23>, x<high5>, x<p23>
    adc x<s22>, x<pre22>, x<p22>
    asr x<quot23>, x<s23>, #60
    str x<s22>, [x0, #167] // @slothy:reads=[m66] @slothy:writes=[m70]
    lsr x<portion>, x<s22>, #56
    adds x<joined>, x<portion>, x<s23>, lsl #4
    str x<joined>, [x0, #174] // @slothy:reads=[m66,m69,m70]
    smsubl x<highest>, w<da12>, w<db12>, xzr
    umov x<last_e>, v<eo24>.d[0]
    umov x<last_o>, v<eo24>.d[1]
    umov x<last_adj>, v<adj22>.d[1]
    add x<last_c>, x<highest>, x<last_e>
    add x<last_c>, x<last_c>, x<last_o>
    add x<top>, x<last_c>, x<last_adj>, asr #30
    adc x<s24>, x<top>, x<quot23>
    str w<s24>, [x0, #182] // @slothy:reads=[m69] @slothy:writes=[m71]
    asr x<tail_word>, x<s24>, #16
    add x<joined>, x<tail_word>, x<last_o>, lsl #14
    str x<joined>, [x0, #184] // @slothy:reads=[m69,m71]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    ldp d8, d9, [sp, #80]
    ldp d10, d11, [sp, #96]
    ldp d12, d13, [sp, #112]
    ldp d14, d15, [sp, #128]
    add sp, sp, #144
    ret
.size mul768, .-mul768

.section .rodata
.p2align 6
.Lfirst_hi:
    .word 9, 11, 13, 15
.Lfirst_lo:
    .word -33, -23, -21, -19
.Lmid_lo:
    .word -25, -23, -21, -19
.Lmid_hi:
    .word 9, 11, 13, 15
.Lpairbias:
    .word 0, -2147483648, -8, -1
.Lfind:
    .word 536870912, -536870912, 536870912, -536870912
.Lswitch:
    .word -536870912, -536870911, -536870912, -536870911
.section .note.GNU-stack,"",%progbits
