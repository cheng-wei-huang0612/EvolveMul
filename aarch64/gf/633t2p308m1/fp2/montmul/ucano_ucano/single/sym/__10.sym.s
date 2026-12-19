// @id: gf_sat64_633t2p308m1_fp2_montmul__10
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_633t2p308m1_fp2_montmul__9
// @sat64-recipe: neon-seeded-shared-tail-packed-fold-gauss-fuse-gauss-preparation-right-fold-saved-vectors0-pair-windows-tail-pair-windows-compact-tail3
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 512
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_xp2a1_montmul
.type fe633t2p308m1_xp2a1_montmul, %function
fe633t2p308m1_xp2a1_montmul:
    sub sp, sp, #512

// Save the left imaginary coefficient and both signed left combinations.
slothy_zone0_begin:
    mvni v<prepared_a0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_tail_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_tail_high>, [x1, #32] // @slothy:reads=[field_buffers]
    ushr v<digit_tail_high>.2d, v<digit_tail_high>.2d, #34
    zip1 v<digits>.2d, v<digit_tail_low>.2d, v<digit_tail_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    mvni v<prepared_a1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #47] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #54] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #61] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_tail_low>, [x1, #69] // @slothy:reads=[field_buffers]
    ldr d<digit_tail_high>, [x1, #72] // @slothy:reads=[field_buffers]
    ushr v<digit_tail_high>.2d, v<digit_tail_high>.2d, #34
    zip1 v<digits>.2d, v<digit_tail_low>.2d, v<digit_tail_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    str q<prepared_a10>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    str q<prepared_a11>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    str q<prepared_a12>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
slothy_zone0_end:

// Prepare live operands and compute uncarried coefficients of a1 times b0 minus b1.
slothy_zone1_begin:
    mvni v<prepared_b0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_tail_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_tail_high>, [x2, #32] // @slothy:reads=[field_buffers]
    ushr v<digit_tail_high>.2d, v<digit_tail_high>.2d, #34
    zip1 v<digits>.2d, v<digit_tail_low>.2d, v<digit_tail_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    mvni v<prepared_b1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #40] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #47] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #54] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #61] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_tail_low>, [x2, #69] // @slothy:reads=[field_buffers]
    ldr d<digit_tail_high>, [x2, #72] // @slothy:reads=[field_buffers]
    ushr v<digit_tail_high>.2d, v<digit_tail_high>.2d, #34
    zip1 v<digits>.2d, v<digit_tail_low>.2d, v<digit_tail_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    str q<prepared_b00>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    str q<prepared_b10>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<prepared_delta0>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_b01>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    str q<prepared_b11>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<prepared_delta1>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_b02>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    str q<prepared_b12>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    sub v<prepared_delta2>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ldr q<ga1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<ga2>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<ga0>.2s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[1]
    str q<gauss>, [sp, #0] // @slothy:writes=[scratch_word0,scratch_word1]
    smull2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[3]
    str q<gauss>, [sp, #16] // @slothy:writes=[scratch_word2,scratch_word3]
    smull v<gauss>.2d, v<ga1>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[1]
    str q<gauss>, [sp, #32] // @slothy:writes=[scratch_word4,scratch_word5]
    smull2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[3]
    str q<gauss>, [sp, #48] // @slothy:writes=[scratch_word6,scratch_word7]
    smull v<gauss>.2d, v<ga2>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta2>.s[1]
    str q<gauss>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull2 v<gauss>.2d, v<ga2>.4s, v<prepared_delta2>.s[2]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
slothy_zone1_end:

// Carry and reduce the signed real product within one region.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldr q<ga1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ldr q<ga2>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<gb0>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<gb1>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<gb2>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #2532, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ldr q<gauss>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #464] // @slothy:writes=[scratch_word58]
    ldr q<gauss>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #472] // @slothy:writes=[scratch_word59]
    ldr q<gauss>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #480] // @slothy:writes=[scratch_word60]
    ldr q<gauss>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #488] // @slothy:writes=[scratch_word61]
    ldr q<gauss>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #496] // @slothy:writes=[scratch_word62]
    ldr q<gauss>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #464] // @slothy:reads=[scratch_word58]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x1
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #34
    lsr x<fold_word0>, x<fold_chunk>, #30
    ldr q<gauss>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #472] // @slothy:reads=[scratch_word59]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #28, #36
    lsr x<fold_word1>, x<fold_chunk>, #36
    ldr q<gauss>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #480] // @slothy:reads=[scratch_word60]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #22, #42
    lsr x<fold_word2>, x<fold_chunk>, #42
    ldr q<gauss>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #488] // @slothy:reads=[scratch_word61]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #16, #48
    lsr x<fold_word3>, x<fold_chunk>, #48
    ldr q<gauss>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #496] // @slothy:reads=[scratch_word62]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #10, #54
    lsr x<fold_word4>, x<fold_chunk>, #54
    ldr q<gauss>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word4>, x<fold_even>, #4, #60
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #34
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    add x<fold_word4>, x<fold_word4>, x<correction_lo>, lsl #4
    movz x4, #55408, lsl #48
    and x4, x4, x<fold_word4>, asr #63
    lsr x3, x<fold_word4>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    str x<fold_word0>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word1>, x<fold_word1>, xzr
    str x<fold_word1>, [x0, #8] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    str x<fold_word2>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word3>, x<fold_word3>, xzr
    str x<fold_word3>, [x0, #24] // @slothy:writes=[field_buffers]
    sbc x<fold_word4>, x<fold_word4>, x4
    str x<fold_word4>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ldr q<ga1>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ldr q<ga2>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ldr q<gb0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<gb1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<gb2>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #2532, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ldr q<gauss>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #464] // @slothy:writes=[scratch_word58]
    ldr q<gauss>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #472] // @slothy:writes=[scratch_word59]
    ldr q<gauss>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #480] // @slothy:writes=[scratch_word60]
    ldr q<gauss>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #488] // @slothy:writes=[scratch_word61]
    ldr q<gauss>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #496] // @slothy:writes=[scratch_word62]
    ldr q<gauss>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #464] // @slothy:reads=[scratch_word58]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x1
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #34
    lsr x<fold_word0>, x<fold_chunk>, #30
    ldr q<gauss>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #472] // @slothy:reads=[scratch_word59]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #28, #36
    lsr x<fold_word1>, x<fold_chunk>, #36
    ldr q<gauss>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #480] // @slothy:reads=[scratch_word60]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #22, #42
    lsr x<fold_word2>, x<fold_chunk>, #42
    ldr q<gauss>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #488] // @slothy:reads=[scratch_word61]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #16, #48
    lsr x<fold_word3>, x<fold_chunk>, #48
    ldr q<gauss>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    ldr d<fold_lower_digits>, [sp, #496] // @slothy:reads=[scratch_word62]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #10, #54
    lsr x<fold_word4>, x<fold_chunk>, #54
    ldr q<gauss>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word4>, x<fold_even>, #4, #60
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #34
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    add x<fold_word4>, x<fold_word4>, x<correction_lo>, lsl #4
    movz x4, #55408, lsl #48
    and x4, x4, x<fold_word4>, asr #63
    lsr x3, x<fold_word4>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    str x<fold_word0>, [x0, #40] // @slothy:writes=[field_buffers]
    sbcs x<fold_word1>, x<fold_word1>, xzr
    str x<fold_word1>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    str x<fold_word2>, [x0, #56] // @slothy:writes=[field_buffers]
    sbcs x<fold_word3>, x<fold_word3>, xzr
    str x<fold_word3>, [x0, #64] // @slothy:writes=[field_buffers]
    sbc x<fold_word4>, x<fold_word4>, x4
    str x<fold_word4>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    add sp, sp, #512
    ret
.size fe633t2p308m1_xp2a1_montmul, .-fe633t2p308m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
