// @id: gf_bls12_m0xd201000000010000_fp6_montsqr__5
// @tags: bls12-381, fp6, montsqr, ucano-ucano
// @parent: __0
// @note: Projected 32-bit convolution with a split 30+5-bit quotient.
// @frame-bytes: 1728

// x0 = out, x1 = a. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wradK adds K*p*R in the high half. Top-column reduction accepts any 0 <= T < 2^768.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// Linear chains may read two more coefficients through x26 and x25.
// wlK combines a single-use chain with a K*p*R lift. Only the high half takes the lift.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp6_montsqr
.type febls12_m0xd201000000010000_fp6_montsqr, %function
febls12_m0xd201000000010000_fp6_montsqr:
    sub sp, sp, #1728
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

    // n0 = neg(a5)
    // n1 = neg(a1)
    // n2 = plus(a4, n0)
    // n3 = plus(a2, n0)
    add x0, sp, #512
slothy_zone0_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #240] // @slothy:reads=[field_buffers]
    subs x<l0_lin_c_0>, x19, x<l0_lin_a_0>
    sbcs x<l0_lin_c_1>, x20, x<l0_lin_a_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [sp, #384] // @slothy:writes=[lpair1_1]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #256] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_2>, x21, x<l0_lin_a_2>
    sbcs x<l0_lin_c_3>, x22, x<l0_lin_a_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [sp, #400] // @slothy:writes=[lpair3_1]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #272] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_4>, x23, x<l0_lin_a_4>
    sbc x<l0_lin_c_5>, x24, x<l0_lin_a_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [sp, #416] // @slothy:writes=[lpair5_1]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x27, #48] // @slothy:reads=[field_buffers]
    subs x<l1_lin_c_0>, x19, x<l1_lin_a_0>
    sbcs x<l1_lin_c_1>, x20, x<l1_lin_a_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [sp, #432] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x27, #64] // @slothy:reads=[field_buffers]
    sbcs x<l1_lin_c_2>, x21, x<l1_lin_a_2>
    sbcs x<l1_lin_c_3>, x22, x<l1_lin_a_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [sp, #448] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x27, #80] // @slothy:reads=[field_buffers]
    sbcs x<l1_lin_c_4>, x23, x<l1_lin_a_4>
    sbc x<l1_lin_c_5>, x24, x<l1_lin_a_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [sp, #464] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_0>, x<l2_lin_a_1>, [x27, #192] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_0>, x<l2_lin_b_1>, [sp, #384] // @slothy:reads=[lpair1_1] @slothy:writes=[lpair1_2]
    adds x<l2_lin_c_0>, x<l2_lin_a_0>, x<l2_lin_b_0>
    adcs x<l2_lin_c_1>, x<l2_lin_a_1>, x<l2_lin_b_1>
    stp x<l2_lin_c_0>, x<l2_lin_c_1>, [sp, #480] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_2>, x<l2_lin_a_3>, [x27, #208] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_2>, x<l2_lin_b_3>, [sp, #400] // @slothy:reads=[lpair3_1] @slothy:writes=[lpair3_2]
    adcs x<l2_lin_c_2>, x<l2_lin_a_2>, x<l2_lin_b_2>
    adcs x<l2_lin_c_3>, x<l2_lin_a_3>, x<l2_lin_b_3>
    stp x<l2_lin_c_2>, x<l2_lin_c_3>, [sp, #496] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_4>, x<l2_lin_a_5>, [x27, #224] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_4>, x<l2_lin_b_5>, [sp, #416] // @slothy:reads=[lpair5_1] @slothy:writes=[lpair5_2]
    adcs x<l2_lin_c_4>, x<l2_lin_a_4>, x<l2_lin_b_4>
    adc x<l2_lin_c_5>, x<l2_lin_a_5>, x<l2_lin_b_5>
    stp x<l2_lin_c_4>, x<l2_lin_c_5>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_0>, x<l3_lin_a_1>, [x27, #96] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_0>, x<l3_lin_b_1>, [sp, #384] // @slothy:reads=[lpair1_2] @slothy:writes=[lpair1_3]
    adds x<l3_lin_c_0>, x<l3_lin_a_0>, x<l3_lin_b_0>
    adcs x<l3_lin_c_1>, x<l3_lin_a_1>, x<l3_lin_b_1>
    stp x<l3_lin_c_0>, x<l3_lin_c_1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_2>, x<l3_lin_a_3>, [x27, #112] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_2>, x<l3_lin_b_3>, [sp, #400] // @slothy:reads=[lpair3_2] @slothy:writes=[lpair3_3]
    adcs x<l3_lin_c_2>, x<l3_lin_a_2>, x<l3_lin_b_2>
    adcs x<l3_lin_c_3>, x<l3_lin_a_3>, x<l3_lin_b_3>
    stp x<l3_lin_c_2>, x<l3_lin_c_3>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_4>, x<l3_lin_a_5>, [x27, #128] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_4>, x<l3_lin_b_5>, [sp, #416] // @slothy:reads=[lpair5_2] @slothy:writes=[lpair5_3]
    adcs x<l3_lin_c_4>, x<l3_lin_a_4>, x<l3_lin_b_4>
    adc x<l3_lin_c_5>, x<l3_lin_a_5>, x<l3_lin_b_5>
    stp x<l3_lin_c_4>, x<l3_lin_c_5>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    // n4 = plus(a5, n0)
    // n5 = plus(a1, n4)
    // n6 = plus(a5, n4)
    // n7 = plus(a4, n4)
    add x0, sp, #512
slothy_zone1_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #240] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [sp, #384] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #256] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [sp, #400] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #272] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [sp, #416] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x27, #48] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l0_lin_c_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l0_lin_c_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x0, #112] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x27, #64] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l0_lin_c_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l0_lin_c_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x0, #128] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x27, #80] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l0_lin_c_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l0_lin_c_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x0, #144] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_0>, x<l2_lin_a_1>, [x27, #240] // @slothy:reads=[field_buffers]
    adds x<l2_lin_c_0>, x<l2_lin_a_0>, x<l0_lin_c_0>
    adcs x<l2_lin_c_1>, x<l2_lin_a_1>, x<l0_lin_c_1>
    stp x<l2_lin_c_0>, x<l2_lin_c_1>, [x0, #160] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_2>, x<l2_lin_a_3>, [x27, #256] // @slothy:reads=[field_buffers]
    adcs x<l2_lin_c_2>, x<l2_lin_a_2>, x<l0_lin_c_2>
    adcs x<l2_lin_c_3>, x<l2_lin_a_3>, x<l0_lin_c_3>
    stp x<l2_lin_c_2>, x<l2_lin_c_3>, [x0, #176] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_4>, x<l2_lin_a_5>, [x27, #272] // @slothy:reads=[field_buffers]
    adcs x<l2_lin_c_4>, x<l2_lin_a_4>, x<l0_lin_c_4>
    adc x<l2_lin_c_5>, x<l2_lin_a_5>, x<l0_lin_c_5>
    stp x<l2_lin_c_4>, x<l2_lin_c_5>, [x0, #192] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_0>, x<l3_lin_a_1>, [x27, #192] // @slothy:reads=[field_buffers]
    adds x<l3_lin_c_0>, x<l3_lin_a_0>, x<l0_lin_c_0>
    adcs x<l3_lin_c_1>, x<l3_lin_a_1>, x<l0_lin_c_1>
    stp x<l3_lin_c_0>, x<l3_lin_c_1>, [x0, #208] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_2>, x<l3_lin_a_3>, [x27, #208] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_2>, x<l3_lin_a_2>, x<l0_lin_c_2>
    adcs x<l3_lin_c_3>, x<l3_lin_a_3>, x<l0_lin_c_3>
    stp x<l3_lin_c_2>, x<l3_lin_c_3>, [x0, #224] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_4>, x<l3_lin_a_5>, [x27, #224] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_4>, x<l3_lin_a_4>, x<l0_lin_c_4>
    adc x<l3_lin_c_5>, x<l3_lin_a_5>, x<l0_lin_c_5>
    stp x<l3_lin_c_4>, x<l3_lin_c_5>, [x0, #240] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    // n8 = plus(n5, n5)
    add x0, sp, #512
slothy_zone2_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #112] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x0, #112] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #128] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x0, #128] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #80] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #144] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x0, #144] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #96] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    // n9 = rawmul(n8, a0)
    add x0, sp, #768
    add x1, sp, #576
    add x2, x27, #0
    bl .Lleaf_rawmul

    // n10 = plus(n7, n6)
    add x0, sp, #512
slothy_zone3_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #208] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x0, #160] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #224] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x0, #176] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #80] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #240] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x0, #192] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #96] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    // n11 = rawmul(n2, n10)
    add x0, sp, #864
    add x1, sp, #480
    add x2, sp, #576
    bl .Lleaf_rawmul

    // n12 = diff(a4, a3)
    // n13 = plus(a2, n6)
    add x0, sp, #512
slothy_zone4_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #192] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x27, #144] // @slothy:reads=[field_buffers]
    subs x<l0_lin_c_0_dag2>, x<l0_lin_a_0>, x<l0_lin_b_0>
    sbcs x<l0_lin_c_1_dag3>, x<l0_lin_a_1>, x<l0_lin_b_1>
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #208] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x27, #160] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_2_dag6>, x<l0_lin_a_2>, x<l0_lin_b_2>
    sbcs x<l0_lin_c_3_dag7>, x<l0_lin_a_3>, x<l0_lin_b_3>
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #224] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x27, #176] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_4_dag10>, x<l0_lin_a_4>, x<l0_lin_b_4>
    sbc x<l0_lin_c_5_dag11>, x<l0_lin_a_5>, x<l0_lin_b_5>
    adds x<l0_lin_c_0>, x<l0_lin_c_0_dag2>, x19
    adcs x<l0_lin_c_1>, x<l0_lin_c_1_dag3>, x20
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_c_2_dag6>, x21
    adcs x<l0_lin_c_3>, x<l0_lin_c_3_dag7>, x22
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_c_4_dag10>, x23
    adc x<l0_lin_c_5>, x<l0_lin_c_5_dag11>, x24
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #96] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x27, #96] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x0, #160] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [sp, #480] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x27, #112] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x0, #176] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [sp, #496] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x27, #128] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x0, #192] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x0, #0] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    // n14 = rawmul(n12, n13)
    add x0, sp, #960
    add x1, sp, #576
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n15 = plus(a3, n7)
    add x0, sp, #512
slothy_zone5_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #144] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x0, #208] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #160] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x0, #224] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #80] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #176] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x0, #240] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #96] // @slothy:writes=[field_buffers]
slothy_zone5_end:

    // n16 = rawmul(n15, n3)
    add x0, sp, #1056
    add x1, sp, #576
    add x2, sp, #528
    bl .Lleaf_rawmul

    // n17 = plus(a0, n7)
    // n18 = plus(n5, a3)
    // n19 = plus(n5, n6)
    // n20 = plus(n19, n19)
    add x0, sp, #512
    add x1, sp, #1024
slothy_zone6_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #0] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x0, #208] // @slothy:writes=[lpair1_1]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [sp, #480] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #16] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x0, #224] // @slothy:writes=[lpair4_1]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [sp, #496] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #32] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x0, #240] // @slothy:writes=[lpair7_1]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x0, #112] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x27, #144] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x0, #208] // @slothy:reads=[lpair1_1] @slothy:writes=[lpair1_2]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x0, #128] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x27, #160] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x0, #224] // @slothy:reads=[lpair4_1] @slothy:writes=[lpair4_2]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x0, #144] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x27, #176] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x0, #240] // @slothy:reads=[lpair7_1] @slothy:writes=[lpair7_2]
    ldp x<l2_lin_a_0>, x<l2_lin_a_1>, [x0, #112] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_0>, x<l2_lin_b_1>, [x0, #160] // @slothy:writes=[lpair15_1]
    adds x<l2_lin_c_0>, x<l2_lin_a_0>, x<l2_lin_b_0>
    adcs x<l2_lin_c_1>, x<l2_lin_a_1>, x<l2_lin_b_1>
    ldp x<l2_lin_a_2>, x<l2_lin_a_3>, [x0, #128] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_2>, x<l2_lin_b_3>, [x0, #176] // @slothy:writes=[lpair16_1]
    adcs x<l2_lin_c_2>, x<l2_lin_a_2>, x<l2_lin_b_2>
    adcs x<l2_lin_c_3>, x<l2_lin_a_3>, x<l2_lin_b_3>
    ldp x<l2_lin_a_4>, x<l2_lin_a_5>, [x0, #144] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_4>, x<l2_lin_b_5>, [x0, #192] // @slothy:writes=[lpair17_1]
    adcs x<l2_lin_c_4>, x<l2_lin_a_4>, x<l2_lin_b_4>
    adc x<l2_lin_c_5>, x<l2_lin_a_5>, x<l2_lin_b_5>
    adds x<l3_lin_c_0>, x<l2_lin_c_0>, x<l2_lin_c_0>
    adcs x<l3_lin_c_1>, x<l2_lin_c_1>, x<l2_lin_c_1>
    stp x<l3_lin_c_0>, x<l3_lin_c_1>, [x0, #160] // @slothy:reads=[lpair15_1] @slothy:writes=[lpair15_2]
    adcs x<l3_lin_c_2>, x<l2_lin_c_2>, x<l2_lin_c_2>
    adcs x<l3_lin_c_3>, x<l2_lin_c_3>, x<l2_lin_c_3>
    stp x<l3_lin_c_2>, x<l3_lin_c_3>, [x0, #176] // @slothy:reads=[lpair16_1] @slothy:writes=[lpair16_2]
    adcs x<l3_lin_c_4>, x<l2_lin_c_4>, x<l2_lin_c_4>
    adc x<l3_lin_c_5>, x<l2_lin_c_5>, x<l2_lin_c_5>
    stp x<l3_lin_c_4>, x<l3_lin_c_5>, [x0, #192] // @slothy:reads=[lpair17_1] @slothy:writes=[lpair17_2]
slothy_zone6_end:

    // n21 = rawmul(n20, n17)
    add x0, sp, #1200
    add x1, sp, #672
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n22 = plus(a0, a2)
    // n23 = plus(n18, n18)
    add x0, sp, #1024
    add x1, sp, #512
slothy_zone7_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #0] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x27, #96] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #128] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #16] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x27, #112] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #144] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #32] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x27, #128] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #160] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x1, #208] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x1, #160] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x1, #224] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x1, #176] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x1, #240] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x1, #240] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x1, #192] // @slothy:writes=[field_buffers]
slothy_zone7_end:

    // n24 = rawmul(n23, n22)
    add x0, sp, #1296
    add x1, sp, #672
    add x2, sp, #1152
    bl .Lleaf_rawmul

    // n25 = diff(a0, a3)
    // n26 = plus(n5, a2)
    // n27 = plus(n26, n26)
    add x0, sp, #1024
    add x1, sp, #512
slothy_zone8_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #0] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x27, #144] // @slothy:reads=[field_buffers]
    subs x<l0_lin_c_0_dag2>, x<l0_lin_a_0>, x<l0_lin_b_0>
    sbcs x<l0_lin_c_1_dag3>, x<l0_lin_a_1>, x<l0_lin_b_1>
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #16] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x27, #160] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_2_dag6>, x<l0_lin_a_2>, x<l0_lin_b_2>
    sbcs x<l0_lin_c_3_dag7>, x<l0_lin_a_3>, x<l0_lin_b_3>
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #32] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x27, #176] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_4_dag10>, x<l0_lin_a_4>, x<l0_lin_b_4>
    sbc x<l0_lin_c_5_dag11>, x<l0_lin_a_5>, x<l0_lin_b_5>
    adds x<l0_lin_c_0>, x<l0_lin_c_0_dag2>, x19
    adcs x<l0_lin_c_1>, x<l0_lin_c_1_dag3>, x20
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #128] // @slothy:writes=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_c_2_dag6>, x21
    adcs x<l0_lin_c_3>, x<l0_lin_c_3_dag7>, x22
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #144] // @slothy:writes=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_c_4_dag10>, x23
    adc x<l0_lin_c_5>, x<l0_lin_c_5_dag11>, x24
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #160] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x1, #112] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x27, #96] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x27, #112] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x27, #128] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    adds x<l2_lin_c_0>, x<l1_lin_c_0>, x<l1_lin_c_0>
    adcs x<l2_lin_c_1>, x<l1_lin_c_1>, x<l1_lin_c_1>
    stp x<l2_lin_c_0>, x<l2_lin_c_1>, [x0, #368] // @slothy:writes=[field_buffers]
    adcs x<l2_lin_c_2>, x<l1_lin_c_2>, x<l1_lin_c_2>
    adcs x<l2_lin_c_3>, x<l1_lin_c_3>, x<l1_lin_c_3>
    stp x<l2_lin_c_2>, x<l2_lin_c_3>, [x0, #384] // @slothy:writes=[field_buffers]
    adcs x<l2_lin_c_4>, x<l1_lin_c_4>, x<l1_lin_c_4>
    adc x<l2_lin_c_5>, x<l1_lin_c_5>, x<l1_lin_c_5>
    stp x<l2_lin_c_4>, x<l2_lin_c_5>, [x0, #400] // @slothy:writes=[field_buffers]
slothy_zone8_end:

    // n28 = rawmul(n27, n25)
    add x0, sp, #1440
    add x1, sp, #1392
    add x2, sp, #1152
    bl .Lleaf_rawmul

    // n29 = plus(a0, n1)
    // n30 = plus(a0, a1)
    add x0, sp, #1024
    add x1, sp, #512
slothy_zone9_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x27, #0] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [sp, #432] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x0, #368] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x27, #16] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [sp, #448] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x0, #384] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x27, #32] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [sp, #464] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x0, #400] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x27, #0] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x27, #48] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x1, #160] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x27, #16] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x27, #64] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x1, #176] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x27, #32] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x27, #80] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x1, #192] // @slothy:writes=[field_buffers]
slothy_zone9_end:

    // n31 = rawmul(n29, n30)
    add x0, sp, #1536
    add x1, sp, #1392
    add x2, sp, #672
    bl .Lleaf_rawmul

    // n32 = plus(n18, a5)
    // n33 = plus(n17, a2)
    // n34 = plus(n32, n32)
    add x0, sp, #512
    add x1, sp, #1024
slothy_zone10_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #208] // @slothy:writes=[lpair0_1]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x27, #240] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #224] // @slothy:writes=[lpair2_1]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x27, #256] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #240] // @slothy:writes=[lpair4_1]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x27, #272] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adc x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [sp, #480] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x27, #96] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x0, #208] // @slothy:reads=[lpair0_1] @slothy:writes=[lpair0_2]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [sp, #496] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x27, #112] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x0, #224] // @slothy:reads=[lpair2_1] @slothy:writes=[lpair2_2]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x0, #0] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x27, #128] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adc x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x0, #240] // @slothy:reads=[lpair4_1] @slothy:writes=[lpair4_2]
    adds x<l2_lin_c_0>, x<l0_lin_c_0>, x<l0_lin_c_0>
    adcs x<l2_lin_c_1>, x<l0_lin_c_1>, x<l0_lin_c_1>
    stp x<l2_lin_c_0>, x<l2_lin_c_1>, [x0, #160] // @slothy:writes=[field_buffers]
    adcs x<l2_lin_c_2>, x<l0_lin_c_2>, x<l0_lin_c_2>
    adcs x<l2_lin_c_3>, x<l0_lin_c_3>, x<l0_lin_c_3>
    stp x<l2_lin_c_2>, x<l2_lin_c_3>, [x0, #176] // @slothy:writes=[field_buffers]
    adcs x<l2_lin_c_4>, x<l0_lin_c_4>, x<l0_lin_c_4>
    adc x<l2_lin_c_5>, x<l0_lin_c_5>, x<l0_lin_c_5>
    stp x<l2_lin_c_4>, x<l2_lin_c_5>, [x0, #192] // @slothy:writes=[field_buffers]
slothy_zone10_end:

    // n35 = rawmul(n34, n33)
    add x0, sp, #1632
    add x1, sp, #672
    add x2, sp, #720
    bl .Lleaf_rawmul

    // n37 = ncaa(n5, n15, n33)
    // n40 = ncaaa(n25, n3, n1, n0)
    add x0, sp, #512
    add x1, sp, #1024
slothy_zone11_begin:
    ldp x<l0_rolling_0_dag0>, x<l0_rolling_1_dag0>, [x0, #112] // @slothy:reads=[field_buffers]
    ldp x<l0_rhs_0_dag1>, x<l0_rhs_1_dag1>, [x0, #64] // @slothy:reads=[field_buffers]
    adds x<l0_rolling_0_dag2>, x<l0_rolling_0_dag0>, x<l0_rhs_0_dag1>
    adcs x<l0_rolling_1_dag3>, x<l0_rolling_1_dag0>, x<l0_rhs_1_dag1>
    ldp x<l0_rolling_2_dag4>, x<l0_rolling_3_dag4>, [x0, #128] // @slothy:reads=[field_buffers]
    ldp x<l0_rhs_2_dag5>, x<l0_rhs_3_dag5>, [x0, #80] // @slothy:reads=[field_buffers]
    adcs x<l0_rolling_2_dag6>, x<l0_rolling_2_dag4>, x<l0_rhs_2_dag5>
    adcs x<l0_rolling_3_dag7>, x<l0_rolling_3_dag4>, x<l0_rhs_3_dag5>
    ldp x<l0_rolling_4_dag8>, x<l0_rolling_5_dag8>, [x0, #144] // @slothy:reads=[field_buffers]
    ldp x<l0_rhs_4_dag9>, x<l0_rhs_5_dag9>, [x0, #96] // @slothy:reads=[field_buffers]
    adcs x<l0_rolling_4_dag10>, x<l0_rolling_4_dag8>, x<l0_rhs_4_dag9>
    adc x<l0_rolling_5_dag11>, x<l0_rolling_5_dag8>, x<l0_rhs_5_dag9>
    ldp x<l0_rhs_0>, x<l0_rhs_1>, [x0, #208] // @slothy:writes=[lpair6_1]
    adds x<l0_rolling_0>, x<l0_rolling_0_dag2>, x<l0_rhs_0>
    adcs x<l0_rolling_1>, x<l0_rolling_1_dag3>, x<l0_rhs_1>
    stp x<l0_rolling_0>, x<l0_rolling_1>, [x1, #368] // @slothy:writes=[field_buffers]
    ldp x<l0_rhs_2>, x<l0_rhs_3>, [x0, #224] // @slothy:writes=[lpair8_1]
    adcs x<l0_rolling_2>, x<l0_rolling_2_dag6>, x<l0_rhs_2>
    adcs x<l0_rolling_3>, x<l0_rolling_3_dag7>, x<l0_rhs_3>
    stp x<l0_rolling_2>, x<l0_rolling_3>, [x1, #384] // @slothy:writes=[field_buffers]
    ldp x<l0_rhs_4>, x<l0_rhs_5>, [x0, #240] // @slothy:writes=[lpair10_1]
    adcs x<l0_rolling_4>, x<l0_rolling_4_dag10>, x<l0_rhs_4>
    adc x<l0_rolling_5>, x<l0_rolling_5_dag11>, x<l0_rhs_5>
    stp x<l0_rolling_4>, x<l0_rolling_5>, [x1, #400] // @slothy:writes=[field_buffers]
    ldp x<l1_rolling_0_dag24>, x<l1_rolling_1_dag24>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<l1_rhs_0_dag25>, x<l1_rhs_1_dag25>, [x0, #16] // @slothy:reads=[field_buffers]
    adds x<l1_rolling_0_dag26>, x<l1_rolling_0_dag24>, x<l1_rhs_0_dag25>
    adcs x<l1_rolling_1_dag27>, x<l1_rolling_1_dag24>, x<l1_rhs_1_dag25>
    ldp x<l1_rolling_2_dag28>, x<l1_rolling_3_dag28>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<l1_rhs_2_dag29>, x<l1_rhs_3_dag29>, [x0, #32] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_2_dag30>, x<l1_rolling_2_dag28>, x<l1_rhs_2_dag29>
    adcs x<l1_rolling_3_dag31>, x<l1_rolling_3_dag28>, x<l1_rhs_3_dag29>
    ldp x<l1_rolling_4_dag32>, x<l1_rolling_5_dag32>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<l1_rhs_4_dag33>, x<l1_rhs_5_dag33>, [x0, #48] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_4_dag34>, x<l1_rolling_4_dag32>, x<l1_rhs_4_dag33>
    adc x<l1_rolling_5_dag35>, x<l1_rolling_5_dag32>, x<l1_rhs_5_dag33>
    ldp x<l1_rhs_0_dag36>, x<l1_rhs_1_dag36>, [sp, #432] // @slothy:reads=[field_buffers]
    adds x<l1_rolling_0_dag37>, x<l1_rolling_0_dag26>, x<l1_rhs_0_dag36>
    adcs x<l1_rolling_1_dag38>, x<l1_rolling_1_dag27>, x<l1_rhs_1_dag36>
    ldp x<l1_rhs_2_dag39>, x<l1_rhs_3_dag39>, [sp, #448] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_2_dag40>, x<l1_rolling_2_dag30>, x<l1_rhs_2_dag39>
    adcs x<l1_rolling_3_dag41>, x<l1_rolling_3_dag31>, x<l1_rhs_3_dag39>
    ldp x<l1_rhs_4_dag42>, x<l1_rhs_5_dag42>, [sp, #464] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_4_dag43>, x<l1_rolling_4_dag34>, x<l1_rhs_4_dag42>
    adc x<l1_rolling_5_dag44>, x<l1_rolling_5_dag35>, x<l1_rhs_5_dag42>
    ldp x<l1_rhs_0>, x<l1_rhs_1>, [sp, #384] // @slothy:reads=[field_buffers]
    adds x<l1_rolling_0>, x<l1_rolling_0_dag37>, x<l1_rhs_0>
    adcs x<l1_rolling_1>, x<l1_rolling_1_dag38>, x<l1_rhs_1>
    stp x<l1_rolling_0>, x<l1_rolling_1>, [x0, #208] // @slothy:reads=[lpair6_1] @slothy:writes=[lpair6_2]
    ldp x<l1_rhs_2>, x<l1_rhs_3>, [sp, #400] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_2>, x<l1_rolling_2_dag40>, x<l1_rhs_2>
    adcs x<l1_rolling_3>, x<l1_rolling_3_dag41>, x<l1_rhs_3>
    stp x<l1_rolling_2>, x<l1_rolling_3>, [x0, #224] // @slothy:reads=[lpair8_1] @slothy:writes=[lpair8_2]
    ldp x<l1_rhs_4>, x<l1_rhs_5>, [sp, #416] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_4>, x<l1_rolling_4_dag43>, x<l1_rhs_4>
    adc x<l1_rolling_5>, x<l1_rolling_5_dag44>, x<l1_rhs_5>
    stp x<l1_rolling_4>, x<l1_rolling_5>, [x0, #240] // @slothy:reads=[lpair10_1] @slothy:writes=[lpair10_2]
slothy_zone11_end:

    // n41 = rawmul(n40, n37)
    add x0, sp, #624
    add x1, sp, #720
    add x2, sp, #1392
    bl .Lleaf_rawmul

    // n42 = wsub(n16, n14)
    // n43 = wadd(n16, n14)
    // n44 = wsub(n21, n9)
    // n46 = wcas(n44, n24, n35)
    add x0, sp, #1024
    add x1, sp, #512
    add x2, sp, #1536
slothy_zone12_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #32] // @slothy:writes=[lpair0_1]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x1, #448] // @slothy:reads=[field_buffers]
    subs x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    sbcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x1, #16] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #48] // @slothy:writes=[lpair3_1]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x1, #464] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    sbcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x1, #32] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #64] // @slothy:writes=[lpair6_1]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x1, #480] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    sbcs x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x1, #48] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_6>, x<l0_lin_a_7>, [x0, #80] // @slothy:writes=[lpair9_1]
    ldp x<l0_lin_b_6>, x<l0_lin_b_7>, [x1, #496] // @slothy:writes=[lpair10_1]
    sbcs x<l0_lin_c_6>, x<l0_lin_a_6>, x<l0_lin_b_6>
    sbcs x<l0_lin_c_7>, x<l0_lin_a_7>, x<l0_lin_b_7>
    stp x<l0_lin_c_6>, x<l0_lin_c_7>, [x1, #64] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_8>, x<l0_lin_a_9>, [x0, #96] // @slothy:writes=[lpair12_1]
    ldp x<l0_lin_b_8>, x<l0_lin_b_9>, [x0, #0] // @slothy:writes=[lpair13_1]
    sbcs x<l0_lin_c_8>, x<l0_lin_a_8>, x<l0_lin_b_8>
    sbcs x<l0_lin_c_9>, x<l0_lin_a_9>, x<l0_lin_b_9>
    stp x<l0_lin_c_8>, x<l0_lin_c_9>, [x1, #80] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_10>, x<l0_lin_a_11>, [x0, #112] // @slothy:writes=[lpair15_1]
    ldp x<l0_lin_b_10>, x<l0_lin_b_11>, [x0, #16] // @slothy:writes=[lpair16_1]
    sbcs x<l0_lin_c_10>, x<l0_lin_a_10>, x<l0_lin_b_10>
    sbc x<l0_lin_c_11>, x<l0_lin_a_11>, x<l0_lin_b_11>
    stp x<l0_lin_c_10>, x<l0_lin_c_11>, [x1, #96] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x0, #32] // @slothy:reads=[lpair0_1] @slothy:writes=[lpair0_2]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x1, #448] // @slothy:reads=[field_buffers]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [sp, #432] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x0, #48] // @slothy:reads=[lpair3_1] @slothy:writes=[lpair3_2]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x1, #464] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [sp, #448] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x0, #64] // @slothy:reads=[lpair6_1] @slothy:writes=[lpair6_2]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x1, #480] // @slothy:reads=[field_buffers]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adcs x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [sp, #464] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_6>, x<l1_lin_a_7>, [x0, #80] // @slothy:reads=[lpair9_1] @slothy:writes=[lpair9_2]
    ldp x<l1_lin_b_6>, x<l1_lin_b_7>, [x1, #496] // @slothy:reads=[lpair10_1] @slothy:writes=[lpair10_2]
    adcs x<l1_lin_c_6>, x<l1_lin_a_6>, x<l1_lin_b_6>
    adcs x<l1_lin_c_7>, x<l1_lin_a_7>, x<l1_lin_b_7>
    stp x<l1_lin_c_6>, x<l1_lin_c_7>, [sp, #480] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_8>, x<l1_lin_a_9>, [x0, #96] // @slothy:reads=[lpair12_1] @slothy:writes=[lpair12_2]
    ldp x<l1_lin_b_8>, x<l1_lin_b_9>, [x0, #0] // @slothy:reads=[lpair13_1] @slothy:writes=[lpair13_2]
    adcs x<l1_lin_c_8>, x<l1_lin_a_8>, x<l1_lin_b_8>
    adcs x<l1_lin_c_9>, x<l1_lin_a_9>, x<l1_lin_b_9>
    stp x<l1_lin_c_8>, x<l1_lin_c_9>, [sp, #496] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_10>, x<l1_lin_a_11>, [x0, #112] // @slothy:reads=[lpair15_1] @slothy:writes=[lpair15_2]
    ldp x<l1_lin_b_10>, x<l1_lin_b_11>, [x0, #16] // @slothy:reads=[lpair16_1] @slothy:writes=[lpair16_2]
    adcs x<l1_lin_c_10>, x<l1_lin_a_10>, x<l1_lin_b_10>
    adc x<l1_lin_c_11>, x<l1_lin_a_11>, x<l1_lin_b_11>
    stp x<l1_lin_c_10>, x<l1_lin_c_11>, [x1, #0] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_0>, x<l2_lin_a_1>, [x0, #176] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_0>, x<l2_lin_b_1>, [x1, #256] // @slothy:reads=[field_buffers]
    subs x<l2_lin_c_0>, x<l2_lin_a_0>, x<l2_lin_b_0>
    sbcs x<l2_lin_c_1>, x<l2_lin_a_1>, x<l2_lin_b_1>
    stp x<l2_lin_c_0>, x<l2_lin_c_1>, [x0, #80] // @slothy:reads=[lpair9_2] @slothy:writes=[lpair9_3]
    ldp x<l2_lin_a_2>, x<l2_lin_a_3>, [x0, #192] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_2>, x<l2_lin_b_3>, [x1, #272] // @slothy:reads=[field_buffers]
    sbcs x<l2_lin_c_2>, x<l2_lin_a_2>, x<l2_lin_b_2>
    sbcs x<l2_lin_c_3>, x<l2_lin_a_3>, x<l2_lin_b_3>
    stp x<l2_lin_c_2>, x<l2_lin_c_3>, [x0, #96] // @slothy:reads=[lpair12_2] @slothy:writes=[lpair12_3]
    ldp x<l2_lin_a_4>, x<l2_lin_a_5>, [x0, #208] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_4>, x<l2_lin_b_5>, [x1, #288] // @slothy:reads=[field_buffers]
    sbcs x<l2_lin_c_4>, x<l2_lin_a_4>, x<l2_lin_b_4>
    sbcs x<l2_lin_c_5>, x<l2_lin_a_5>, x<l2_lin_b_5>
    stp x<l2_lin_c_4>, x<l2_lin_c_5>, [x0, #112] // @slothy:reads=[lpair15_2] @slothy:writes=[lpair15_3]
    ldp x<l2_lin_a_6>, x<l2_lin_a_7>, [x0, #224] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_6>, x<l2_lin_b_7>, [x1, #304] // @slothy:reads=[field_buffers]
    sbcs x<l2_lin_c_6>, x<l2_lin_a_6>, x<l2_lin_b_6>
    sbcs x<l2_lin_c_7>, x<l2_lin_a_7>, x<l2_lin_b_7>
    stp x<l2_lin_c_6>, x<l2_lin_c_7>, [x0, #128] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_8>, x<l2_lin_a_9>, [x0, #240] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_8>, x<l2_lin_b_9>, [x1, #320] // @slothy:reads=[field_buffers]
    sbcs x<l2_lin_c_8>, x<l2_lin_a_8>, x<l2_lin_b_8>
    sbcs x<l2_lin_c_9>, x<l2_lin_a_9>, x<l2_lin_b_9>
    stp x<l2_lin_c_8>, x<l2_lin_c_9>, [x0, #144] // @slothy:writes=[field_buffers]
    ldp x<l2_lin_a_10>, x<l2_lin_a_11>, [x0, #256] // @slothy:reads=[field_buffers]
    ldp x<l2_lin_b_10>, x<l2_lin_b_11>, [x1, #336] // @slothy:reads=[field_buffers]
    sbcs x<l2_lin_c_10>, x<l2_lin_a_10>, x<l2_lin_b_10>
    sbc x<l2_lin_c_11>, x<l2_lin_a_11>, x<l2_lin_b_11>
    stp x<l2_lin_c_10>, x<l2_lin_c_11>, [x0, #160] // @slothy:writes=[field_buffers]
    ldp x<l3_rhs_0_dag91>, x<l3_rhs_1_dag91>, [x0, #272] // @slothy:reads=[field_buffers]
    adds x<l3_rolling_0_dag92>, x<l2_lin_c_0>, x<l3_rhs_0_dag91>
    adcs x<l3_rolling_1_dag93>, x<l2_lin_c_1>, x<l3_rhs_1_dag91>
    ldp x<l3_rhs_2_dag95>, x<l3_rhs_3_dag95>, [x0, #288] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_2_dag96>, x<l2_lin_c_2>, x<l3_rhs_2_dag95>
    adcs x<l3_rolling_3_dag97>, x<l2_lin_c_3>, x<l3_rhs_3_dag95>
    ldp x<l3_rhs_4_dag99>, x<l3_rhs_5_dag99>, [x0, #304] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_4_dag100>, x<l2_lin_c_4>, x<l3_rhs_4_dag99>
    adcs x<l3_rolling_5_dag101>, x<l2_lin_c_5>, x<l3_rhs_5_dag99>
    ldp x<l3_rhs_6_dag103>, x<l3_rhs_7_dag103>, [x0, #320] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_6_dag104>, x<l2_lin_c_6>, x<l3_rhs_6_dag103>
    adcs x<l3_rolling_7_dag105>, x<l2_lin_c_7>, x<l3_rhs_7_dag103>
    ldp x<l3_rhs_8_dag107>, x<l3_rhs_9_dag107>, [x0, #336] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_8_dag108>, x<l2_lin_c_8>, x<l3_rhs_8_dag107>
    adcs x<l3_rolling_9_dag109>, x<l2_lin_c_9>, x<l3_rhs_9_dag107>
    ldp x<l3_rhs_10_dag111>, x<l3_rhs_11_dag111>, [x0, #352] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_10_dag112>, x<l2_lin_c_10>, x<l3_rhs_10_dag111>
    adc x<l3_rolling_11_dag113>, x<l2_lin_c_11>, x<l3_rhs_11_dag111>
    ldp x<l3_rhs_0>, x<l3_rhs_1>, [x2, #96] // @slothy:reads=[field_buffers]
    subs x<l3_rolling_0>, x<l3_rolling_0_dag92>, x<l3_rhs_0>
    sbcs x<l3_rolling_1>, x<l3_rolling_1_dag93>, x<l3_rhs_1>
    stp x<l3_rolling_0>, x<l3_rolling_1>, [x1, #496] // @slothy:reads=[lpair10_2] @slothy:writes=[lpair10_3]
    ldp x<l3_rhs_2>, x<l3_rhs_3>, [x2, #112] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_2>, x<l3_rolling_2_dag96>, x<l3_rhs_2>
    sbcs x<l3_rolling_3>, x<l3_rolling_3_dag97>, x<l3_rhs_3>
    stp x<l3_rolling_2>, x<l3_rolling_3>, [x0, #0] // @slothy:reads=[lpair13_2] @slothy:writes=[lpair13_3]
    ldp x<l3_rhs_4>, x<l3_rhs_5>, [x2, #128] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_4>, x<l3_rolling_4_dag100>, x<l3_rhs_4>
    sbcs x<l3_rolling_5>, x<l3_rolling_5_dag101>, x<l3_rhs_5>
    stp x<l3_rolling_4>, x<l3_rolling_5>, [x0, #16] // @slothy:reads=[lpair16_2] @slothy:writes=[lpair16_3]
    ldp x<l3_rhs_6>, x<l3_rhs_7>, [x2, #144] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_6>, x<l3_rolling_6_dag104>, x<l3_rhs_6>
    sbcs x<l3_rolling_7>, x<l3_rolling_7_dag105>, x<l3_rhs_7>
    stp x<l3_rolling_6>, x<l3_rolling_7>, [x0, #32] // @slothy:reads=[lpair0_2] @slothy:writes=[lpair0_3]
    ldp x<l3_rhs_8>, x<l3_rhs_9>, [x2, #160] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_8>, x<l3_rolling_8_dag108>, x<l3_rhs_8>
    sbcs x<l3_rolling_9>, x<l3_rolling_9_dag109>, x<l3_rhs_9>
    stp x<l3_rolling_8>, x<l3_rolling_9>, [x0, #48] // @slothy:reads=[lpair3_2] @slothy:writes=[lpair3_3]
    ldp x<l3_rhs_10>, x<l3_rhs_11>, [x2, #176] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_10>, x<l3_rolling_10_dag112>, x<l3_rhs_10>
    sbc x<l3_rolling_11>, x<l3_rolling_11_dag113>, x<l3_rhs_11>
    stp x<l3_rolling_10>, x<l3_rolling_11>, [x0, #64] // @slothy:reads=[lpair6_2] @slothy:writes=[lpair6_3]
slothy_zone12_end:

    // n47 = wsub(n11, n9)
    // n48 = wadd(n42, n28)
    // n50 = wcaa(n46, n31, n43)
    // n52 = wcsa(n9, n46, n43)
    add x0, sp, #512
    add x1, sp, #1536
    add x2, sp, #1024
slothy_zone13_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #352] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x0, #256] // @slothy:reads=[field_buffers]
    subs x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    sbcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x1, #96] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #368] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x0, #272] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    sbcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x1, #112] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #384] // @slothy:reads=[field_buffers]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x0, #288] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    sbcs x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x1, #128] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_6>, x<l0_lin_a_7>, [x0, #400] // @slothy:writes=[lpair9_1]
    ldp x<l0_lin_b_6>, x<l0_lin_b_7>, [x0, #304] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_6>, x<l0_lin_a_6>, x<l0_lin_b_6>
    sbcs x<l0_lin_c_7>, x<l0_lin_a_7>, x<l0_lin_b_7>
    stp x<l0_lin_c_6>, x<l0_lin_c_7>, [x1, #144] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_8>, x<l0_lin_a_9>, [x0, #416] // @slothy:writes=[lpair12_1]
    ldp x<l0_lin_b_8>, x<l0_lin_b_9>, [x0, #320] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_8>, x<l0_lin_a_8>, x<l0_lin_b_8>
    sbcs x<l0_lin_c_9>, x<l0_lin_a_9>, x<l0_lin_b_9>
    stp x<l0_lin_c_8>, x<l0_lin_c_9>, [x1, #160] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_10>, x<l0_lin_a_11>, [x0, #432] // @slothy:writes=[lpair15_1]
    ldp x<l0_lin_b_10>, x<l0_lin_b_11>, [x0, #336] // @slothy:reads=[field_buffers]
    sbcs x<l0_lin_c_10>, x<l0_lin_a_10>, x<l0_lin_b_10>
    sbc x<l0_lin_c_11>, x<l0_lin_a_11>, x<l0_lin_b_11>
    stp x<l0_lin_c_10>, x<l0_lin_c_11>, [x1, #176] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_0>, x<l1_lin_a_1>, [x0, #16] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_0>, x<l1_lin_b_1>, [x2, #416] // @slothy:writes=[lpair19_1]
    adds x<l1_lin_c_0>, x<l1_lin_a_0>, x<l1_lin_b_0>
    adcs x<l1_lin_c_1>, x<l1_lin_a_1>, x<l1_lin_b_1>
    stp x<l1_lin_c_0>, x<l1_lin_c_1>, [x0, #400] // @slothy:reads=[lpair9_1] @slothy:writes=[lpair9_2]
    ldp x<l1_lin_a_2>, x<l1_lin_a_3>, [x0, #32] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_2>, x<l1_lin_b_3>, [x2, #432] // @slothy:writes=[lpair21_1]
    adcs x<l1_lin_c_2>, x<l1_lin_a_2>, x<l1_lin_b_2>
    adcs x<l1_lin_c_3>, x<l1_lin_a_3>, x<l1_lin_b_3>
    stp x<l1_lin_c_2>, x<l1_lin_c_3>, [x0, #416] // @slothy:reads=[lpair12_1] @slothy:writes=[lpair12_2]
    ldp x<l1_lin_a_4>, x<l1_lin_a_5>, [x0, #48] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_4>, x<l1_lin_b_5>, [x2, #448] // @slothy:writes=[lpair23_1]
    adcs x<l1_lin_c_4>, x<l1_lin_a_4>, x<l1_lin_b_4>
    adcs x<l1_lin_c_5>, x<l1_lin_a_5>, x<l1_lin_b_5>
    stp x<l1_lin_c_4>, x<l1_lin_c_5>, [x0, #432] // @slothy:reads=[lpair15_1] @slothy:writes=[lpair15_2]
    ldp x<l1_lin_a_6>, x<l1_lin_a_7>, [x0, #64] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_6>, x<l1_lin_b_7>, [x2, #464] // @slothy:writes=[lpair25_1]
    adcs x<l1_lin_c_6>, x<l1_lin_a_6>, x<l1_lin_b_6>
    adcs x<l1_lin_c_7>, x<l1_lin_a_7>, x<l1_lin_b_7>
    stp x<l1_lin_c_6>, x<l1_lin_c_7>, [x0, #448] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_8>, x<l1_lin_a_9>, [x0, #80] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_8>, x<l1_lin_b_9>, [x2, #480] // @slothy:writes=[lpair28_1]
    adcs x<l1_lin_c_8>, x<l1_lin_a_8>, x<l1_lin_b_8>
    adcs x<l1_lin_c_9>, x<l1_lin_a_9>, x<l1_lin_b_9>
    stp x<l1_lin_c_8>, x<l1_lin_c_9>, [x0, #464] // @slothy:writes=[field_buffers]
    ldp x<l1_lin_a_10>, x<l1_lin_a_11>, [x0, #96] // @slothy:reads=[field_buffers]
    ldp x<l1_lin_b_10>, x<l1_lin_b_11>, [x2, #496] // @slothy:writes=[lpair31_1]
    adcs x<l1_lin_c_10>, x<l1_lin_a_10>, x<l1_lin_b_10>
    adc x<l1_lin_c_11>, x<l1_lin_a_11>, x<l1_lin_b_11>
    stp x<l1_lin_c_10>, x<l1_lin_c_11>, [x0, #480] // @slothy:writes=[field_buffers]
    ldp x<l2_rolling_0_dag60>, x<l2_rolling_1_dag60>, [x0, #496] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_0_dag61>, x<l2_rhs_1_dag61>, [x1, #0] // @slothy:writes=[lpair34_1]
    adds x<l2_rolling_0_dag62>, x<l2_rolling_0_dag60>, x<l2_rhs_0_dag61>
    adcs x<l2_rolling_1_dag63>, x<l2_rolling_1_dag60>, x<l2_rhs_1_dag61>
    ldp x<l2_rolling_2_dag64>, x<l2_rolling_3_dag64>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_2_dag65>, x<l2_rhs_3_dag65>, [x1, #16] // @slothy:writes=[lpair36_1]
    adcs x<l2_rolling_2_dag66>, x<l2_rolling_2_dag64>, x<l2_rhs_2_dag65>
    adcs x<l2_rolling_3_dag67>, x<l2_rolling_3_dag64>, x<l2_rhs_3_dag65>
    ldp x<l2_rolling_4_dag68>, x<l2_rolling_5_dag68>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_4_dag69>, x<l2_rhs_5_dag69>, [x1, #32] // @slothy:writes=[lpair38_1]
    adcs x<l2_rolling_4_dag70>, x<l2_rolling_4_dag68>, x<l2_rhs_4_dag69>
    adcs x<l2_rolling_5_dag71>, x<l2_rolling_5_dag68>, x<l2_rhs_5_dag69>
    ldp x<l2_rolling_6_dag72>, x<l2_rolling_7_dag72>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_6_dag73>, x<l2_rhs_7_dag73>, [x1, #48] // @slothy:writes=[lpair40_1]
    adcs x<l2_rolling_6_dag74>, x<l2_rolling_6_dag72>, x<l2_rhs_6_dag73>
    adcs x<l2_rolling_7_dag75>, x<l2_rolling_7_dag72>, x<l2_rhs_7_dag73>
    ldp x<l2_rolling_8_dag76>, x<l2_rolling_9_dag76>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_8_dag77>, x<l2_rhs_9_dag77>, [x1, #64] // @slothy:writes=[lpair42_1]
    adcs x<l2_rolling_8_dag78>, x<l2_rolling_8_dag76>, x<l2_rhs_8_dag77>
    adcs x<l2_rolling_9_dag79>, x<l2_rolling_9_dag76>, x<l2_rhs_9_dag77>
    ldp x<l2_rolling_10_dag80>, x<l2_rolling_11_dag80>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_10_dag81>, x<l2_rhs_11_dag81>, [x1, #80] // @slothy:writes=[lpair44_1]
    adcs x<l2_rolling_10_dag82>, x<l2_rolling_10_dag80>, x<l2_rhs_10_dag81>
    adc x<l2_rolling_11_dag83>, x<l2_rolling_11_dag80>, x<l2_rhs_11_dag81>
    ldp x<l2_rhs_0>, x<l2_rhs_1>, [sp, #432] // @slothy:reads=[field_buffers]
    adds x<l2_rolling_0>, x<l2_rolling_0_dag62>, x<l2_rhs_0>
    adcs x<l2_rolling_1>, x<l2_rolling_1_dag63>, x<l2_rhs_1>
    stp x<l2_rolling_0>, x<l2_rolling_1>, [x2, #416] // @slothy:reads=[lpair19_1] @slothy:writes=[lpair19_2]
    ldp x<l2_rhs_2>, x<l2_rhs_3>, [sp, #448] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_2>, x<l2_rolling_2_dag66>, x<l2_rhs_2>
    adcs x<l2_rolling_3>, x<l2_rolling_3_dag67>, x<l2_rhs_3>
    stp x<l2_rolling_2>, x<l2_rolling_3>, [x2, #432] // @slothy:reads=[lpair21_1] @slothy:writes=[lpair21_2]
    ldp x<l2_rhs_4>, x<l2_rhs_5>, [sp, #464] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_4>, x<l2_rolling_4_dag70>, x<l2_rhs_4>
    adcs x<l2_rolling_5>, x<l2_rolling_5_dag71>, x<l2_rhs_5>
    stp x<l2_rolling_4>, x<l2_rolling_5>, [x2, #448] // @slothy:reads=[lpair23_1] @slothy:writes=[lpair23_2]
    ldp x<l2_rhs_6>, x<l2_rhs_7>, [sp, #480] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_6>, x<l2_rolling_6_dag74>, x<l2_rhs_6>
    adcs x<l2_rolling_7>, x<l2_rolling_7_dag75>, x<l2_rhs_7>
    stp x<l2_rolling_6>, x<l2_rolling_7>, [x2, #464] // @slothy:reads=[lpair25_1] @slothy:writes=[lpair25_2]
    ldp x<l2_rhs_8>, x<l2_rhs_9>, [sp, #496] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_8>, x<l2_rolling_8_dag78>, x<l2_rhs_8>
    adcs x<l2_rolling_9>, x<l2_rolling_9_dag79>, x<l2_rhs_9>
    stp x<l2_rolling_8>, x<l2_rolling_9>, [x2, #480] // @slothy:reads=[lpair28_1] @slothy:writes=[lpair28_2]
    ldp x<l2_rhs_10>, x<l2_rhs_11>, [x0, #0] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_10>, x<l2_rolling_10_dag82>, x<l2_rhs_10>
    adc x<l2_rolling_11>, x<l2_rolling_11_dag83>, x<l2_rhs_11>
    stp x<l2_rolling_10>, x<l2_rolling_11>, [x2, #496] // @slothy:reads=[lpair31_1] @slothy:writes=[lpair31_2]
    ldp x<l3_rolling_0_dag108>, x<l3_rolling_1_dag108>, [x0, #256] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_0_dag109>, x<l3_rhs_1_dag109>, [x0, #496] // @slothy:reads=[field_buffers]
    subs x<l3_rolling_0_dag110>, x<l3_rolling_0_dag108>, x<l3_rhs_0_dag109>
    sbcs x<l3_rolling_1_dag111>, x<l3_rolling_1_dag108>, x<l3_rhs_1_dag109>
    ldp x<l3_rolling_2_dag112>, x<l3_rolling_3_dag112>, [x0, #272] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_2_dag113>, x<l3_rhs_3_dag113>, [x2, #0] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_2_dag114>, x<l3_rolling_2_dag112>, x<l3_rhs_2_dag113>
    sbcs x<l3_rolling_3_dag115>, x<l3_rolling_3_dag112>, x<l3_rhs_3_dag113>
    ldp x<l3_rolling_4_dag116>, x<l3_rolling_5_dag116>, [x0, #288] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_4_dag117>, x<l3_rhs_5_dag117>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_4_dag118>, x<l3_rolling_4_dag116>, x<l3_rhs_4_dag117>
    sbcs x<l3_rolling_5_dag119>, x<l3_rolling_5_dag116>, x<l3_rhs_5_dag117>
    ldp x<l3_rolling_6_dag120>, x<l3_rolling_7_dag120>, [x0, #304] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_6_dag121>, x<l3_rhs_7_dag121>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_6_dag122>, x<l3_rolling_6_dag120>, x<l3_rhs_6_dag121>
    sbcs x<l3_rolling_7_dag123>, x<l3_rolling_7_dag120>, x<l3_rhs_7_dag121>
    ldp x<l3_rolling_8_dag124>, x<l3_rolling_9_dag124>, [x0, #320] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_8_dag125>, x<l3_rhs_9_dag125>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_8_dag126>, x<l3_rolling_8_dag124>, x<l3_rhs_8_dag125>
    sbcs x<l3_rolling_9_dag127>, x<l3_rolling_9_dag124>, x<l3_rhs_9_dag125>
    ldp x<l3_rolling_10_dag128>, x<l3_rolling_11_dag128>, [x0, #336] // @slothy:reads=[field_buffers]
    ldp x<l3_rhs_10_dag129>, x<l3_rhs_11_dag129>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<l3_rolling_10_dag130>, x<l3_rolling_10_dag128>, x<l3_rhs_10_dag129>
    sbc x<l3_rolling_11_dag131>, x<l3_rolling_11_dag128>, x<l3_rhs_11_dag129>
    ldp x<l3_rhs_0>, x<l3_rhs_1>, [sp, #432] // @slothy:reads=[field_buffers]
    adds x<l3_rolling_0>, x<l3_rolling_0_dag110>, x<l3_rhs_0>
    adcs x<l3_rolling_1>, x<l3_rolling_1_dag111>, x<l3_rhs_1>
    stp x<l3_rolling_0>, x<l3_rolling_1>, [x1, #0] // @slothy:reads=[lpair34_1] @slothy:writes=[lpair34_2]
    ldp x<l3_rhs_2>, x<l3_rhs_3>, [sp, #448] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_2>, x<l3_rolling_2_dag114>, x<l3_rhs_2>
    adcs x<l3_rolling_3>, x<l3_rolling_3_dag115>, x<l3_rhs_3>
    stp x<l3_rolling_2>, x<l3_rolling_3>, [x1, #16] // @slothy:reads=[lpair36_1] @slothy:writes=[lpair36_2]
    ldp x<l3_rhs_4>, x<l3_rhs_5>, [sp, #464] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_4>, x<l3_rolling_4_dag118>, x<l3_rhs_4>
    adcs x<l3_rolling_5>, x<l3_rolling_5_dag119>, x<l3_rhs_5>
    stp x<l3_rolling_4>, x<l3_rolling_5>, [x1, #32] // @slothy:reads=[lpair38_1] @slothy:writes=[lpair38_2]
    ldp x<l3_rhs_6>, x<l3_rhs_7>, [sp, #480] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_6>, x<l3_rolling_6_dag122>, x<l3_rhs_6>
    adcs x<l3_rolling_7>, x<l3_rolling_7_dag123>, x<l3_rhs_7>
    stp x<l3_rolling_6>, x<l3_rolling_7>, [x1, #48] // @slothy:reads=[lpair40_1] @slothy:writes=[lpair40_2]
    ldp x<l3_rhs_8>, x<l3_rhs_9>, [sp, #496] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_8>, x<l3_rolling_8_dag126>, x<l3_rhs_8>
    adcs x<l3_rolling_9>, x<l3_rolling_9_dag127>, x<l3_rhs_9>
    stp x<l3_rolling_8>, x<l3_rolling_9>, [x1, #64] // @slothy:reads=[lpair42_1] @slothy:writes=[lpair42_2]
    ldp x<l3_rhs_10>, x<l3_rhs_11>, [x0, #0] // @slothy:reads=[field_buffers]
    adcs x<l3_rolling_10>, x<l3_rolling_10_dag130>, x<l3_rhs_10>
    adc x<l3_rolling_11>, x<l3_rolling_11_dag131>, x<l3_rhs_11>
    stp x<l3_rolling_10>, x<l3_rolling_11>, [x1, #80] // @slothy:reads=[lpair44_1] @slothy:writes=[lpair44_2]
slothy_zone13_end:

    // n53 = wadd(n47, n48)
    // n55 = wcsa(n47, n42, n24)
    // n58 = wcsas(n41, n50, n21, n48)
    // n59 = wadd(n44, n42)
    add x0, sp, #1536
    add x1, sp, #512
    add x2, sp, #1024
slothy_zone14_begin:
    ldp x<l0_lin_a_0>, x<l0_lin_a_1>, [x0, #96] // @slothy:writes=[lpair0_1]
    ldp x<l0_lin_b_0>, x<l0_lin_b_1>, [x1, #400] // @slothy:reads=[field_buffers]
    adds x<l0_lin_c_0>, x<l0_lin_a_0>, x<l0_lin_b_0>
    adcs x<l0_lin_c_1>, x<l0_lin_a_1>, x<l0_lin_b_1>
    stp x<l0_lin_c_0>, x<l0_lin_c_1>, [x1, #496] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_2>, x<l0_lin_a_3>, [x0, #112] // @slothy:writes=[lpair3_1]
    ldp x<l0_lin_b_2>, x<l0_lin_b_3>, [x1, #416] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_2>, x<l0_lin_a_2>, x<l0_lin_b_2>
    adcs x<l0_lin_c_3>, x<l0_lin_a_3>, x<l0_lin_b_3>
    stp x<l0_lin_c_2>, x<l0_lin_c_3>, [x2, #0] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_4>, x<l0_lin_a_5>, [x0, #128] // @slothy:writes=[lpair6_1]
    ldp x<l0_lin_b_4>, x<l0_lin_b_5>, [x1, #432] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_4>, x<l0_lin_a_4>, x<l0_lin_b_4>
    adcs x<l0_lin_c_5>, x<l0_lin_a_5>, x<l0_lin_b_5>
    stp x<l0_lin_c_4>, x<l0_lin_c_5>, [x2, #16] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_6>, x<l0_lin_a_7>, [x0, #144] // @slothy:writes=[lpair9_1]
    ldp x<l0_lin_b_6>, x<l0_lin_b_7>, [x1, #448] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_6>, x<l0_lin_a_6>, x<l0_lin_b_6>
    adcs x<l0_lin_c_7>, x<l0_lin_a_7>, x<l0_lin_b_7>
    stp x<l0_lin_c_6>, x<l0_lin_c_7>, [x2, #32] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_8>, x<l0_lin_a_9>, [x0, #160] // @slothy:writes=[lpair12_1]
    ldp x<l0_lin_b_8>, x<l0_lin_b_9>, [x1, #464] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_8>, x<l0_lin_a_8>, x<l0_lin_b_8>
    adcs x<l0_lin_c_9>, x<l0_lin_a_9>, x<l0_lin_b_9>
    stp x<l0_lin_c_8>, x<l0_lin_c_9>, [x2, #48] // @slothy:writes=[field_buffers]
    ldp x<l0_lin_a_10>, x<l0_lin_a_11>, [x0, #176] // @slothy:writes=[lpair15_1]
    ldp x<l0_lin_b_10>, x<l0_lin_b_11>, [x1, #480] // @slothy:reads=[field_buffers]
    adcs x<l0_lin_c_10>, x<l0_lin_a_10>, x<l0_lin_b_10>
    adc x<l0_lin_c_11>, x<l0_lin_a_11>, x<l0_lin_b_11>
    stp x<l0_lin_c_10>, x<l0_lin_c_11>, [x2, #64] // @slothy:writes=[field_buffers]
    ldp x<l1_rolling_0_dag30>, x<l1_rolling_1_dag30>, [x0, #96] // @slothy:reads=[lpair0_1] @slothy:writes=[lpair0_2]
    ldp x<l1_rhs_0_dag31>, x<l1_rhs_1_dag31>, [x1, #16] // @slothy:reads=[field_buffers]
    subs x<l1_rolling_0_dag32>, x<l1_rolling_0_dag30>, x<l1_rhs_0_dag31>
    sbcs x<l1_rolling_1_dag33>, x<l1_rolling_1_dag30>, x<l1_rhs_1_dag31>
    ldp x<l1_rolling_2_dag34>, x<l1_rolling_3_dag34>, [x0, #112] // @slothy:reads=[lpair3_1] @slothy:writes=[lpair3_2]
    ldp x<l1_rhs_2_dag35>, x<l1_rhs_3_dag35>, [x1, #32] // @slothy:reads=[field_buffers]
    sbcs x<l1_rolling_2_dag36>, x<l1_rolling_2_dag34>, x<l1_rhs_2_dag35>
    sbcs x<l1_rolling_3_dag37>, x<l1_rolling_3_dag34>, x<l1_rhs_3_dag35>
    ldp x<l1_rolling_4_dag38>, x<l1_rolling_5_dag38>, [x0, #128] // @slothy:reads=[lpair6_1] @slothy:writes=[lpair6_2]
    ldp x<l1_rhs_4_dag39>, x<l1_rhs_5_dag39>, [x1, #48] // @slothy:reads=[field_buffers]
    sbcs x<l1_rolling_4_dag40>, x<l1_rolling_4_dag38>, x<l1_rhs_4_dag39>
    sbcs x<l1_rolling_5_dag41>, x<l1_rolling_5_dag38>, x<l1_rhs_5_dag39>
    ldp x<l1_rolling_6_dag42>, x<l1_rolling_7_dag42>, [x0, #144] // @slothy:reads=[lpair9_1] @slothy:writes=[lpair9_2]
    ldp x<l1_rhs_6_dag43>, x<l1_rhs_7_dag43>, [x1, #64] // @slothy:reads=[field_buffers]
    sbcs x<l1_rolling_6_dag44>, x<l1_rolling_6_dag42>, x<l1_rhs_6_dag43>
    sbcs x<l1_rolling_7_dag45>, x<l1_rolling_7_dag42>, x<l1_rhs_7_dag43>
    ldp x<l1_rolling_8_dag46>, x<l1_rolling_9_dag46>, [x0, #160] // @slothy:reads=[lpair12_1] @slothy:writes=[lpair12_2]
    ldp x<l1_rhs_8_dag47>, x<l1_rhs_9_dag47>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<l1_rolling_8_dag48>, x<l1_rolling_8_dag46>, x<l1_rhs_8_dag47>
    sbcs x<l1_rolling_9_dag49>, x<l1_rolling_9_dag46>, x<l1_rhs_9_dag47>
    ldp x<l1_rolling_10_dag50>, x<l1_rolling_11_dag50>, [x0, #176] // @slothy:reads=[lpair15_1] @slothy:writes=[lpair15_2]
    ldp x<l1_rhs_10_dag51>, x<l1_rhs_11_dag51>, [x1, #96] // @slothy:reads=[field_buffers]
    sbcs x<l1_rolling_10_dag52>, x<l1_rolling_10_dag50>, x<l1_rhs_10_dag51>
    sbc x<l1_rolling_11_dag53>, x<l1_rolling_11_dag50>, x<l1_rhs_11_dag51>
    ldp x<l1_rhs_0>, x<l1_rhs_1>, [x2, #272] // @slothy:reads=[field_buffers]
    adds x<l1_rolling_0>, x<l1_rolling_0_dag32>, x<l1_rhs_0>
    adcs x<l1_rolling_1>, x<l1_rolling_1_dag33>, x<l1_rhs_1>
    stp x<l1_rolling_0>, x<l1_rolling_1>, [x1, #304] // @slothy:writes=[field_buffers]
    ldp x<l1_rhs_2>, x<l1_rhs_3>, [x2, #288] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_2>, x<l1_rolling_2_dag36>, x<l1_rhs_2>
    adcs x<l1_rolling_3>, x<l1_rolling_3_dag37>, x<l1_rhs_3>
    stp x<l1_rolling_2>, x<l1_rolling_3>, [x1, #320] // @slothy:writes=[field_buffers]
    ldp x<l1_rhs_4>, x<l1_rhs_5>, [x2, #304] // @slothy:reads=[field_buffers]
    adcs x<l1_rolling_4>, x<l1_rolling_4_dag40>, x<l1_rhs_4>
    adcs x<l1_rolling_5>, x<l1_rolling_5_dag41>, x<l1_rhs_5>
    stp x<l1_rolling_4>, x<l1_rolling_5>, [x1, #336] // @slothy:writes=[field_buffers]
    ldp x<l1_rhs_6>, x<l1_rhs_7>, [x2, #320] // @slothy:writes=[lpair30_1]
    adcs x<l1_rolling_6>, x<l1_rolling_6_dag44>, x<l1_rhs_6>
    adcs x<l1_rolling_7>, x<l1_rolling_7_dag45>, x<l1_rhs_7>
    stp x<l1_rolling_6>, x<l1_rolling_7>, [x1, #352] // @slothy:writes=[field_buffers]
    ldp x<l1_rhs_8>, x<l1_rhs_9>, [x2, #336] // @slothy:writes=[lpair32_1]
    adcs x<l1_rolling_8>, x<l1_rolling_8_dag48>, x<l1_rhs_8>
    adcs x<l1_rolling_9>, x<l1_rolling_9_dag49>, x<l1_rhs_9>
    stp x<l1_rolling_8>, x<l1_rolling_9>, [x1, #368] // @slothy:writes=[field_buffers]
    ldp x<l1_rhs_10>, x<l1_rhs_11>, [x2, #352] // @slothy:writes=[lpair34_1]
    adcs x<l1_rolling_10>, x<l1_rolling_10_dag52>, x<l1_rhs_10>
    adc x<l1_rolling_11>, x<l1_rolling_11_dag53>, x<l1_rhs_11>
    stp x<l1_rolling_10>, x<l1_rolling_11>, [x1, #384] // @slothy:writes=[field_buffers]
    ldp x<l2_rolling_0_dag78>, x<l2_rolling_1_dag78>, [x1, #112] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_0_dag79>, x<l2_rhs_1_dag79>, [x2, #416] // @slothy:reads=[field_buffers]
    subs x<l2_rolling_0_dag80>, x<l2_rolling_0_dag78>, x<l2_rhs_0_dag79>
    sbcs x<l2_rolling_1_dag81>, x<l2_rolling_1_dag78>, x<l2_rhs_1_dag79>
    ldp x<l2_rolling_2_dag82>, x<l2_rolling_3_dag82>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_2_dag83>, x<l2_rhs_3_dag83>, [x2, #432] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_2_dag84>, x<l2_rolling_2_dag82>, x<l2_rhs_2_dag83>
    sbcs x<l2_rolling_3_dag85>, x<l2_rolling_3_dag82>, x<l2_rhs_3_dag83>
    ldp x<l2_rolling_4_dag86>, x<l2_rolling_5_dag86>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_4_dag87>, x<l2_rhs_5_dag87>, [x2, #448] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_4_dag88>, x<l2_rolling_4_dag86>, x<l2_rhs_4_dag87>
    sbcs x<l2_rolling_5_dag89>, x<l2_rolling_5_dag86>, x<l2_rhs_5_dag87>
    ldp x<l2_rolling_6_dag90>, x<l2_rolling_7_dag90>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_6_dag91>, x<l2_rhs_7_dag91>, [x2, #464] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_6_dag92>, x<l2_rolling_6_dag90>, x<l2_rhs_6_dag91>
    sbcs x<l2_rolling_7_dag93>, x<l2_rolling_7_dag90>, x<l2_rhs_7_dag91>
    ldp x<l2_rolling_8_dag94>, x<l2_rolling_9_dag94>, [x1, #176] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_8_dag95>, x<l2_rhs_9_dag95>, [x2, #480] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_8_dag96>, x<l2_rolling_8_dag94>, x<l2_rhs_8_dag95>
    sbcs x<l2_rolling_9_dag97>, x<l2_rolling_9_dag94>, x<l2_rhs_9_dag95>
    ldp x<l2_rolling_10_dag98>, x<l2_rolling_11_dag98>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<l2_rhs_10_dag99>, x<l2_rhs_11_dag99>, [x2, #496] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_10_dag100>, x<l2_rolling_10_dag98>, x<l2_rhs_10_dag99>
    sbc x<l2_rolling_11_dag101>, x<l2_rolling_11_dag98>, x<l2_rhs_11_dag99>
    ldp x<l2_rhs_0_dag102>, x<l2_rhs_1_dag102>, [x2, #176] // @slothy:reads=[field_buffers]
    adds x<l2_rolling_0_dag103>, x<l2_rolling_0_dag80>, x<l2_rhs_0_dag102>
    adcs x<l2_rolling_1_dag104>, x<l2_rolling_1_dag81>, x<l2_rhs_1_dag102>
    ldp x<l2_rhs_2_dag105>, x<l2_rhs_3_dag105>, [x2, #192] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_2_dag106>, x<l2_rolling_2_dag84>, x<l2_rhs_2_dag105>
    adcs x<l2_rolling_3_dag107>, x<l2_rolling_3_dag85>, x<l2_rhs_3_dag105>
    ldp x<l2_rhs_4_dag108>, x<l2_rhs_5_dag108>, [x2, #208] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_4_dag109>, x<l2_rolling_4_dag88>, x<l2_rhs_4_dag108>
    adcs x<l2_rolling_5_dag110>, x<l2_rolling_5_dag89>, x<l2_rhs_5_dag108>
    ldp x<l2_rhs_6_dag111>, x<l2_rhs_7_dag111>, [x2, #224] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_6_dag112>, x<l2_rolling_6_dag92>, x<l2_rhs_6_dag111>
    adcs x<l2_rolling_7_dag113>, x<l2_rolling_7_dag93>, x<l2_rhs_7_dag111>
    ldp x<l2_rhs_8_dag114>, x<l2_rhs_9_dag114>, [x2, #240] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_8_dag115>, x<l2_rolling_8_dag96>, x<l2_rhs_8_dag114>
    adcs x<l2_rolling_9_dag116>, x<l2_rolling_9_dag97>, x<l2_rhs_9_dag114>
    ldp x<l2_rhs_10_dag117>, x<l2_rhs_11_dag117>, [x2, #256] // @slothy:reads=[field_buffers]
    adcs x<l2_rolling_10_dag118>, x<l2_rolling_10_dag100>, x<l2_rhs_10_dag117>
    adc x<l2_rolling_11_dag119>, x<l2_rolling_11_dag101>, x<l2_rhs_11_dag117>
    ldp x<l2_rhs_0>, x<l2_rhs_1>, [x1, #400] // @slothy:reads=[field_buffers]
    subs x<l2_rolling_0>, x<l2_rolling_0_dag103>, x<l2_rhs_0>
    sbcs x<l2_rolling_1>, x<l2_rolling_1_dag104>, x<l2_rhs_1>
    stp x<l2_rolling_0>, x<l2_rolling_1>, [x0, #96] // @slothy:reads=[lpair0_2] @slothy:writes=[lpair0_3]
    ldp x<l2_rhs_2>, x<l2_rhs_3>, [x1, #416] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_2>, x<l2_rolling_2_dag106>, x<l2_rhs_2>
    sbcs x<l2_rolling_3>, x<l2_rolling_3_dag107>, x<l2_rhs_3>
    stp x<l2_rolling_2>, x<l2_rolling_3>, [x0, #112] // @slothy:reads=[lpair3_2] @slothy:writes=[lpair3_3]
    ldp x<l2_rhs_4>, x<l2_rhs_5>, [x1, #432] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_4>, x<l2_rolling_4_dag109>, x<l2_rhs_4>
    sbcs x<l2_rolling_5>, x<l2_rolling_5_dag110>, x<l2_rhs_5>
    stp x<l2_rolling_4>, x<l2_rolling_5>, [x0, #128] // @slothy:reads=[lpair6_2] @slothy:writes=[lpair6_3]
    ldp x<l2_rhs_6>, x<l2_rhs_7>, [x1, #448] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_6>, x<l2_rolling_6_dag112>, x<l2_rhs_6>
    sbcs x<l2_rolling_7>, x<l2_rolling_7_dag113>, x<l2_rhs_7>
    stp x<l2_rolling_6>, x<l2_rolling_7>, [x0, #144] // @slothy:reads=[lpair9_2] @slothy:writes=[lpair9_3]
    ldp x<l2_rhs_8>, x<l2_rhs_9>, [x1, #464] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_8>, x<l2_rolling_8_dag115>, x<l2_rhs_8>
    sbcs x<l2_rolling_9>, x<l2_rolling_9_dag116>, x<l2_rhs_9>
    stp x<l2_rolling_8>, x<l2_rolling_9>, [x0, #160] // @slothy:reads=[lpair12_2] @slothy:writes=[lpair12_3]
    ldp x<l2_rhs_10>, x<l2_rhs_11>, [x1, #480] // @slothy:reads=[field_buffers]
    sbcs x<l2_rolling_10>, x<l2_rolling_10_dag118>, x<l2_rhs_10>
    sbc x<l2_rolling_11>, x<l2_rolling_11_dag119>, x<l2_rhs_11>
    stp x<l2_rolling_10>, x<l2_rolling_11>, [x0, #176] // @slothy:reads=[lpair15_2] @slothy:writes=[lpair15_3]
    ldp x<l3_lin_a_0>, x<l3_lin_a_1>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_0>, x<l3_lin_b_1>, [x1, #16] // @slothy:reads=[field_buffers]
    adds x<l3_lin_c_0>, x<l3_lin_a_0>, x<l3_lin_b_0>
    adcs x<l3_lin_c_1>, x<l3_lin_a_1>, x<l3_lin_b_1>
    stp x<l3_lin_c_0>, x<l3_lin_c_1>, [x2, #320] // @slothy:reads=[lpair30_1] @slothy:writes=[lpair30_2]
    ldp x<l3_lin_a_2>, x<l3_lin_a_3>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_2>, x<l3_lin_b_3>, [x1, #32] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_2>, x<l3_lin_a_2>, x<l3_lin_b_2>
    adcs x<l3_lin_c_3>, x<l3_lin_a_3>, x<l3_lin_b_3>
    stp x<l3_lin_c_2>, x<l3_lin_c_3>, [x2, #336] // @slothy:reads=[lpair32_1] @slothy:writes=[lpair32_2]
    ldp x<l3_lin_a_4>, x<l3_lin_a_5>, [x2, #112] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_4>, x<l3_lin_b_5>, [x1, #48] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_4>, x<l3_lin_a_4>, x<l3_lin_b_4>
    adcs x<l3_lin_c_5>, x<l3_lin_a_5>, x<l3_lin_b_5>
    stp x<l3_lin_c_4>, x<l3_lin_c_5>, [x2, #352] // @slothy:reads=[lpair34_1] @slothy:writes=[lpair34_2]
    ldp x<l3_lin_a_6>, x<l3_lin_a_7>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_6>, x<l3_lin_b_7>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_6>, x<l3_lin_a_6>, x<l3_lin_b_6>
    adcs x<l3_lin_c_7>, x<l3_lin_a_7>, x<l3_lin_b_7>
    stp x<l3_lin_c_6>, x<l3_lin_c_7>, [x2, #368] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_8>, x<l3_lin_a_9>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_8>, x<l3_lin_b_9>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_8>, x<l3_lin_a_8>, x<l3_lin_b_8>
    adcs x<l3_lin_c_9>, x<l3_lin_a_9>, x<l3_lin_b_9>
    stp x<l3_lin_c_8>, x<l3_lin_c_9>, [x2, #384] // @slothy:writes=[field_buffers]
    ldp x<l3_lin_a_10>, x<l3_lin_a_11>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<l3_lin_b_10>, x<l3_lin_b_11>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<l3_lin_c_10>, x<l3_lin_a_10>, x<l3_lin_b_10>
    adc x<l3_lin_c_11>, x<l3_lin_a_11>, x<l3_lin_b_11>
    stp x<l3_lin_c_10>, x<l3_lin_c_11>, [x2, #400] // @slothy:writes=[field_buffers]
slothy_zone14_end:

    // n60 = redc(n50)
    add x0, x29, #0
    add x1, sp, #1440
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n61 = redc(n52)
    add x0, x29, #48
    add x1, sp, #1536
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n62 = redc(n53)
    add x0, x29, #96
    add x1, sp, #1008
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n63 = redc(n55)
    add x0, x29, #144
    add x1, sp, #816
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n64 = redc(n58)
    add x0, x29, #192
    add x1, sp, #1632
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n65 = redc(n59)
    add x0, x29, #240
    add x1, sp, #1344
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
    add sp, sp, #1728
    ret

.p2align 4
.Lleaf_rawmul:
slothy_zone15_begin:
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
slothy_zone15_end:
    ret

.p2align 4
.Lleaf_redc:
slothy_zone16_begin:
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
slothy_zone16_end:
    ret
.size febls12_m0xd201000000010000_fp6_montsqr, . - febls12_m0xd201000000010000_fp6_montsqr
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
.section .note.GNU-stack,"",%progbits
