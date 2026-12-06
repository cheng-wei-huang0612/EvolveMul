// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p__16
// @tags: fp2, montgomery, neon, lazy-input, lazy-output, fmov-pack, nested-split, fold-without-unit, shift-scale, paired-widening-326
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p__5
// @note: Combine scalar widening tiles with the paired SIMD convolution.

// x0 = out, x1 = a, x2 = b. Inputs and outputs use [0,2p). R = 2^384.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    ldr q<block0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working20>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working21>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working22>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working23>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working24>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<working25>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v30.4s, v30.4s, #2
    sub v<neg_u>.4s, v30.4s, v<working23>.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v30.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<ga0>.4s, v<neg_u>.4s, v<working20>.4s
    zip1 v<gb0>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga1>.4s, v<neg_u>.4s, v<working20>.4s
    zip2 v<gb1>.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v30.4s, v<working24>.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v30.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v<working21>.4s
    zip1 v<gb2>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga3>.4s, v<neg_u>.4s, v<working21>.4s
    zip2 v<gb3>.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v31.4s, v<working25>.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v<working22>.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga5>.4s, v<neg_u>.4s, v<working22>.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[field_buffers]
    addp v<sum_a0>.2d, v<ga0>.2d, v<ga1>.2d
    addp v<sum_b0>.2d, v<gb0>.2d, v<gb1>.2d
    ext v<sum_rotate0>.16b, v<sum_b0>.16b, v<sum_b0>.16b, #8
    addp v<sum_b1>.2d, v<gb2>.2d, v<gb3>.2d
    addp v<sum_b2>.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_cross0>.2d, v<sum_a0>.2s, v<sum_b0>.2s
    umull v<pair_low>.2d, v<ga0>.2s, v<gb0>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    orr v<working20>.16b, v<pair_low>.16b, v<pair_low>.16b
    umull2 v<pair_high0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working20>.2d, v<pair_cross0>.2d, #28
    and x<packed_a0>, x<ai0>, #0x3fffffff
    ubfx x<top_digit>, x<ai0>, #30, #30
    orr x<packed_a0>, x<packed_a0>, x<top_digit>, lsl #32
    extr x<native_slice>, x<ai1>, x<ai0>, #60
    and x<packed_a1>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a1>, x<packed_a1>, x<top_digit>, lsl #32
    extr x<native_slice>, x<ai2>, x<ai1>, #56
    and x<packed_a2>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a2>, x<packed_a2>, x<top_digit>, lsl #32
    extr x<native_slice>, x<ai3>, x<ai2>, #52
    and x<packed_a3>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a3>, x<packed_a3>, x<top_digit>, lsl #32
    extr x<native_slice>, x<ai4>, x<ai3>, #48
    and x<packed_a4>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a4>, x<packed_a4>, x<top_digit>, lsl #32
    umull2 v<pair_cross1>.2d, v<sum_a0>.4s, v<sum_rotate0>.4s
    umlal v<pair_cross1>.2d, v<sum_a0>.2s, v<sum_rotate0>.2s
    umull v<pair_low>.2d, v<ga1>.2s, v<gb0>.2s
    umlal v<pair_low>.2d, v<ga0>.2s, v<gb1>.2s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high0>.2d
    usra v<pair_low>.2d, v<pair_cross0>.2d, #28
    sli v<working20>.2d, v<pair_low>.2d, #56
    ushr v<working21>.2d, v<pair_low>.2d, #8
    umull2 v<pair_high1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal2 v<pair_high1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_high1>.2d
    usra v<pair_cross1>.2d, v<pair_low>.2d, #28
    sli v<working21>.2d, v<pair_cross1>.2d, #20
    extr x<native_slice>, x<ai5>, x<ai4>, #44
    and x<packed_a5>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a5>, x<packed_a5>, x<top_digit>, lsl #32
    and x<packed_b0>, x<bd0>, #0x3fffffff
    ubfx x<top_digit>, x<bd0>, #30, #30
    orr x<packed_b0>, x<packed_b0>, x<top_digit>, lsl #32
    extr x<native_slice>, x<bd1>, x<bd0>, #60
    and x<packed_b1>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b1>, x<packed_b1>, x<top_digit>, lsl #32
    extr x<native_slice>, x<bd2>, x<bd1>, #56
    and x<packed_b2>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b2>, x<packed_b2>, x<top_digit>, lsl #32
    extr x<native_slice>, x<bd3>, x<bd2>, #52
    and x<packed_b3>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b3>, x<packed_b3>, x<top_digit>, lsl #32
    extr x<native_slice>, x<bd4>, x<bd3>, #48
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    umull v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b0>.2s
    umlal2 v<pair_cross0>.2d, v<sum_a0>.4s, v<sum_b0>.4s
    umlal v<pair_cross0>.2d, v<sum_a0>.2s, v<sum_b1>.2s
    umull v<pair_low>.2d, v<ga2>.2s, v<gb0>.2s
    umlal v<pair_low>.2d, v<ga1>.2s, v<gb1>.2s
    umlal v<pair_low>.2d, v<ga0>.2s, v<gb2>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high1>.2d
    usra v<pair_low>.2d, v<pair_cross1>.2d, #28
    sli v<working21>.2d, v<pair_low>.2d, #48
    ushr v<working22>.2d, v<pair_low>.2d, #16
    umull2 v<pair_high0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal2 v<pair_high0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal2 v<pair_high0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working22>.2d, v<pair_cross0>.2d, #12
    and x<packed_b4>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b4>, x<packed_b4>, x<top_digit>, lsl #32
    extr x<native_slice>, x<bd5>, x<bd4>, #44
    and x<packed_b5>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b5>, x<packed_b5>, x<top_digit>, lsl #32
    smull x<column0>, w<packed_a0>, w<packed_b0>
    lsr x<b_digit>, x<packed_b0>, #32
    smull x<column1>, w<packed_a0>, w<b_digit>
    lsr x<a_digit>, x<packed_a0>, #32
    smaddl x<column1>, w<a_digit>, w<packed_b0>, x<column1>
    and x<normalized>, x<column0>, #0x3fffffff
    mov x1, x<normalized>
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x1, x1, x<normalized>, lsl #30
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a0>, w<packed_b1>
    lsr x<b_digit>, x<packed_b1>, #32
    smull x<column1>, w<packed_a0>, w<b_digit>
    lsr x<a_digit>, x<packed_a0>, #32
    lsr x<b_digit>, x<packed_b0>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b1>, x<column1>
    smaddl x<column0>, w<packed_a1>, w<packed_b0>, x<column0>
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    umull v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b0>.2s
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_rotate0>.2s
    ext v<rotate_pair>.16b, v<sum_b1>.16b, v<sum_b1>.16b, #8
    umlal2 v<pair_cross1>.2d, v<sum_a0>.4s, v<rotate_pair>.4s
    umlal v<pair_cross1>.2d, v<sum_a0>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga3>.2s, v<gb0>.2s
    umlal v<pair_low>.2d, v<ga2>.2s, v<gb1>.2s
    umlal v<pair_low>.2d, v<ga1>.2s, v<gb2>.2s
    umlal v<pair_low>.2d, v<ga0>.2s, v<gb3>.2s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high0>.2d
    usra v<pair_low>.2d, v<pair_cross0>.2d, #28
    sli v<working22>.2d, v<pair_low>.2d, #40
    ushr v<working23>.2d, v<pair_low>.2d, #24
    umull2 v<pair_high1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal2 v<pair_high1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal2 v<pair_high1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal2 v<pair_high1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_high1>.2d
    usra v<pair_cross1>.2d, v<pair_low>.2d, #28
    sli v<working23>.2d, v<pair_cross1>.2d, #4
    smaddl x<column1>, w<packed_a1>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a1>, #32
    smaddl x<column1>, w<a_digit>, w<packed_b0>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x1, x1, x<normalized>, lsl #60
    lsr x2, x<normalized>, #4
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x2, x2, x<normalized>, lsl #26
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a0>, w<packed_b2>
    lsr x<b_digit>, x<packed_b2>, #32
    smull x<column1>, w<packed_a0>, w<b_digit>
    lsr x<a_digit>, x<packed_a0>, #32
    lsr x<b_digit>, x<packed_b1>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b2>, x<column1>
    smaddl x<column0>, w<packed_a1>, w<packed_b1>, x<column0>
    smaddl x<column1>, w<packed_a1>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a1>, #32
    lsr x<b_digit>, x<packed_b0>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b1>, x<column1>
    smaddl x<column0>, w<packed_a2>, w<packed_b0>, x<column0>
    smaddl x<column1>, w<packed_a2>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a2>, #32
    smaddl x<column1>, w<a_digit>, w<packed_b0>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x2, x2, x<normalized>, lsl #56
    lsr x<product2>, x<normalized>, #8
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    umull v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b0>.2s
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_rotate0>.2s
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b1>.2s
    umlal2 v<pair_cross0>.2d, v<sum_a0>.4s, v<sum_b1>.4s
    umlal v<pair_cross0>.2d, v<sum_a0>.2s, v<sum_b2>.2s
    umull v<pair_low>.2d, v<ga4>.2s, v<gb0>.2s
    umlal v<pair_low>.2d, v<ga3>.2s, v<gb1>.2s
    umlal v<pair_low>.2d, v<ga2>.2s, v<gb2>.2s
    umlal v<pair_low>.2d, v<ga1>.2s, v<gb3>.2s
    umlal v<pair_low>.2d, v<ga0>.2s, v<gb4>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high1>.2d
    usra v<pair_low>.2d, v<pair_cross1>.2d, #28
    sli v<working23>.2d, v<pair_low>.2d, #32
    umull2 v<pair_high0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal2 v<pair_high0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal2 v<pair_high0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal2 v<pair_high0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal2 v<pair_high0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working23>.2d, v<pair_cross0>.2d, #60
    ushr v<working24>.2d, v<pair_cross0>.2d, #4
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product2>, x<product2>, x<normalized>, lsl #22
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a0>, w<packed_b3>
    lsr x<b_digit>, x<packed_b3>, #32
    smull x<column1>, w<packed_a0>, w<b_digit>
    lsr x<a_digit>, x<packed_a0>, #32
    lsr x<b_digit>, x<packed_b2>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b3>, x<column1>
    smaddl x<column0>, w<packed_a1>, w<packed_b2>, x<column0>
    smaddl x<column1>, w<packed_a1>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a1>, #32
    lsr x<b_digit>, x<packed_b1>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b2>, x<column1>
    smaddl x<column0>, w<packed_a2>, w<packed_b1>, x<column0>
    smaddl x<column1>, w<packed_a2>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a2>, #32
    lsr x<b_digit>, x<packed_b0>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b1>, x<column1>
    smaddl x<column0>, w<packed_a3>, w<packed_b0>, x<column0>
    smaddl x<column1>, w<packed_a3>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a3>, #32
    smaddl x<column1>, w<a_digit>, w<packed_b0>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product2>, x<product2>, x<normalized>, lsl #52
    lsr x<product3>, x<normalized>, #12
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product3>, x<product3>, x<normalized>, lsl #18
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a0>, w<packed_b4>
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    umull v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b0>.2s
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_rotate0>.2s
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b1>.2s
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    ext v<rotate_pair>.16b, v<sum_b1>.16b, v<sum_b1>.16b, #8
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    ext v<rotate_pair>.16b, v<sum_b2>.16b, v<sum_b2>.16b, #8
    umlal2 v<pair_cross1>.2d, v<sum_a0>.4s, v<rotate_pair>.4s
    umlal v<pair_cross1>.2d, v<sum_a0>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb0>.2s
    umlal v<pair_low>.2d, v<ga4>.2s, v<gb1>.2s
    umlal v<pair_low>.2d, v<ga3>.2s, v<gb2>.2s
    umlal v<pair_low>.2d, v<ga2>.2s, v<gb3>.2s
    umlal v<pair_low>.2d, v<ga1>.2s, v<gb4>.2s
    umlal v<pair_low>.2d, v<ga0>.2s, v<gb5>.2s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high0>.2d
    usra v<pair_low>.2d, v<pair_cross0>.2d, #28
    sli v<working24>.2d, v<pair_low>.2d, #24
    umull2 v<pair_high1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal2 v<pair_high1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal2 v<pair_high1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal2 v<pair_high1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal2 v<pair_high1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal2 v<pair_high1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_high1>.2d
    usra v<pair_cross1>.2d, v<pair_low>.2d, #28
    sli v<working24>.2d, v<pair_cross1>.2d, #52
    ushr v<working25>.2d, v<pair_cross1>.2d, #12
    lsr x<b_digit>, x<packed_b4>, #32
    smull x<column1>, w<packed_a0>, w<b_digit>
    lsr x<a_digit>, x<packed_a0>, #32
    lsr x<b_digit>, x<packed_b3>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b4>, x<column1>
    smaddl x<column0>, w<packed_a1>, w<packed_b3>, x<column0>
    smaddl x<column1>, w<packed_a1>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a1>, #32
    lsr x<b_digit>, x<packed_b2>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b3>, x<column1>
    smaddl x<column0>, w<packed_a2>, w<packed_b2>, x<column0>
    smaddl x<column1>, w<packed_a2>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a2>, #32
    lsr x<b_digit>, x<packed_b1>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b2>, x<column1>
    smaddl x<column0>, w<packed_a3>, w<packed_b1>, x<column0>
    smaddl x<column1>, w<packed_a3>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a3>, #32
    lsr x<b_digit>, x<packed_b0>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b1>, x<column1>
    smaddl x<column0>, w<packed_a4>, w<packed_b0>, x<column0>
    smaddl x<column1>, w<packed_a4>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a4>, #32
    smaddl x<column1>, w<a_digit>, w<packed_b0>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product3>, x<product3>, x<normalized>, lsl #48
    lsr x<product4>, x<normalized>, #16
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product4>, x<product4>, x<normalized>, lsl #14
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a0>, w<packed_b5>
    lsr x<a_digit>, x<packed_a0>, #32
    lsr x<b_digit>, x<packed_b4>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smull x<column1>, w<a_digit>, w<packed_b5>
    smaddl x<column0>, w<packed_a1>, w<packed_b4>, x<column0>
    smaddl x<column1>, w<packed_a1>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a1>, #32
    lsr x<b_digit>, x<packed_b3>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    umull v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_rotate0>.2s
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b1>.2s
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    ext v<rotate_pair>.16b, v<sum_b1>.16b, v<sum_b1>.16b, #8
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b2>.2s
    umlal2 v<pair_cross0>.2d, v<sum_a0>.4s, v<sum_b2>.4s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb1>.2s
    umlal v<pair_low>.2d, v<ga4>.2s, v<gb2>.2s
    umlal v<pair_low>.2d, v<ga3>.2s, v<gb3>.2s
    umlal v<pair_low>.2d, v<ga2>.2s, v<gb4>.2s
    umlal v<pair_low>.2d, v<ga1>.2s, v<gb5>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high1>.2d
    usra v<pair_low>.2d, v<pair_cross1>.2d, #28
    sli v<working25>.2d, v<pair_low>.2d, #16
    umull2 v<pair_high0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal2 v<pair_high0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal2 v<pair_high0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal2 v<pair_high0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal2 v<pair_high0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working25>.2d, v<pair_cross0>.2d, #44
    ushr v<working26>.2d, v<pair_cross0>.2d, #20
    smaddl x<column1>, w<a_digit>, w<packed_b4>, x<column1>
    smaddl x<column0>, w<packed_a2>, w<packed_b3>, x<column0>
    smaddl x<column1>, w<packed_a2>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a2>, #32
    lsr x<b_digit>, x<packed_b2>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b3>, x<column1>
    smaddl x<column0>, w<packed_a3>, w<packed_b2>, x<column0>
    smaddl x<column1>, w<packed_a3>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a3>, #32
    lsr x<b_digit>, x<packed_b1>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b2>, x<column1>
    smaddl x<column0>, w<packed_a4>, w<packed_b1>, x<column0>
    smaddl x<column1>, w<packed_a4>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a4>, #32
    lsr x<b_digit>, x<packed_b0>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b1>, x<column1>
    smaddl x<column0>, w<packed_a5>, w<packed_b0>, x<column0>
    smaddl x<column1>, w<packed_a5>, w<b_digit>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product4>, x<product4>, x<normalized>, lsl #44
    lsr x<product5>, x<normalized>, #20
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product5>, x<product5>, x<normalized>, lsl #10
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a1>, w<packed_b5>
    lsr x<a_digit>, x<packed_a1>, #32
    lsr x<b_digit>, x<packed_b4>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smull x<column1>, w<a_digit>, w<packed_b5>
    smaddl x<column0>, w<packed_a2>, w<packed_b4>, x<column0>
    smaddl x<column1>, w<packed_a2>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a2>, #32
    lsr x<b_digit>, x<packed_b3>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b4>, x<column1>
    smaddl x<column0>, w<packed_a3>, w<packed_b3>, x<column0>
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    umull v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b1>.2s
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    ext v<rotate_pair>.16b, v<sum_b1>.16b, v<sum_b1>.16b, #8
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b2>.2s
    addp v<left_pair_sum>.2d, v<ga2>.2d, v<ga2>.2d
    ext v<rotate_pair>.16b, v<sum_b2>.16b, v<sum_b2>.16b, #8
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb2>.2s
    umlal v<pair_low>.2d, v<ga4>.2s, v<gb3>.2s
    umlal v<pair_low>.2d, v<ga3>.2s, v<gb4>.2s
    umlal v<pair_low>.2d, v<ga2>.2s, v<gb5>.2s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high0>.2d
    usra v<pair_low>.2d, v<pair_cross0>.2d, #28
    sli v<working26>.2d, v<pair_low>.2d, #8
    umull2 v<pair_high1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal2 v<pair_high1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal2 v<pair_high1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal2 v<pair_high1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_high1>.2d
    usra v<pair_cross1>.2d, v<pair_low>.2d, #28
    sli v<working26>.2d, v<pair_cross1>.2d, #36
    smaddl x<column1>, w<packed_a3>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a3>, #32
    lsr x<b_digit>, x<packed_b2>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b3>, x<column1>
    smaddl x<column0>, w<packed_a4>, w<packed_b2>, x<column0>
    smaddl x<column1>, w<packed_a4>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a4>, #32
    lsr x<b_digit>, x<packed_b1>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b2>, x<column1>
    smaddl x<column0>, w<packed_a5>, w<packed_b1>, x<column0>
    smaddl x<column1>, w<packed_a5>, w<b_digit>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product5>, x<product5>, x<normalized>, lsl #40
    lsr x<product6>, x<normalized>, #24
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product6>, x<product6>, x<normalized>, lsl #6
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a2>, w<packed_b5>
    lsr x<a_digit>, x<packed_a2>, #32
    lsr x<b_digit>, x<packed_b4>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smull x<column1>, w<a_digit>, w<packed_b5>
    smaddl x<column0>, w<packed_a3>, w<packed_b4>, x<column0>
    smaddl x<column1>, w<packed_a3>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a3>, #32
    lsr x<b_digit>, x<packed_b3>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b4>, x<column1>
    smaddl x<column0>, w<packed_a4>, w<packed_b3>, x<column0>
    smaddl x<column1>, w<packed_a4>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a4>, #32
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    ext v<rotate_pair>.16b, v<sum_b1>.16b, v<sum_b1>.16b, #8
    umull v<pair_cross0>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<sum_b2>.2s
    addp v<left_pair_sum>.2d, v<ga3>.2d, v<ga3>.2d
    ext v<rotate_pair>.16b, v<sum_b2>.16b, v<sum_b2>.16b, #8
    umlal v<pair_cross0>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb3>.2s
    umlal v<pair_low>.2d, v<ga4>.2s, v<gb4>.2s
    umlal v<pair_low>.2d, v<ga3>.2s, v<gb5>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high1>.2d
    usra v<pair_low>.2d, v<pair_cross1>.2d, #28
    orr v<working27>.16b, v<pair_low>.16b, v<pair_low>.16b
    umull2 v<pair_high0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal2 v<pair_high0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal2 v<pair_high0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working27>.2d, v<pair_cross0>.2d, #28
    lsr x<b_digit>, x<packed_b2>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b3>, x<column1>
    smaddl x<column0>, w<packed_a5>, w<packed_b2>, x<column0>
    smaddl x<column1>, w<packed_a5>, w<b_digit>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product6>, x<product6>, x<normalized>, lsl #36
    lsr x<product7>, x<normalized>, #28
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product7>, x<product7>, x<normalized>, lsl #2
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a3>, w<packed_b5>
    lsr x<a_digit>, x<packed_a3>, #32
    lsr x<b_digit>, x<packed_b4>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smull x<column1>, w<a_digit>, w<packed_b5>
    smaddl x<column0>, w<packed_a4>, w<packed_b4>, x<column0>
    smaddl x<column1>, w<packed_a4>, w<b_digit>, x<column1>
    lsr x<a_digit>, x<packed_a4>, #32
    lsr x<b_digit>, x<packed_b3>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smaddl x<column1>, w<a_digit>, w<packed_b4>, x<column1>
    smaddl x<column0>, w<packed_a5>, w<packed_b3>, x<column0>
    smaddl x<column1>, w<packed_a5>, w<b_digit>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product7>, x<product7>, x<normalized>, lsl #32
    lsr x<digit_carry>, x<column0>, #30
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    umull v<pair_cross1>.2d, v<left_pair_sum>.2s, v<sum_b2>.2s
    addp v<left_pair_sum>.2d, v<ga4>.2d, v<ga4>.2d
    ext v<rotate_pair>.16b, v<sum_b2>.16b, v<sum_b2>.16b, #8
    umlal v<pair_cross1>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb4>.2s
    umlal v<pair_low>.2d, v<ga4>.2s, v<gb5>.2s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high0>.2d
    usra v<pair_low>.2d, v<pair_cross0>.2d, #28
    sli v<working27>.2d, v<pair_low>.2d, #56
    ushr v<working28>.2d, v<pair_low>.2d, #8
    umull2 v<pair_high1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal2 v<pair_high1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_cross1>.2d, v<pair_cross1>.2d, v<pair_high1>.2d
    usra v<pair_cross1>.2d, v<pair_low>.2d, #28
    sli v<working28>.2d, v<pair_cross1>.2d, #20
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product7>, x<product7>, x<normalized>, lsl #62
    lsr x<product8>, x<normalized>, #2
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a4>, w<packed_b5>
    lsr x<a_digit>, x<packed_a4>, #32
    lsr x<b_digit>, x<packed_b4>, #32
    smaddl x<column0>, w<a_digit>, w<b_digit>, x<column0>
    smull x<column1>, w<a_digit>, w<packed_b5>
    smaddl x<column0>, w<packed_a5>, w<packed_b4>, x<column0>
    smaddl x<column1>, w<packed_a5>, w<b_digit>, x<column1>
    add x<column0>, x<column0>, x<digit_carry>
    and x<normalized>, x<column0>, #0x3fffffff
    orr x<product8>, x<product8>, x<normalized>, lsl #28
    lsr x<digit_carry>, x<column0>, #30
    add x<column1>, x<column1>, x<digit_carry>
    and x<normalized>, x<column1>, #0x3fffffff
    orr x<product8>, x<product8>, x<normalized>, lsl #58
    lsr x<product9>, x<normalized>, #6
    lsr x<digit_carry>, x<column1>, #30
    smull x<column0>, w<packed_a5>, w<packed_b5>
    add x<column0>, x<column0>, x<digit_carry>
    orr x<product9>, x<product9>, x<column0>, lsl #24
    lsr x<product10>, x<column0>, #40
    addp v<left_pair_sum>.2d, v<ga5>.2d, v<ga5>.2d
    ext v<rotate_pair>.16b, v<sum_b2>.16b, v<sum_b2>.16b, #8
    umull v<pair_cross0>.2d, v<left_pair_sum>.2s, v<rotate_pair>.2s
    umull v<pair_low>.2d, v<ga5>.2s, v<gb5>.2s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_low>.2d
    add v<pair_low>.2d, v<pair_low>.2d, v<pair_high1>.2d
    usra v<pair_low>.2d, v<pair_cross1>.2d, #28
    sli v<working28>.2d, v<pair_low>.2d, #48
    ushr v<working29>.2d, v<pair_low>.2d, #16
    umull2 v<pair_high0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_cross0>.2d, v<pair_cross0>.2d, v<pair_high0>.2d
    usra v<pair_cross0>.2d, v<pair_low>.2d, #28
    sli v<working29>.2d, v<pair_cross0>.2d, #12
    usra v<pair_high0>.2d, v<pair_cross0>.2d, #28
    sli v<working29>.2d, v<pair_high0>.2d, #40
    ushr v<working30>.2d, v<pair_high0>.2d, #24
    lsl x<shift_word>, x1, #1
    adds x<triple0>, x<shift_word>, x1
    extr x<shift_word>, x2, x1, #63
    adcs x<triple1>, x<shift_word>, x2
    extr x<shift_word>, x<product2>, x2, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    movi v<factor>.4s, #48
    movi v<mask>.2d, #0xffffffff
    uzp1 v<even>.4s, v<working20>.4s, v<working21>.4s
    uzp2 v<odd>.4s, v<working20>.4s, v<working21>.4s
    and v<working20>.16b, v<working25>.16b, v<mask>.16b
    ushr v<carry0>.2d, v<working25>.2d, #32
    umlal v<working20>.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v<carry0>.2d, v<working20>.2d, #32
    sli v<working20>.2d, v<carry0>.2d, #32
    and v<working21>.16b, v<working26>.16b, v<mask>.16b
    ushr v<carry1>.2d, v<working26>.2d, #32
    umlal2 v<working21>.2d, v<even>.4s, v<factor>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<factor>.4s
    usra v<working21>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<working21>.2d, #32
    sli v<working21>.2d, v<carry1>.2d, #32
    uzp1 v<even>.4s, v<working22>.4s, v<working23>.4s
    uzp2 v<odd>.4s, v<working22>.4s, v<working23>.4s
    and v<working22>.16b, v<working27>.16b, v<mask>.16b
    ushr v<carry0>.2d, v<working27>.2d, #32
    umlal v<working22>.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v<working22>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<working22>.2d, #32
    sli v<working22>.2d, v<carry0>.2d, #32
    and v<working23>.16b, v<working28>.16b, v<mask>.16b
    ushr v<carry1>.2d, v<working28>.2d, #32
    umlal2 v<working23>.2d, v<even>.4s, v<factor>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<factor>.4s
    usra v<working23>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<working23>.2d, #32
    sli v<working23>.2d, v<carry1>.2d, #32
    uzp1 v<even>.4s, v<working24>.4s, v<working24>.4s
    uzp2 v<odd>.4s, v<working24>.4s, v<working24>.4s
    and v<working24>.16b, v<working29>.16b, v<mask>.16b
    ushr v<carry0>.2d, v<working29>.2d, #32
    umlal v<working24>.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v<working24>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<working24>.2d, #32
    sli v<working24>.2d, v<carry0>.2d, #32
    usra v<working30>.2d, v<carry0>.2d, #32
    umov x<term>, v<working20>.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<working21>.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<working22>.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<working23>.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<working24>.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<working30>.d[0]
    adc x<total5>, x<product10>, x<term>
    // 48 T = (3 T) << 4. Keep the carry from the full-width triple.
    lsl x<triple_shift>, x<total0>, #1
    adds x<triple_low>, x<total0>, x<triple_shift>
    lsr x<triple_high>, x<total0>, #63
    adc x<triple_high>, x<triple_high>, xzr
    extr x<fold_top>, x<triple_high>, x<triple_low>, #60
    lsl x<fold_part>, x<triple_low>, #4
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<term>, v<working20>.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<working21>.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<working22>.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<working23>.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<working24>.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<working30>.d[1]
    adc x<total5>, x<product10>, x<term>
    // 48 T = (3 T) << 4. Keep the carry from the full-width triple.
    lsl x<triple_shift>, x<total0>, #1
    adds x<triple_low>, x<total0>, x<triple_shift>
    lsr x<triple_high>, x<total0>, #63
    adc x<triple_high>, x<triple_high>, xzr
    extr x<fold_top>, x<triple_high>, x<triple_low>, #60
    lsl x<fold_part>, x<triple_low>, #4
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
