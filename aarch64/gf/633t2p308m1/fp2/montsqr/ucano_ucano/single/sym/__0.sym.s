// @id: gf_sat64_633t2p308m1_fp2_montsqr__0
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch
// @parent:
// @note: Fp2 square with two sparse Montgomery products.
// @sat64-frame: 160
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_xp2a1_montsqr
.type fe633t2p308m1_xp2a1_montsqr, %function
fe633t2p308m1_xp2a1_montsqr:
    sub sp, sp, #160

// Form the sum of the two input coefficients.
slothy_zone0_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
slothy_zone0_end:

// Lift the difference by p into [1, 2p).
slothy_zone1_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #10127, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone1_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone2_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<b_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<b_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #88] // @slothy:reads=[scratch_word11]
    ldr x<b_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<b_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #88] // @slothy:reads=[scratch_word11]
    ldr x<b_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<b_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<b_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #88] // @slothy:reads=[scratch_word11]
    ldr x<b_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<b_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #104] // @slothy:reads=[scratch_word13]
    ldr x<b_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone2_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone3_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<b_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #88] // @slothy:reads=[scratch_word11]
    ldr x<b_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<b_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #104] // @slothy:reads=[scratch_word13]
    ldr x<b_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #112] // @slothy:reads=[scratch_word14]
    ldr x<b_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #88] // @slothy:reads=[scratch_word11]
    ldr x<b_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<b_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #104] // @slothy:reads=[scratch_word13]
    ldr x<b_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #112] // @slothy:reads=[scratch_word14]
    ldr x<b_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<b_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #104] // @slothy:reads=[scratch_word13]
    ldr x<b_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #112] // @slothy:reads=[scratch_word14]
    ldr x<b_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone3_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone4_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #104] // @slothy:reads=[scratch_word13]
    ldr x<b_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #112] // @slothy:reads=[scratch_word14]
    ldr x<b_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #112] // @slothy:reads=[scratch_word14]
    ldr x<b_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    str x4, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone4_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone5_begin:
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone5_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone6_begin:
    ldr x<all_ones>, [sp, #40] // @slothy:reads=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #10128, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    str x<result_top>, [sp, #112] // @slothy:writes=[scratch_word14]
slothy_zone6_end:

// Double the real coefficient.
slothy_zone7_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #0] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #8] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #16] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #24] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #32] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone7_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone8_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone8_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone9_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #120] // @slothy:reads=[scratch_word15]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone9_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone10_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    str x4, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone10_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone11_begin:
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    movz x<d_const>, #10128, lsl #48
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone11_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone12_begin:
    ldr x<all_ones>, [sp, #40] // @slothy:reads=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #10128, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    str x<result_top>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone12_end:

// Write both coefficients after all caller inputs have been consumed.
slothy_zone13_begin:
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone13_end:

    add sp, sp, #160
    ret
.size fe633t2p308m1_xp2a1_montsqr, .-fe633t2p308m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
