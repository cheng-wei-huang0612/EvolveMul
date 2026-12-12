// @id: gf_sat64_593t2p474m1_fp2_montmul__10
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp2_montmul__9
// @sat64-recipe: neon-stream-seeded-shared-tail-gauss-digits29-factor-shifts-fuse-gauss-preparation-both-pair-windows-shared-compact-tail2-block2
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 928
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montmul
.type fe593t2p474m1_xp2a1_montmul, %function
fe593t2p474m1_xp2a1_montmul:
    sub sp, sp, #928
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Prepare live operands and compute uncarried coefficients of a1 times b0 minus b1.
slothy_zone0_begin:
    movi v<digit_pair_shift0>.16b, #0
    mov x<digit_pair_odd_shift>, #-2
    ins v<digit_pair_shift0>.d[1], x<digit_pair_odd_shift>
    movi v<digit_pair_shift4>.16b, #252
    mov x<digit_pair_odd_shift>, #-6
    ins v<digit_pair_shift4>.d[1], x<digit_pair_odd_shift>
    mvni v<prepared_a0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #36] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #50] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a03>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<prepared_a04>, [x1, #56] // @slothy:reads=[field_buffers]
    ushr v<prepared_a04>.2d, v<prepared_a04>.2d, #16
    mvni v<prepared_a1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #71] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #78] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #85] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #93] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #100] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #107] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #114] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<prepared_a14>, [x1, #120] // @slothy:reads=[field_buffers]
    ushr v<prepared_a14>.2d, v<prepared_a14>.2d, #16
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    mvni v<prepared_b0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #7] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #21] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #36] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #50] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b03>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<prepared_b04>, [x2, #56] // @slothy:reads=[field_buffers]
    ushr v<prepared_b04>.2d, v<prepared_b04>.2d, #16
    mvni v<prepared_b1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #71] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #78] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #85] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #93] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #100] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift0>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #107] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #114] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushl v<digits>.2d, v<digits>.2d, v<digit_pair_shift4>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<prepared_b14>, [x2, #120] // @slothy:reads=[field_buffers]
    ushr v<prepared_b14>.2d, v<prepared_b14>.2d, #16
    str q<prepared_b00>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<prepared_b10>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    sub v<prepared_delta0>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_b01>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<prepared_b11>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    sub v<prepared_delta1>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_b02>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<prepared_b12>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    sub v<prepared_delta2>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_b03>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<prepared_b13>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    sub v<prepared_delta3>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_b04>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<prepared_b14>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    sub v<prepared_delta4>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    movi v<poly_zero>.16b, #0
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<prepared_a10>.16b, #12
    ext v<gauss_shift0>.16b, v<prepared_a10>.16b, v<prepared_a11>.16b, #4
    ext v<gauss_shift1>.16b, v<prepared_a11>.16b, v<prepared_a12>.16b, #4
    ext v<gauss_shift2>.16b, v<prepared_a12>.16b, v<prepared_a13>.16b, #4
    ext v<gauss_shift3>.16b, v<prepared_a13>.16b, v<prepared_a14>.16b, #4
    smull v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[1]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[3]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[1]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[3]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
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
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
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
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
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
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[1]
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
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta3>.s[3]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[3]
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
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta4>.s[0]
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
slothy_zone0_end:

// Carry and reduce the signed real product within one region.
slothy_zone1_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<ga1>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<ga2>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<ga3>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<ga4>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<gb0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<gb1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<gb2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<gb3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<gb4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    movz x<fold_scalar_factor>, #17408
    movk x<fold_scalar_factor>, #9, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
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
    str x<fold_chunk>, [sp, #864] // @slothy:writes=[scratch_word108]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #872] // @slothy:writes=[scratch_word109]
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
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
    str x<fold_chunk>, [sp, #880] // @slothy:writes=[scratch_word110]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #888] // @slothy:writes=[scratch_word111]
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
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
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    str x<fold_chunk>, [sp, #896] // @slothy:writes=[scratch_word112]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #904] // @slothy:writes=[scratch_word113]
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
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
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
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
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #912] // @slothy:writes=[scratch_word114]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #920] // @slothy:writes=[scratch_word115]
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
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
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #864] // @slothy:reads=[scratch_word108]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #872] // @slothy:reads=[scratch_word109]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #10, #54
    lsr x<fold_word1>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #880] // @slothy:reads=[scratch_word110]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #4, #58
    ldr d<fold_lower_digits>, [sp, #888] // @slothy:reads=[scratch_word111]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #62, #2
    lsr x<fold_word2>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #896] // @slothy:reads=[scratch_word112]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #56, #8
    lsr x<fold_word3>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #904] // @slothy:reads=[scratch_word113]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #50, #14
    lsr x<fold_word4>, x<fold_chunk>, #14
    ldr q<blocked_coeff0>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #912] // @slothy:reads=[scratch_word114]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #44, #20
    lsr x<fold_word5>, x<fold_chunk>, #20
    ldr d<fold_lower_digits>, [sp, #920] // @slothy:reads=[scratch_word115]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #38, #26
    lsr x<fold_word6>, x<fold_chunk>, #26
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word6>, x<fold_even>, #32, #32
    asr x<fold_word7>, x<fold_even>, #32
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #3
    add x<quotient_step2>, x<last_multiplier>, x<quotient_step1>, lsl #2
    add x<correction_lo>, x<last_multiplier>, x<quotient_step2>, lsl #4
    asr x<correction_hi>, x<correction_lo>, #22
    adds x<fold_word6>, x<fold_word6>, x<correction_lo>, lsl #42
    adc x<fold_word7>, x<fold_word7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<fold_word7>, asr #63
    lsr x3, x<fold_word7>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbc x<fold_word7>, x<fold_word7>, x4
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone1_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<ga1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<ga2>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<ga3>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<ga4>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<gb0>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<gb1>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<gb2>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<gb3>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb4>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    movz x<fold_scalar_factor>, #17408
    movk x<fold_scalar_factor>, #9, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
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
    str x<fold_chunk>, [sp, #864] // @slothy:writes=[scratch_word108]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #872] // @slothy:writes=[scratch_word109]
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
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
    str x<fold_chunk>, [sp, #880] // @slothy:writes=[scratch_word110]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #888] // @slothy:writes=[scratch_word111]
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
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
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    str x<fold_chunk>, [sp, #896] // @slothy:writes=[scratch_word112]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #904] // @slothy:writes=[scratch_word113]
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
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
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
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
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #912] // @slothy:writes=[scratch_word114]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #920] // @slothy:writes=[scratch_word115]
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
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
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #864] // @slothy:reads=[scratch_word108]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #872] // @slothy:reads=[scratch_word109]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #10, #54
    lsr x<fold_word1>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #880] // @slothy:reads=[scratch_word110]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #4, #58
    ldr d<fold_lower_digits>, [sp, #888] // @slothy:reads=[scratch_word111]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #62, #2
    lsr x<fold_word2>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #896] // @slothy:reads=[scratch_word112]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #56, #8
    lsr x<fold_word3>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #904] // @slothy:reads=[scratch_word113]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #50, #14
    lsr x<fold_word4>, x<fold_chunk>, #14
    ldr q<blocked_coeff0>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb4>.s[0]
    ldr q<blocked_coeff1>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    ldr d<fold_lower_digits>, [sp, #912] // @slothy:reads=[scratch_word114]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #44, #20
    lsr x<fold_word5>, x<fold_chunk>, #20
    ldr d<fold_lower_digits>, [sp, #920] // @slothy:reads=[scratch_word115]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #38, #26
    lsr x<fold_word6>, x<fold_chunk>, #26
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word6>, x<fold_even>, #32, #32
    lsr x<fold_word7>, x<fold_even>, #32
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #3
    add x<quotient_step2>, x<last_multiplier>, x<quotient_step1>, lsl #2
    add x<correction_lo>, x<last_multiplier>, x<quotient_step2>, lsl #4
    asr x<correction_hi>, x<correction_lo>, #22
    adds x<fold_word6>, x<fold_word6>, x<correction_lo>, lsl #42
    adc x<fold_word7>, x<fold_word7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<fold_word7>, asr #63
    lsr x3, x<fold_word7>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #80] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #96] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbc x<fold_word7>, x<fold_word7>, x4
    stp x<fold_word6>, x<fold_word7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #928
    ret
.size fe593t2p474m1_xp2a1_montmul, .-fe593t2p474m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
