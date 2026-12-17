// @id: gf_sat64_117t2p374m1_fp2_montmul__11
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montmul__10
// @parent-recipe: neon-stream-seeded-shared-tail-gauss-digits29-reverse-terms-right-tail2-factor-shifts-fuse-gauss-preparation-both-pair-windows-compact-tail2-block2
// @transform: T752/dup/333.341.365.373.405.413.631.639.663.671.703.711
// @transform: reuse/0
// @note: Eliminate 3 shared subexpressions. Forward 12 complete fold values directly from producer to consumer without intermediate stack traffic. Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 608
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montmul
.type fe117t2p374m1_xp2a1_montmul, %function
fe117t2p374m1_xp2a1_montmul:
    sub sp, sp, #608
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Prepare live operands and compute uncarried coefficients of a1 times b0 minus b1.
slothy_zone0_begin:
    mvni v<hold_view0>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x1, #40] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #28, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #57
    bfi x<packed_tail>, x<packed_tail_second>, #32, #5
    movi v<prepared_a03>.16b, #0
    ins v<prepared_a03>.d[0], x<packed_tail>
    ldr d<digit_pair_low>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #55] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #69] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #77] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #84] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x1, #88] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #28, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #57
    bfi x<packed_tail>, x<packed_tail_second>, #32, #5
    movi v<prepared_a13>.16b, #0
    ins v<prepared_a13>.d[0], x<packed_tail>
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    ldr d<digit_pair_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x2, #40] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #28, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #57
    bfi x<packed_tail>, x<packed_tail_second>, #32, #5
    movi v<prepared_b03>.16b, #0
    ins v<prepared_b03>.d[0], x<packed_tail>
    ldr d<digit_pair_low>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #55] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x2, #62] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #69] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x2, #77] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #84] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x2, #88] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #28, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #57
    bfi x<packed_tail>, x<packed_tail_second>, #32, #5
    movi v<prepared_b13>.16b, #0
    ins v<prepared_b13>.d[0], x<packed_tail>
    str q<prepared_b00>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    str q<prepared_b10>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    sub v<prepared_delta0>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_b01>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    str q<prepared_b11>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    sub v<prepared_delta1>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_b02>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    str q<prepared_b12>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    sub v<prepared_delta2>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_b03>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    str q<prepared_b13>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    sub v<prepared_delta3>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    movi v<poly_zero>.16b, #0
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<prepared_a10>.16b, #12
    ext v<gauss_shift0>.16b, v<prepared_a10>.16b, v<prepared_a11>.16b, #4
    ext v<gauss_shift1>.16b, v<prepared_a11>.16b, v<prepared_a12>.16b, #4
    ext v<gauss_shift2>.16b, v<prepared_a12>.16b, v<prepared_a13>.16b, #4
    ext v<gauss_shift3>.16b, v<prepared_a13>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[1]
    str q<gauss>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    smull2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[3]
    str q<gauss>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    smull v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[1]
    str q<gauss>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    smull2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[3]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta2>.s[1]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta2>.s[3]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
slothy_zone0_end:

// Carry and reduce the signed real product within one region.
slothy_zone1_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<ga1>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<ga2>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<ga3>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<gb0>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<gb1>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<gb2>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<gb3>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #54272, lsl #16
    movk x<fold_scalar_factor>, #1, lsl #32
    movz x<fold_unshifted_factor>, #117
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    ldr q<blocked_coeff0>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_333>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_341>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_365>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_373>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_405>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_413>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_333>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #28
    lsr x<fold_word0>, x<fold_chunk>, #36
    umull v<fold_scaled>.2d, v<kept_digits_341>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #22, #42
    lsr x<fold_word1>, x<fold_chunk>, #42
    ldr q<blocked_coeff0>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_365>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #16, #48
    lsr x<fold_word2>, x<fold_chunk>, #48
    umull v<fold_scaled>.2d, v<kept_digits_373>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #10, #54
    lsr x<fold_word3>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_405>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #4, #58
    umull v<fold_scaled>.2d, v<kept_digits_413>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #62, #2
    lsr x<fold_word4>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #56, #8
    lsr x<fold_word5>, x<fold_chunk>, #8
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #50, #14
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #28
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #1
    add x<quotient_step2>, x<last_multiplier>, x<quotient_step1>, lsl #2
    add x<correction_lo>, x<quotient_step2>, x<quotient_step2>, lsl #3
    add x<fold_word5>, x<fold_word5>, x<correction_lo>, lsl #18
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbc x<fold_word5>, x<fold_word5>, x4
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<ga1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<ga2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<ga3>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<gb0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<gb1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<gb2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<gb3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #54272, lsl #16
    movk x<fold_scalar_factor>, #1, lsl #32
    movz x<fold_unshifted_factor>, #117
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    ldr q<blocked_coeff0>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_631>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_639>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_663>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_671>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_703>.2d, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    dup v<kept_digits_711>.2d, x<fold_chunk>
    ldr q<blocked_coeff0>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_631>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #28
    lsr x<fold_word0>, x<fold_chunk>, #36
    umull v<fold_scaled>.2d, v<kept_digits_639>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #22, #42
    lsr x<fold_word1>, x<fold_chunk>, #42
    ldr q<blocked_coeff0>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_663>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #16, #48
    lsr x<fold_word2>, x<fold_chunk>, #48
    umull v<fold_scaled>.2d, v<kept_digits_671>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #10, #54
    lsr x<fold_word3>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    umull v<fold_scaled>.2d, v<kept_digits_703>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #4, #58
    umull v<fold_scaled>.2d, v<kept_digits_711>.2s, v<fold_factor>.2s
    shl v<fold_scaled>.2d, v<fold_scaled>.2d, #26
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<fold_scaled>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #62, #2
    lsr x<fold_word4>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    ldr q<blocked_coeff1>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #56, #8
    lsr x<fold_word5>, x<fold_chunk>, #8
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #50, #14
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #28
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #1
    add x<quotient_step2>, x<last_multiplier>, x<quotient_step1>, lsl #2
    add x<correction_lo>, x<quotient_step2>, x<quotient_step2>, lsl #3
    add x<fold_word5>, x<fold_word5>, x<correction_lo>, lsl #18
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbc x<fold_word5>, x<fold_word5>, x4
    stp x<fold_word4>, x<fold_word5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #608
    ret
.size fe117t2p374m1_xp2a1_montmul, .-fe117t2p374m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
