// @id: gf_bls12_m0xd201000000010000_fp12_montmul__4
// @tags: bls12-381, fp12, montmul, ucano-ucano
// @parent: __0
// @note: Projected 32-bit convolution with a split 30+5-bit quotient.
// @frame-bytes: 8192

// x0 = out, x1 = a, x2 = b. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wradK adds K*p*R in the high half. Top-column reduction accepts any 0 <= T < 2^768.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// Linear chains may read two more coefficients through x26 and x25.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montmul
.type febls12_m0xd201000000010000_fp12_montmul, %function
febls12_m0xd201000000010000_fp12_montmul:
    sub sp, sp, #8192
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #320]
    stp d10, d11, [sp, #336]
    stp d12, d13, [sp, #352]
    stp d14, d15, [sp, #368]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    mov x29, x0
    mov x27, x1
    mov x28, x2

    // n2 = ncaa(a0, a2, a6)
    add x0, sp, #384
    add x1, x27, #0
    add x2, x27, #96
    add x26, x27, #288
slothy_zone0_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    // n3 = ncaa(a1, a3, a7)
    add x0, sp, #432
    add x1, x27, #48
    add x2, x27, #144
    add x26, x27, #336
slothy_zone1_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    // n4 = half3(n2)
    add x0, sp, #480
    add x1, sp, #384
slothy_zone2_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    // n5 = half3(n3)
    add x0, sp, #384
    add x1, sp, #432
slothy_zone3_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    // n6 = sub(n4, n5)
    add x0, sp, #432
    add x1, sp, #480
    add x2, sp, #384
slothy_zone4_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    // n7 = sub(a3, a0)
    add x0, sp, #528
    add x1, x27, #144
    add x2, x27, #0
slothy_zone5_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone5_end:

    // n8 = add(n6, n7)
    add x0, sp, #576
    add x1, sp, #432
    add x2, sp, #528
slothy_zone6_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone6_end:

    // n9 = add(a0, a7)
    add x0, sp, #528
    add x1, x27, #0
    add x2, x27, #336
slothy_zone7_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone7_end:

    // n10 = sub(n9, a2)
    add x0, sp, #624
    add x1, sp, #528
    add x2, x27, #96
slothy_zone8_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone8_end:

    // n11 = plus(n10, n8)
    add x0, sp, #528
    add x1, sp, #624
    add x2, sp, #576
slothy_zone9_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone9_end:

    // n12 = diff(n4, a6)
    add x0, sp, #672
    add x1, sp, #480
    add x2, x27, #288
slothy_zone10_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone10_end:

    // n13 = diff(n5, a7)
    add x0, sp, #720
    add x1, sp, #384
    add x2, x27, #336
slothy_zone11_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone11_end:

    // n14 = plus(a0, a1)
    add x0, sp, #768
    add x1, x27, #0
    add x2, x27, #48
slothy_zone12_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone12_end:

    // n15 = plus(a2, a3)
    add x0, sp, #816
    add x1, x27, #96
    add x2, x27, #144
slothy_zone13_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone13_end:

    // n16 = plus(n12, n13)
    add x0, sp, #864
    add x1, sp, #672
    add x2, sp, #720
slothy_zone14_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone14_end:

    // n19 = ncaa(b0, b2, b6)
    add x0, sp, #912
    add x1, x28, #0
    add x2, x28, #96
    add x26, x28, #288
slothy_zone15_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone15_end:

    // n20 = ncaa(b1, b3, b7)
    add x0, sp, #960
    add x1, x28, #48
    add x2, x28, #144
    add x26, x28, #336
slothy_zone16_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone16_end:

    // n21 = half3(n19)
    add x0, sp, #1008
    add x1, sp, #912
slothy_zone17_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone17_end:

    // n22 = half3(n20)
    add x0, sp, #912
    add x1, sp, #960
slothy_zone18_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone18_end:

    // n23 = sub(n22, n21)
    add x0, sp, #960
    add x1, sp, #912
    add x2, sp, #1008
slothy_zone19_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone19_end:

    // n24 = diff(b0, b3)
    add x0, sp, #1056
    add x1, x28, #0
    add x2, x28, #144
slothy_zone20_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone20_end:

    // n25 = plus(n23, n24)
    add x0, sp, #1104
    add x1, sp, #960
    add x2, sp, #1056
slothy_zone21_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone21_end:

    // n26 = diff(b0, b2)
    add x0, sp, #1056
    add x1, x28, #0
    add x2, x28, #96
slothy_zone22_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone22_end:

    // n27 = plus(n26, b7)
    add x0, sp, #1152
    add x1, sp, #1056
    add x2, x28, #336
slothy_zone23_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone23_end:

    // n28 = diff(b3, b1)
    add x0, sp, #1056
    add x1, x28, #144
    add x2, x28, #48
slothy_zone24_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone24_end:

    // n29 = plus(n28, b6)
    add x0, sp, #1200
    add x1, sp, #1056
    add x2, x28, #288
slothy_zone25_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone25_end:

    // n30 = sub(n21, b6)
    add x0, sp, #1056
    add x1, sp, #1008
    add x2, x28, #288
slothy_zone26_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone26_end:

    // n31 = sub(n22, b7)
    add x0, sp, #1248
    add x1, sp, #912
    add x2, x28, #336
slothy_zone27_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone27_end:

    // n32 = plus(b0, b1)
    add x0, sp, #1296
    add x1, x28, #0
    add x2, x28, #48
slothy_zone28_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone28_end:

    // n33 = plus(b2, b3)
    add x0, sp, #1344
    add x1, x28, #96
    add x2, x28, #144
slothy_zone29_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone29_end:

    // n34 = plus(n30, n31)
    add x0, sp, #1392
    add x1, sp, #1056
    add x2, sp, #1248
slothy_zone30_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone30_end:

    // n37 = ncaa(a8, a10, a4)
    add x0, sp, #1440
    add x1, x27, #384
    add x2, x27, #480
    add x26, x27, #192
slothy_zone31_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone31_end:

    // n38 = ncaa(a9, a11, a5)
    add x0, sp, #1488
    add x1, x27, #432
    add x2, x27, #528
    add x26, x27, #240
slothy_zone32_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone32_end:

    // n39 = half3(n37)
    add x0, sp, #1536
    add x1, sp, #1440
slothy_zone33_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone33_end:

    // n40 = half3(n38)
    add x0, sp, #1440
    add x1, sp, #1488
slothy_zone34_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone34_end:

    // n41 = sub(n39, n40)
    add x0, sp, #1488
    add x1, sp, #1536
    add x2, sp, #1440
slothy_zone35_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone35_end:

    // n42 = sub(a11, a8)
    add x0, sp, #1584
    add x1, x27, #528
    add x2, x27, #384
slothy_zone36_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone36_end:

    // n43 = add(n41, n42)
    add x0, sp, #1632
    add x1, sp, #1488
    add x2, sp, #1584
slothy_zone37_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone37_end:

    // n44 = add(a8, a5)
    add x0, sp, #1584
    add x1, x27, #384
    add x2, x27, #240
slothy_zone38_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone38_end:

    // n45 = sub(n44, a10)
    add x0, sp, #1680
    add x1, sp, #1584
    add x2, x27, #480
slothy_zone39_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone39_end:

    // n46 = plus(n45, n43)
    add x0, sp, #1584
    add x1, sp, #1680
    add x2, sp, #1632
slothy_zone40_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone40_end:

    // n47 = diff(n39, a4)
    add x0, sp, #1728
    add x1, sp, #1536
    add x2, x27, #192
slothy_zone41_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone41_end:

    // n48 = diff(n40, a5)
    add x0, sp, #1776
    add x1, sp, #1440
    add x2, x27, #240
slothy_zone42_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone42_end:

    // n49 = plus(a8, a9)
    add x0, sp, #1824
    add x1, x27, #384
    add x2, x27, #432
slothy_zone43_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone43_end:

    // n50 = plus(a10, a11)
    add x0, sp, #1872
    add x1, x27, #480
    add x2, x27, #528
slothy_zone44_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone44_end:

    // n51 = plus(n47, n48)
    add x0, sp, #1920
    add x1, sp, #1728
    add x2, sp, #1776
slothy_zone45_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone45_end:

    // n54 = ncaa(b8, b10, b4)
    add x0, sp, #1968
    add x1, x28, #384
    add x2, x28, #480
    add x26, x28, #192
slothy_zone46_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone46_end:

    // n55 = ncaa(b9, b11, b5)
    add x0, sp, #2016
    add x1, x28, #432
    add x2, x28, #528
    add x26, x28, #240
slothy_zone47_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone47_end:

    // n56 = half3(n54)
    add x0, sp, #2064
    add x1, sp, #1968
slothy_zone48_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone48_end:

    // n57 = half3(n55)
    add x0, sp, #1968
    add x1, sp, #2016
slothy_zone49_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone49_end:

    // n58 = sub(n57, n56)
    add x0, sp, #2016
    add x1, sp, #1968
    add x2, sp, #2064
slothy_zone50_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone50_end:

    // n59 = diff(b8, b11)
    add x0, sp, #2112
    add x1, x28, #384
    add x2, x28, #528
slothy_zone51_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone51_end:

    // n60 = plus(n58, n59)
    add x0, sp, #2160
    add x1, sp, #2016
    add x2, sp, #2112
slothy_zone52_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone52_end:

    // n61 = diff(b8, b10)
    add x0, sp, #2112
    add x1, x28, #384
    add x2, x28, #480
slothy_zone53_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone53_end:

    // n62 = plus(n61, b5)
    add x0, sp, #2208
    add x1, sp, #2112
    add x2, x28, #240
slothy_zone54_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone54_end:

    // n63 = diff(b11, b9)
    add x0, sp, #2112
    add x1, x28, #528
    add x2, x28, #432
slothy_zone55_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone55_end:

    // n64 = plus(n63, b4)
    add x0, sp, #2256
    add x1, sp, #2112
    add x2, x28, #192
slothy_zone56_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone56_end:

    // n65 = sub(n56, b4)
    add x0, sp, #2112
    add x1, sp, #2064
    add x2, x28, #192
slothy_zone57_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone57_end:

    // n66 = sub(n57, b5)
    add x0, sp, #2304
    add x1, sp, #1968
    add x2, x28, #240
slothy_zone58_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone58_end:

    // n67 = plus(b8, b9)
    add x0, sp, #2352
    add x1, x28, #384
    add x2, x28, #432
slothy_zone59_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone59_end:

    // n68 = plus(b10, b11)
    add x0, sp, #2400
    add x1, x28, #480
    add x2, x28, #528
slothy_zone60_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone60_end:

    // n69 = plus(n65, n66)
    add x0, sp, #2448
    add x1, sp, #2112
    add x2, sp, #2304
slothy_zone61_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone61_end:

    // n70 = rawmul(b0, a0)
    add x0, sp, #2496
    add x1, x28, #0
    add x2, x27, #0
    bl .Lleaf_rawmul

    // n71 = rawmul(b1, a1)
    add x0, sp, #2592
    add x1, x28, #48
    add x2, x27, #48
    bl .Lleaf_rawmul

    // n72 = rawmul(n32, n14)
    add x0, sp, #2688
    add x1, sp, #1296
    add x2, sp, #768
    bl .Lleaf_rawmul

    // n76 = rawmul(b2, a2)
    add x0, sp, #2784
    add x1, x28, #96
    add x2, x27, #96
    bl .Lleaf_rawmul

    // n77 = rawmul(b3, a3)
    add x0, sp, #2880
    add x1, x28, #144
    add x2, x27, #144
    bl .Lleaf_rawmul

    // n78 = rawmul(n33, n15)
    add x0, sp, #2976
    add x1, sp, #1344
    add x2, sp, #816
    bl .Lleaf_rawmul

    // n82 = rawmul(n21, n4)
    add x0, sp, #3072
    add x1, sp, #1008
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n83 = rawmul(n22, n5)
    add x0, sp, #3168
    add x1, sp, #912
    add x2, sp, #384
    bl .Lleaf_rawmul

    // n84 = rawmul(n23, n6)
    add x0, sp, #3264
    add x1, sp, #960
    add x2, sp, #432
    bl .Lleaf_rawmul

    // n88 = rawmul(n30, n12)
    add x0, sp, #3360
    add x1, sp, #1056
    add x2, sp, #672
    bl .Lleaf_rawmul

    // n89 = rawmul(n31, n13)
    add x0, sp, #3456
    add x1, sp, #1248
    add x2, sp, #720
    bl .Lleaf_rawmul

    // n90 = rawmul(n34, n16)
    add x0, sp, #3552
    add x1, sp, #1392
    add x2, sp, #864
    bl .Lleaf_rawmul

    // n94 = rawmul(n25, n10)
    add x0, sp, #3648
    add x1, sp, #1104
    add x2, sp, #624
    bl .Lleaf_rawmul

    // n95 = rawmul(n27, n11)
    add x0, sp, #3744
    add x1, sp, #1152
    add x2, sp, #528
    bl .Lleaf_rawmul

    // n96 = rawmul(n29, n8)
    add x0, sp, #3840
    add x1, sp, #1200
    add x2, sp, #576
    bl .Lleaf_rawmul

    // n99 = rawmul(b8, a8)
    add x0, sp, #3936
    add x1, x28, #384
    add x2, x27, #384
    bl .Lleaf_rawmul

    // n100 = rawmul(b9, a9)
    add x0, sp, #4032
    add x1, x28, #432
    add x2, x27, #432
    bl .Lleaf_rawmul

    // n101 = rawmul(n67, n49)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #2352
    add x2, sp, #1824
    bl .Lleaf_rawmul

    // n102 = wsub(n99, n100)
    add x0, sp, #4096
    add x0, x0, #128
    add x1, sp, #3936
    add x2, sp, #4032
slothy_zone62_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone62_end:

    // n104 = wcss(n101, n99, n100)
    add x0, sp, #4096
    add x0, x0, #224
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #3936
    add x26, sp, #4032
slothy_zone63_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone63_end:

    // n105 = rawmul(b10, a10)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, x28, #480
    add x2, x27, #480
    bl .Lleaf_rawmul

    // n106 = rawmul(b11, a11)
    add x0, sp, #4032
    add x1, x28, #528
    add x2, x27, #528
    bl .Lleaf_rawmul

    // n107 = rawmul(n68, n50)
    add x0, sp, #3936
    add x1, sp, #2400
    add x2, sp, #1872
    bl .Lleaf_rawmul

    // n108 = wsub(n105, n106)
    add x0, sp, #4096
    add x0, x0, #320
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #4032
slothy_zone64_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone64_end:

    // n110 = wcss(n107, n105, n106)
    add x0, sp, #4096
    add x0, x0, #416
    add x1, sp, #3936
    add x2, sp, #4096
    add x2, x2, #32
    add x26, sp, #4032
slothy_zone65_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone65_end:

    // n111 = rawmul(n56, n39)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #2064
    add x2, sp, #1536
    bl .Lleaf_rawmul

    // n112 = rawmul(n57, n40)
    add x0, sp, #4032
    add x1, sp, #1968
    add x2, sp, #1440
    bl .Lleaf_rawmul

    // n113 = rawmul(n58, n41)
    add x0, sp, #3936
    add x1, sp, #2016
    add x2, sp, #1488
    bl .Lleaf_rawmul

    // n114 = wsub(n111, n112)
    add x0, sp, #4096
    add x0, x0, #512
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #4032
slothy_zone66_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone66_end:

    // n116 = wcaa(n113, n111, n112)
    add x0, sp, #4096
    add x0, x0, #608
    add x1, sp, #3936
    add x2, sp, #4096
    add x2, x2, #32
    add x26, sp, #4032
slothy_zone67_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone67_end:

    // n117 = rawmul(n65, n47)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #2112
    add x2, sp, #1728
    bl .Lleaf_rawmul

    // n118 = rawmul(n66, n48)
    add x0, sp, #4032
    add x1, sp, #2304
    add x2, sp, #1776
    bl .Lleaf_rawmul

    // n119 = rawmul(n69, n51)
    add x0, sp, #3936
    add x1, sp, #2448
    add x2, sp, #1920
    bl .Lleaf_rawmul

    // n120 = wsub(n117, n118)
    add x0, sp, #4096
    add x0, x0, #704
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #4032
slothy_zone68_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone68_end:

    // n122 = wcss(n119, n117, n118)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #3936
    add x2, sp, #4096
    add x2, x2, #32
    add x26, sp, #4032
slothy_zone69_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone69_end:

    // n123 = rawmul(n60, n45)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #2160
    add x2, sp, #1680
    bl .Lleaf_rawmul

    // n124 = rawmul(n62, n46)
    add x0, sp, #4032
    add x1, sp, #2208
    add x2, sp, #1584
    bl .Lleaf_rawmul

    // n125 = rawmul(n64, n43)
    add x0, sp, #3936
    add x1, sp, #2256
    add x2, sp, #1632
    bl .Lleaf_rawmul

    // n126 = wsub(n124, n123)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4032
    add x2, sp, #4096
    add x2, x2, #32
slothy_zone70_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone70_end:

    // n127 = wsub(n123, n125)
    add x0, sp, #4032
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #3936
slothy_zone71_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone71_end:

    // n128 = plus(a0, a8)
    add x0, sp, #4096
    add x0, x0, #80
    add x1, x27, #0
    add x2, x27, #384
slothy_zone72_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone72_end:

    // n129 = plus(a1, a9)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, x27, #48
    add x2, x27, #432
slothy_zone73_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone73_end:

    // n130 = plus(n14, n49)
    add x0, sp, #3984
    add x1, sp, #768
    add x2, sp, #1824
slothy_zone74_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone74_end:

    // n131 = plus(a2, a10)
    add x0, sp, #3936
    add x1, x27, #96
    add x2, x27, #480
slothy_zone75_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone75_end:

    // n132 = plus(a3, a11)
    add x0, sp, #1824
    add x1, x27, #144
    add x2, x27, #528
slothy_zone76_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone76_end:

    // n133 = plus(n15, n50)
    add x0, sp, #768
    add x1, sp, #816
    add x2, sp, #1872
slothy_zone77_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone77_end:

    // n134 = plus(n4, n39)
    add x0, sp, #1872
    add x1, sp, #480
    add x2, sp, #1536
slothy_zone78_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone78_end:

    // n135 = plus(n5, n40)
    add x0, sp, #1536
    add x1, sp, #384
    add x2, sp, #1440
slothy_zone79_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone79_end:

    // n136 = plus(n6, n41)
    add x0, sp, #1440
    add x1, sp, #432
    add x2, sp, #1488
slothy_zone80_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone80_end:

    // n137 = plus(n12, n47)
    add x0, sp, #1488
    add x1, sp, #672
    add x2, sp, #1728
slothy_zone81_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone81_end:

    // n138 = plus(n13, n48)
    add x0, sp, #1728
    add x1, sp, #720
    add x2, sp, #1776
slothy_zone82_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone82_end:

    // n139 = plus(n16, n51)
    add x0, sp, #1776
    add x1, sp, #864
    add x2, sp, #1920
slothy_zone83_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone83_end:

    // n140 = plus(n10, n45)
    add x0, sp, #1920
    add x1, sp, #624
    add x2, sp, #1680
slothy_zone84_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone84_end:

    // n141 = plus(n11, n46)
    add x0, sp, #1680
    add x1, sp, #528
    add x2, sp, #1584
slothy_zone85_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone85_end:

    // n142 = plus(n8, n43)
    add x0, sp, #1584
    add x1, sp, #576
    add x2, sp, #1632
slothy_zone86_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone86_end:

    // n143 = plus(b0, b8)
    add x0, sp, #1632
    add x1, x28, #0
    add x2, x28, #384
slothy_zone87_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone87_end:

    // n144 = plus(b1, b9)
    add x0, sp, #864
    add x1, x28, #48
    add x2, x28, #432
slothy_zone88_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone88_end:

    // n145 = plus(n32, n67)
    add x0, sp, #816
    add x1, sp, #1296
    add x2, sp, #2352
slothy_zone89_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone89_end:

    // n146 = plus(b2, b10)
    add x0, sp, #2352
    add x1, x28, #96
    add x2, x28, #480
slothy_zone90_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone90_end:

    // n147 = plus(b3, b11)
    add x0, sp, #1296
    add x1, x28, #144
    add x2, x28, #528
slothy_zone91_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone91_end:

    // n148 = plus(n33, n68)
    add x0, sp, #720
    add x1, sp, #1344
    add x2, sp, #2400
slothy_zone92_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone92_end:

    // n149 = plus(n21, n56)
    add x0, sp, #2400
    add x1, sp, #1008
    add x2, sp, #2064
slothy_zone93_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone93_end:

    // n150 = plus(n22, n57)
    add x0, sp, #2064
    add x1, sp, #912
    add x2, sp, #1968
slothy_zone94_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone94_end:

    // n151 = plus(n23, n58)
    add x0, sp, #1968
    add x1, sp, #960
    add x2, sp, #2016
slothy_zone95_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone95_end:

    // n152 = plus(n30, n65)
    add x0, sp, #2016
    add x1, sp, #1056
    add x2, sp, #2112
slothy_zone96_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone96_end:

    // n153 = plus(n31, n66)
    add x0, sp, #2112
    add x1, sp, #1248
    add x2, sp, #2304
slothy_zone97_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone97_end:

    // n154 = plus(n34, n69)
    add x0, sp, #2304
    add x1, sp, #1392
    add x2, sp, #2448
slothy_zone98_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone98_end:

    // n155 = plus(n25, n60)
    add x0, sp, #2448
    add x1, sp, #1104
    add x2, sp, #2160
slothy_zone99_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone99_end:

    // n156 = plus(n27, n62)
    add x0, sp, #2160
    add x1, sp, #1152
    add x2, sp, #2208
slothy_zone100_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone100_end:

    // n157 = plus(n29, n64)
    add x0, sp, #2208
    add x1, sp, #1200
    add x2, sp, #2256
slothy_zone101_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone101_end:

    // n158 = rawmul(n143, n128)
    add x0, sp, #1344
    add x1, sp, #1632
    add x2, sp, #4096
    add x2, x2, #80
    bl .Lleaf_rawmul

    // n159 = rawmul(n144, n129)
    add x0, sp, #1200
    add x1, sp, #864
    add x2, sp, #4096
    add x2, x2, #32
    bl .Lleaf_rawmul

    // n160 = rawmul(n145, n130)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #816
    add x2, sp, #3984
    bl .Lleaf_rawmul

    // n164 = rawmul(n146, n131)
    add x0, sp, #1104
    add x1, sp, #2352
    add x2, sp, #3936
    bl .Lleaf_rawmul

    // n165 = rawmul(n147, n132)
    add x0, sp, #3936
    add x1, sp, #1296
    add x2, sp, #1824
    bl .Lleaf_rawmul

    // n166 = rawmul(n148, n133)
    add x0, sp, #1008
    add x1, sp, #720
    add x2, sp, #768
    bl .Lleaf_rawmul

    // n170 = rawmul(n149, n134)
    add x0, sp, #912
    add x1, sp, #2400
    add x2, sp, #1872
    bl .Lleaf_rawmul

    // n171 = rawmul(n150, n135)
    add x0, sp, #2352
    add x1, sp, #2064
    add x2, sp, #1536
    bl .Lleaf_rawmul

    // n172 = rawmul(n151, n136)
    add x0, sp, #1824
    add x1, sp, #1968
    add x2, sp, #1440
    bl .Lleaf_rawmul

    // n176 = rawmul(n152, n137)
    add x0, sp, #816
    add x1, sp, #2016
    add x2, sp, #1488
    bl .Lleaf_rawmul

    // n177 = rawmul(n153, n138)
    add x0, sp, #2016
    add x1, sp, #2112
    add x2, sp, #1728
    bl .Lleaf_rawmul

    // n178 = rawmul(n154, n139)
    add x0, sp, #1488
    add x1, sp, #2304
    add x2, sp, #1776
    bl .Lleaf_rawmul

    // n182 = rawmul(n155, n140)
    add x0, sp, #2256
    add x1, sp, #2448
    add x2, sp, #1920
    bl .Lleaf_rawmul

    // n183 = rawmul(n156, n141)
    add x0, sp, #1920
    add x1, sp, #2160
    add x2, sp, #1680
    bl .Lleaf_rawmul

    // n184 = rawmul(n157, n142)
    add x0, sp, #2112
    add x1, sp, #2208
    add x2, sp, #1584
    bl .Lleaf_rawmul

    // n187 = wcsa(n70, n71, n102)
    add x0, sp, #1728
    add x1, sp, #2496
    add x2, sp, #2592
    add x26, sp, #4096
    add x26, x26, #128
slothy_zone102_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone102_end:

    // n188 = wcssa(n72, n70, n71, n104)
    add x0, sp, #1632
    add x1, sp, #2688
    add x2, sp, #2496
    add x26, sp, #2592
    add x25, sp, #4096
    add x25, x25, #224
slothy_zone103_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone103_end:

    // n189 = wsub(n187, n104)
    add x0, sp, #2688
    add x1, sp, #1728
    add x2, sp, #4096
    add x2, x2, #224
slothy_zone104_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone104_end:

    // n190 = wadd(n188, n102)
    add x0, sp, #4096
    add x0, x0, #224
    add x1, sp, #1632
    add x2, sp, #4096
    add x2, x2, #128
slothy_zone105_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone105_end:

    // n191 = wcss(n158, n159, n187)
    add x0, sp, #4096
    add x0, x0, #128
    add x1, sp, #1344
    add x2, sp, #1200
    add x26, sp, #1728
slothy_zone106_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone106_end:

    // n192 = wcsss(n160, n158, n159, n188)
    add x0, sp, #2592
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #1344
    add x26, sp, #1200
    add x25, sp, #1632
slothy_zone107_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone107_end:

    // n193 = wcsa(n76, n77, n108)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #2784
    add x2, sp, #2880
    add x26, sp, #4096
    add x26, x26, #320
slothy_zone108_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone108_end:

    // n194 = wcssa(n78, n76, n77, n110)
    add x0, sp, #2496
    add x1, sp, #2976
    add x2, sp, #2784
    add x26, sp, #2880
    add x25, sp, #4096
    add x25, x25, #416
slothy_zone109_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone109_end:

    // n195 = wsub(n193, n110)
    add x0, sp, #2976
    add x1, sp, #4096
    add x1, x1, #32
    add x2, sp, #4096
    add x2, x2, #416
slothy_zone110_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone110_end:

    // n196 = wadd(n194, n108)
    add x0, sp, #4096
    add x0, x0, #416
    add x1, sp, #2496
    add x2, sp, #4096
    add x2, x2, #320
slothy_zone111_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone111_end:

    // n197 = wcss(n164, n165, n193)
    add x0, sp, #4096
    add x0, x0, #320
    add x1, sp, #1104
    add x2, sp, #3936
    add x26, sp, #4096
    add x26, x26, #32
slothy_zone112_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone112_end:

    // n198 = wcsss(n166, n164, n165, n194)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #1008
    add x2, sp, #1104
    add x26, sp, #3936
    add x25, sp, #2496
slothy_zone113_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone113_end:

    // n199 = wcsa(n82, n83, n114)
    add x0, sp, #3936
    add x1, sp, #3072
    add x2, sp, #3168
    add x26, sp, #4096
    add x26, x26, #512
slothy_zone114_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone114_end:

    // n200 = wcaaa(n84, n82, n83, n116)
    add x0, sp, #2880
    add x1, sp, #3264
    add x2, sp, #3072
    add x26, sp, #3168
    add x25, sp, #4096
    add x25, x25, #608
slothy_zone115_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone115_end:

    // n201 = wsub(n199, n116)
    add x0, sp, #3264
    add x1, sp, #3936
    add x2, sp, #4096
    add x2, x2, #608
slothy_zone116_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone116_end:

    // n202 = wadd(n200, n114)
    add x0, sp, #4096
    add x0, x0, #608
    add x1, sp, #2880
    add x2, sp, #4096
    add x2, x2, #512
slothy_zone117_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone117_end:

    // n203 = wcss(n170, n171, n199)
    add x0, sp, #4096
    add x0, x0, #512
    add x1, sp, #912
    add x2, sp, #2352
    add x26, sp, #3936
slothy_zone118_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone118_end:

    // n204 = wcaas(n172, n170, n171, n200)
    add x0, sp, #3936
    add x1, sp, #1824
    add x2, sp, #912
    add x26, sp, #2352
    add x25, sp, #2880
slothy_zone119_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone119_end:

    // n205 = wcsa(n88, n89, n120)
    add x0, sp, #3168
    add x1, sp, #3360
    add x2, sp, #3456
    add x26, sp, #4096
    add x26, x26, #704
slothy_zone120_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone120_end:

    // n206 = wcssa(n90, n88, n89, n122)
    add x0, sp, #3072
    add x1, sp, #3552
    add x2, sp, #3360
    add x26, sp, #3456
    add x25, sp, #4096
    add x25, x25, #800
slothy_zone121_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone121_end:

    // n207 = wsub(n205, n122)
    add x0, sp, #3552
    add x1, sp, #3168
    add x2, sp, #4096
    add x2, x2, #800
slothy_zone122_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone122_end:

    // n208 = wadd(n206, n120)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #3072
    add x2, sp, #4096
    add x2, x2, #704
slothy_zone123_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone123_end:

    // n209 = wcss(n176, n177, n205)
    add x0, sp, #4096
    add x0, x0, #704
    add x1, sp, #816
    add x2, sp, #2016
    add x26, sp, #3168
slothy_zone124_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone124_end:

    // n210 = wcsss(n178, n176, n177, n206)
    add x0, sp, #3456
    add x1, sp, #1488
    add x2, sp, #816
    add x26, sp, #2016
    add x25, sp, #3072
slothy_zone125_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone125_end:

    // n211 = wcsa(n95, n94, n126)
    add x0, sp, #3360
    add x1, sp, #3744
    add x2, sp, #3648
    add x26, sp, #4096
    add x26, x26, #896
slothy_zone126_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone126_end:

    // n212 = wcsa(n94, n96, n127)
    add x0, sp, #3744
    add x1, sp, #3648
    add x2, sp, #3840
    add x26, sp, #4032
slothy_zone127_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone127_end:

    // n217 = wadd(n201, n207)
    add x0, sp, #3840
    add x1, sp, #3264
    add x2, sp, #3552
slothy_zone128_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone128_end:

    // n218 = wadd(n202, n208)
    add x0, sp, #3648
    add x1, sp, #4096
    add x1, x1, #608
    add x2, sp, #4096
    add x2, x2, #800
slothy_zone129_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone129_end:

    // n219 = wadd(n203, n209)
    add x0, sp, #3168
    add x1, sp, #4096
    add x1, x1, #512
    add x2, sp, #4096
    add x2, x2, #704
slothy_zone130_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone130_end:

    // n220 = wadd(n204, n210)
    add x0, sp, #3072
    add x1, sp, #3936
    add x2, sp, #3456
slothy_zone131_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone131_end:

    // n225 = wcss(n217, n189, n195)
    add x0, sp, #2880
    add x1, sp, #3840
    add x2, sp, #2688
    add x26, sp, #2976
slothy_zone132_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone132_end:

    // n226 = wcss(n218, n190, n196)
    add x0, sp, #2784
    add x1, sp, #3648
    add x2, sp, #4096
    add x2, x2, #224
    add x26, sp, #4096
    add x26, x26, #416
slothy_zone133_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone133_end:

    // n227 = wcss(n219, n191, n197)
    add x0, sp, #2496
    add x1, sp, #3168
    add x2, sp, #4096
    add x2, x2, #128
    add x26, sp, #4096
    add x26, x26, #320
slothy_zone134_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone134_end:

    // n228 = wcss(n220, n192, n198)
    add x0, sp, #2400
    add x1, sp, #3072
    add x2, sp, #2592
    add x26, sp, #4096
    add x26, x26, #32
slothy_zone135_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone135_end:

    // n229 = wcss(n211, n127, n226)
    add x0, sp, #2016
    add x1, sp, #3360
    add x2, sp, #4032
    add x26, sp, #2784
slothy_zone136_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone136_end:

    // n230 = wcaa(n212, n126, n225)
    add x0, sp, #4032
    add x1, sp, #3744
    add x2, sp, #4096
    add x2, x2, #896
    add x26, sp, #2880
slothy_zone137_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone137_end:

    // n231 = wcsss(n183, n182, n211, n228)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #1920
    add x2, sp, #2256
    add x26, sp, #3360
    add x25, sp, #2400
slothy_zone138_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone138_end:

    // n232 = wcssa(n182, n184, n212, n227)
    add x0, sp, #3360
    add x1, sp, #2256
    add x2, sp, #2112
    add x26, sp, #3744
    add x25, sp, #2496
slothy_zone139_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone139_end:

    // n233 = wsub(n201, n207)
    add x0, sp, #3744
    add x1, sp, #3264
    add x2, sp, #3552
slothy_zone140_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone140_end:

    // n234 = wsub(n202, n208)
    add x0, sp, #3552
    add x1, sp, #4096
    add x1, x1, #608
    add x2, sp, #4096
    add x2, x2, #800
slothy_zone141_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone141_end:

    // n235 = wsub(n203, n209)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #4096
    add x1, x1, #512
    add x2, sp, #4096
    add x2, x2, #704
slothy_zone142_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone142_end:

    // n236 = wsub(n204, n210)
    add x0, sp, #4096
    add x0, x0, #704
    add x1, sp, #3936
    add x2, sp, #3456
slothy_zone143_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone143_end:

    // n243 = wsub(n235, n231)
    add x0, sp, #4096
    add x0, x0, #608
    add x1, sp, #4096
    add x1, x1, #800
    add x2, sp, #4096
    add x2, x2, #896
slothy_zone144_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone144_end:

    // n244 = wsub(n236, n232)
    add x0, sp, #4096
    add x0, x0, #512
    add x1, sp, #4096
    add x1, x1, #704
    add x2, sp, #3360
slothy_zone145_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone145_end:

    // n247 = wcas(n189, n243, n244)
    add x0, sp, #3936
    add x1, sp, #2688
    add x2, sp, #4096
    add x2, x2, #608
    add x26, sp, #4096
    add x26, x26, #512
slothy_zone146_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone146_end:

    // n248 = wcaa(n190, n243, n244)
    add x0, sp, #3456
    add x1, sp, #4096
    add x1, x1, #224
    add x2, sp, #4096
    add x2, x2, #608
    add x26, sp, #4096
    add x26, x26, #512
slothy_zone147_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone147_end:

    // n249 = wcas(n191, n233, n229)
    add x0, sp, #4096
    add x0, x0, #608
    add x1, sp, #4096
    add x1, x1, #128
    add x2, sp, #3744
    add x26, sp, #2016
slothy_zone148_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone148_end:

    // n250 = wcas(n192, n234, n230)
    add x0, sp, #4096
    add x0, x0, #512
    add x1, sp, #2592
    add x2, sp, #3552
    add x26, sp, #4032
slothy_zone149_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone149_end:

    // n253 = wcaas(n233, n229, n197, n198)
    add x0, sp, #4096
    add x0, x0, #224
    add x1, sp, #3744
    add x2, sp, #2016
    add x26, sp, #4096
    add x26, x26, #320
    add x25, sp, #4096
    add x25, x25, #32
slothy_zone150_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone150_end:

    // n254 = wcaaa(n234, n230, n197, n198)
    add x0, sp, #4096
    add x0, x0, #128
    add x1, sp, #3552
    add x2, sp, #4032
    add x26, sp, #4096
    add x26, x26, #320
    add x25, sp, #4096
    add x25, x25, #32
slothy_zone151_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone151_end:

    // n255 = wcaa(n235, n231, n195)
    add x0, sp, #4096
    add x0, x0, #320
    add x1, sp, #4096
    add x1, x1, #800
    add x2, sp, #4096
    add x2, x2, #896
    add x26, sp, #2976
slothy_zone152_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone152_end:

    // n256 = wcaa(n236, n232, n196)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #704
    add x2, sp, #3360
    add x26, sp, #4096
    add x26, x26, #416
slothy_zone153_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone153_end:

    // n257 = wadd(n217, n225)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #3840
    add x2, sp, #2880
slothy_zone154_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone154_end:

    // n258 = wadd(n218, n226)
    add x0, sp, #4096
    add x0, x0, #704
    add x1, sp, #3648
    add x2, sp, #2784
slothy_zone155_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone155_end:

    // n259 = wadd(n219, n227)
    add x0, sp, #4096
    add x0, x0, #416
    add x1, sp, #3168
    add x2, sp, #2496
slothy_zone156_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone156_end:

    // n260 = wadd(n220, n228)
    add x0, sp, #4096
    add x0, x0, #32
    add x1, sp, #3072
    add x2, sp, #2400
slothy_zone157_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone157_end:

    // n261 = wrad5(n247)
    add x0, sp, #4032
    add x1, sp, #3936
    adrp x2, .Lwrad5
    add x2, x2, :lo12:.Lwrad5
slothy_zone158_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone158_end:

    // n262 = redc(n261)
    add x0, x29, #0
    add x1, sp, #4032
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n263 = wrad4(n248)
    add x0, sp, #4032
    add x1, sp, #3456
    adrp x2, .Lwrad4
    add x2, x2, :lo12:.Lwrad4
slothy_zone159_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone159_end:

    // n264 = redc(n263)
    add x0, x29, #48
    add x1, sp, #4032
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n265 = wrad3(n257)
    add x0, sp, #4032
    add x1, sp, #4096
    add x1, x1, #800
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone160_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone160_end:

    // n266 = redc(n265)
    add x0, x29, #96
    add x1, sp, #4032
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n267 = wrad3(n258)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #4096
    add x1, x1, #704
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone161_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone161_end:

    // n268 = redc(n267)
    add x0, x29, #144
    add x1, sp, #4096
    add x1, x1, #800
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n269 = wrad3(n255)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #4096
    add x1, x1, #320
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone162_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone162_end:

    // n270 = redc(n269)
    add x0, x29, #192
    add x1, sp, #4096
    add x1, x1, #800
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n271 = wrad3(n256)
    add x0, sp, #4096
    add x0, x0, #800
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone163_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone163_end:

    // n272 = redc(n271)
    add x0, x29, #240
    add x1, sp, #4096
    add x1, x1, #800
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n273 = wrad4(n253)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #224
    adrp x2, .Lwrad4
    add x2, x2, :lo12:.Lwrad4
slothy_zone164_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone164_end:

    // n274 = redc(n273)
    add x0, x29, #288
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n275 = wrad3(n254)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #128
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone165_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone165_end:

    // n276 = redc(n275)
    add x0, x29, #336
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n277 = wrad4(n249)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #608
    adrp x2, .Lwrad4
    add x2, x2, :lo12:.Lwrad4
slothy_zone166_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone166_end:

    // n278 = redc(n277)
    add x0, x29, #384
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n279 = wrad3(n250)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #512
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone167_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone167_end:

    // n280 = redc(n279)
    add x0, x29, #432
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n281 = wrad3(n259)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #416
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
slothy_zone168_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone168_end:

    // n282 = redc(n281)
    add x0, x29, #480
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n283 = wrad2(n260)
    add x0, sp, #4096
    add x0, x0, #896
    add x1, sp, #4096
    add x1, x1, #32
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
slothy_zone169_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone169_end:

    // n284 = redc(n283)
    add x0, x29, #528
    add x1, sp, #4096
    add x1, x1, #896
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    ldp d14, d15, [sp, #368]
    ldp d12, d13, [sp, #352]
    ldp d10, d11, [sp, #336]
    ldp d8, d9, [sp, #320]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #8192
    ret

.p2align 4
.Lleaf_rawmul:
slothy_zone170_begin:
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<na2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nbhi0>.8h, v<nb0>.8h, v<nb1>.8h
    uzp2 v<nbhi1>.8h, v<nb2>.8h, v<nzero>.8h
    uzp2 v<nbtop>.16b, v<nbhi0>.16b, v<nbhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<nset0>.16b, {v<nbtop>.16b}, v<npick0>.16b
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<nset0>.16b, v<natop>.4b[0]
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<nset0>.16b, v<natop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<nset1>.16b, v<natop>.4b[0]
    udot v<napprox2>.4s, v<nset1>.16b, v<natop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<nset1>.16b, v<natop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<nset2>.16b, {v<nbtop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<nset2>.16b, v<natop>.4b[0]
    udot v<napprox3>.4s, v<nset2>.16b, v<natop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<nset2>.16b, v<natop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<nset3>.16b, {v<nbtop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<nset3>.16b, v<natop>.4b[0]
    udot v<napprox4>.4s, v<nset3>.16b, v<natop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<nset3>.16b, v<natop>.4b[2]
    // X=high64(A0*B0)+a2*b0+a0*b2 < 3W for 64-bit A0,B0.
    // Keep both carry bits. Column 3 absorbs floor(X/S).
    ldr x<nleft>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<nright>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<nsa2>, w<nsa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<nsb0>, w<nsb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<nsb2>, w<nsb3>, [x2, #8] // @slothy:reads=[field_buffers]
    umull x<nterm>, w<nsa2>, w<nsb0>
    adds x<nupper>, x<nupper>, x<nterm>
    cset x<nwide>, cs
    umull x<nterm>, w<nsa0>, w<nsb2>
    adds x<nupper>, x<nupper>, x<nterm>
    adc x<nwide>, x<nwide>, xzr
    extr x<nwide>, x<nwide>, x<nupper>, #32
    umull x<nraw3>, w<nsa3>, w<nsb0>
    umaddl x<nraw3>, w<nsa2>, w<nsb1>, x<nraw3>
    umaddl x<nraw3>, w<nsa1>, w<nsb2>, x<nraw3>
    umaddl x<nraw3>, w<nsa0>, w<nsb3>, x<nraw3>
    add x<nproduct1>, x<nupper>, x<nraw3>, lsl #32
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<nadjust>, v<nh0>.s[3]
    add x<nc3>, x<nraw3>, x<nwide>
    add x<nc3>, x<nc3>, x<nadjust>, lsl #63
    stp x<nproduct0>, x<nproduct1>, [x0, #0] // @slothy:writes=[field_buffers]
    // Project columns 4..7 as even and odd pairs.
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<nprev1>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<nprev1>.2d, #31
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umull2 v<nmac4b0>.2d, v<nslide0g0>.4s, v<nb1>.s[2]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<nmac4b0>.2d, v<nslide1g0>.4s, v<nb1>.s[1]
    umlal v<nmac4b0>.2d, v<npar0g0>.2s, v<nb1>.s[0]
    add v<neven1>.2d, v<neven1>.2d, v<nmac4b0>.2d
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umull2 v<nmac5b0>.2d, v<nslide0g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac5b0>.2d, v<nslide1g0>.4s, v<nb1>.s[2]
    umlal v<nmac5b0>.2d, v<npar0g0>.2s, v<nb1>.s[1]
    umlal v<nmac5b0>.2d, v<npar1g0>.2s, v<nb1>.s[0]
    add v<nodd1>.2d, v<nodd1>.2d, v<nmac5b0>.2d
    stp q<neven1>, q<nodd1>, [sp, #160] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #160] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #176] // @slothy:reads=[neonpair1]
    ldp w<nsa4>, w<nsa5>, [x1, #16] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<nsa4>, w<nsb0>, x<nc4>
    umaddl x<nc4>, w<nsa3>, w<nsb1>, x<nc4>
    umaddl x<nc4>, w<nsa2>, w<nsb2>, x<nc4>
    umaddl x<nc4>, w<nsa1>, w<nsb3>, x<nc4>
    umaddl x<nc5>, w<nsa5>, w<nsb0>, x<nc5>
    umaddl x<nc5>, w<nsa4>, w<nsb1>, x<nc5>
    umaddl x<nc5>, w<nsa3>, w<nsb2>, x<nc5>
    umaddl x<nc5>, w<nsa2>, w<nsb3>, x<nc5>
    extr x<nshift>, x<nc5>, x<nc3>, #32
    adds x<nproduct2>, x<nc4>, x<nshift>
    ldp w<nsa6>, w<nsa7>, [x1, #24] // @slothy:reads=[field_buffers]
    umaddl x<nc6>, w<nsa6>, w<nsb0>, x<nc6>
    umaddl x<nc6>, w<nsa5>, w<nsb1>, x<nc6>
    umaddl x<nc6>, w<nsa4>, w<nsb2>, x<nc6>
    umaddl x<nc6>, w<nsa3>, w<nsb3>, x<nc6>
    umaddl x<nc7>, w<nsa7>, w<nsb0>, x<nc7>
    umaddl x<nc7>, w<nsa6>, w<nsb1>, x<nc7>
    umaddl x<nc7>, w<nsa5>, w<nsb2>, x<nc7>
    umaddl x<nc7>, w<nsa4>, w<nsb3>, x<nc7>
    extr x<nshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<nshift>
    stp x<nproduct2>, x<nproduct3>, [x0, #16] // @slothy:writes=[field_buffers]
    // Project columns 8..11 as even and odd pairs.
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    umull2 v<nmac8b0>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    umlal2 v<nmac8b0>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    umlal v<nmac8b0>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    umlal v<nmac8b0>.2d, v<npar1g0>.2s, v<nb1>.s[3]
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide1g1>.2s, v<nb1>.s[1]
    umlal2 v<nmac8b0>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    add v<neven2>.2d, v<neven2>.2d, v<nmac8b0>.2d
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umull2 v<nmac9b0>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac9b0>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal v<nmac9b0>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal v<nmac9b0>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nmac9b0>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nmac9b0>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal2 v<nmac9b0>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal2 v<nmac9b0>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    add v<nodd2>.2d, v<nodd2>.2d, v<nmac9b0>.2d
    stp q<neven2>, q<nodd2>, [sp, #192] // @slothy:writes=[neonpair2]
    ldp x<nc8>, x<nc10>, [sp, #192] // @slothy:reads=[neonpair2]
    ldp x<nc9>, x<nc11>, [sp, #208] // @slothy:reads=[neonpair2]
    ldp w<nsa8>, w<nsa9>, [x1, #32] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<nsa8>, w<nsb0>, x<nc8>
    umaddl x<nc8>, w<nsa7>, w<nsb1>, x<nc8>
    umaddl x<nc8>, w<nsa6>, w<nsb2>, x<nc8>
    umaddl x<nc8>, w<nsa5>, w<nsb3>, x<nc8>
    umaddl x<nc9>, w<nsa9>, w<nsb0>, x<nc9>
    umaddl x<nc9>, w<nsa8>, w<nsb1>, x<nc9>
    umaddl x<nc9>, w<nsa7>, w<nsb2>, x<nc9>
    umaddl x<nc9>, w<nsa6>, w<nsb3>, x<nc9>
    extr x<nshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<nshift>
    ldp w<nsa10>, w<nsa11>, [x1, #40] // @slothy:reads=[field_buffers]
    umaddl x<nc10>, w<nsa10>, w<nsb0>, x<nc10>
    umaddl x<nc10>, w<nsa9>, w<nsb1>, x<nc10>
    umaddl x<nc10>, w<nsa8>, w<nsb2>, x<nc10>
    umaddl x<nc10>, w<nsa7>, w<nsb3>, x<nc10>
    umaddl x<nc11>, w<nsa11>, w<nsb0>, x<nc11>
    umaddl x<nc11>, w<nsa10>, w<nsb1>, x<nc11>
    umaddl x<nc11>, w<nsa9>, w<nsb2>, x<nc11>
    umaddl x<nc11>, w<nsa8>, w<nsb3>, x<nc11>
    extr x<nshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<nshift>
    stp x<nproduct4>, x<nproduct5>, [x0, #32] // @slothy:writes=[field_buffers]
    // Project columns 12..15 as even and odd pairs.
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    ext v<nprev3>.16b, v<nh2>.16b, v<nh3>.16b, #12
    shl v<neven3>.2d, v<nprev3>.2d, #31
    umull v<nmac12b0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umlal v<nmac12b0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<nmac12b0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal2 v<nmac12b0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac12b0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac12b0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<nmac12b0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal v<nmac12b0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    add v<neven3>.2d, v<neven3>.2d, v<nmac12b0>.2d
    shl v<nodd3>.2d, v<nh3>.2d, #31
    umull v<nmac13b0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    umlal v<nmac13b0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal2 v<nmac13b0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal2 v<nmac13b0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac13b0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nmac13b0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal v<nmac13b0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal v<nmac13b0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    add v<nodd3>.2d, v<nodd3>.2d, v<nmac13b0>.2d
    stp q<neven3>, q<nodd3>, [sp, #224] // @slothy:writes=[neonpair3]
    ldp x<nc12>, x<nc14>, [sp, #224] // @slothy:reads=[neonpair3]
    ldp x<nc13>, x<nc15>, [sp, #240] // @slothy:reads=[neonpair3]
    umaddl x<nc12>, w<nsa11>, w<nsb1>, x<nc12>
    umaddl x<nc12>, w<nsa10>, w<nsb2>, x<nc12>
    umaddl x<nc12>, w<nsa9>, w<nsb3>, x<nc12>
    umaddl x<nc13>, w<nsa11>, w<nsb2>, x<nc13>
    umaddl x<nc13>, w<nsa10>, w<nsb3>, x<nc13>
    extr x<nshift>, x<nc13>, x<nc11>, #32
    adcs x<nproduct6>, x<nc12>, x<nshift>
    umaddl x<nc14>, w<nsa11>, w<nsb3>, x<nc14>
    extr x<nshift>, x<nc15>, x<nc13>, #32
    adcs x<nproduct7>, x<nc14>, x<nshift>
    stp x<nproduct6>, x<nproduct7>, [x0, #48] // @slothy:writes=[field_buffers]
    // Project columns 16..19 as even and odd pairs.
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<nprev4>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<neven4>.2d, v<nprev4>.2d, #31
    umull2 v<nmac16b0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac16b0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nmac16b0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal v<nmac16b0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal v<nmac16b0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    add v<neven4>.2d, v<neven4>.2d, v<nmac16b0>.2d
    shl v<nodd4>.2d, v<nh4>.2d, #31
    umull2 v<nmac17b0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    umlal2 v<nmac17b0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal v<nmac17b0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal v<nmac17b0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nmac17b0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nmac17b0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    add v<nodd4>.2d, v<nodd4>.2d, v<nmac17b0>.2d
    stp q<neven4>, q<nodd4>, [sp, #256] // @slothy:writes=[neonpair4]
    ldp x<nc16>, x<nc18>, [sp, #256] // @slothy:reads=[neonpair4]
    ldp x<nc17>, x<nc19>, [sp, #272] // @slothy:reads=[neonpair4]
    extr x<nshift>, x<nc17>, x<nc15>, #32
    adcs x<nproduct8>, x<nc16>, x<nshift>
    extr x<nshift>, x<nc19>, x<nc17>, #32
    adcs x<nproduct9>, x<nc18>, x<nshift>
    stp x<nproduct8>, x<nproduct9>, [x0, #64] // @slothy:writes=[field_buffers]
    // Project columns 20..23 as even and odd pairs.
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<nprev5>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<neven5>.2d, v<nprev5>.2d, #31
    umull v<nmac20b0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umlal v<nmac20b0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nmac20b0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    add v<neven5>.2d, v<neven5>.2d, v<nmac20b0>.2d
    shl v<nodd5>.2d, v<nh5>.2d, #31
    umull v<nmac21b0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umlal v<nmac21b0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    add v<nodd5>.2d, v<nodd5>.2d, v<nmac21b0>.2d
    stp q<neven5>, q<nodd5>, [sp, #288] // @slothy:writes=[neonpair5]
    ldp x<nc20>, x<nc22>, [sp, #288] // @slothy:reads=[neonpair5]
    ldp x<nc21>, x<nc23>, [sp, #304] // @slothy:reads=[neonpair5]
    extr x<nshift>, x<nc21>, x<nc19>, #32
    adcs x<nproduct10>, x<nc20>, x<nshift>
    extr x<nshift>, x<nc23>, x<nc21>, #32
    adc x<nproduct11>, x<nc22>, x<nshift>
    stp x<nproduct10>, x<nproduct11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone170_end:
    ret

.p2align 4
.Lleaf_redc:
slothy_zone171_begin:
    // X is the low half. Seed the matrix with the high digits of Y.
    ldp q<nrl0>, q<nrl1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<nrl2>, [x1, #32] // @slothy:reads=[field_buffers]
    movi v<nzero>.16b, #0
    movi v<napprox3>.16b, #0
    movi v<napprox4>.16b, #0
    movi v<napprox5>.16b, #0
    ldp w<nrsc0>, w<nrsc1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<nrsc2>, w<nrsc3>, [x1, #56] // @slothy:reads=[field_buffers]
    movi v<nrmask>.2d, #0xffffffff
    ldr q<nry1>, [x1, #64] // @slothy:reads=[field_buffers]
    and v<nre1a0>.16b, v<nry1>.16b, v<nrmask>.16b
    ushr v<nro1a0>.2d, v<nry1>.2d, #32
    ldr q<nry2>, [x1, #80] // @slothy:reads=[field_buffers]
    and v<nre2a0>.16b, v<nry2>.16b, v<nrmask>.16b
    ushr v<nro2a0>.2d, v<nry2>.2d, #32
    // UDOT on the high bytes estimates the unnormalized columns.
    uzp2 v<rxh0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<rxh1>.8h, v<nrl2>.8h, v<nzero>.8h
    uzp2 v<rxtop>.16b, v<rxh0>.16b, v<rxh1>.16b
    ldp q<nrk50>, q<nrk51>, [x2, #784] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x2, #816] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk44>, q<nrk45>, [x2, #688] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x2, #720] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x2, #736] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x2, #768] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs0>, w<nrxs1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<nrk16>, q<nrk17>, [x2, #240] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk16>.4s, v<nrl0>.s[0]
    umlal v<nre2a0>.2d, v<nrk17>.2s, v<nrl0>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk17>.4s, v<nrl0>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    ldp q<nrk18>, q<nrk19>, [x2, #272] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[1]
    umlal v<nre2a0>.2d, v<nrk19>.2s, v<nrl0>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk19>.4s, v<nrl0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs2>, w<nrxs3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp q<nrk20>, q<nrk21>, [x2, #304] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk20>.4s, v<nrl0>.s[2]
    umlal v<nre2a0>.2d, v<nrk21>.2s, v<nrl0>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk21>.4s, v<nrl0>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp q<nrk22>, q<nrk23>, [x2, #336] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl0>.s[3]
    umlal v<nre2a0>.2d, v<nrk23>.2s, v<nrl0>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk23>.4s, v<nrl0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs4>, w<nrxs5>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp q<nrk24>, q<nrk25>, [x2, #368] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrl1>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrl1>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrl1>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp q<nrk26>, q<nrk27>, [x2, #400] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[1]
    umlal v<nre2a0>.2d, v<nrk27>.2s, v<nrl1>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk27>.4s, v<nrl1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs6>, w<nrxs7>, [x1, #24] // @slothy:reads=[field_buffers]
    ldp q<nrk28>, q<nrk29>, [x2, #432] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk28>.4s, v<nrl1>.s[2]
    umlal v<nre2a0>.2d, v<nrk29>.2s, v<nrl1>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk29>.4s, v<nrl1>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp q<nrk30>, q<nrk31>, [x2, #464] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrl1>.s[3]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrl1>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrl1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs8>, w<nrxs9>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp q<nrk32>, q<nrk33>, [x2, #496] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk32>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk32>.4s, v<nrl2>.s[0]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrl2>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp q<nrk34>, q<nrk35>, [x2, #528] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk34>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre2a0>.2d, v<nrk35>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk35>.4s, v<nrl2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs10>, w<nrxs11>, [x1, #40] // @slothy:reads=[field_buffers]
    ldp q<nrk36>, q<nrk37>, [x2, #560] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk36>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk36>.4s, v<nrl2>.s[2]
    umlal v<nre2a0>.2d, v<nrk37>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk37>.4s, v<nrl2>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp q<nrk38>, q<nrk39>, [x2, #592] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk38>.2s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk38>.4s, v<nrl2>.s[3]
    umlal v<nre2a0>.2d, v<nrk39>.2s, v<nrl2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk39>.4s, v<nrl2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    // S=2^32. H_11<0.729*2^64. h estimates H_10/2^48 from below.
    // Include the complete bound on all lower columns in the error.
    ldr x<rtinverse>, [x2, #224] // @slothy:reads=[neonconstants]
    umov x<rthigh>, v<nro2a0>.d[1]
    umov w<rth>, v<napprox5>.s[2]
    // q=floor(u*floor(2^444/p)/2^92) underestimates M/p by <2.
    add x<rtu>, x<rthigh>, x<rth>, lsl #16
    umulh x<rqfull>, x<rtu>, x<rtinverse>
    ubfx x<rqword>, x<rqfull>, #28, #30
    lsr x<rqhigh>, x<rqfull>, #58
    add x<rqjoined>, x<rqword>, x<rqhigh>, lsl #32
    dup v<rqpair>.2d, x<rqjoined>
    // Project at most 24 product and matrix terms per column.
    // Each projected column is below 0.688*W before q0 and q1.
    // The two late terms add less than W/4 + 32*S.
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    umov x<radja>, v<nh3>.d[0]
    umov x<radjb>, v<nh3>.d[1]
    extr x<radj2>, x<radjb>, x<radja>, #32
    add x<nrsc0>, x<nrsc0>, x<radja>, lsl #63
    add x<nrsc1>, x<nrsc1>, x<radja>, lsl #31
    add x<nrsc2>, x<nrsc2>, x<radj2>, lsl #31
    add x<nrsc3>, x<nrsc3>, x<radjb>, lsl #31
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
    // The two corrections use C = R-p and (C << 30) mod R.
    ldp w<bl0>, w<bl2>, [x2, #192] // @slothy:reads=[neonconstants]
    ldp w<bl1>, w<bl3>, [x2, #200] // @slothy:reads=[neonconstants]
    ldp w<bh0>, w<bh2>, [x2, #208] // @slothy:reads=[neonconstants]
    ldp w<bh1>, w<bh3>, [x2, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<bl0>, x<nrsc0>
    umaddl x<nrsc0>, w<rqhigh>, w<bh0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<bl1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<bh1>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<bl2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<bh2>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<bl3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<bh3>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x2, #624] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x2, #656] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
    // Combine all twelve columns in one scalar carry sweep.
    lsl x<nrshift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<nrshift>
    extr x<nrshift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<nrshift>
    stp q<nre1a0>, q<nro1a0>, [sp, #192] // @slothy:writes=[redcpair0]
    ldp x<nrv1d0>, x<nrv1d2>, [sp, #192] // @slothy:reads=[redcpair0]
    ldp x<nrv1d1>, x<nrv1d3>, [sp, #208] // @slothy:reads=[redcpair0]
    extr x<nrshift>, x<nrv1d1>, x<nrsc3>, #32
    adcs x<nrword2>, x<nrv1d0>, x<nrshift>
    extr x<nrshift>, x<nrv1d3>, x<nrv1d1>, #32
    adcs x<nrword3>, x<nrv1d2>, x<nrshift>
    stp q<nre2a0>, q<nro2a0>, [sp, #224] // @slothy:writes=[redcpair1]
    ldp x<nrv2d0>, x<nrv2d2>, [sp, #224] // @slothy:reads=[redcpair1]
    ldp x<nrv2d1>, x<nrv2d3>, [sp, #240] // @slothy:reads=[redcpair1]
    extr x<nrshift>, x<nrv2d1>, x<nrv1d3>, #32
    adcs x<nrword4>, x<nrv2d0>, x<nrshift>
    extr x<nrshift>, x<nrv2d3>, x<nrv2d1>, #32
    adc x<nrword5>, x<nrv2d2>, x<nrshift>
    // Conditionally subtract 1*p.
    subs x<nrdiff0>, x<nrword0>, x19
    sbcs x<nrdiff1>, x<nrword1>, x20
    sbcs x<nrdiff2>, x<nrword2>, x21
    sbcs x<nrdiff3>, x<nrword3>, x22
    sbcs x<nrdiff4>, x<nrword4>, x23
    sbcs x<nrdiff5>, x<nrword5>, x24
    csel x<nrword0>, x<nrdiff0>, x<nrword0>, cs
    csel x<nrword1>, x<nrdiff1>, x<nrword1>, cs
    csel x<nrword2>, x<nrdiff2>, x<nrword2>, cs
    csel x<nrword3>, x<nrdiff3>, x<nrword3>, cs
    csel x<nrword4>, x<nrdiff4>, x<nrword4>, cs
    csel x<nrword5>, x<nrdiff5>, x<nrword5>, cs
    stp x<nrword0>, x<nrword1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<nrword2>, x<nrword3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<nrword4>, x<nrword5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone171_end:
    ret
.size febls12_m0xd201000000010000_fp12_montmul, . - febls12_m0xd201000000010000_fp12_montmul
.section .rodata
.p2align 4
.Lconstants:
.quad 0xb9feffffffffaaab
.quad 0x1eabfffeb153ffff
.quad 0x6730d2a0f6b0f624
.quad 0x64774b84f38512bf
.quad 0x4b1ba7b6434bacd7
.quad 0x1a0111ea397fe69a
.quad 0x89f3fffcfffcfffd
.p2align 4
.Lbls_neon_pick0:
    .word 4294967040, 4294901761, 4278190338, 66051
.Lbls_neon_pick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lbls_neon_pick2:
    .word 84281096, 101124105, 117967114, 134810123
.Lbls_neon_pick3:
    .word 151653375, 168558591, 201326591, 4294967295
.p2align 4
.Lbls_neonred:
.Lbls_neonred_0:
    .word 940263456, 3633904379, 4107502169, 2145456756
.Lbls_neonred_1:
    .word 818361598, 828410769, 1024560389, 46528531
.Lbls_neonred_2:
    .word 1419968804, 1311067328, 2774239713, 1927199740
.Lbls_neonred_3:
    .word 974714966, 2560944861, 3751879690, 2690469139
.Lbls_neonred_4:
    .word 4188344376, 1017818917, 426853325, 562153422
.Lbls_neonred_5:
    .word 984988838, 636493050, 2545096924, 4180085211
.Lbls_neonred_6:
    .word 3291679804, 1036554117, 3724667958, 2708297539
.Lbls_neonred_7:
    .word 134235568, 2374461947, 2468549601, 2994997110
.Lbls_neonred_8:
    .word 371304168, 1316090329, 3276310694, 2412157759
.Lbls_neonred_9:
    .word 3865207162, 3496864026, 3719541856, 3778053149
.Lbls_neonred_10:
    .word 3188171784, 690207139, 1783278100, 1565460877
.Lbls_neonred_11:
    .word 3523390124, 1431563271, 2785268227, 1479328142
.Lbls_neonred_12:
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_13:
    .word 1073741824, 293617664, 5461, 1403715584
.Lbls_neonred_14:
    .quad 0x9d835d2f3cc9e45c, 0
.Lbls_neonred_15:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_16:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_17:
    .word 1626611646, 711292884, 3564470479, 3806521331
.Lbls_neonred_18:
    .word 2959536173, 1803199004, 128461993, 434007588
.Lbls_neonred_19:
    .word 3888191177, 2979350828, 364675613, 2536452168
.Lbls_neonred_20:
    .word 4710497, 2847647938, 3582249682, 178430044
.Lbls_neonred_21:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_22:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_23:
    .word 3670093309, 3249514531, 338106177, 507877737
.Lbls_neonred_24:
    .word 1088348994, 3057323664, 3191950707, 44181570
.Lbls_neonred_25:
    .word 2437988112, 3364758473, 3412587355, 2268733748
.Lbls_neonred_26:
    .word 1516235778, 96075999, 3933042828, 243188469
.Lbls_neonred_27:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_28:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_29:
    .word 2834345295, 1144083457, 785673653, 3876869947
.Lbls_neonred_30:
    .word 373952312, 1070205046, 2305243139, 342353431
.Lbls_neonred_31:
    .word 1009626489, 3510782361, 78874170, 222395008
.Lbls_neonred_32:
    .word 803418254, 3641149143, 2870821871, 68879755
.Lbls_neonred_33:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_34:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_35:
    .word 2635067056, 591084387, 1646495204, 1605816722
.Lbls_neonred_36:
    .word 572135259, 503364750, 754961679, 235101083
.Lbls_neonred_37:
    .word 1228642862, 3817887137, 1415800016, 2483951512
.Lbls_neonred_38:
    .word 1792404433, 3049129051, 3939308180, 436257766
.Lbls_neonred_39:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_40:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_41:
    .word 4166320128, 640928599, 3260269174, 3273571152
.Lbls_neonred_42:
    .word 652356894, 1832457746, 1865225418, 1906312793
.Lbls_neonred_43:
    .word 978595896, 3752148468, 2555261400, 2691826303
.Lbls_neonred_44:
    .word 147077881, 2480838425, 2369594684, 2996959521
.Lbls_neonred_45:
    .word 3535726102, 2792021443, 1428803662, 1482547599
.Lbls_neonred_46:
    .word 3001507860, 2820002868, 716253784, 4053262871
.Lbls_neonred_47:
    .word 2821427674, 778947348, 1148504257, 3886450462
.Lbls_neonred_48:
    .word 1235086396, 1415725060, 3810762961, 2489281549
.Lbls_neonred_49:
    .word 4110463036, 3402958829, 3735645160, 369760532
.Lbls_neonred_50:
    .word 371743296, 2310007486, 1065420214, 335678978
.Lbls_neonred_51:
    .word 1780659759, 3928802731, 3038699225, 437130756
.p2align 4
.Lwrad2:
.quad 0x73fdffffffff5556
.quad 0x3d57fffd62a7ffff
.quad 0xce61a541ed61ec48
.quad 0xc8ee9709e70a257e
.quad 0x96374f6c869759ae
.quad 0x340223d472ffcd34
.p2align 4
.Lwrad3:
.quad 0x2dfcffffffff0001
.quad 0x5c03fffc13fbffff
.quad 0x359277e2e412e26c
.quad 0x2d65e28eda8f383e
.quad 0xe152f722c9e30686
.quad 0x4e0335beac7fb3ce
.p2align 4
.Lwrad4:
.quad 0xe7fbfffffffeaaac
.quad 0x7aaffffac54ffffe
.quad 0x9cc34a83dac3d890
.quad 0x91dd2e13ce144afd
.quad 0x2c6e9ed90d2eb35d
.quad 0x680447a8e5ff9a69
.p2align 4
.Lwrad5:
.quad 0xa1fafffffffe5557
.quad 0x995bfff976a3fffe
.quad 0x03f41d24d174ceb4
.quad 0xf6547998c1995dbd
.quad 0x778a468f507a6034
.quad 0x820559931f7f8103
.section .note.GNU-stack,"",%progbits
