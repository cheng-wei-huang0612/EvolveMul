// @id: gf_sat64_633t2p308m1_fp2_montmul__3
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_633t2p308m1_fp2_montmul__2
// @sat64-recipe: neon-cached-signed-gauss-block2
// @note: Use signed input differences directly in the Gauss products.
// @sat64-frame: 496
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_xp2a1_montmul
.type fe633t2p308m1_xp2a1_montmul, %function
fe633t2p308m1_xp2a1_montmul:
    sub sp, sp, #496

// Unpack all four operands before computing the signed Gauss products.
slothy_zone0_begin:
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x1, #32] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw2>, x<block_lo>
    ins v<operand_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    str q<operand1>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    str q<operand2>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x1, #40] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x1, #72] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw2>, x<block_lo>
    ins v<operand_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    str q<operand1>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    str q<operand2>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x2, #32] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw2>, x<block_lo>
    ins v<operand_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    str q<operand1>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    str q<operand2>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x2, #40] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x2, #56] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x2, #72] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw2>, x<block_lo>
    ins v<operand_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    str q<operand1>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    str q<operand2>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
slothy_zone0_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone1_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<ga1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<ga2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<gb0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<gb1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<gb2>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<extra0>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<extra1>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<extra2>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<gb0>.4s, v<gb0>.4s, v<extra0>.4s
    sub v<gb1>.4s, v<gb1>.4s, v<extra1>.4s
    sub v<gb2>.4s, v<gb2>.4s, v<extra2>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    smull v<gauss>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[0]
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
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[2]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[2]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[2]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
slothy_zone1_end:

// Carry the signed real product after adding the common Gauss term.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<ga1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<ga2>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<gb0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<gb1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<gb2>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<extra0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<extra1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<extra2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<ga0>.4s, v<ga0>.4s, v<extra0>.4s
    sub v<ga1>.4s, v<ga1>.4s, v<extra1>.4s
    sub v<ga2>.4s, v<ga2>.4s, v<extra2>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    mov x<carry>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    smull v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    smull v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #4
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone2_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone3_begin:
    movz x3, #633
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #32] // @slothy:writes=[scratch_word4]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_3>, x<high_3>, x4
    ldr x<high_4>, [sp, #72] // @slothy:reads=[scratch_word9]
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
    asr x3, x<high_4>, #63
    movz x4, #65535
    movk x4, #65535, lsl #16
    movk x4, #65535, lsl #32
    movk x4, #10127, lsl #48
    and x4, x4, x3
    adds x<high_0>, x<high_0>, x3
    adcs x<high_1>, x<high_1>, x3
    adcs x<high_2>, x<high_2>, x3
    adcs x<high_3>, x<high_3>, x3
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
    str x<high_0>, [sp, #80] // @slothy:writes=[scratch_word10]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [sp, #88] // @slothy:writes=[scratch_word11]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [sp, #96] // @slothy:writes=[scratch_word12]
    adc x<high_3>, x<high_3>, xzr
    str x<high_3>, [sp, #104] // @slothy:writes=[scratch_word13]
    str x<high_4>, [sp, #112] // @slothy:writes=[scratch_word14]
slothy_zone3_end:

// Carry the nonnegative imaginary Gauss product after adding the shared term.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<ga1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<ga2>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<gb0>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<gb1>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<gb2>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<extra0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<extra1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<extra2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<ga0>.4s, v<ga0>.4s, v<extra0>.4s
    add v<ga1>.4s, v<ga1>.4s, v<extra1>.4s
    add v<ga2>.4s, v<ga2>.4s, v<extra2>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<poly_zero>.16b, #4
    mov x<carry>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    smull v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    smull v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    smull2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #4
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone4_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone5_begin:
    movz x3, #633
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #32] // @slothy:writes=[scratch_word4]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_3>, x<high_3>, x4
    ldr x<high_4>, [sp, #72] // @slothy:reads=[scratch_word9]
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
slothy_zone5_end:

// Write the real coefficient after all input loads.
slothy_zone6_begin:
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
slothy_zone6_end:

    add sp, sp, #496
    ret
.size fe633t2p308m1_xp2a1_montmul, .-fe633t2p308m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
