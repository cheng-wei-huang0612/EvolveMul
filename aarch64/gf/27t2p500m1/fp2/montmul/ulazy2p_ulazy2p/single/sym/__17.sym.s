// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p__17
// @tags: fp2, montgomery, ulazy2p-ulazy2p, fmov-pack, align, fold-without-unit, paired-output, widen-common-505
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p__13
// @note: Use scalar widening products of radix-30 digits for the shared Montgomery term.

// x0 = out, x1 = a, x2 = b. Inputs and outputs use [0,2p). R = 2^512.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    movz x<control_word>, #0x100
    movk x<control_word>, #0x302, lsl #16
    movk x<control_word>, #0x504, lsl #32
    movk x<control_word>, #0x706, lsl #48
    fmov d<table_index>, x<control_word>
    movz x<control_word>, #0x807
    movk x<control_word>, #0xa09, lsl #16
    movk x<control_word>, #0xc0b, lsl #32
    movk x<control_word>, #0xe0d, lsl #48
    ins v<table_index>.d[1], x<control_word>
    mov x<low_shift>, #2
    dup v<pair_shifts>.2d, x<low_shift>
    mov x<high_shift>, #-2
    ins v<pair_shifts>.d[1], x<high_shift>
    mov x<odd_shift>, #0x200000000
    dup v<digit_shifts>.2d, x<odd_shift>
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xfffe
    movk x<top_digit>, #0x50f, lsl #16
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    shl v<double_mask>.4s, v<radix_mask>.4s, #1
    movi v<first_one>.16b, #0
    mov x<one>, #1
    ins v<first_one>.s[0], w<one>
    ldr q<window>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v24.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #15] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v26.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #30] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v28.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #45] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v30.4s, v<digits>.4s, #2
    ldr d20, [x1, #56] // @slothy:reads=[field_buffers]
    ushr v20.2d, v20.2d, #32
    ldp x<left_imag0>, x<left_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<left_imag2>, x<left_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<left_imag4>, x<left_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<left_imag6>, x<left_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr q<window>, [x1, #64] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v25.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #79] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v27.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #94] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v29.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #109] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v31.4s, v<digits>.4s, #2
    ldr d21, [x1, #120] // @slothy:reads=[field_buffers]
    ushr v21.2d, v21.2d, #32
    sub v<minus_raw0>.4s, v24.4s, v25.4s
    add v<minus_raw0>.4s, v<minus_raw0>.4s, v<double_mask>.4s
    add v<plus_raw0>.4s, v24.4s, v25.4s
    sub v<minus_raw0>.4s, v<minus_raw0>.4s, v<first_one>.4s
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_raw0>.16b, #12
    and v24.16b, v<minus_raw0>.16b, v<radix_mask>.16b
    usra v24.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_raw0>.16b, #12
    and v25.16b, v<plus_raw0>.16b, v<radix_mask>.16b
    usra v25.4s, v<incoming>.4s, #30
    zip1 v<paired_left0>.4s, v24.4s, v25.4s
    zip2 v<paired_left1>.4s, v24.4s, v25.4s
    sub v<minus_raw1>.4s, v26.4s, v27.4s
    add v<minus_raw1>.4s, v<minus_raw1>.4s, v<double_mask>.4s
    add v<plus_raw1>.4s, v26.4s, v27.4s
    ext v<incoming>.16b, v<minus_raw0>.16b, v<minus_raw1>.16b, #12
    and v26.16b, v<minus_raw1>.16b, v<radix_mask>.16b
    usra v26.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<plus_raw0>.16b, v<plus_raw1>.16b, #12
    and v27.16b, v<plus_raw1>.16b, v<radix_mask>.16b
    usra v27.4s, v<incoming>.4s, #30
    zip1 v<paired_left2>.4s, v26.4s, v27.4s
    zip2 v<paired_left3>.4s, v26.4s, v27.4s
    sub v<minus_raw0>.4s, v28.4s, v29.4s
    add v<minus_raw0>.4s, v<minus_raw0>.4s, v<double_mask>.4s
    add v<plus_raw0>.4s, v28.4s, v29.4s
    ext v<incoming>.16b, v<minus_raw1>.16b, v<minus_raw0>.16b, #12
    and v28.16b, v<minus_raw0>.16b, v<radix_mask>.16b
    usra v28.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<plus_raw1>.16b, v<plus_raw0>.16b, #12
    and v29.16b, v<plus_raw0>.16b, v<radix_mask>.16b
    usra v29.4s, v<incoming>.4s, #30
    zip1 v<paired_left4>.4s, v28.4s, v29.4s
    zip2 v<paired_left5>.4s, v28.4s, v29.4s
    sub v<minus_raw1>.4s, v30.4s, v31.4s
    add v<minus_raw1>.4s, v<minus_raw1>.4s, v<double_mask>.4s
    add v<plus_raw1>.4s, v30.4s, v31.4s
    ext v<incoming>.16b, v<minus_raw0>.16b, v<minus_raw1>.16b, #12
    and v30.16b, v<minus_raw1>.16b, v<radix_mask>.16b
    usra v30.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<plus_raw0>.16b, v<plus_raw1>.16b, #12
    and v31.16b, v<plus_raw1>.16b, v<radix_mask>.16b
    usra v31.4s, v<incoming>.4s, #30
    zip1 v<paired_left6>.4s, v30.4s, v31.4s
    zip2 v<paired_left7>.4s, v30.4s, v31.4s
    sub v<minus_raw0>.4s, v20.4s, v21.4s
    add v<minus_raw0>.4s, v<minus_raw0>.4s, v<short_bias>.4s
    add v<plus_raw0>.4s, v20.4s, v21.4s
    ext v<incoming>.16b, v<minus_raw1>.16b, v<minus_raw0>.16b, #12
    and v20.16b, v<minus_raw0>.16b, v<radix_mask>.16b
    usra v20.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<plus_raw1>.16b, v<plus_raw0>.16b, #12
    and v21.16b, v<plus_raw0>.16b, v<radix_mask>.16b
    usra v21.4s, v<incoming>.4s, #30
    zip1 v<paired_left8>.4s, v20.4s, v21.4s
    ldp x<right_real0>, x<right_real1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_real2>, x<right_real3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_real4>, x<right_real5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<right_real6>, x<right_real7>, [x2, #48] // @slothy:reads=[field_buffers]
    subs x<right_real0>, x<right_real0>, #2
    sbcs x<right_real1>, x<right_real1>, xzr
    sbcs x<right_real2>, x<right_real2>, xzr
    sbcs x<right_real3>, x<right_real3>, xzr
    sbcs x<right_real4>, x<right_real4>, xzr
    sbcs x<right_real5>, x<right_real5>, xzr
    sbcs x<right_real6>, x<right_real6>, xzr
    sbc x<right_real7>, x<right_real7>, xzr
    mov x<lift>, #0x360000000000000
    add x<right_real7>, x<right_real7>, x<lift>
    ldr q<window>, [x2, #0] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v24.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #15] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v26.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #30] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v28.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #45] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v30.4s, v<digits>.4s, #2
    ldr d20, [x2, #56] // @slothy:reads=[field_buffers]
    ushr v20.2d, v20.2d, #32
    ldp x<imag_right0>, x<imag_right1>, [x2, #64] // @slothy:reads=[field_buffers]
    subs x<right_real0>, x<right_real0>, x<imag_right0>
    sbcs x<right_real1>, x<right_real1>, x<imag_right1>
    ldp x<imag_right0>, x<imag_right1>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<right_real2>, x<right_real2>, x<imag_right0>
    sbcs x<right_real3>, x<right_real3>, x<imag_right1>
    ldp x<imag_right0>, x<imag_right1>, [x2, #96] // @slothy:reads=[field_buffers]
    sbcs x<right_real4>, x<right_real4>, x<imag_right0>
    sbcs x<right_real5>, x<right_real5>, x<imag_right1>
    ldp x<imag_right0>, x<imag_right1>, [x2, #112] // @slothy:reads=[field_buffers]
    sbcs x<right_real6>, x<right_real6>, x<imag_right0>
    sbc x<right_real7>, x<right_real7>, x<imag_right1>
    ldr q<window>, [x2, #64] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v25.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #79] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v27.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #94] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v29.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #109] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v<table_index>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<pair_shifts>.2d
    ushl v<digits>.4s, v<pairs>.4s, v<digit_shifts>.4s
    ushr v31.4s, v<digits>.4s, #2
    ldr d21, [x2, #120] // @slothy:reads=[field_buffers]
    ushr v21.2d, v21.2d, #32
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #2
    and x<packed_a0>, x<left_imag0>, #0x3fffffff
    ubfx x<top_digit>, x<left_imag0>, #30, #30
    orr x<packed_a0>, x<packed_a0>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag1>, x<left_imag0>, #60
    and x<packed_a1>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a1>, x<packed_a1>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag2>, x<left_imag1>, #56
    and x<packed_a2>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a2>, x<packed_a2>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag3>, x<left_imag2>, #52
    and x<packed_a3>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a3>, x<packed_a3>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag4>, x<left_imag3>, #48
    and x<packed_a4>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a4>, x<packed_a4>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag5>, x<left_imag4>, #44
    and x<packed_a5>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a5>, x<packed_a5>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag6>, x<left_imag5>, #40
    and x<packed_a6>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a6>, x<packed_a6>, x<top_digit>, lsl #32
    extr x<native_slice>, x<left_imag7>, x<left_imag6>, #36
    and x<packed_a7>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a7>, x<packed_a7>, x<top_digit>, lsl #32
    lsr x<native_slice>, x<left_imag7>, #32
    and x<packed_a8>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_a8>, x<packed_a8>, x<top_digit>, lsl #32
    and x<packed_b0>, x<right_real0>, #0x3fffffff
    ubfx x<top_digit>, x<right_real0>, #30, #30
    orr x<packed_b0>, x<packed_b0>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real1>, x<right_real0>, #60
    and x<packed_b1>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b1>, x<packed_b1>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real2>, x<right_real1>, #56
    and x<packed_b2>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b2>, x<packed_b2>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real3>, x<right_real2>, #52
    and x<packed_b3>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b3>, x<packed_b3>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real4>, x<right_real3>, #48
    and x<packed_b4>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b4>, x<packed_b4>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real5>, x<right_real4>, #44
    and x<packed_b5>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b5>, x<packed_b5>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real6>, x<right_real5>, #40
    and x<packed_b6>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b6>, x<packed_b6>, x<top_digit>, lsl #32
    extr x<native_slice>, x<right_real7>, x<right_real6>, #36
    and x<packed_b7>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b7>, x<packed_b7>, x<top_digit>, lsl #32
    lsr x<native_slice>, x<right_real7>, #32
    and x<packed_b8>, x<native_slice>, #0x3fffffff
    ubfx x<top_digit>, x<native_slice>, #30, #30
    orr x<packed_b8>, x<packed_b8>, x<top_digit>, lsl #32
    smull x<shared_even>, w<packed_a0>, w<packed_b0>
    lsr x<a_odd>, x<packed_a0>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left0>.2s, v24.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v16.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a1>, w<packed_b0>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v24.4s
    umlal v<even>.2d, v<paired_left0>.2s, v25.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v17.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a2>, w<packed_b0>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v24.4s
    umlal v<even>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v25.4s
    umlal v<even>.2d, v<paired_left0>.2s, v26.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v18.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a3>, w<packed_b0>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v24.4s
    umlal v<even>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v25.4s
    umlal v<even>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v26.4s
    umlal v<even>.2d, v<paired_left0>.2s, v27.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v19.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a4>, w<packed_b0>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v24.4s
    umlal v<even>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v25.4s
    umlal v<even>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v26.4s
    umlal v<even>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v27.4s
    umlal v<even>.2d, v<paired_left0>.2s, v28.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v20.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a5>, w<packed_b0>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v24.4s
    umlal v<even>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v25.4s
    umlal v<even>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v26.4s
    umlal v<even>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v27.4s
    umlal v<even>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v28.4s
    umlal v<even>.2d, v<paired_left0>.2s, v29.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v21.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a6>, w<packed_b0>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v24.4s
    umlal v<even>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v25.4s
    umlal v<even>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v26.4s
    umlal v<even>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v27.4s
    umlal v<even>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v28.4s
    umlal v<even>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v29.4s
    umlal v<even>.2d, v<paired_left0>.2s, v30.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v22.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a7>, w<packed_b0>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a7>, #32
    smull x<shared_odd>, w<a_odd>, w<packed_b0>
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a0>, w<b_odd>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v24.4s
    umlal v<even>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v25.4s
    umlal v<even>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v26.4s
    umlal v<even>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v27.4s
    umlal v<even>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v28.4s
    umlal v<even>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v29.4s
    umlal v<even>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v30.4s
    umlal v<even>.2d, v<paired_left0>.2s, v31.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v23.16b, v<even>.16b, v<digit_mask>.16b
    smull x<shared_even>, w<packed_a8>, w<packed_b0>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b0>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b1>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a0>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a0>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b0>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b1>, x<shared_odd>
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a1>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a0>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v24.4s
    umlal v<even>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v25.4s
    umlal v<even>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v26.4s
    umlal v<even>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v27.4s
    umlal v<even>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v28.4s
    umlal v<even>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v29.4s
    umlal v<even>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v30.4s
    umlal v<even>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v31.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    mov x<scale>, #0x1b00000
    dup v<scale>.4s, w<scale>
    umlal v<even>.2d, v16.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    and x<lower>, x<scalar_chunk>, #0x3fffffff
    dup v<low_digit>.2d, x<lower>
    add v<even>.2d, v<even>.2d, v<low_digit>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v16.4s, v<scale>.4s
    usra v<odd>.2d, v<shared_bits>.2d, #30
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
    smull x<shared_even>, w<packed_a8>, w<packed_b1>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b1>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b2>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a1>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a1>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b1>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b2>, x<shared_odd>
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a2>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a1>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v25.4s
    umlal v<even>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v26.4s
    umlal v<even>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v27.4s
    umlal v<even>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v28.4s
    umlal v<even>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v29.4s
    umlal v<even>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v30.4s
    umlal v<even>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v31.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v17.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v17.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v16.2d, v<even>.2d, #28
    ushr v17.2d, v<even>.2d, #36
    smull x<shared_even>, w<packed_a8>, w<packed_b2>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b2>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b3>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a2>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a2>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b2>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b3>, x<shared_odd>
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a3>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a2>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v26.4s
    umlal v<even>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v27.4s
    umlal v<even>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v28.4s
    umlal v<even>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v29.4s
    umlal v<even>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v30.4s
    umlal v<even>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v31.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v18.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v18.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v17.2d, v<even>.2d, #24
    ushr v18.2d, v<even>.2d, #40
    smull x<shared_even>, w<packed_a8>, w<packed_b3>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b3>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b4>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a3>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a3>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b3>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b4>, x<shared_odd>
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a4>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a3>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v27.4s
    umlal v<even>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v28.4s
    umlal v<even>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v29.4s
    umlal v<even>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v30.4s
    umlal v<even>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v31.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v19.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v19.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v18.2d, v<even>.2d, #20
    ushr v19.2d, v<even>.2d, #44
    smull x<shared_even>, w<packed_a8>, w<packed_b4>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b4>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b5>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a4>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a4>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b4>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b5>, x<shared_odd>
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a5>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a4>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v28.4s
    umlal v<even>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v29.4s
    umlal v<even>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v30.4s
    umlal v<even>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v31.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v20.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v20.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v19.2d, v<even>.2d, #16
    ushr v20.2d, v<even>.2d, #48
    smull x<shared_even>, w<packed_a8>, w<packed_b5>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b5>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b6>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a5>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a5>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b5>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b6>, x<shared_odd>
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a6>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a5>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    umlal v<even>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    umlal v<even>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v21.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v20.2d, v<even>.2d, #12
    ushr v21.2d, v<even>.2d, #52
    smull x<shared_even>, w<packed_a8>, w<packed_b6>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b6>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b7>, x<shared_even>
    lsr x<a_odd>, x<packed_a6>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a6>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b6>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b7>, x<shared_odd>
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_odd>, w<packed_a7>, w<b_odd>, x<shared_odd>
    lsr x<a_odd>, x<packed_a6>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    umlal v<even>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v22.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v21.2d, v<even>.2d, #8
    ushr v22.2d, v<even>.2d, #56
    smull x<shared_even>, w<packed_a8>, w<packed_b7>
    lsr x<a_odd>, x<packed_a7>, #32
    lsr x<b_odd>, x<packed_b7>, #32
    smaddl x<shared_even>, w<a_odd>, w<b_odd>, x<shared_even>
    smaddl x<shared_even>, w<packed_a7>, w<packed_b8>, x<shared_even>
    lsr x<b_odd>, x<packed_b7>, #32
    smull x<shared_odd>, w<packed_a8>, w<b_odd>
    lsr x<a_odd>, x<packed_a7>, #32
    smaddl x<shared_odd>, w<a_odd>, w<packed_b8>, x<shared_odd>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    add x<shared_odd>, x<shared_odd>, x<shared_even>, lsr #30
    lsr x<shared_carry>, x<shared_odd>, #30
    and x<shared_even>, x<shared_even>, #0x3fffffff
    and x<shared_odd>, x<shared_odd>, #0x3fffffff
    orr x<scalar_chunk>, x<shared_even>, x<shared_odd>, lsl #30
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v23.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v22.2d, v<even>.2d, #4
    smull x<shared_even>, w<packed_a8>, w<packed_b8>
    add x<shared_even>, x<shared_even>, x<shared_carry>
    mov x<scalar_chunk>, x<shared_even>
    dup v<shared_bits>.2d, x<scalar_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    orr v23.16b, v<even>.16b, v<even>.16b
slothy_zone0_end:

slothy_zone1_begin:
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    zip1 v<store_first>.2d, v16.2d, v17.2d
    zip1 v<store_second>.2d, v18.2d, v19.2d
    stp q<store_first>, q<store_second>, [x0, #0] // @slothy:writes=[field_buffers]
    zip2 v<store_first>.2d, v16.2d, v17.2d
    zip2 v<store_second>.2d, v18.2d, v19.2d
    stp q<store_first>, q<store_second>, [x0, #64] // @slothy:writes=[field_buffers]
    zip1 v<store_first>.2d, v20.2d, v21.2d
    zip1 v<store_second>.2d, v22.2d, v23.2d
    stp q<store_first>, q<store_second>, [x0, #32] // @slothy:writes=[field_buffers]
    zip2 v<store_first>.2d, v20.2d, v21.2d
    zip2 v<store_second>.2d, v22.2d, v23.2d
    stp q<store_first>, q<store_second>, [x0, #96] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
