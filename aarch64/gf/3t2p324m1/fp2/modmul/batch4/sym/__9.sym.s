// @id: gf_fp2_4x_3t2p324m1_xp2a1_modmul__9
// @tags: fp2, batch, canonical, neon, fmov-pack, slot-pairs
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_modmul__0
// @note: Convolve two independent slots per NEON register and retire both coefficients in a two-iteration loop.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul4
.type fe3t2p324m1_xp2a1_mul4, %function
fe3t2p324m1_xp2a1_mul4:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    str x30, [sp, #144]
    mov x30, #2
.Lfp2_mul4_loop:
slothy_zone0_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #3
    movi v<zero>.16b, #0

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v20.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v21.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v22.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v23.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v24.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v25.4s, v<job0_2>.4s, v<job1_2>.4s

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #96] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #128] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v26.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v27.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v28.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v29.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v30.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v<b_pair5>.4s, v<job0_2>.4s, v<job1_2>.4s

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #176] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v14.4s, v<job0_0>.4s, v<job1_0>.4s
    sub v14.4s, v<zero>.4s, v14.4s
    zip2 v15.4s, v<job0_0>.4s, v<job1_0>.4s
    sub v15.4s, v<zero>.4s, v15.4s
    zip1 v16.4s, v<job0_1>.4s, v<job1_1>.4s
    sub v16.4s, v<zero>.4s, v16.4s
    zip2 v17.4s, v<job0_1>.4s, v<job1_1>.4s
    sub v17.4s, v<zero>.4s, v17.4s
    zip1 v18.4s, v<job0_2>.4s, v<job1_2>.4s
    sub v18.4s, v<zero>.4s, v18.4s
    zip2 v19.4s, v<job0_2>.4s, v<job1_2>.4s
    sub v19.4s, v<zero>.4s, v19.4s

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #144] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #176] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v<v_pair0>.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v<v_pair1>.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v<v_pair2>.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v<v_pair3>.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v<v_pair4>.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v<v_pair5>.4s, v<job0_2>.4s, v<job1_2>.4s
    smull v<column>.2d, v20.2s, v26.2s
    smlal v<column>.2d, v14.2s, v<v_pair0>.2s
    sshr v<signed_carry>.2d, v<column>.2d, #29
    orr v<packed_word>.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #29
    smull v<column>.2d, v21.2s, v26.2s
    smlal2 v<column>.2d, v20.4s, v26.4s
    smlal v<column>.2d, v20.2s, v27.2s
    smlal v<column>.2d, v15.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair0>.4s
    smlal v<column>.2d, v14.2s, v<v_pair1>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #58
    umov x<job0_word0>, v<packed_word>.d[0]
    umov x<job1_word0>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #6
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #23
    smull v<column>.2d, v22.2s, v26.2s
    smlal2 v<column>.2d, v21.4s, v26.4s
    smlal v<column>.2d, v21.2s, v27.2s
    smlal2 v<column>.2d, v20.4s, v27.4s
    smlal v<column>.2d, v20.2s, v28.2s
    smlal v<column>.2d, v16.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair0>.4s
    smlal v<column>.2d, v15.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair1>.4s
    smlal v<column>.2d, v14.2s, v<v_pair2>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #52
    umov x<job0_word1>, v<packed_word>.d[0]
    umov x<job1_word1>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #12
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #17
    smull v<column>.2d, v23.2s, v26.2s
    smlal2 v<column>.2d, v22.4s, v26.4s
    smlal v<column>.2d, v22.2s, v27.2s
    smlal2 v<column>.2d, v21.4s, v27.4s
    smlal v<column>.2d, v21.2s, v28.2s
    smlal2 v<column>.2d, v20.4s, v28.4s
    smlal v<column>.2d, v20.2s, v29.2s
    smlal v<column>.2d, v17.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair0>.4s
    smlal v<column>.2d, v16.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair1>.4s
    smlal v<column>.2d, v15.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair2>.4s
    smlal v<column>.2d, v14.2s, v<v_pair3>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #46
    umov x<job0_word2>, v<packed_word>.d[0]
    umov x<job1_word2>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #18
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #11
    smull v<column>.2d, v24.2s, v26.2s
    smlal2 v<column>.2d, v23.4s, v26.4s
    smlal v<column>.2d, v23.2s, v27.2s
    smlal2 v<column>.2d, v22.4s, v27.4s
    smlal v<column>.2d, v22.2s, v28.2s
    smlal2 v<column>.2d, v21.4s, v28.4s
    smlal v<column>.2d, v21.2s, v29.2s
    smlal2 v<column>.2d, v20.4s, v29.4s
    smlal v<column>.2d, v20.2s, v30.2s
    smlal v<column>.2d, v18.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair0>.4s
    smlal v<column>.2d, v17.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair1>.4s
    smlal v<column>.2d, v16.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair2>.4s
    smlal v<column>.2d, v15.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair3>.4s
    smlal v<column>.2d, v14.2s, v<v_pair4>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #40
    umov x<job0_word3>, v<packed_word>.d[0]
    umov x<job1_word3>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #24
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #5
    smull v<column>.2d, v25.2s, v26.2s
    smlal2 v<column>.2d, v24.4s, v26.4s
    smlal v<column>.2d, v24.2s, v27.2s
    smlal2 v<column>.2d, v23.4s, v27.4s
    smlal v<column>.2d, v23.2s, v28.2s
    smlal2 v<column>.2d, v22.4s, v28.4s
    smlal v<column>.2d, v22.2s, v29.2s
    smlal2 v<column>.2d, v21.4s, v29.4s
    smlal v<column>.2d, v21.2s, v30.2s
    smlal2 v<column>.2d, v20.4s, v30.4s
    smlal v<column>.2d, v20.2s, v<b_pair5>.2s
    smlal v<column>.2d, v19.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair0>.4s
    smlal v<column>.2d, v18.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair1>.4s
    smlal v<column>.2d, v17.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair2>.4s
    smlal v<column>.2d, v16.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair3>.4s
    smlal v<column>.2d, v15.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair4>.4s
    smlal v<column>.2d, v14.2s, v<v_pair5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #34
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #63
    umov x<job0_word4>, v<packed_word>.d[0]
    umov x<job1_word4>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #1
    smull2 v<column>.2d, v25.4s, v26.4s
    smlal v<column>.2d, v25.2s, v27.2s
    smlal2 v<column>.2d, v24.4s, v27.4s
    smlal v<column>.2d, v24.2s, v28.2s
    smlal2 v<column>.2d, v23.4s, v28.4s
    smlal v<column>.2d, v23.2s, v29.2s
    smlal2 v<column>.2d, v22.4s, v29.4s
    smlal v<column>.2d, v22.2s, v30.2s
    smlal2 v<column>.2d, v21.4s, v30.4s
    smlal v<column>.2d, v21.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v20.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair0>.4s
    smlal v<column>.2d, v19.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair1>.4s
    smlal v<column>.2d, v18.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair2>.4s
    smlal v<column>.2d, v17.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair3>.4s
    smlal v<column>.2d, v16.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair4>.4s
    smlal v<column>.2d, v15.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v14.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #28
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #57
    umov x<job0_word5>, v<packed_word>.d[0]
    umov x<job1_word5>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #7
    smull2 v<column>.2d, v25.4s, v27.4s
    smlal v<column>.2d, v25.2s, v28.2s
    smlal2 v<column>.2d, v24.4s, v28.4s
    smlal v<column>.2d, v24.2s, v29.2s
    smlal2 v<column>.2d, v23.4s, v29.4s
    smlal v<column>.2d, v23.2s, v30.2s
    smlal2 v<column>.2d, v22.4s, v30.4s
    smlal v<column>.2d, v22.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v21.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair1>.4s
    smlal v<column>.2d, v19.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair2>.4s
    smlal v<column>.2d, v18.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair3>.4s
    smlal v<column>.2d, v17.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair4>.4s
    smlal v<column>.2d, v16.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v15.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #22
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #51
    umov x<job0_word6>, v<packed_word>.d[0]
    umov x<job1_word6>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #13
    smull2 v<column>.2d, v25.4s, v28.4s
    smlal v<column>.2d, v25.2s, v29.2s
    smlal2 v<column>.2d, v24.4s, v29.4s
    smlal v<column>.2d, v24.2s, v30.2s
    smlal2 v<column>.2d, v23.4s, v30.4s
    smlal v<column>.2d, v23.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v22.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair2>.4s
    smlal v<column>.2d, v19.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair3>.4s
    smlal v<column>.2d, v18.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair4>.4s
    smlal v<column>.2d, v17.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v16.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #16
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #45
    umov x<job0_word7>, v<packed_word>.d[0]
    umov x<job1_word7>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #19
    smull2 v<column>.2d, v25.4s, v29.4s
    smlal v<column>.2d, v25.2s, v30.2s
    smlal2 v<column>.2d, v24.4s, v30.4s
    smlal v<column>.2d, v24.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v23.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair3>.4s
    smlal v<column>.2d, v19.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair4>.4s
    smlal v<column>.2d, v18.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v17.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #10
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #39
    umov x<job0_word8>, v<packed_word>.d[0]
    umov x<job1_word8>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #25
    smull2 v<column>.2d, v25.4s, v30.4s
    smlal v<column>.2d, v25.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v24.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair4>.4s
    smlal v<column>.2d, v19.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v18.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #4
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #33
    smull2 v<column>.2d, v25.4s, v<b_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<v_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v<packed_word>.2d, v<column>.2d, #62
    umov x<job0_word9>, v<packed_word>.d[0]
    umov x<job1_word9>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #2
    umov x<job0_word10>, v<packed_word>.d[0]
    umov x<job1_word10>, v<packed_word>.d[1]
    fmov d20, x<job0_word0>
    ins v20.d[1], x<job1_word0>
    fmov d21, x<job0_word1>
    ins v21.d[1], x<job1_word1>
    fmov d22, x<job0_word2>
    ins v22.d[1], x<job1_word2>
    fmov d23, x<job0_word3>
    ins v23.d[1], x<job1_word3>
    fmov d24, x<job0_word4>
    ins v24.d[1], x<job1_word4>
    fmov d25, x<job0_word5>
    ins v25.d[1], x<job1_word5>
    fmov d26, x<job0_word6>
    ins v26.d[1], x<job1_word6>
    fmov d27, x<job0_word7>
    ins v27.d[1], x<job1_word7>
    fmov d28, x<job0_word8>
    ins v28.d[1], x<job1_word8>
    fmov d29, x<job0_word9>
    ins v29.d[1], x<job1_word9>
    fmov d30, x<job0_word10>
    ins v30.d[1], x<job1_word10>
slothy_zone0_end:

slothy_zone1_begin:
    umov x<product0>, v20.d[0]
    umov x<product1>, v21.d[0]
    umov x<product2>, v22.d[0]
    umov x<product3>, v23.d[0]
    umov x<product4>, v24.d[0]
    umov x<product5>, v25.d[0]
    umov x<product6>, v26.d[0]
    umov x<product7>, v27.d[0]
    umov x<product8>, v28.d[0]
    umov x<product9>, v29.d[0]
    umov x<product10>, v30.d[0]
    // Add p(p+1) = 2304*2^640 - 48*2^320 to the signed real dividend.
    subs x<product5>, x<product5>, #48
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    add x<product10>, x<product10>, #2304

    // Split at bit 320 using p = 48*2^320-1.
    // B = 2^64. End-around sums preserve each suffix modulo 3, since 3 divides B-1.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    adds x<suffix4>, x<product9>, x<product10>
    adc x<suffix4>, x<suffix4>, xzr
    adds x<pair23>, x<product7>, x<product8>
    adc x<pair23>, x<pair23>, xzr
    adds x<pair01>, x<product5>, x<product6>
    adc x<pair01>, x<pair01>, xzr
    adds x<suffix3>, x<product8>, x<suffix4>
    adc x<suffix3>, x<suffix3>, xzr
    adds x<suffix2>, x<pair23>, x<suffix4>
    adc x<suffix2>, x<suffix2>, xzr
    adds x<suffix1>, x<product6>, x<suffix2>
    adc x<suffix1>, x<suffix1>, xzr
    adds x<suffix0>, x<pair01>, x<suffix2>
    adc x<suffix0>, x<suffix0>, xzr
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    umulh x<quotient4>, x<suffix4>, x<reciprocal3>
    lsr x<quotient4>, x<quotient4>, #1
    sub x<suffix_delta>, x<product9>, x<suffix4>
    madd x<quotient4>, x<suffix_delta>, x<reciprocal3>, x<quotient4>
    umulh x<quotient3>, x<suffix3>, x<reciprocal3>
    lsr x<quotient3>, x<quotient3>, #1
    sub x<suffix_delta>, x<product8>, x<suffix3>
    madd x<quotient3>, x<suffix_delta>, x<reciprocal3>, x<quotient3>
    umulh x<quotient2>, x<suffix2>, x<reciprocal3>
    lsr x<quotient2>, x<quotient2>, #1
    sub x<suffix_delta>, x<product7>, x<suffix2>
    madd x<quotient2>, x<suffix_delta>, x<reciprocal3>, x<quotient2>
    umulh x<quotient1>, x<suffix1>, x<reciprocal3>
    lsr x<quotient1>, x<quotient1>, #1
    sub x<suffix_delta>, x<product6>, x<suffix1>
    madd x<quotient1>, x<suffix_delta>, x<reciprocal3>, x<quotient1>
    umulh x<quotient0>, x<suffix0>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<remainder>, x<suffix0>, x<triple>
    sub x<suffix_delta>, x<product5>, x<suffix0>
    madd x<quotient0>, x<suffix_delta>, x<reciprocal3>, x<quotient0>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    fmov d14, x<product0>
    ins v14.d[1], x<product1>
    fmov d15, x<product2>
    ins v15.d[1], x<product3>
    fmov d16, x<product4>
    ins v16.d[1], x<product5>
slothy_zone1_end:

slothy_zone2_begin:
    umov x<product0>, v20.d[1]
    umov x<product1>, v21.d[1]
    umov x<product2>, v22.d[1]
    umov x<product3>, v23.d[1]
    umov x<product4>, v24.d[1]
    umov x<product5>, v25.d[1]
    umov x<product6>, v26.d[1]
    umov x<product7>, v27.d[1]
    umov x<product8>, v28.d[1]
    umov x<product9>, v29.d[1]
    umov x<product10>, v30.d[1]
    // Add p(p+1) = 2304*2^640 - 48*2^320 to the signed real dividend.
    subs x<product5>, x<product5>, #48
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    add x<product10>, x<product10>, #2304

    // Split at bit 320 using p = 48*2^320-1.
    // B = 2^64. End-around sums preserve each suffix modulo 3, since 3 divides B-1.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    adds x<suffix4>, x<product9>, x<product10>
    adc x<suffix4>, x<suffix4>, xzr
    adds x<pair23>, x<product7>, x<product8>
    adc x<pair23>, x<pair23>, xzr
    adds x<pair01>, x<product5>, x<product6>
    adc x<pair01>, x<pair01>, xzr
    adds x<suffix3>, x<product8>, x<suffix4>
    adc x<suffix3>, x<suffix3>, xzr
    adds x<suffix2>, x<pair23>, x<suffix4>
    adc x<suffix2>, x<suffix2>, xzr
    adds x<suffix1>, x<product6>, x<suffix2>
    adc x<suffix1>, x<suffix1>, xzr
    adds x<suffix0>, x<pair01>, x<suffix2>
    adc x<suffix0>, x<suffix0>, xzr
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    umulh x<quotient4>, x<suffix4>, x<reciprocal3>
    lsr x<quotient4>, x<quotient4>, #1
    sub x<suffix_delta>, x<product9>, x<suffix4>
    madd x<quotient4>, x<suffix_delta>, x<reciprocal3>, x<quotient4>
    umulh x<quotient3>, x<suffix3>, x<reciprocal3>
    lsr x<quotient3>, x<quotient3>, #1
    sub x<suffix_delta>, x<product8>, x<suffix3>
    madd x<quotient3>, x<suffix_delta>, x<reciprocal3>, x<quotient3>
    umulh x<quotient2>, x<suffix2>, x<reciprocal3>
    lsr x<quotient2>, x<quotient2>, #1
    sub x<suffix_delta>, x<product7>, x<suffix2>
    madd x<quotient2>, x<suffix_delta>, x<reciprocal3>, x<quotient2>
    umulh x<quotient1>, x<suffix1>, x<reciprocal3>
    lsr x<quotient1>, x<quotient1>, #1
    sub x<suffix_delta>, x<product6>, x<suffix1>
    madd x<quotient1>, x<suffix_delta>, x<reciprocal3>, x<quotient1>
    umulh x<quotient0>, x<suffix0>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<remainder>, x<suffix0>, x<triple>
    sub x<suffix_delta>, x<product5>, x<suffix0>
    madd x<quotient0>, x<suffix_delta>, x<reciprocal3>, x<quotient0>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    fmov d17, x<product0>
    ins v17.d[1], x<product1>
    fmov d18, x<product2>
    ins v18.d[1], x<product3>
    fmov d19, x<product4>
    ins v19.d[1], x<product5>
slothy_zone2_end:

slothy_zone3_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #3

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v20.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v21.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v22.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v23.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v24.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v25.4s, v<job0_2>.4s, v<job1_2>.4s

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #96] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #128] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v26.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v27.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v28.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v29.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v30.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v<b_pair5>.4s, v<job0_2>.4s, v<job1_2>.4s
    str q14, [x0, #0] // @slothy:writes=[field_buffers]
    str q15, [x0, #16] // @slothy:writes=[field_buffers]
    str q16, [x0, #32] // @slothy:writes=[field_buffers]
    str q17, [x0, #96] // @slothy:writes=[field_buffers]
    str q18, [x0, #112] // @slothy:writes=[field_buffers]
    str q19, [x0, #128] // @slothy:writes=[field_buffers]

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #176] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v14.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v15.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v16.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v17.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v18.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v19.4s, v<job0_2>.4s, v<job1_2>.4s

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job0_2>.16b, v<digits>.16b, v<radix_mask>.16b

    // Unpack four 29-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #144] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #176] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #14
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #13
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #29
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<job1_2>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v<v_pair0>.4s, v<job0_0>.4s, v<job1_0>.4s
    zip2 v<v_pair1>.4s, v<job0_0>.4s, v<job1_0>.4s
    zip1 v<v_pair2>.4s, v<job0_1>.4s, v<job1_1>.4s
    zip2 v<v_pair3>.4s, v<job0_1>.4s, v<job1_1>.4s
    zip1 v<v_pair4>.4s, v<job0_2>.4s, v<job1_2>.4s
    zip2 v<v_pair5>.4s, v<job0_2>.4s, v<job1_2>.4s
    smull v<column>.2d, v20.2s, v<v_pair0>.2s
    smlal v<column>.2d, v14.2s, v26.2s
    sshr v<signed_carry>.2d, v<column>.2d, #29
    orr v<packed_word>.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #29
    smull v<column>.2d, v21.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair0>.4s
    smlal v<column>.2d, v20.2s, v<v_pair1>.2s
    smlal v<column>.2d, v15.2s, v26.2s
    smlal2 v<column>.2d, v14.4s, v26.4s
    smlal v<column>.2d, v14.2s, v27.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #58
    umov x<job0_word0>, v<packed_word>.d[0]
    umov x<job1_word0>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #6
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #23
    smull v<column>.2d, v22.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair0>.4s
    smlal v<column>.2d, v21.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair1>.4s
    smlal v<column>.2d, v20.2s, v<v_pair2>.2s
    smlal v<column>.2d, v16.2s, v26.2s
    smlal2 v<column>.2d, v15.4s, v26.4s
    smlal v<column>.2d, v15.2s, v27.2s
    smlal2 v<column>.2d, v14.4s, v27.4s
    smlal v<column>.2d, v14.2s, v28.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #52
    umov x<job0_word1>, v<packed_word>.d[0]
    umov x<job1_word1>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #12
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #17
    smull v<column>.2d, v23.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair0>.4s
    smlal v<column>.2d, v22.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair1>.4s
    smlal v<column>.2d, v21.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair2>.4s
    smlal v<column>.2d, v20.2s, v<v_pair3>.2s
    smlal v<column>.2d, v17.2s, v26.2s
    smlal2 v<column>.2d, v16.4s, v26.4s
    smlal v<column>.2d, v16.2s, v27.2s
    smlal2 v<column>.2d, v15.4s, v27.4s
    smlal v<column>.2d, v15.2s, v28.2s
    smlal2 v<column>.2d, v14.4s, v28.4s
    smlal v<column>.2d, v14.2s, v29.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #46
    umov x<job0_word2>, v<packed_word>.d[0]
    umov x<job1_word2>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #18
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #11
    smull v<column>.2d, v24.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair0>.4s
    smlal v<column>.2d, v23.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair1>.4s
    smlal v<column>.2d, v22.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair2>.4s
    smlal v<column>.2d, v21.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair3>.4s
    smlal v<column>.2d, v20.2s, v<v_pair4>.2s
    smlal v<column>.2d, v18.2s, v26.2s
    smlal2 v<column>.2d, v17.4s, v26.4s
    smlal v<column>.2d, v17.2s, v27.2s
    smlal2 v<column>.2d, v16.4s, v27.4s
    smlal v<column>.2d, v16.2s, v28.2s
    smlal2 v<column>.2d, v15.4s, v28.4s
    smlal v<column>.2d, v15.2s, v29.2s
    smlal2 v<column>.2d, v14.4s, v29.4s
    smlal v<column>.2d, v14.2s, v30.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #40
    umov x<job0_word3>, v<packed_word>.d[0]
    umov x<job1_word3>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #24
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #5
    smull v<column>.2d, v25.2s, v<v_pair0>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair0>.4s
    smlal v<column>.2d, v24.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair1>.4s
    smlal v<column>.2d, v23.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair2>.4s
    smlal v<column>.2d, v22.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair3>.4s
    smlal v<column>.2d, v21.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair4>.4s
    smlal v<column>.2d, v20.2s, v<v_pair5>.2s
    smlal v<column>.2d, v19.2s, v26.2s
    smlal2 v<column>.2d, v18.4s, v26.4s
    smlal v<column>.2d, v18.2s, v27.2s
    smlal2 v<column>.2d, v17.4s, v27.4s
    smlal v<column>.2d, v17.2s, v28.2s
    smlal2 v<column>.2d, v16.4s, v28.4s
    smlal v<column>.2d, v16.2s, v29.2s
    smlal2 v<column>.2d, v15.4s, v29.4s
    smlal v<column>.2d, v15.2s, v30.2s
    smlal2 v<column>.2d, v14.4s, v30.4s
    smlal v<column>.2d, v14.2s, v<b_pair5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #34
    ext v<swapped>.16b, v<v_pair0>.16b, v<v_pair0>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v20.4s, v<swapped>.4s
    smlal v<column>.2d, v20.2s, v<swapped>.2s
    ext v<swapped>.16b, v26.16b, v26.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v14.4s, v<swapped>.4s
    smlal v<column>.2d, v14.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #63
    umov x<job0_word4>, v<packed_word>.d[0]
    umov x<job1_word4>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #1
    smull2 v<column>.2d, v25.4s, v<v_pair0>.4s
    smlal v<column>.2d, v25.2s, v<v_pair1>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair1>.4s
    smlal v<column>.2d, v24.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair2>.4s
    smlal v<column>.2d, v23.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair3>.4s
    smlal v<column>.2d, v22.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair4>.4s
    smlal v<column>.2d, v21.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v20.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v26.4s
    smlal v<column>.2d, v19.2s, v27.2s
    smlal2 v<column>.2d, v18.4s, v27.4s
    smlal v<column>.2d, v18.2s, v28.2s
    smlal2 v<column>.2d, v17.4s, v28.4s
    smlal v<column>.2d, v17.2s, v29.2s
    smlal2 v<column>.2d, v16.4s, v29.4s
    smlal v<column>.2d, v16.2s, v30.2s
    smlal2 v<column>.2d, v15.4s, v30.4s
    smlal v<column>.2d, v15.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v14.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #28
    ext v<swapped>.16b, v<v_pair1>.16b, v<v_pair1>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v21.4s, v<swapped>.4s
    smlal v<column>.2d, v21.2s, v<swapped>.2s
    ext v<swapped>.16b, v27.16b, v27.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v15.4s, v<swapped>.4s
    smlal v<column>.2d, v15.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #57
    umov x<job0_word5>, v<packed_word>.d[0]
    umov x<job1_word5>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #7
    smull2 v<column>.2d, v25.4s, v<v_pair1>.4s
    smlal v<column>.2d, v25.2s, v<v_pair2>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair2>.4s
    smlal v<column>.2d, v24.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair3>.4s
    smlal v<column>.2d, v23.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair4>.4s
    smlal v<column>.2d, v22.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v21.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v27.4s
    smlal v<column>.2d, v19.2s, v28.2s
    smlal2 v<column>.2d, v18.4s, v28.4s
    smlal v<column>.2d, v18.2s, v29.2s
    smlal2 v<column>.2d, v17.4s, v29.4s
    smlal v<column>.2d, v17.2s, v30.2s
    smlal2 v<column>.2d, v16.4s, v30.4s
    smlal v<column>.2d, v16.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v15.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #22
    ext v<swapped>.16b, v<v_pair2>.16b, v<v_pair2>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v22.4s, v<swapped>.4s
    smlal v<column>.2d, v22.2s, v<swapped>.2s
    ext v<swapped>.16b, v28.16b, v28.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v16.4s, v<swapped>.4s
    smlal v<column>.2d, v16.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #51
    umov x<job0_word6>, v<packed_word>.d[0]
    umov x<job1_word6>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #13
    smull2 v<column>.2d, v25.4s, v<v_pair2>.4s
    smlal v<column>.2d, v25.2s, v<v_pair3>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair3>.4s
    smlal v<column>.2d, v24.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair4>.4s
    smlal v<column>.2d, v23.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v22.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v28.4s
    smlal v<column>.2d, v19.2s, v29.2s
    smlal2 v<column>.2d, v18.4s, v29.4s
    smlal v<column>.2d, v18.2s, v30.2s
    smlal2 v<column>.2d, v17.4s, v30.4s
    smlal v<column>.2d, v17.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v16.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #16
    ext v<swapped>.16b, v<v_pair3>.16b, v<v_pair3>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v23.4s, v<swapped>.4s
    smlal v<column>.2d, v23.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v17.4s, v<swapped>.4s
    smlal v<column>.2d, v17.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #45
    umov x<job0_word7>, v<packed_word>.d[0]
    umov x<job1_word7>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #19
    smull2 v<column>.2d, v25.4s, v<v_pair3>.4s
    smlal v<column>.2d, v25.2s, v<v_pair4>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair4>.4s
    smlal v<column>.2d, v24.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v23.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v29.4s
    smlal v<column>.2d, v19.2s, v30.2s
    smlal2 v<column>.2d, v18.4s, v30.4s
    smlal v<column>.2d, v18.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v17.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #10
    ext v<swapped>.16b, v<v_pair4>.16b, v<v_pair4>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smlal2 v<column>.2d, v24.4s, v<swapped>.4s
    smlal v<column>.2d, v24.2s, v<swapped>.2s
    ext v<swapped>.16b, v30.16b, v30.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v18.4s, v<swapped>.4s
    smlal v<column>.2d, v18.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #39
    umov x<job0_word8>, v<packed_word>.d[0]
    umov x<job1_word8>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #25
    smull2 v<column>.2d, v25.4s, v<v_pair4>.4s
    smlal v<column>.2d, v25.2s, v<v_pair5>.2s
    smlal2 v<column>.2d, v24.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v30.4s
    smlal v<column>.2d, v19.2s, v<b_pair5>.2s
    smlal2 v<column>.2d, v18.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #4
    ext v<swapped>.16b, v<v_pair5>.16b, v<v_pair5>.16b, #8
    smull2 v<column>.2d, v25.4s, v<swapped>.4s
    smlal v<column>.2d, v25.2s, v<swapped>.2s
    ext v<swapped>.16b, v<b_pair5>.16b, v<b_pair5>.16b, #8
    smlal2 v<column>.2d, v19.4s, v<swapped>.4s
    smlal v<column>.2d, v19.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #29
    sli v<packed_word>.2d, v<column>.2d, #33
    smull2 v<column>.2d, v25.4s, v<v_pair5>.4s
    smlal2 v<column>.2d, v19.4s, v<b_pair5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v<packed_word>.2d, v<column>.2d, #62
    umov x<job0_word9>, v<packed_word>.d[0]
    umov x<job1_word9>, v<packed_word>.d[1]
    sshr v<packed_word>.2d, v<column>.2d, #2
    umov x<job0_word10>, v<packed_word>.d[0]
    umov x<job1_word10>, v<packed_word>.d[1]
    fmov d20, x<job0_word0>
    ins v20.d[1], x<job1_word0>
    fmov d21, x<job0_word1>
    ins v21.d[1], x<job1_word1>
    fmov d22, x<job0_word2>
    ins v22.d[1], x<job1_word2>
    fmov d23, x<job0_word3>
    ins v23.d[1], x<job1_word3>
    fmov d24, x<job0_word4>
    ins v24.d[1], x<job1_word4>
    fmov d25, x<job0_word5>
    ins v25.d[1], x<job1_word5>
    fmov d26, x<job0_word6>
    ins v26.d[1], x<job1_word6>
    fmov d27, x<job0_word7>
    ins v27.d[1], x<job1_word7>
    fmov d28, x<job0_word8>
    ins v28.d[1], x<job1_word8>
    fmov d29, x<job0_word9>
    ins v29.d[1], x<job1_word9>
    fmov d30, x<job0_word10>
    ins v30.d[1], x<job1_word10>
slothy_zone3_end:

slothy_zone4_begin:
    umov x<product0>, v20.d[0]
    umov x<product1>, v21.d[0]
    umov x<product2>, v22.d[0]
    umov x<product3>, v23.d[0]
    umov x<product4>, v24.d[0]
    umov x<product5>, v25.d[0]
    umov x<product6>, v26.d[0]
    umov x<product7>, v27.d[0]
    umov x<product8>, v28.d[0]
    umov x<product9>, v29.d[0]
    umov x<product10>, v30.d[0]

    // Split at bit 320 using p = 48*2^320-1.
    // B = 2^64. End-around sums preserve each suffix modulo 3, since 3 divides B-1.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    adds x<suffix4>, x<product9>, x<product10>
    adc x<suffix4>, x<suffix4>, xzr
    adds x<pair23>, x<product7>, x<product8>
    adc x<pair23>, x<pair23>, xzr
    adds x<pair01>, x<product5>, x<product6>
    adc x<pair01>, x<pair01>, xzr
    adds x<suffix3>, x<product8>, x<suffix4>
    adc x<suffix3>, x<suffix3>, xzr
    adds x<suffix2>, x<pair23>, x<suffix4>
    adc x<suffix2>, x<suffix2>, xzr
    adds x<suffix1>, x<product6>, x<suffix2>
    adc x<suffix1>, x<suffix1>, xzr
    adds x<suffix0>, x<pair01>, x<suffix2>
    adc x<suffix0>, x<suffix0>, xzr
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    umulh x<quotient4>, x<suffix4>, x<reciprocal3>
    lsr x<quotient4>, x<quotient4>, #1
    sub x<suffix_delta>, x<product9>, x<suffix4>
    madd x<quotient4>, x<suffix_delta>, x<reciprocal3>, x<quotient4>
    umulh x<quotient3>, x<suffix3>, x<reciprocal3>
    lsr x<quotient3>, x<quotient3>, #1
    sub x<suffix_delta>, x<product8>, x<suffix3>
    madd x<quotient3>, x<suffix_delta>, x<reciprocal3>, x<quotient3>
    umulh x<quotient2>, x<suffix2>, x<reciprocal3>
    lsr x<quotient2>, x<quotient2>, #1
    sub x<suffix_delta>, x<product7>, x<suffix2>
    madd x<quotient2>, x<suffix_delta>, x<reciprocal3>, x<quotient2>
    umulh x<quotient1>, x<suffix1>, x<reciprocal3>
    lsr x<quotient1>, x<quotient1>, #1
    sub x<suffix_delta>, x<product6>, x<suffix1>
    madd x<quotient1>, x<suffix_delta>, x<reciprocal3>, x<quotient1>
    umulh x<quotient0>, x<suffix0>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<remainder>, x<suffix0>, x<triple>
    sub x<suffix_delta>, x<product5>, x<suffix0>
    madd x<quotient0>, x<suffix_delta>, x<reciprocal3>, x<quotient0>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone4_end:

slothy_zone5_begin:
    umov x<product0>, v20.d[1]
    umov x<product1>, v21.d[1]
    umov x<product2>, v22.d[1]
    umov x<product3>, v23.d[1]
    umov x<product4>, v24.d[1]
    umov x<product5>, v25.d[1]
    umov x<product6>, v26.d[1]
    umov x<product7>, v27.d[1]
    umov x<product8>, v28.d[1]
    umov x<product9>, v29.d[1]
    umov x<product10>, v30.d[1]

    // Split at bit 320 using p = 48*2^320-1.
    // B = 2^64. End-around sums preserve each suffix modulo 3, since 3 divides B-1.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    adds x<suffix4>, x<product9>, x<product10>
    adc x<suffix4>, x<suffix4>, xzr
    adds x<pair23>, x<product7>, x<product8>
    adc x<pair23>, x<pair23>, xzr
    adds x<pair01>, x<product5>, x<product6>
    adc x<pair01>, x<pair01>, xzr
    adds x<suffix3>, x<product8>, x<suffix4>
    adc x<suffix3>, x<suffix3>, xzr
    adds x<suffix2>, x<pair23>, x<suffix4>
    adc x<suffix2>, x<suffix2>, xzr
    adds x<suffix1>, x<product6>, x<suffix2>
    adc x<suffix1>, x<suffix1>, xzr
    adds x<suffix0>, x<pair01>, x<suffix2>
    adc x<suffix0>, x<suffix0>, xzr
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    umulh x<quotient4>, x<suffix4>, x<reciprocal3>
    lsr x<quotient4>, x<quotient4>, #1
    sub x<suffix_delta>, x<product9>, x<suffix4>
    madd x<quotient4>, x<suffix_delta>, x<reciprocal3>, x<quotient4>
    umulh x<quotient3>, x<suffix3>, x<reciprocal3>
    lsr x<quotient3>, x<quotient3>, #1
    sub x<suffix_delta>, x<product8>, x<suffix3>
    madd x<quotient3>, x<suffix_delta>, x<reciprocal3>, x<quotient3>
    umulh x<quotient2>, x<suffix2>, x<reciprocal3>
    lsr x<quotient2>, x<quotient2>, #1
    sub x<suffix_delta>, x<product7>, x<suffix2>
    madd x<quotient2>, x<suffix_delta>, x<reciprocal3>, x<quotient2>
    umulh x<quotient1>, x<suffix1>, x<reciprocal3>
    lsr x<quotient1>, x<quotient1>, #1
    sub x<suffix_delta>, x<product6>, x<suffix1>
    madd x<quotient1>, x<suffix_delta>, x<reciprocal3>, x<quotient1>
    umulh x<quotient0>, x<suffix0>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<remainder>, x<suffix0>, x<triple>
    sub x<suffix_delta>, x<product5>, x<suffix0>
    madd x<quotient0>, x<suffix_delta>, x<reciprocal3>, x<quotient0>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #144] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #160] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #176] // @slothy:writes=[field_buffers]
slothy_zone5_end:
    add x0, x0, #192
    add x1, x1, #192
    add x2, x2, #192
    subs x30, x30, #1
    b.ne .Lfp2_mul4_loop
    ldr x30, [sp, #144]

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size fe3t2p324m1_xp2a1_mul4, .-fe3t2p324m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
