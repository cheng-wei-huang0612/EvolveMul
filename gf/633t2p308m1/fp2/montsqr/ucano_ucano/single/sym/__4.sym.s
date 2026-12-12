// @id: gf_sat64_633t2p308m1_fp2_montsqr__4
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_633t2p308m1_fp2_montsqr__3
// @sat64-recipe: neon-paired-input-squares
// @note: Keep both input squares live until their sum and difference are formed.
// @sat64-frame: 464
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_xp2a1_montsqr
.type fe633t2p308m1_xp2a1_montsqr, %function
fe633t2p308m1_xp2a1_montsqr:
    sub sp, sp, #464
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Unpack both coefficients once for the three square convolutions.
slothy_zone0_begin:
    movi v<cached_a0_mask>.16b, #255
    ushr v<cached_a0_mask>.4s, v<cached_a0_mask>.4s, #3
    ldr q<cached_a0_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<cached_a0_raw0>.16b, v<cached_a0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<cached_a0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a00>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr q<cached_a0_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a0_raw0>.16b, v<cached_a0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a01>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr x<block_lo>, [x1, #32] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<cached_a0_raw2>, x<block_lo>
    ins v<cached_a0_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<cached_a0_raw1>.16b, v<cached_a0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a02>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    movi v<cached_a1_mask>.16b, #255
    ushr v<cached_a1_mask>.4s, v<cached_a1_mask>.4s, #3
    ldr q<cached_a1_raw0>, [x1, #40] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<cached_a1_raw0>.16b, v<cached_a1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<cached_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a10>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr q<cached_a1_raw1>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a1_raw0>.16b, v<cached_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a11>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr x<block_lo>, [x1, #72] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<cached_a1_raw2>, x<block_lo>
    ins v<cached_a1_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<cached_a1_raw1>.16b, v<cached_a1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a12>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    str q<cached_a00>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    str q<cached_a10>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    add v<cached_sum>.4s, v<cached_a00>.4s, v<cached_a10>.4s
    str q<cached_sum>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    str q<cached_a01>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    str q<cached_a11>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    add v<cached_sum>.4s, v<cached_a01>.4s, v<cached_a11>.4s
    str q<cached_sum>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    str q<cached_a02>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    str q<cached_a12>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    add v<cached_sum>.4s, v<cached_a02>.4s, v<cached_a12>.4s
    str q<cached_sum>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
slothy_zone0_end:

// Carry the signed difference of the two input squares.
slothy_zone1_begin:
    ldr q<real_neon_left0>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<real_neon_left1>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<real_neon_left2>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    shl v<real_neon_right0>.4s, v<real_neon_left0>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<real_neon_first>.16b, v<neon_zero>.16b, v<real_neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ldr q<imag_neon_left0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<imag_neon_left1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<imag_neon_left2>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    shl v<imag_neon_right0>.4s, v<imag_neon_left0>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<imag_neon_first>.16b, v<neon_zero>.16b, v<imag_neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<real_neon_left0>.4s, v<diag_shift>.4s
    umull v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left0>.s[0]
    ushl v<diagonal>.4s, v<imag_neon_left0>.4s, v<diag_shift>.4s
    umull v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left0>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umull2 v<real_neon_sum0>.2d, v<real_neon_left0>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left0>.16b, v<real_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left0>.s[1]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left0>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left0>.16b, v<imag_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left0>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    umull v<real_neon_sum0>.2d, v<real_neon_left1>.2s, v<real_neon_right0>.s[0]
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left0>.s[2]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left1>.2s, v<imag_neon_right0>.s[0]
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left0>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    umull2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left1>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left0>.16b, v<real_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left0>.s[3]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left1>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left0>.16b, v<imag_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left0>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    umull v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<real_neon_right0>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left1>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left1>.s[0]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<imag_neon_right0>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left1>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left1>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[3]
    shl v<right_tail>.4s, v<real_neon_left1>.4s, #1
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left1>.s[1]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left1>.4s, #1
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left1>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #30
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    shl v<right_tail>.4s, v<real_neon_left1>.4s, #1
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<right_tail>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left1>.s[2]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left1>.4s, #1
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<right_tail>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left1>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    shl v<right_tail>.4s, v<real_neon_left1>.4s, #1
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<right_tail>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<right_tail>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<right_tail>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left1>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left1>.4s, #1
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<right_tail>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<right_tail>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<right_tail>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left1>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #42
    shl v<right_tail>.4s, v<real_neon_left1>.4s, #1
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<right_tail>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left2>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left2>.s[0]
    shl v<right_tail>.4s, v<imag_neon_left1>.4s, #1
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<right_tail>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left2>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left2>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
    shl v<right_tail>.4s, v<real_neon_left2>.4s, #1
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left2>.s[1]
    shl v<right_tail>.4s, v<imag_neon_left2>.4s, #1
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left2>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<real_difference>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #54
    ushl v<diagonal>.4s, v<real_neon_left2>.4s, v<diag_shift>.4s
    umull2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left2>.s[2]
    ushl v<diagonal>.4s, v<imag_neon_left2>.4s, v<diag_shift>.4s
    umull2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left2>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<real_difference>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<real_difference>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #4
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone1_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone2_begin:
    movz x3, #633
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #96] // @slothy:reads=[scratch_word12]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #96] // @slothy:writes=[scratch_word12]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_3>, x<high_3>, x4
    ldr x<high_4>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<high_4>, x<high_4>, xzr
    umov x4, v<high_pair0>.d[0]
    adds x<high_0>, x<high_0>, x4
    umov x4, v<high_pair0>.d[1]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<high_pair1>.d[0]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<high_pair1>.d[1]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<high_pair2>.d[0]
    adc x<high_4>, x<high_4>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    adds x3, x3, #1
    adc x4, x<high_4>, xzr
    movz x<modulus_top>, #10128, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_4>, #63
    orr x4, x4, x3
    msub x<high_4>, x4, x<modulus_top>, x<high_4>
    adds x<high_0>, x<high_0>, x4
    str x<high_0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, x3
    str x<high_1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, x3
    str x<high_2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, x3
    str x<high_3>, [x0, #24] // @slothy:writes=[field_buffers]
    adc x<high_4>, x<high_4>, x3
    str x<high_4>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone3_begin:
    ldr q<neon_left0>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<neon_left1>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<neon_left2>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    shl v<right_tail>.4s, v<neon_left1>.4s, #1
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #30
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    shl v<right_tail>.4s, v<neon_left1>.4s, #1
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<right_tail>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    shl v<right_tail>.4s, v<neon_left1>.4s, #1
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<right_tail>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<right_tail>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<right_tail>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #42
    shl v<right_tail>.4s, v<neon_left1>.4s, #1
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<right_tail>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
    shl v<right_tail>.4s, v<neon_left2>.4s, #1
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #54
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #4
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone3_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone4_begin:
    movz x3, #633
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #96] // @slothy:reads=[scratch_word12]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #96] // @slothy:writes=[scratch_word12]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_3>, x<high_3>, x4
    ldr x<high_4>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<high_4>, x<high_4>, xzr
    umov x4, v<high_pair0>.d[0]
    adds x<high_0>, x<high_0>, x4
    umov x4, v<high_pair0>.d[1]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<high_pair1>.d[0]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<high_pair1>.d[1]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<high_pair2>.d[0]
    adc x<high_4>, x<high_4>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    adds x3, x3, #1
    adc x4, x<high_4>, xzr
    movz x3, #10128, lsl #48
    subs x4, x4, x3
    csel x<high_4>, x4, x<high_4>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #56] // @slothy:writes=[field_buffers]
    adc x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<high_4>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #464
    ret
.size fe633t2p308m1_xp2a1_montsqr, .-fe633t2p308m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
