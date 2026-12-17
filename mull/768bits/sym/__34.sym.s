// @id: mull_768bits__34
// @tags: karatsuba, signed-radix30, odd-first, neon, manual-stack
// @parent: mull_768bits__33
// @note: Pack signed 60-bit chunks with a biased even word and a carry flag.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Little endian, disjoint, 8-byte aligned.
// Decode 8*a and 8*b into 26 centered digits of radix B=2^30. Write E and O
// for the even and odd polynomial products in B^2. S multiplies the pair sums.
// C[i]=S[i]-E[i]-O[i] is the cross coefficient. Set T[-1]=E[0] and
// T[i]=O[i]+E[i+1], with E[25]=0. Split every T across its two neighbors.
// First write (E[0] mod B)/64, then 25 chunks of 60 bits beginning at byte 3.
// Each chunk before carry is S[i] plus the following vector correction:
// P[i]=-E[i]-O[i]+B*(T[i] mod B)+floor(T[i-1]/B).
// After pair 22 the high 72 bits are Y+B*O[24], where
// Y=C[24]+floor(T[23]/B)+floor(chunk[23]/B^2). Y fits signed 64 bits.
// Store the low byte at offset 183 and write (Y >> 8)+(O[24] << 22)
// at offset 184. This second store replaces the seven overlapping bytes.
// Each digit has magnitude <= 2^29. E and O each have at most 13 products.
// |C|, |T| <= 26*2^58. S may wrap in its word. The complete signed chunk
// has magnitude <= 30*2^58+2^33+8 < 2^63 including the incoming carry.
//
// Save the ABI in [0,144). The frame has no scratch slots.
// The low E,O rows use out[16,48) and retired L input slots.
// Higher rows reuse the L slots for corrections. Read before final writes.
// Store sum inputs temporarily in out[48,192). Read them before final writes.
// Stripe the low scalar products by B input. Start M with L[t+6] and
// extend it with H[t]. Accumulate Z[t+6] directly into M after its first use.
// Delay 0 of the two products involving input 12 until the high outputs.
// The projected rows Z,H,L start at output offsets 48,96,144 respectively.
// The H pairs are stored in order 1,2,0. No scalar multiply needs a vector
// product seed. Merge the corrections only after the scalar products finish.
// Switch to vector corrections at chunk 6. Start with A[0]=E[0].
// The scalar recurrence uses Y[i]=C[i]+floor(A[i]/B).
// Compute the incoming carry I[i]=O[i]+floor(Y[i]/B).
// Form A[i+1]=E[i+1]+I[i], and store Y[i] mod B plus B*A[i+1].
// Each store keeps the low 60 bits. At the transition, replace the upper part
// of T[5] by floor(A[6]/B) in the first high chunk. The low lane of the
// vector quotient must then be zero. LDR D clears the upper half of V.
// The signed A and Y are bounded in magnitude by 26*2^58+2^33+8.
// In columns 0, 2, 3 evaluate T[i]=E[i+1]+O[i] first.
// Then A[i+1]=T[i]+floor(Y[i]/B) without changing the stored bits.
// Bits 26..29 of A[i+1] are the top four bits of chunk i.
// For these columns put the low 30 bits of T[i] at bit 30 and add Y[i].
// This sum has the same residue modulo 2^60 as Y[i] mod B + B*A[i+1].
// The next quotient still uses A[i+1], independent of the store.
// For pairs i,i+1 in [6,24) let X include the carry into i and Y
// be the raw next chunk. Put U=X+2^63 and V=Y-8 in the two lanes.
// X+2^60*Y=U+2^60*V exactly. The bounds above imply U is unsigned
// and V is signed, both 64-bit. Keep the first seven bytes of U.
// ADDS forms (U >> 56) + ((V << 4) mod 2^64). The low word supplies
// the next eight bytes. The carry into i+2 is floor(V/2^60) plus C.
// ADC consumes that flag before the next ADDS can change it.
// Some even chunks fold the previous signed quotient into one
// operand before ADC consumes the other operand and the flag.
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
    // URSHL adds the preceding sign bit. SSRA supplies the signed high field.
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
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    ldr q<mid_hi>, .Lmid_hi
    ldr q<mid_lo>, .Lmid_lo
    ldr q<lower>, [x1, #13]
    ldr q<upper>, [x1, #17]
    urshl v<a1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a1>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #13]
    ldr q<upper>, [x2, #17]
    urshl v<b1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b1>.4s, v<hi>.4s, #2
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    str q<rows0>, [x0, #144] // @slothy:writes=[m0]
    str q<rows1>, [x0, #160] // @slothy:writes=[m1]
    ldr q<lower>, [x1, #28]
    ldr q<upper>, [x1, #32]
    urshl v<a2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a2>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #28]
    ldr q<upper>, [x2, #32]
    urshl v<b2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b2>.4s, v<hi>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    str q<rows2>, [x0, #176] // @slothy:writes=[m2]
    ldr q<lower>, [x1, #43]
    ldr q<upper>, [x1, #47]
    urshl v<a3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a3>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #43]
    ldr q<upper>, [x2, #47]
    urshl v<b3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b3>.4s, v<hi>.4s, #2
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    str q<rows3>, [x0, #128] // @slothy:writes=[m3]
    sub v<diff>.4s, v<rows3>.4s, v<rows0>.4s
    str q<diff>, [x0, #48] // @slothy:writes=[m4]
    ldr q<lower>, [x1, #58]
    ldr q<upper>, [x1, #62]
    urshl v<a4>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a4>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #58]
    ldr q<upper>, [x2, #62]
    urshl v<b4>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b4>.4s, v<hi>.4s, #2
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    sub v<diff>.4s, v<rows4>.4s, v<rows1>.4s
    str q<diff>, [x0, #64] // @slothy:writes=[m5]
    ldr q<lower>, [x1, #73]
    ldr q<upper>, [x1, #77]
    urshl v<a5>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<a5>.4s, v<hi>.4s, #2
    ldr q<lower>, [x2, #73]
    ldr q<upper>, [x2, #77]
    urshl v<b5>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<hi>.4s, v<upper>.4s, v<mid_hi>.4s
    ssra v<b5>.4s, v<hi>.4s, #2
    addp v<rows5>.4s, v<a5>.4s, v<b5>.4s
    stp q<rows4>, q<rows5>, [x0, #96] // @slothy:writes=[m6]
    sub v<diff>.4s, v<rows5>.4s, v<rows2>.4s
    str q<diff>, [x0, #80] // @slothy:writes=[m7]

    // Extract digits 24 and 25 of both operands. Duplicate the final B pair.
    ldr d<ta>, [x1, #88]
    ldr d<tb>, [x2, #88]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #11
    ushr v<to>.2d, v<tails>.2d, #41
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a6>.4s, v<windows>.4s, #2
    zip2 v<b6>.2d, v<a6>.2d, v<a6>.2d
    addp v<rows6>.4s, v<a6>.4s, v<b6>.4s

    // Split E, O and S into six low and seven high terms.
    // Let L, H and D multiply the low, high and high-minus-low inputs.
    // Share M[j]=L[j+6]+H[j]. The four bands are L[j], L[j]+M[j]-D[j],
    // H[j+6]+M[j]-D[j+6] and H[j+6]. H[12]=D[12] leaves one final term.

    // The first 24 bits use E[0] only. The next store replaces the fourth byte.
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s


    // Each B column contributes six products. Fan them into L and M.
    ldp w<la0>, w<la1>, [x0, #144] // @slothy:reads=[m0] @slothy:writes=[m8]
    ldp w<la2>, w<la3>, [x0, #160] // @slothy:reads=[m1] @slothy:writes=[m9]
    ldp w<la4>, w<la5>, [x0, #176] // @slothy:reads=[m2] @slothy:writes=[m10]
    ldp w<lb0>, w<lb1>, [x0, #152] // @slothy:reads=[m0] @slothy:writes=[m11]
    smull x<low0>, w<la0>, w<lb0>
    smull x<low1>, w<la1>, w<lb0>
    smull x<low2>, w<la2>, w<lb0>
    smull x<low3>, w<la3>, w<lb0>
    smull x<low4>, w<la4>, w<lb0>
    smull x<low5>, w<la5>, w<lb0>
    smaddl x<low1>, w<la0>, w<lb1>, x<low1>
    smaddl x<low2>, w<la1>, w<lb1>, x<low2>
    smaddl x<low3>, w<la2>, w<lb1>, x<low3>
    smaddl x<low4>, w<la3>, w<lb1>, x<low4>
    smaddl x<low5>, w<la4>, w<lb1>, x<low5>
    smull x<shared0>, w<la5>, w<lb1>

    // Chunks 0 and 1. Normalize both E,O rows in X.
    ext v<flip_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    smull v<eo1>.2d, v<a0>.2s, v<flip_b0>.2s
    smlal2 v<eo1>.2d, v<a0>.4s, v<flip_b0>.4s
    smull v<eo2>.2d, v<a0>.2s, v<b1>.2s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a1>.2s, v<b0>.2s
    stp q<eo0>, q<eo1>, [x0, #16] // @slothy:writes=[m12]
    ldp x<e0>, x<o0>, [x0, #16] // @slothy:reads=[m12] @slothy:writes=[m13]
    lsr x<low>, x<e0>, #6
    str w<low>, [x0] // @slothy:writes=[m14]
    sub x<cross0>, x<low0>, x<e0>
    sub x<cross0>, x<cross0>, x<o0>
    add x<y0>, x<cross0>, x<e0>, asr #30
    ldp x<e1>, x<o1>, [x0, #32] // @slothy:reads=[m12] @slothy:writes=[m15]
    add x<adjacent0>, x<e1>, x<o0>
    add x<level1>, x<adjacent0>, x<y0>, asr #30
    ubfiz x<lift0>, x<adjacent0>, #30, #30
    add x<s0>, x<lift0>, x<y0>
    str x<s0>, [x0, #3] // @slothy:reads=[m14] @slothy:writes=[m16]
    ubfx x<nibble>, x<level1>, #26, #4
    sub x<cross1>, x<low1>, x<e1>
    sub x<cross1>, x<cross1>, x<o1>
    add x<y1>, x<cross1>, x<level1>, asr #30
    add x<inc1>, x<o1>, x<y1>, asr #30
    ldp w<lb2>, w<lb3>, [x0, #168] // @slothy:reads=[m1] @slothy:writes=[m17]
    smaddl x<low2>, w<la0>, w<lb2>, x<low2>
    smaddl x<low3>, w<la1>, w<lb2>, x<low3>
    smaddl x<low4>, w<la2>, w<lb2>, x<low4>
    smaddl x<low5>, w<la3>, w<lb2>, x<low5>
    smaddl x<shared0>, w<la4>, w<lb2>, x<shared0>
    smull x<shared1>, w<la5>, w<lb2>
    smaddl x<low3>, w<la0>, w<lb3>, x<low3>
    smaddl x<low4>, w<la1>, w<lb3>, x<low4>
    smaddl x<low5>, w<la2>, w<lb3>, x<low5>
    smaddl x<shared0>, w<la3>, w<lb3>, x<shared0>
    smaddl x<shared1>, w<la4>, w<lb3>, x<shared1>
    smull x<shared2>, w<la5>, w<lb3>

    // Chunks 2 and 3. Normalize both E,O rows in X.
    ext v<flip_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smull v<eo3>.2d, v<a0>.2s, v<flip_b1>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip_b1>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<flip_b0>.2s
    smlal2 v<eo3>.2d, v<a1>.4s, v<flip_b0>.4s
    smull v<eo4>.2d, v<a0>.2s, v<b2>.2s
    smlal2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a2>.2s, v<b0>.2s
    stp q<eo2>, q<eo3>, [x0, #144] // @slothy:reads=[m8,m9,m11,m17] @slothy:writes=[m18]
    ldp x<e2>, x<o2>, [x0, #144] // @slothy:reads=[m18] @slothy:writes=[m19]
    add x<level2>, x<e2>, x<inc1>
    and x<bits>, x<y1>, #0x3fffffff
    orr x<s1>, x<bits>, x<level2>, lsl #30
    orr x<joined>, x<nibble>, x<s1>, lsl #4
    str x<joined>, [x0, #10] // @slothy:reads=[m13,m16]
    sub x<cross2>, x<low2>, x<e2>
    sub x<cross2>, x<cross2>, x<o2>
    add x<y2>, x<cross2>, x<level2>, asr #30
    ldp x<e3>, x<o3>, [x0, #160] // @slothy:reads=[m18] @slothy:writes=[m20]
    add x<adjacent2>, x<e3>, x<o2>
    add x<level3>, x<adjacent2>, x<y2>, asr #30
    ubfiz x<lift2>, x<adjacent2>, #30, #30
    add x<s2>, x<lift2>, x<y2>
    str x<s2>, [x0, #18] // @slothy:reads=[m13] @slothy:writes=[m21]
    ubfx x<nibble>, x<level3>, #26, #4
    sub x<cross3>, x<low3>, x<e3>
    sub x<cross3>, x<cross3>, x<o3>
    add x<y3>, x<cross3>, x<level3>, asr #30
    ldp w<lb4>, w<lb5>, [x0, #184] // @slothy:reads=[m2] @slothy:writes=[m22]
    smaddl x<low4>, w<la0>, w<lb4>, x<low4>
    smaddl x<low5>, w<la1>, w<lb4>, x<low5>
    smaddl x<shared0>, w<la2>, w<lb4>, x<shared0>
    smaddl x<shared1>, w<la3>, w<lb4>, x<shared1>
    smaddl x<shared2>, w<la4>, w<lb4>, x<shared2>
    smull x<shared3>, w<la5>, w<lb4>
    smaddl x<low5>, w<la0>, w<lb5>, x<low5>
    smaddl x<shared0>, w<la1>, w<lb5>, x<shared0>
    smaddl x<shared1>, w<la2>, w<lb5>, x<shared1>
    smaddl x<shared2>, w<la3>, w<lb5>, x<shared2>
    smaddl x<shared3>, w<la4>, w<lb5>, x<shared3>
    smull x<shared4>, w<la5>, w<lb5>

    // Chunks 4 and 5. Normalize both E,O rows in X.
    ext v<flip_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    smull v<eo5>.2d, v<a0>.2s, v<flip_b2>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip_b2>.4s
    smlal v<eo5>.2d, v<a1>.2s, v<flip_b1>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip_b1>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<flip_b0>.2s
    smlal2 v<eo5>.2d, v<a2>.4s, v<flip_b0>.4s
    smull v<share0>.2d, v<a3>.2s, v<b3>.2s
    smlal2 v<share0>.2d, v<a0>.4s, v<b2>.4s
    smlal v<share0>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<share0>.2d, v<a1>.4s, v<b1>.4s
    smlal v<share0>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<share0>.2d, v<a2>.4s, v<b0>.4s
    sub v<za0>.4s, v<a3>.4s, v<a0>.4s
    sub v<zb0>.4s, v<b3>.4s, v<b0>.4s
    smlsl v<eo0>.2d, v<za0>.2s, v<zb0>.2s
    add v<eo6>.2d, v<eo0>.2d, v<share0>.2d
    stp q<eo4>, q<eo5>, [x0, #160] // @slothy:reads=[m10,m20,m22] @slothy:writes=[m23]
    ldp x<e4>, x<o4>, [x0, #160] // @slothy:reads=[m23] @slothy:writes=[m24]
    add x<adjacent3>, x<e4>, x<o3>
    add x<level4>, x<adjacent3>, x<y3>, asr #30
    ubfiz x<lift3>, x<adjacent3>, #30, #30
    add x<s3>, x<lift3>, x<y3>
    orr x<joined>, x<nibble>, x<s3>, lsl #4
    str x<joined>, [x0, #25] // @slothy:reads=[m13,m15,m21]
    sub x<cross4>, x<low4>, x<e4>
    sub x<cross4>, x<cross4>, x<o4>
    add x<y4>, x<cross4>, x<level4>, asr #30
    add x<inc4>, x<o4>, x<y4>, asr #30
    ldp x<e5>, x<o5>, [x0, #176] // @slothy:reads=[m23] @slothy:writes=[m25]
    add x<level5>, x<e5>, x<inc4>
    and x<bits>, x<y4>, #0x3fffffff
    orr x<s4>, x<bits>, x<level5>, lsl #30
    str x<s4>, [x0, #33] // @slothy:reads=[m15] @slothy:writes=[m26]
    ubfx x<nibble>, x<level5>, #26, #4
    sub x<cross5>, x<low5>, x<e5>
    sub x<cross5>, x<cross5>, x<o5>
    add x<y5>, x<cross5>, x<level5>, asr #30
    add x<inc5>, x<o5>, x<y5>, asr #30
    umov x<e6>, v<eo6>.d[0]
    add x<level6>, x<e6>, x<inc5>
    and x<bits>, x<y5>, #0x3fffffff
    orr x<s5>, x<bits>, x<level6>, lsl #30
    orr x<joined>, x<nibble>, x<s5>, lsl #4
    str x<joined>, [x0, #40] // @slothy:reads=[m15,m26]

    // Finish H[0..5] by B columns. Retire its high A rows as Z enters.
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m27]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m28]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m29]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m30]
    smaddl x<shared0>, w<ha0>, w<hb0>, x<shared0>
    smaddl x<shared1>, w<ha1>, w<hb0>, x<shared1>
    smaddl x<shared2>, w<ha2>, w<hb0>, x<shared2>
    smaddl x<shared3>, w<ha3>, w<hb0>, x<shared3>
    smaddl x<shared4>, w<ha4>, w<hb0>, x<shared4>
    smull x<shared5>, w<ha5>, w<hb0>
    smaddl x<shared1>, w<ha0>, w<hb1>, x<shared1>
    smaddl x<shared2>, w<ha1>, w<hb1>, x<shared2>
    smaddl x<shared3>, w<ha2>, w<hb1>, x<shared3>
    smaddl x<shared4>, w<ha3>, w<hb1>, x<shared4>
    smaddl x<shared5>, w<ha4>, w<hb1>, x<shared5>
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m31]
    smaddl x<shared2>, w<ha0>, w<hb2>, x<shared2>
    smaddl x<shared3>, w<ha1>, w<hb2>, x<shared3>
    smaddl x<shared4>, w<ha2>, w<hb2>, x<shared4>
    smaddl x<shared5>, w<ha3>, w<hb2>, x<shared5>
    smaddl x<shared3>, w<ha0>, w<hb3>, x<shared3>
    smaddl x<shared4>, w<ha1>, w<hb3>, x<shared4>
    smaddl x<shared5>, w<ha2>, w<hb3>, x<shared5>
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m32]
    smaddl x<shared4>, w<ha0>, w<hb4>, x<shared4>
    smaddl x<shared5>, w<ha1>, w<hb4>, x<shared5>
    smaddl x<shared5>, w<ha0>, w<hb5>, x<shared5>
    ldp w<dza0>, w<dza1>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m33]
    ldp w<dza2>, w<dza3>, [x0, #64] // @slothy:reads=[m5] @slothy:writes=[m34]
    ldp w<dza4>, w<dza5>, [x0, #80] // @slothy:reads=[m7] @slothy:writes=[m35]
    ldp w<dzb0>, w<dzb1>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m36]
    smsubl x<low0>, w<dza0>, w<dzb0>, x<low0>
    smsubl x<low1>, w<dza1>, w<dzb0>, x<low1>
    smsubl x<low2>, w<dza2>, w<dzb0>, x<low2>
    smsubl x<low3>, w<dza3>, w<dzb0>, x<low3>
    smsubl x<low4>, w<dza4>, w<dzb0>, x<low4>
    smsubl x<low5>, w<dza5>, w<dzb0>, x<low5>
    add x<left0>, x<low0>, x<shared0>
    smsubl x<low1>, w<dza0>, w<dzb1>, x<low1>
    smsubl x<low2>, w<dza1>, w<dzb1>, x<low2>
    smsubl x<low3>, w<dza2>, w<dzb1>, x<low3>
    smsubl x<low4>, w<dza3>, w<dzb1>, x<low4>
    smsubl x<low5>, w<dza4>, w<dzb1>, x<low5>
    smsubl x<shared0>, w<dza5>, w<dzb1>, x<shared0>
    add x<left1>, x<low1>, x<shared1>

    // Chunks 6 and 7. Transfer the two vector corrections together.
    ext v<flip_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smull v<share1>.2d, v<a3>.2s, v<flip_b3>.2s
    smlal2 v<share1>.2d, v<a3>.4s, v<flip_b3>.4s
    smlal v<share1>.2d, v<a1>.2s, v<flip_b2>.2s
    smlal2 v<share1>.2d, v<a1>.4s, v<flip_b2>.4s
    smlal v<share1>.2d, v<a2>.2s, v<flip_b1>.2s
    smlal2 v<share1>.2d, v<a2>.4s, v<flip_b1>.4s
    ext v<flip_zb0>.16b, v<zb0>.16b, v<zb0>.16b, #8
    smlsl v<eo1>.2d, v<za0>.2s, v<flip_zb0>.2s
    smlsl2 v<eo1>.2d, v<za0>.4s, v<flip_zb0>.4s
    smull v<share2>.2d, v<a3>.2s, v<b4>.2s
    smlal2 v<share2>.2d, v<a3>.4s, v<b3>.4s
    smlal v<share2>.2d, v<a4>.2s, v<b3>.2s
    smlal2 v<share2>.2d, v<a1>.4s, v<b2>.4s
    smlal v<share2>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<share2>.2d, v<a2>.4s, v<b1>.4s
    sub v<za1>.4s, v<a4>.4s, v<a1>.4s
    sub v<zb1>.4s, v<b4>.4s, v<b1>.4s
    smlsl v<eo2>.2d, v<za0>.2s, v<zb1>.2s
    smlsl2 v<eo2>.2d, v<za0>.4s, v<zb0>.4s
    smlsl v<eo2>.2d, v<za1>.2s, v<zb0>.2s
    add v<eo7>.2d, v<eo1>.2d, v<share1>.2d
    add v<eo8>.2d, v<eo2>.2d, v<share2>.2d
    ext v<joined>.16b, v<eo6>.16b, v<eo8>.16b, #8
    add v<adj6>.2d, v<eo7>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo6>.2d, v<eo7>.2d
    ext v<previous>.16b, v<ta>.16b, v<adj6>.16b, #8
    ldr q<bias>, .Lpairbias
    sub v<projection6>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection6>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj6>.2d, #34
    usra v<projection6>.2d, v<bottom>.2d, #4
    str q<projection6>, [x0, #144] // @slothy:reads=[m19] @slothy:writes=[m37]
    ldp x<p6>, x<p7>, [x0, #144] // @slothy:reads=[m37] @slothy:writes=[m38]
    add x<s6>, x<left0>, x<p6>
    add x<s7>, x<left1>, x<p7>
    add x<s6>, x<s6>, x<level6>, asr #30
    asr x<quot7>, x<s7>, #60
    str x<s6>, [x0, #48] // @slothy:reads=[m33] @slothy:writes=[m39]
    lsr x<portion>, x<s6>, #56
    adds x<joined>, x<portion>, x<s7>, lsl #4
    str x<joined>, [x0, #55] // @slothy:reads=[m36,m39]
    ldp w<dzb2>, w<dzb3>, [x0, #72] // @slothy:reads=[m5] @slothy:writes=[m40]
    smsubl x<low2>, w<dza0>, w<dzb2>, x<low2>
    smsubl x<low3>, w<dza1>, w<dzb2>, x<low3>
    smsubl x<low4>, w<dza2>, w<dzb2>, x<low4>
    smsubl x<low5>, w<dza3>, w<dzb2>, x<low5>
    smsubl x<shared0>, w<dza4>, w<dzb2>, x<shared0>
    smsubl x<shared1>, w<dza5>, w<dzb2>, x<shared1>
    add x<left2>, x<low2>, x<shared2>
    smsubl x<low3>, w<dza0>, w<dzb3>, x<low3>
    smsubl x<low4>, w<dza1>, w<dzb3>, x<low4>
    smsubl x<low5>, w<dza2>, w<dzb3>, x<low5>
    smsubl x<shared0>, w<dza3>, w<dzb3>, x<shared0>
    smsubl x<shared1>, w<dza4>, w<dzb3>, x<shared1>
    smsubl x<shared2>, w<dza5>, w<dzb3>, x<shared2>
    add x<left3>, x<low3>, x<shared3>

    // Chunks 8 and 9. Transfer the two vector corrections together.
    ext v<flip_b4>.16b, v<b4>.16b, v<b4>.16b, #8
    smull v<share3>.2d, v<a3>.2s, v<flip_b4>.2s
    smlal2 v<share3>.2d, v<a3>.4s, v<flip_b4>.4s
    smlal v<share3>.2d, v<a4>.2s, v<flip_b3>.2s
    smlal2 v<share3>.2d, v<a4>.4s, v<flip_b3>.4s
    smlal v<share3>.2d, v<a2>.2s, v<flip_b2>.2s
    smlal2 v<share3>.2d, v<a2>.4s, v<flip_b2>.4s
    ext v<flip_zb1>.16b, v<zb1>.16b, v<zb1>.16b, #8
    smlsl v<eo3>.2d, v<za0>.2s, v<flip_zb1>.2s
    smlsl2 v<eo3>.2d, v<za0>.4s, v<flip_zb1>.4s
    smlsl v<eo3>.2d, v<za1>.2s, v<flip_zb0>.2s
    smlsl2 v<eo3>.2d, v<za1>.4s, v<flip_zb0>.4s
    smull v<share4>.2d, v<a3>.2s, v<b5>.2s
    smlal2 v<share4>.2d, v<a3>.4s, v<b4>.4s
    smlal v<share4>.2d, v<a4>.2s, v<b4>.2s
    smlal2 v<share4>.2d, v<a4>.4s, v<b3>.4s
    smlal v<share4>.2d, v<a5>.2s, v<b3>.2s
    smlal2 v<share4>.2d, v<a2>.4s, v<b2>.4s
    sub v<za2>.4s, v<a5>.4s, v<a2>.4s
    sub v<zb2>.4s, v<b5>.4s, v<b2>.4s
    smlsl v<eo4>.2d, v<za0>.2s, v<zb2>.2s
    smlsl2 v<eo4>.2d, v<za0>.4s, v<zb1>.4s
    smlsl v<eo4>.2d, v<za1>.2s, v<zb1>.2s
    smlsl2 v<eo4>.2d, v<za1>.4s, v<zb0>.4s
    smlsl v<eo4>.2d, v<za2>.2s, v<zb0>.2s
    add v<eo9>.2d, v<eo3>.2d, v<share3>.2d
    add v<eo10>.2d, v<eo4>.2d, v<share4>.2d
    ext v<joined>.16b, v<eo8>.16b, v<eo10>.16b, #8
    add v<adj8>.2d, v<eo9>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo8>.2d, v<eo9>.2d
    ext v<previous>.16b, v<adj6>.16b, v<adj8>.16b, #8
    sub v<projection8>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection8>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj8>.2d, #34
    usra v<projection8>.2d, v<bottom>.2d, #4
    str q<projection8>, [x0, #160] // @slothy:reads=[m24] @slothy:writes=[m41]
    ldp x<p8>, x<p9>, [x0, #160] // @slothy:reads=[m41] @slothy:writes=[m42]
    add x<s8>, x<left2>, x<p8>
    add x<s9>, x<left3>, x<p9>
    adc x<s8>, x<s8>, x<quot7>
    asr x<quot9>, x<s9>, #60
    str x<s8>, [x0, #63] // @slothy:reads=[m34,m36] @slothy:writes=[m43]
    lsr x<portion>, x<s8>, #56
    adds x<joined>, x<portion>, x<s9>, lsl #4
    str x<joined>, [x0, #70] // @slothy:reads=[m34,m40,m43]
    ldp w<dzb4>, w<dzb5>, [x0, #88] // @slothy:reads=[m7] @slothy:writes=[m44]
    smsubl x<low4>, w<dza0>, w<dzb4>, x<low4>
    smsubl x<low5>, w<dza1>, w<dzb4>, x<low5>
    smsubl x<shared0>, w<dza2>, w<dzb4>, x<shared0>
    smsubl x<shared1>, w<dza3>, w<dzb4>, x<shared1>
    smsubl x<shared2>, w<dza4>, w<dzb4>, x<shared2>
    smsubl x<shared3>, w<dza5>, w<dzb4>, x<shared3>
    add x<left4>, x<low4>, x<shared4>
    smsubl x<low5>, w<dza0>, w<dzb5>, x<low5>
    smsubl x<shared0>, w<dza1>, w<dzb5>, x<shared0>
    smsubl x<shared1>, w<dza2>, w<dzb5>, x<shared1>
    smsubl x<shared2>, w<dza3>, w<dzb5>, x<shared2>
    smsubl x<shared3>, w<dza4>, w<dzb5>, x<shared3>
    smsubl x<shared4>, w<dza5>, w<dzb5>, x<shared4>
    add x<left5>, x<low5>, x<shared5>

    // Chunks 10 and 11. Transfer the two vector corrections together.
    ext v<flip_b5>.16b, v<b5>.16b, v<b5>.16b, #8
    smull v<share5>.2d, v<a3>.2s, v<flip_b5>.2s
    smlal2 v<share5>.2d, v<a3>.4s, v<flip_b5>.4s
    smlal v<share5>.2d, v<a4>.2s, v<flip_b4>.2s
    smlal2 v<share5>.2d, v<a4>.4s, v<flip_b4>.4s
    smlal v<share5>.2d, v<a5>.2s, v<flip_b3>.2s
    smlal2 v<share5>.2d, v<a5>.4s, v<flip_b3>.4s
    ext v<flip_zb2>.16b, v<zb2>.16b, v<zb2>.16b, #8
    smlsl v<eo5>.2d, v<za0>.2s, v<flip_zb2>.2s
    smlsl2 v<eo5>.2d, v<za0>.4s, v<flip_zb2>.4s
    smlsl v<eo5>.2d, v<za1>.2s, v<flip_zb1>.2s
    smlsl2 v<eo5>.2d, v<za1>.4s, v<flip_zb1>.4s
    smlsl v<eo5>.2d, v<za2>.2s, v<flip_zb0>.2s
    smlsl2 v<eo5>.2d, v<za2>.4s, v<flip_zb0>.4s
    smull v<eo18>.2d, v<a3>.2s, v<b6>.2s
    smlal2 v<eo18>.2d, v<a3>.4s, v<b5>.4s
    smlal v<eo18>.2d, v<a4>.2s, v<b5>.2s
    smlal2 v<eo18>.2d, v<a4>.4s, v<b4>.4s
    smlal v<eo18>.2d, v<a5>.2s, v<b4>.2s
    smlal2 v<eo18>.2d, v<a5>.4s, v<b3>.4s
    smlal v<eo18>.2d, v<a6>.2s, v<b3>.2s
    smlsl v<share0>.2d, v<za0>.2s, v<b6>.2s
    smlsl2 v<share0>.2d, v<za0>.4s, v<zb2>.4s
    smlsl v<share0>.2d, v<za1>.2s, v<zb2>.2s
    smlsl2 v<share0>.2d, v<za1>.4s, v<zb1>.4s
    smlsl v<share0>.2d, v<za2>.2s, v<zb1>.2s
    smlsl2 v<share0>.2d, v<za2>.4s, v<zb0>.4s
    smlsl v<share0>.2d, v<a6>.2s, v<zb0>.2s
    add v<eo11>.2d, v<eo5>.2d, v<share5>.2d
    add v<eo12>.2d, v<eo18>.2d, v<share0>.2d
    ext v<joined>.16b, v<eo10>.16b, v<eo12>.16b, #8
    add v<adj10>.2d, v<eo11>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo10>.2d, v<eo11>.2d
    ext v<previous>.16b, v<adj8>.16b, v<adj10>.16b, #8
    sub v<projection10>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection10>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj10>.2d, #34
    usra v<projection10>.2d, v<bottom>.2d, #4
    str q<projection10>, [x0, #176] // @slothy:reads=[m25] @slothy:writes=[m45]
    ldp x<p10>, x<p11>, [x0, #176] // @slothy:reads=[m45] @slothy:writes=[m46]
    add x<s10>, x<left4>, x<p10>
    add x<s11>, x<left5>, x<p11>
    adc x<s10>, x<s10>, x<quot9>
    asr x<quot11>, x<s11>, #60
    str x<s10>, [x0, #78] // @slothy:reads=[m35,m40] @slothy:writes=[m47]
    lsr x<portion>, x<s10>, #56
    adds x<joined>, x<portion>, x<s11>, lsl #4
    str x<joined>, [x0, #85] // @slothy:reads=[m35,m44,m47]

    // Add the fringe terms to M-Z. H[6..10] survives for the last block.
    umov w<da12>, v<rows6>.s[0]
    umov w<db12>, v<rows6>.s[2]
    smsubl x<shared0>, w<da12>, w<dzb0>, x<shared0>
    smsubl x<shared0>, w<dza0>, w<db12>, x<shared0>
    smsubl x<shared1>, w<da12>, w<dzb1>, x<shared1>
    smsubl x<shared1>, w<dza1>, w<db12>, x<shared1>
    smsubl x<shared2>, w<da12>, w<dzb2>, x<shared2>
    smsubl x<shared2>, w<dza2>, w<db12>, x<shared2>
    smsubl x<shared3>, w<da12>, w<dzb3>, x<shared3>
    smsubl x<shared3>, w<dza3>, w<db12>, x<shared3>
    smsubl x<shared4>, w<da12>, w<dzb4>, x<shared4>
    smsubl x<shared4>, w<dza4>, w<db12>, x<shared4>
    smsubl x<shared5>, w<da12>, w<dzb5>, x<shared5>
    smsubl x<shared5>, w<dza5>, w<db12>, x<shared5>
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m48]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m49]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m50]
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m51]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m52]
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m53]
    smull x<high0>, w<ha1>, w<hb5>
    smaddl x<high0>, w<ha2>, w<hb4>, x<high0>
    smaddl x<high0>, w<ha3>, w<hb3>, x<high0>
    smaddl x<high0>, w<ha4>, w<hb2>, x<high0>
    smaddl x<high0>, w<ha5>, w<hb1>, x<high0>
    smaddl x<high0>, w<da12>, w<hb0>, x<high0>
    smaddl x<high0>, w<ha0>, w<db12>, x<high0>
    add x<right0>, x<shared0>, x<high0>
    smull x<high1>, w<ha2>, w<hb5>
    smaddl x<high1>, w<ha3>, w<hb4>, x<high1>
    smaddl x<high1>, w<ha4>, w<hb3>, x<high1>
    smaddl x<high1>, w<ha5>, w<hb2>, x<high1>
    smaddl x<high1>, w<da12>, w<hb1>, x<high1>
    smaddl x<high1>, w<ha1>, w<db12>, x<high1>
    add x<right1>, x<shared1>, x<high1>

    // Chunks 12 and 13. Transfer the two vector corrections together.
    smull2 v<eo19>.2d, v<a3>.4s, v<b6>.4s
    smlal v<eo19>.2d, v<a4>.2s, v<flip_b5>.2s
    smlal2 v<eo19>.2d, v<a4>.4s, v<flip_b5>.4s
    smlal v<eo19>.2d, v<a5>.2s, v<flip_b4>.2s
    smlal2 v<eo19>.2d, v<a5>.4s, v<flip_b4>.4s
    smlal v<eo19>.2d, v<a6>.2s, v<flip_b3>.2s
    smlsl2 v<share1>.2d, v<za0>.4s, v<b6>.4s
    smlsl v<share1>.2d, v<za1>.2s, v<flip_zb2>.2s
    smlsl2 v<share1>.2d, v<za1>.4s, v<flip_zb2>.4s
    smlsl v<share1>.2d, v<za2>.2s, v<flip_zb1>.2s
    smlsl2 v<share1>.2d, v<za2>.4s, v<flip_zb1>.4s
    smlsl v<share1>.2d, v<a6>.2s, v<flip_zb0>.2s
    smull v<eo20>.2d, v<a4>.2s, v<b6>.2s
    smlal2 v<eo20>.2d, v<a4>.4s, v<b5>.4s
    smlal v<eo20>.2d, v<a5>.2s, v<b5>.2s
    smlal2 v<eo20>.2d, v<a5>.4s, v<b4>.4s
    smlal v<eo20>.2d, v<a6>.2s, v<b4>.2s
    smlsl v<share2>.2d, v<za1>.2s, v<b6>.2s
    smlsl2 v<share2>.2d, v<za1>.4s, v<zb2>.4s
    smlsl v<share2>.2d, v<za2>.2s, v<zb2>.2s
    smlsl2 v<share2>.2d, v<za2>.4s, v<zb1>.4s
    smlsl v<share2>.2d, v<a6>.2s, v<zb1>.2s
    add v<eo13>.2d, v<eo19>.2d, v<share1>.2d
    add v<eo14>.2d, v<eo20>.2d, v<share2>.2d
    ext v<joined>.16b, v<eo12>.16b, v<eo14>.16b, #8
    add v<adj12>.2d, v<eo13>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo12>.2d, v<eo13>.2d
    ext v<previous>.16b, v<adj10>.16b, v<adj12>.16b, #8
    sub v<projection12>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection12>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj12>.2d, #34
    usra v<projection12>.2d, v<bottom>.2d, #4
    str q<projection12>, [x0, #144] // @slothy:reads=[m38] @slothy:writes=[m54]
    ldp x<p12>, x<p13>, [x0, #144] // @slothy:reads=[m54] @slothy:writes=[m55]
    add x<s12>, x<right0>, x<p12>
    add x<s13>, x<right1>, x<p13>
    adc x<s12>, x<s12>, x<quot11>
    asr x<quot13>, x<s13>, #60
    str x<s12>, [x0, #93] // @slothy:reads=[m28,m44,m50] @slothy:writes=[m56]
    lsr x<portion>, x<s12>, #56
    adds x<joined>, x<portion>, x<s13>, lsl #4
    str x<joined>, [x0, #100] // @slothy:reads=[m28,m31,m50,m51,m56]
    smull x<high2>, w<ha3>, w<hb5>
    smaddl x<high2>, w<ha4>, w<hb4>, x<high2>
    smaddl x<high2>, w<ha5>, w<hb3>, x<high2>
    smaddl x<high2>, w<da12>, w<hb2>, x<high2>
    smaddl x<high2>, w<ha2>, w<db12>, x<high2>
    add x<right2>, x<shared2>, x<high2>
    smull x<high3>, w<ha4>, w<hb5>
    smaddl x<high3>, w<ha5>, w<hb4>, x<high3>
    smaddl x<high3>, w<da12>, w<hb3>, x<high3>
    smaddl x<high3>, w<ha3>, w<db12>, x<high3>
    add x<right3>, x<shared3>, x<high3>

    // Chunks 14 and 15. Transfer the two vector corrections together.
    smull2 v<eo21>.2d, v<a4>.4s, v<b6>.4s
    smlal v<eo21>.2d, v<a5>.2s, v<flip_b5>.2s
    smlal2 v<eo21>.2d, v<a5>.4s, v<flip_b5>.4s
    smlal v<eo21>.2d, v<a6>.2s, v<flip_b4>.2s
    smlsl2 v<share3>.2d, v<za1>.4s, v<b6>.4s
    smlsl v<share3>.2d, v<za2>.2s, v<flip_zb2>.2s
    smlsl2 v<share3>.2d, v<za2>.4s, v<flip_zb2>.4s
    smlsl v<share3>.2d, v<a6>.2s, v<flip_zb1>.2s
    smull v<eo22>.2d, v<a5>.2s, v<b6>.2s
    smlal2 v<eo22>.2d, v<a5>.4s, v<b5>.4s
    smlal v<eo22>.2d, v<a6>.2s, v<b5>.2s
    smlsl v<share4>.2d, v<za2>.2s, v<b6>.2s
    smlsl2 v<share4>.2d, v<za2>.4s, v<zb2>.4s
    smlsl v<share4>.2d, v<a6>.2s, v<zb2>.2s
    add v<eo15>.2d, v<eo21>.2d, v<share3>.2d
    add v<eo16>.2d, v<eo22>.2d, v<share4>.2d
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo14>.2d, v<eo15>.2d
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    sub v<projection14>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection14>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj14>.2d, #34
    usra v<projection14>.2d, v<bottom>.2d, #4
    str q<projection14>, [x0, #160] // @slothy:reads=[m42] @slothy:writes=[m57]
    ldp x<p14>, x<p15>, [x0, #160] // @slothy:reads=[m57] @slothy:writes=[m58]
    add x<s14>, x<right2>, x<p14>
    add x<s15>, x<right3>, x<p15>
    adc x<s14>, x<s14>, x<quot13>
    str x<s14>, [x0, #108] // @slothy:reads=[m29,m31,m51,m52] @slothy:writes=[m59]
    lsr x<portion>, x<s14>, #56
    adds x<joined>, x<portion>, x<s15>, lsl #4
    str x<joined>, [x0, #115] // @slothy:reads=[m29,m32,m52,m53,m59]
    smull x<high4>, w<ha5>, w<hb5>
    smaddl x<high4>, w<da12>, w<hb4>, x<high4>
    smaddl x<high4>, w<ha4>, w<db12>, x<high4>
    add x<right4>, x<shared4>, x<high4>
    smull x<high5>, w<da12>, w<hb5>
    smaddl x<high5>, w<ha5>, w<db12>, x<high5>
    add x<right5>, x<shared5>, x<high5>

    // Chunks 16 and 17. Transfer the two vector corrections together.
    smull2 v<eo23>.2d, v<a5>.4s, v<b6>.4s
    smlal v<eo23>.2d, v<a6>.2s, v<flip_b5>.2s
    smlsl2 v<share5>.2d, v<za2>.4s, v<b6>.4s
    smlsl v<share5>.2d, v<a6>.2s, v<flip_zb2>.2s
    add v<eo17>.2d, v<eo23>.2d, v<share5>.2d
    ext v<joined>.16b, v<eo16>.16b, v<eo18>.16b, #8
    add v<adj16>.2d, v<eo17>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo16>.2d, v<eo17>.2d
    ext v<previous>.16b, v<adj14>.16b, v<adj16>.16b, #8
    sub v<projection16>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection16>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj16>.2d, #34
    usra v<projection16>.2d, v<bottom>.2d, #4
    str q<projection16>, [x0, #176] // @slothy:reads=[m46] @slothy:writes=[m60]
    ldp x<p16>, x<p17>, [x0, #176] // @slothy:reads=[m60] @slothy:writes=[m61]
    add x<pre16>, x<right4>, x<s15>, asr #60
    add x<s17>, x<right5>, x<p17>
    adc x<s16>, x<pre16>, x<p16>
    str x<s16>, [x0, #123] // @slothy:reads=[m27,m32,m48,m53] @slothy:writes=[m62]
    lsr x<portion>, x<s16>, #56
    adds x<joined>, x<portion>, x<s17>, lsl #4
    str x<joined>, [x0, #130] // @slothy:reads=[m27,m30,m48,m49,m62]

    // Reuse H directly, then multiply the two top terms.

    // Chunks 18 and 19. Transfer the two vector corrections together.
    ext v<joined>.16b, v<eo18>.16b, v<eo20>.16b, #8
    add v<adj18>.2d, v<eo19>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo18>.2d, v<eo19>.2d
    ext v<previous>.16b, v<adj16>.16b, v<adj18>.16b, #8
    sub v<projection18>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection18>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj18>.2d, #34
    usra v<projection18>.2d, v<bottom>.2d, #4
    str q<projection18>, [x0, #144] // @slothy:reads=[m55] @slothy:writes=[m63]
    ldp x<p18>, x<p19>, [x0, #144] // @slothy:reads=[m63] @slothy:writes=[m64]
    add x<pre18>, x<high0>, x<s17>, asr #60
    add x<s19>, x<high1>, x<p19>
    adc x<s18>, x<pre18>, x<p18>
    str x<s18>, [x0, #138] // @slothy:reads=[m30,m49,m64] @slothy:writes=[m65]
    lsr x<portion>, x<s18>, #56
    adds x<joined>, x<portion>, x<s19>, lsl #4
    str x<joined>, [x0, #145] // @slothy:reads=[m64,m65]

    // Chunks 20 and 21. Transfer the two vector corrections together.
    ext v<joined>.16b, v<eo20>.16b, v<eo22>.16b, #8
    add v<adj20>.2d, v<eo21>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo20>.2d, v<eo21>.2d
    ext v<previous>.16b, v<adj18>.16b, v<adj20>.16b, #8
    sub v<projection20>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection20>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj20>.2d, #34
    usra v<projection20>.2d, v<bottom>.2d, #4
    str q<projection20>, [x0, #160] // @slothy:reads=[m58] @slothy:writes=[m66]
    ldp x<p20>, x<p21>, [x0, #160] // @slothy:reads=[m66] @slothy:writes=[m67]
    add x<pre20>, x<high2>, x<s19>, asr #60
    add x<s21>, x<high3>, x<p21>
    adc x<s20>, x<pre20>, x<p20>
    str x<s20>, [x0, #153] // @slothy:reads=[m64,m67] @slothy:writes=[m68]
    lsr x<portion>, x<s20>, #56
    adds x<joined>, x<portion>, x<s21>, lsl #4
    str x<joined>, [x0, #160] // @slothy:reads=[m67,m68]

    // Chunks 22 and 23. Transfer the two vector corrections together.
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    ext v<joined>.16b, v<eo22>.16b, v<eo24>.16b, #8
    add v<adj22>.2d, v<eo23>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo22>.2d, v<eo23>.2d
    ext v<previous>.16b, v<adj20>.16b, v<adj22>.16b, #8
    sub v<projection22>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection22>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj22>.2d, #34
    usra v<projection22>.2d, v<bottom>.2d, #4
    str q<projection22>, [x0, #176] // @slothy:reads=[m61] @slothy:writes=[m69]
    ldp x<p22>, x<p23>, [x0, #176] // @slothy:reads=[m69] @slothy:writes=[m70]
    add x<pre22>, x<high4>, x<s21>, asr #60
    add x<s23>, x<high5>, x<p23>
    adc x<s22>, x<pre22>, x<p22>
    asr x<quot23>, x<s23>, #60
    str x<s22>, [x0, #168] // @slothy:reads=[m67] @slothy:writes=[m71]
    lsr x<portion>, x<s22>, #56
    adds x<joined>, x<portion>, x<s23>, lsl #4
    str x<joined>, [x0, #175] // @slothy:reads=[m70,m71]
    smull x<highest>, w<da12>, w<db12>

    // Tail. The signed quotient of the last adjacent sum completes the cross term.
    umov x<last_e>, v<eo24>.d[0]
    umov x<last_o>, v<eo24>.d[1]
    umov x<last_adj>, v<adj22>.d[1]
    sub x<last_c>, x<highest>, x<last_e>
    sub x<last_c>, x<last_c>, x<last_o>
    add x<top>, x<last_c>, x<last_adj>, asr #30
    adc x<s24>, x<top>, x<quot23>
    str x<s24>, [x0, #183] // @slothy:reads=[m70] @slothy:writes=[m72]
    asr x<tail_word>, x<s24>, #8
    add x<joined>, x<tail_word>, x<last_o>, lsl #22
    str x<joined>, [x0, #184] // @slothy:reads=[m70,m72]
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
.p2align 4
.Lfirst_hi:
    .word 5, 7, 9, 11
.Lfirst_lo:
    .word -33, -27, -25, -23
.Lmid_lo:
    .word -13, -11, -9, -7
.Lmid_hi:
    .word 21, 23, 25, 27
.Lpairbias:
    .word 0, -2147483648, -8, -1
.section .note.GNU-stack,"",%progbits
