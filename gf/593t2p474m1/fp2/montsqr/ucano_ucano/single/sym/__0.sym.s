// @id: gf_sat64_593t2p474m1_fp2_montsqr__0
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch
// @parent:
// @note: Fp2 square with two sparse Montgomery products.
// @sat64-frame: 256
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montsqr
.type fe593t2p474m1_xp2a1_montsqr, %function
fe593t2p474m1_xp2a1_montsqr:
    sub sp, sp, #256

// Form the sum of the two input coefficients.
slothy_zone0_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone0_end:

// Lift the difference by p into [1, 2p).
slothy_zone1_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #248] // @slothy:writes=[scratch_word31]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #17407, lsl #16
    movk x<top>, #9, lsl #32
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<word>, [sp, #216] // @slothy:reads=[scratch_word27]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<word>, [sp, #224] // @slothy:reads=[scratch_word28]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<word>, [sp, #232] // @slothy:reads=[scratch_word29]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    ldr x<word>, [sp, #240] // @slothy:reads=[scratch_word30]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    ldr x<word>, [sp, #248] // @slothy:reads=[scratch_word31]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #248] // @slothy:writes=[scratch_word31]
slothy_zone1_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone2_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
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
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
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
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
slothy_zone3_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone4_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone4_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone5_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #128] // @slothy:reads=[scratch_word16]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
slothy_zone5_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone6_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #136] // @slothy:reads=[scratch_word17]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #144] // @slothy:reads=[scratch_word18]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #72] // @slothy:writes=[scratch_word9]
    mov x3, x4
    mov x4, x<upper>
slothy_zone6_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone7_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #152] // @slothy:reads=[scratch_word19]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #80] // @slothy:writes=[scratch_word10]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #88] // @slothy:writes=[scratch_word11]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #96] // @slothy:writes=[scratch_word12]
    mov x3, x4
    mov x4, x<upper>
slothy_zone7_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone8_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #104] // @slothy:writes=[scratch_word13]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #112] // @slothy:writes=[scratch_word14]
    str x4, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone8_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone9_begin:
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone9_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone10_begin:
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone10_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone11_begin:
    ldr x<all_ones>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    str x<result_top>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone11_end:

// Double the real coefficient.
slothy_zone12_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #0] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #8] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #16] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #24] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #32] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #40] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #248] // @slothy:writes=[scratch_word31]
slothy_zone12_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone13_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone13_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone14_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
slothy_zone14_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone15_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone15_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone16_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
slothy_zone16_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone17_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #72] // @slothy:writes=[scratch_word9]
    mov x3, x4
    mov x4, x<upper>
slothy_zone17_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone18_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #80] // @slothy:writes=[scratch_word10]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #88] // @slothy:writes=[scratch_word11]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #96] // @slothy:writes=[scratch_word12]
    mov x3, x4
    mov x4, x<upper>
slothy_zone18_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone19_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #104] // @slothy:writes=[scratch_word13]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #112] // @slothy:writes=[scratch_word14]
    str x4, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone19_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone20_begin:
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone20_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone21_begin:
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone21_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone22_begin:
    ldr x<all_ones>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    str x<result_top>, [sp, #248] // @slothy:writes=[scratch_word31]
slothy_zone22_end:

// Write both coefficients after all caller inputs have been consumed.
slothy_zone23_begin:
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #216] // @slothy:reads=[scratch_word27]
    str x<word>, [x0, #88] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #224] // @slothy:reads=[scratch_word28]
    str x<word>, [x0, #96] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #232] // @slothy:reads=[scratch_word29]
    str x<word>, [x0, #104] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #240] // @slothy:reads=[scratch_word30]
    str x<word>, [x0, #112] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #248] // @slothy:reads=[scratch_word31]
    str x<word>, [x0, #120] // @slothy:writes=[field_buffers]
slothy_zone23_end:

    add sp, sp, #256
    ret
.size fe593t2p474m1_xp2a1_montsqr, .-fe593t2p474m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
