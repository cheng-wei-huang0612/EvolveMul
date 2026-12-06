// @id: gf_fp2_4x_3t2p324m1_xp2a1_montmul_ulazy2p_ucano__5
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, cross-slot29, batch4
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_modmul__9
// @note: Convolve two independent products per NEON register and apply scalar Montgomery cancellation.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano:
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
    umov x<raw0>, v20.d[0]
    umov x<raw1>, v21.d[0]
    umov x<raw2>, v22.d[0]
    umov x<raw3>, v23.d[0]
    umov x<raw4>, v24.d[0]
    umov x<raw5>, v25.d[0]
    umov x<raw6>, v26.d[0]
    umov x<raw7>, v27.d[0]
    umov x<raw8>, v28.d[0]
    umov x<raw9>, v29.d[0]
    umov x<raw10>, v30.d[0]
    subs x<raw5>, x<raw5>, #256
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbc x<raw10>, x<raw10>, xzr
    mov x<high_bias>, #12288
    add x<raw10>, x<raw10>, x<high_bias>
    mov x<modulus_top_plus_one>, #48

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<raw0>, x<modulus_top_plus_one>
    adds x<raw5>, x<raw5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw6>, x<raw6>, x<partial48>
    mul x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    mul x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    mul x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    mul x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<raw0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<raw6>, x<raw6>, x<partial48>
    umulh x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    umulh x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    umulh x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    umulh x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    umulh x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbcs x<raw10>, x<raw10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    fmov d14, x<raw6>
    ins v14.d[1], x<raw7>
    fmov d15, x<raw8>
    ins v15.d[1], x<raw9>
    fmov d16, x<raw10>
    ins v16.d[1], x<result_top>
slothy_zone1_end:

slothy_zone2_begin:
    umov x<raw0>, v20.d[1]
    umov x<raw1>, v21.d[1]
    umov x<raw2>, v22.d[1]
    umov x<raw3>, v23.d[1]
    umov x<raw4>, v24.d[1]
    umov x<raw5>, v25.d[1]
    umov x<raw6>, v26.d[1]
    umov x<raw7>, v27.d[1]
    umov x<raw8>, v28.d[1]
    umov x<raw9>, v29.d[1]
    umov x<raw10>, v30.d[1]
    subs x<raw5>, x<raw5>, #256
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbc x<raw10>, x<raw10>, xzr
    mov x<high_bias>, #12288
    add x<raw10>, x<raw10>, x<high_bias>
    mov x<modulus_top_plus_one>, #48

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<raw0>, x<modulus_top_plus_one>
    adds x<raw5>, x<raw5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw6>, x<raw6>, x<partial48>
    mul x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    mul x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    mul x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    mul x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<raw0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<raw6>, x<raw6>, x<partial48>
    umulh x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    umulh x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    umulh x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    umulh x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    umulh x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbcs x<raw10>, x<raw10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    fmov d17, x<raw6>
    ins v17.d[1], x<raw7>
    fmov d18, x<raw8>
    ins v18.d[1], x<raw9>
    fmov d19, x<raw10>
    ins v19.d[1], x<result_top>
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
    umov x<raw0>, v20.d[0]
    umov x<raw1>, v21.d[0]
    umov x<raw2>, v22.d[0]
    umov x<raw3>, v23.d[0]
    umov x<raw4>, v24.d[0]
    umov x<raw5>, v25.d[0]
    umov x<raw6>, v26.d[0]
    umov x<raw7>, v27.d[0]
    umov x<raw8>, v28.d[0]
    umov x<raw9>, v29.d[0]
    umov x<raw10>, v30.d[0]
    mov x<modulus_top_plus_one>, #48

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<raw0>, x<modulus_top_plus_one>
    adds x<raw5>, x<raw5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw6>, x<raw6>, x<partial48>
    mul x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    mul x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    mul x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    mul x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<raw0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<raw6>, x<raw6>, x<partial48>
    umulh x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    umulh x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    umulh x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    umulh x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    umulh x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbcs x<raw10>, x<raw10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<raw6>, x<raw7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<raw8>, x<raw9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<raw10>, x<result_top>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone4_end:

slothy_zone5_begin:
    umov x<raw0>, v20.d[1]
    umov x<raw1>, v21.d[1]
    umov x<raw2>, v22.d[1]
    umov x<raw3>, v23.d[1]
    umov x<raw4>, v24.d[1]
    umov x<raw5>, v25.d[1]
    umov x<raw6>, v26.d[1]
    umov x<raw7>, v27.d[1]
    umov x<raw8>, v28.d[1]
    umov x<raw9>, v29.d[1]
    umov x<raw10>, v30.d[1]
    mov x<modulus_top_plus_one>, #48

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<raw0>, x<modulus_top_plus_one>
    adds x<raw5>, x<raw5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw6>, x<raw6>, x<partial48>
    mul x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    mul x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    mul x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    mul x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<raw0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<raw6>, x<raw6>, x<partial48>
    umulh x<partial48>, x<raw1>, x<modulus_top_plus_one>
    adcs x<raw7>, x<raw7>, x<partial48>
    umulh x<partial48>, x<raw2>, x<modulus_top_plus_one>
    adcs x<raw8>, x<raw8>, x<partial48>
    umulh x<partial48>, x<raw3>, x<modulus_top_plus_one>
    adcs x<raw9>, x<raw9>, x<partial48>
    umulh x<partial48>, x<raw4>, x<modulus_top_plus_one>
    adcs x<raw10>, x<raw10>, x<partial48>
    umulh x<partial48>, x<raw5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<raw6>, x<raw6>, xzr
    sbcs x<raw7>, x<raw7>, xzr
    sbcs x<raw8>, x<raw8>, xzr
    sbcs x<raw9>, x<raw9>, xzr
    sbcs x<raw10>, x<raw10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<raw6>, x<raw7>, [x0, #144] // @slothy:writes=[field_buffers]
    stp x<raw8>, x<raw9>, [x0, #160] // @slothy:writes=[field_buffers]
    stp x<raw10>, x<result_top>, [x0, #176] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
