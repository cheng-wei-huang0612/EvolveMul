// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__22
// @tags: fp2, montgomery, ulazy2p-ucano, fmov-pack, align, tile2, rotate, constants, compact, rows
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__21
// @note: Align adjacent 30-bit digits at bit two of their 32-bit lanes before a uniform shift. Multiply each rotated pair into two independent odd columns before advancing to the next right pair. Reuse right-digit rotations between odd columns in otherwise idle coefficient registers. Load the byte index, lane shifts and Gauss constants from one aligned read-only cache line. Read each top digit as a scalar S load, share the initial zero lane and encode the two masks directly. Accumulate the low and high halves of native row products on separate carry chains and forward each final word.

// x0 = out, x1 = a, x2 = b. Eight little-endian words per coefficient. Inputs are in [0,2p), outputs in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    adrp x3, .Lmont_controls505
    add x3, x3, :lo12:.Lmont_controls505
    ldp q16, q17, [x3]
    ldp q18, q19, [x3, #32]
slothy_zone0_begin:
    mvni v<radix_mask>.4s, #192, lsl #24
    shl v<double_mask>.4s, v<radix_mask>.4s, #1
    movi v<first_one>.16b, #0
    mov x<one>, #1
    ins v<first_one>.s[0], w<one>
    ldr q<window>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v24.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #15] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v26.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #30] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v28.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #45] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v30.4s, v<digits>.4s, #2
    ldr s20, [x1, #60] // @slothy:reads=[field_buffers]
    ldr q<window>, [x1, #64] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v25.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #79] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v27.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #94] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v29.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #109] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v31.4s, v<digits>.4s, #2
    ldr s21, [x1, #124] // @slothy:reads=[field_buffers]
    sub v<minus_raw0>.4s, v24.4s, v25.4s
    add v<minus_raw0>.4s, v<minus_raw0>.4s, v<double_mask>.4s
    add v<plus_raw0>.4s, v24.4s, v25.4s
    sub v<minus_raw0>.4s, v<minus_raw0>.4s, v<first_one>.4s
    ext v<incoming>.16b, v<first_one>.16b, v<minus_raw0>.16b, #12
    and v24.16b, v<minus_raw0>.16b, v<radix_mask>.16b
    usra v24.4s, v<incoming>.4s, #30
    ext v<incoming>.16b, v<first_one>.16b, v<plus_raw0>.16b, #12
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
    add v<minus_raw0>.4s, v<minus_raw0>.4s, v19.4s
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
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v24.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #15] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v26.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #30] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v28.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #45] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v30.4s, v<digits>.4s, #2
    ldr s20, [x2, #60] // @slothy:reads=[field_buffers]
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
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v25.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #79] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v27.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #94] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v29.4s, v<digits>.4s, #2
    ldr q<window>, [x2, #109] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v16.16b
    ushl v<pairs>.2d, v<pairs>.2d, v17.2d
    ushl v<digits>.4s, v<pairs>.4s, v18.4s
    ushr v31.4s, v<digits>.4s, #2
    ldr s21, [x2, #124] // @slothy:reads=[field_buffers]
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
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr x<row_factor>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<row_word0>, x<row_factor>, x<right_real0>
    and x<shared_chunk>, x<row_word0>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left0>.2s, v24.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v22.16b, v24.16b, v24.16b, #8
    umull2 v<odd_col0>.2d, v<paired_left0>.4s, v22.4s
    umlal v<odd_col0>.2d, v<paired_left0>.2s, v22.2s
    umull2 v<odd_col1>.2d, v<paired_left1>.4s, v22.4s
    umlal v<odd_col1>.2d, v<paired_left1>.2s, v22.2s
    ext v23.16b, v25.16b, v25.16b, #8
    umlal2 v<odd_col1>.2d, v<paired_left0>.4s, v23.4s
    umlal v<odd_col1>.2d, v<paired_left0>.2s, v23.2s
    usra v<odd_col0>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col0>.4s
    and v16.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_word1>, x<row_factor>, x<right_real1>
    mul x<row_word2>, x<row_factor>, x<right_real2>
    mul x<row_word3>, x<row_factor>, x<right_real3>
    mul x<row_word4>, x<row_factor>, x<right_real4>
    mul x<row_word5>, x<row_factor>, x<right_real5>
    mul x<row_word6>, x<row_factor>, x<right_real6>
    mul x<row_word7>, x<row_factor>, x<right_real7>
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word8>, x<row_term>, xzr
    ldr x<row_factor>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word1>, x<row_word1>, x<row_term>
    extr x<shared_chunk>, x<row_word1>, x<row_word0>, #60
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v24.4s
    umlal v<even>.2d, v<paired_left0>.2s, v25.2s
    usra v<even>.2d, v<odd_col0>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<odd_col1>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col1>.4s
    and v17.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word2>, x<row_word2>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word3>, x<row_word3>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word4>, x<row_word4>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word5>, x<row_word5>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word6>, x<row_word6>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    adc x<row_word0>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word0>, x<row_term>, x<row_word0>
    ldr x<row_factor>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word2>, x<row_word2>, x<row_term>
    extr x<shared_chunk>, x<row_word2>, x<row_word1>, #56
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v24.4s
    umlal v<even>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v25.4s
    umlal v<even>.2d, v<paired_left0>.2s, v26.2s
    usra v<even>.2d, v<odd_col1>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umull2 v<odd_col2>.2d, v<paired_left2>.4s, v22.4s
    umlal v<odd_col2>.2d, v<paired_left2>.2s, v22.2s
    umull2 v<odd_col3>.2d, v<paired_left3>.4s, v22.4s
    umlal v<odd_col3>.2d, v<paired_left3>.2s, v22.2s
    umlal2 v<odd_col2>.2d, v<paired_left1>.4s, v23.4s
    umlal v<odd_col2>.2d, v<paired_left1>.2s, v23.2s
    umlal2 v<odd_col3>.2d, v<paired_left2>.4s, v23.4s
    umlal v<odd_col3>.2d, v<paired_left2>.2s, v23.2s
    ext v20.16b, v26.16b, v26.16b, #8
    umlal2 v<odd_col2>.2d, v<paired_left0>.4s, v20.4s
    umlal v<odd_col2>.2d, v<paired_left0>.2s, v20.2s
    umlal2 v<odd_col3>.2d, v<paired_left1>.4s, v20.4s
    umlal v<odd_col3>.2d, v<paired_left1>.2s, v20.2s
    ext v21.16b, v27.16b, v27.16b, #8
    umlal2 v<odd_col3>.2d, v<paired_left0>.4s, v21.4s
    umlal v<odd_col3>.2d, v<paired_left0>.2s, v21.2s
    usra v<odd_col2>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col2>.4s
    and v18.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word3>, x<row_word3>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word4>, x<row_word4>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word5>, x<row_word5>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word6>, x<row_word6>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    adc x<row_word1>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word1>, x<row_term>, x<row_word1>
    ldr x<row_factor>, [x1, #88] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word3>, x<row_word3>, x<row_term>
    extr x<shared_chunk>, x<row_word3>, x<row_word2>, #52
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v24.4s
    umlal v<even>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v25.4s
    umlal v<even>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v26.4s
    umlal v<even>.2d, v<paired_left0>.2s, v27.2s
    usra v<even>.2d, v<odd_col2>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<odd_col3>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col3>.4s
    and v19.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word4>, x<row_word4>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word5>, x<row_word5>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word6>, x<row_word6>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word1>, x<row_word1>, x<row_term>
    adc x<row_word2>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word2>, x<row_term>, x<row_word2>
    ldr x<row_factor>, [x1, #96] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word4>, x<row_word4>, x<row_term>
    extr x<shared_chunk>, x<row_word4>, x<row_word3>, #48
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v24.4s
    umlal v<even>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v25.4s
    umlal v<even>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v26.4s
    umlal v<even>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v27.4s
    umlal v<even>.2d, v<paired_left0>.2s, v28.2s
    usra v<even>.2d, v<odd_col3>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umull2 v<odd_col4>.2d, v<paired_left4>.4s, v22.4s
    umlal v<odd_col4>.2d, v<paired_left4>.2s, v22.2s
    umull2 v<odd_col5>.2d, v<paired_left5>.4s, v22.4s
    umlal v<odd_col5>.2d, v<paired_left5>.2s, v22.2s
    umlal2 v<odd_col4>.2d, v<paired_left3>.4s, v23.4s
    umlal v<odd_col4>.2d, v<paired_left3>.2s, v23.2s
    umlal2 v<odd_col5>.2d, v<paired_left4>.4s, v23.4s
    umlal v<odd_col5>.2d, v<paired_left4>.2s, v23.2s
    umlal2 v<odd_col4>.2d, v<paired_left2>.4s, v20.4s
    umlal v<odd_col4>.2d, v<paired_left2>.2s, v20.2s
    umlal2 v<odd_col5>.2d, v<paired_left3>.4s, v20.4s
    umlal v<odd_col5>.2d, v<paired_left3>.2s, v20.2s
    umlal2 v<odd_col4>.2d, v<paired_left1>.4s, v21.4s
    umlal v<odd_col4>.2d, v<paired_left1>.2s, v21.2s
    umlal2 v<odd_col5>.2d, v<paired_left2>.4s, v21.4s
    umlal v<odd_col5>.2d, v<paired_left2>.2s, v21.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd_col4>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd_col4>.2d, v<paired_left0>.2s, v<rotated>.2s
    umlal2 v<odd_col5>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd_col5>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd_col5>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd_col5>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd_col4>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col4>.4s
    and v20.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word5>, x<row_word5>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word6>, x<row_word6>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word1>, x<row_word1>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word2>, x<row_word2>, x<row_term>
    adc x<row_word3>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word3>, x<row_term>, x<row_word3>
    ldr x<row_factor>, [x1, #104] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word5>, x<row_word5>, x<row_term>
    extr x<shared_chunk>, x<row_word5>, x<row_word4>, #44
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col4>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<odd_col5>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col5>.4s
    and v21.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word6>, x<row_word6>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word1>, x<row_word1>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word2>, x<row_word2>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word3>, x<row_word3>, x<row_term>
    adc x<row_word4>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word6>, x<row_term>, x<row_word6>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word4>, x<row_term>, x<row_word4>
    ldr x<row_factor>, [x1, #112] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word6>, x<row_word6>, x<row_term>
    extr x<shared_chunk>, x<row_word6>, x<row_word5>, #40
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col5>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umull2 v<odd_col6>.2d, v<paired_left6>.4s, v22.4s
    umlal v<odd_col6>.2d, v<paired_left6>.2s, v22.2s
    umull2 v<odd_col7>.2d, v<paired_left7>.4s, v22.4s
    umlal v<odd_col7>.2d, v<paired_left7>.2s, v22.2s
    umlal2 v<odd_col6>.2d, v<paired_left5>.4s, v23.4s
    umlal v<odd_col6>.2d, v<paired_left5>.2s, v23.2s
    umlal2 v<odd_col7>.2d, v<paired_left6>.4s, v23.4s
    umlal v<odd_col7>.2d, v<paired_left6>.2s, v23.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd_col6>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd_col6>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<odd_col7>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd_col6>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd_col6>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<odd_col7>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd_col6>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd_col6>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<odd_col7>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd_col6>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd_col6>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<odd_col7>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd_col6>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd_col6>.2d, v<paired_left0>.2s, v<rotated>.2s
    umlal2 v<odd_col7>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd_col7>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd_col7>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd_col6>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col6>.4s
    and v22.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word7>, x<row_word7>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word1>, x<row_word1>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word2>, x<row_word2>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word3>, x<row_word3>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word4>, x<row_word4>, x<row_term>
    adc x<row_word5>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word7>, x<row_term>, x<row_word7>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word5>, x<row_term>, x<row_word5>
    ldr x<row_factor>, [x1, #120] // @slothy:reads=[field_buffers]
    mul x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word7>, x<row_word7>, x<row_term>
    extr x<shared_chunk>, x<row_word7>, x<row_word6>, #36
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col6>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<odd_col7>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd_col7>.4s
    and v23.16b, v<even>.16b, v<digit_mask>.16b
    mul x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word8>, x<row_word8>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word0>, x<row_word0>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word1>, x<row_word1>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word2>, x<row_word2>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word3>, x<row_word3>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word4>, x<row_word4>, x<row_term>
    mul x<row_term>, x<row_factor>, x<right_real7>
    adcs x<row_word5>, x<row_word5>, x<row_term>
    adc x<row_word6>, xzr, xzr
    umulh x<row_term>, x<row_factor>, x<right_real0>
    adds x<row_word8>, x<row_term>, x<row_word8>
    umulh x<row_term>, x<row_factor>, x<right_real1>
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umulh x<row_term>, x<row_factor>, x<right_real2>
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umulh x<row_term>, x<row_factor>, x<right_real3>
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umulh x<row_term>, x<row_factor>, x<right_real4>
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umulh x<row_term>, x<row_factor>, x<right_real5>
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umulh x<row_term>, x<row_factor>, x<right_real6>
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umulh x<row_term>, x<row_factor>, x<right_real7>
    adc x<row_word6>, x<row_term>, x<row_word6>
    extr x<shared_chunk>, x<row_word8>, x<row_word7>, #32
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    mov x<unit>, #0x100000000
    add x<biased_part>, x<shared_chunk>, x<unit>
    dup v<shared_bits>.2d, x<biased_part>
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
    usra v<even>.2d, v<odd_col7>.2d, #30
    and x<lower>, x<biased_part>, #0x3fffffff
    dup v<low_digit>.2d, x<lower>
    add v<even>.2d, v<even>.2d, v<low_digit>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<odd_col8>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left7>.2s, v<rotated>.2s
    umull v<odd_col9>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd_col8>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<odd_col9>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd_col9>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd_col8>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd_col9>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd_col8>.2d, v16.4s, v<scale>.4s
    usra v<odd_col8>.2d, v<shared_bits>.2d, #30
    usra v<odd_col8>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col8>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
    extr x<shared_chunk>, x<row_word0>, x<row_word8>, #28
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col8>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umlal2 v<odd_col9>.2d, v17.4s, v<scale>.4s
    usra v<odd_col9>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col9>.2d, #30
    sli v16.2d, v<even>.2d, #28
    ushr v17.2d, v<even>.2d, #36
    extr x<shared_chunk>, x<row_word1>, x<row_word0>, #24
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col9>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<odd_col10>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd_col10>.2d, v<paired_left7>.2s, v<rotated>.2s
    umull v<odd_col11>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd_col10>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<odd_col11>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd_col11>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd_col10>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<odd_col11>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd_col11>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd_col10>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<odd_col11>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd_col11>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v25.16b, v31.16b, v31.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left3>.4s, v25.4s
    umlal v<odd_col10>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<odd_col11>.2d, v<paired_left4>.4s, v25.4s
    umlal v<odd_col11>.2d, v<paired_left4>.2s, v25.2s
    ext v26.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd_col10>.2d, v<paired_left2>.4s, v26.4s
    umlal2 v<odd_col11>.2d, v<paired_left3>.4s, v26.4s
    umlal2 v<odd_col10>.2d, v18.4s, v<scale>.4s
    usra v<odd_col10>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col10>.2d, #30
    sli v17.2d, v<even>.2d, #24
    ushr v18.2d, v<even>.2d, #40
    extr x<shared_chunk>, x<row_word2>, x<row_word1>, #20
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col10>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umlal2 v<odd_col11>.2d, v19.4s, v<scale>.4s
    usra v<odd_col11>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col11>.2d, #30
    sli v18.2d, v<even>.2d, #20
    ushr v19.2d, v<even>.2d, #44
    extr x<shared_chunk>, x<row_word3>, x<row_word2>, #16
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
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
    usra v<even>.2d, v<odd_col11>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<odd_col12>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd_col12>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd_col12>.2d, v<paired_left7>.2s, v<rotated>.2s
    umull v<odd_col13>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v28.16b, v30.16b, v30.16b, #8
    umlal2 v<odd_col12>.2d, v<paired_left6>.4s, v28.4s
    umlal v<odd_col12>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<odd_col13>.2d, v<paired_left7>.4s, v28.4s
    umlal v<odd_col13>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<odd_col12>.2d, v<paired_left5>.4s, v25.4s
    umlal v<odd_col12>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<odd_col13>.2d, v<paired_left6>.4s, v25.4s
    umlal v<odd_col13>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<odd_col12>.2d, v<paired_left4>.4s, v26.4s
    umlal2 v<odd_col13>.2d, v<paired_left5>.4s, v26.4s
    umlal2 v<odd_col12>.2d, v20.4s, v<scale>.4s
    usra v<odd_col12>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col12>.2d, #30
    sli v19.2d, v<even>.2d, #16
    ushr v20.2d, v<even>.2d, #48
    extr x<shared_chunk>, x<row_word4>, x<row_word3>, #12
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    umlal v<even>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    umlal v<even>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    usra v<even>.2d, v<odd_col12>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umlal2 v<odd_col13>.2d, v21.4s, v<scale>.4s
    usra v<odd_col13>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col13>.2d, #30
    sli v20.2d, v<even>.2d, #12
    ushr v21.2d, v<even>.2d, #52
    extr x<shared_chunk>, x<row_word5>, x<row_word4>, #8
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    umlal v<even>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    usra v<even>.2d, v<odd_col13>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umull v<odd_col14>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<odd_col14>.2d, v<paired_left7>.4s, v25.4s
    umlal v<odd_col14>.2d, v<paired_left7>.2s, v25.2s
    umull v<odd_col15>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<odd_col14>.2d, v<paired_left6>.4s, v26.4s
    umlal2 v<odd_col15>.2d, v<paired_left7>.4s, v26.4s
    umlal2 v<odd_col14>.2d, v22.4s, v<scale>.4s
    usra v<odd_col14>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col14>.2d, #30
    sli v21.2d, v<even>.2d, #8
    ushr v22.2d, v<even>.2d, #56
    lsr x<shared_chunk>, x<row_word5>, #4
    dup v<shared_bits>.2d, x<shared_chunk>
    umull v<even>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    usra v<even>.2d, v<odd_col14>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    umlal2 v<odd_col15>.2d, v23.4s, v<scale>.4s
    usra v<odd_col15>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd_col15>.2d, #30
    sli v22.2d, v<even>.2d, #4
    dup v<shared_bits>.2d, x<row_word6>
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd_col15>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    orr v23.16b, v<even>.16b, v<even>.16b
slothy_zone0_end:

slothy_zone1_begin:
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    umov x<canonical0>, v16.d[0]
    umov x<canonical1>, v17.d[0]
    umov x<canonical2>, v18.d[0]
    umov x<canonical3>, v19.d[0]
    umov x<canonical4>, v20.d[0]
    umov x<canonical5>, v21.d[0]
    umov x<canonical6>, v22.d[0]
    umov x<canonical7>, v23.d[0]
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<canonical7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<canonical0>, x<canonical0>, xzr
    sbcs x<canonical1>, x<canonical1>, xzr
    sbcs x<canonical2>, x<canonical2>, xzr
    sbcs x<canonical3>, x<canonical3>, xzr
    sbcs x<canonical4>, x<canonical4>, xzr
    sbcs x<canonical5>, x<canonical5>, xzr
    sbcs x<canonical6>, x<canonical6>, xzr
    sbc x<canonical7>, x<canonical7>, xzr
    sub x<canonical7>, x<canonical7>, x<top_correction>
    stp x<canonical0>, x<canonical1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<canonical2>, x<canonical3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<canonical4>, x<canonical5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<canonical6>, x<canonical7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<canonical0>, v16.d[1]
    umov x<canonical1>, v17.d[1]
    umov x<canonical2>, v18.d[1]
    umov x<canonical3>, v19.d[1]
    umov x<canonical4>, v20.d[1]
    umov x<canonical5>, v21.d[1]
    umov x<canonical6>, v22.d[1]
    umov x<canonical7>, v23.d[1]
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<canonical7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<canonical0>, x<canonical0>, xzr
    sbcs x<canonical1>, x<canonical1>, xzr
    sbcs x<canonical2>, x<canonical2>, xzr
    sbcs x<canonical3>, x<canonical3>, xzr
    sbcs x<canonical4>, x<canonical4>, xzr
    sbcs x<canonical5>, x<canonical5>, xzr
    sbcs x<canonical6>, x<canonical6>, xzr
    sbc x<canonical7>, x<canonical7>, xzr
    sub x<canonical7>, x<canonical7>, x<top_correction>
    stp x<canonical0>, x<canonical1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<canonical2>, x<canonical3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<canonical4>, x<canonical5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<canonical6>, x<canonical7>, [x0, #112] // @slothy:writes=[field_buffers]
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
.size fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits

.section .rodata
.p2align 6
.Lmont_controls505:
.quad 0x0706050403020100, 0x0e0d0c0b0a090807
.quad 0x0000000000000002, 0xfffffffffffffffe
.quad 0x0000000200000000, 0x0000000200000000
.quad 0x00000000050ffffe, 0x0000000000000000
