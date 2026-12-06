// @id: mull_768bits__16
// @tags: karatsuba, signed-radix30, neon, scalar-sum, fmov-pack
// @parent: mull_768bits__14
// @note: Overlap a scalar sum convolution with both vector diagonal products.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned product, disjoint eight-byte-aligned buffers.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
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
    movi v<zero>.16b, #0
    ldp x<input_word0>, x<input_word1>, [x1, #0]
    ldp x<input_word2>, x<input_word3>, [x1, #16]
    ldp x<input_word4>, x<input_word5>, [x1, #32]
    ldp x<input_word6>, x<input_word7>, [x1, #48]
    ldp x<input_word8>, x<input_word9>, [x1, #64]
    ldp x<input_word10>, x<input_word11>, [x1, #80]
    lsl x<input_low>, x<input_word0>, #2
    lsr x<input_high>, x<input_word0>, #28
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits0>, x<input_low>
    extr x<input_low>, x<input_word1>, x<input_word0>, #58
    lsr x<input_high>, x<input_word1>, #24
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits0>.d[1], x<input_low>
    srshr v<a_digits0>.4s, v<a_digits0>.4s, #2
    extr x<input_low>, x<input_word2>, x<input_word1>, #54
    lsr x<input_high>, x<input_word2>, #20
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits1>, x<input_low>
    extr x<input_low>, x<input_word3>, x<input_word2>, #50
    lsr x<input_high>, x<input_word3>, #16
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits1>.d[1], x<input_low>
    srshr v<a_digits1>.4s, v<a_digits1>.4s, #2
    extr x<input_low>, x<input_word4>, x<input_word3>, #46
    lsr x<input_high>, x<input_word4>, #12
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits2>, x<input_low>
    extr x<input_low>, x<input_word5>, x<input_word4>, #42
    lsr x<input_high>, x<input_word5>, #8
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits2>.d[1], x<input_low>
    srshr v<a_digits2>.4s, v<a_digits2>.4s, #2
    extr x<input_low>, x<input_word6>, x<input_word5>, #38
    lsr x<input_high>, x<input_word6>, #4
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits3>, x<input_low>
    extr x<input_low>, x<input_word7>, x<input_word6>, #34
    mov x<input_high>, x<input_word7>
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits3>.d[1], x<input_low>
    srshr v<a_digits3>.4s, v<a_digits3>.4s, #2
    lsr x<input_low>, x<input_word7>, #30
    extr x<input_high>, x<input_word8>, x<input_word7>, #60
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits4>, x<input_low>
    lsr x<input_low>, x<input_word8>, #26
    extr x<input_high>, x<input_word9>, x<input_word8>, #56
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits4>.d[1], x<input_low>
    srshr v<a_digits4>.4s, v<a_digits4>.4s, #2
    lsr x<input_low>, x<input_word9>, #22
    extr x<input_high>, x<input_word10>, x<input_word9>, #52
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits5>, x<input_low>
    lsr x<input_low>, x<input_word10>, #18
    extr x<input_high>, x<input_word11>, x<input_word10>, #48
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a_digits5>.d[1], x<input_low>
    srshr v<a_digits5>.4s, v<a_digits5>.4s, #2
    lsr x<input_low>, x<input_word11>, #14
    lsr x<input_high>, x<input_word11>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits6>, x<input_low>
    srshr v<a_digits6>.4s, v<a_digits6>.4s, #2
    ldp x<input_word0>, x<input_word1>, [x2, #0]
    ldp x<input_word2>, x<input_word3>, [x2, #16]
    ldp x<input_word4>, x<input_word5>, [x2, #32]
    ldp x<input_word6>, x<input_word7>, [x2, #48]
    ldp x<input_word8>, x<input_word9>, [x2, #64]
    ldp x<input_word10>, x<input_word11>, [x2, #80]
    lsl x<input_low>, x<input_word0>, #2
    lsr x<input_high>, x<input_word0>, #28
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits0>, x<input_low>
    extr x<input_low>, x<input_word1>, x<input_word0>, #58
    lsr x<input_high>, x<input_word1>, #24
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits0>.d[1], x<input_low>
    srshr v<b_digits0>.4s, v<b_digits0>.4s, #2
    extr x<input_low>, x<input_word2>, x<input_word1>, #54
    lsr x<input_high>, x<input_word2>, #20
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits1>, x<input_low>
    extr x<input_low>, x<input_word3>, x<input_word2>, #50
    lsr x<input_high>, x<input_word3>, #16
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits1>.d[1], x<input_low>
    srshr v<b_digits1>.4s, v<b_digits1>.4s, #2
    extr x<input_low>, x<input_word4>, x<input_word3>, #46
    lsr x<input_high>, x<input_word4>, #12
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits2>, x<input_low>
    extr x<input_low>, x<input_word5>, x<input_word4>, #42
    lsr x<input_high>, x<input_word5>, #8
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits2>.d[1], x<input_low>
    srshr v<b_digits2>.4s, v<b_digits2>.4s, #2
    extr x<input_low>, x<input_word6>, x<input_word5>, #38
    lsr x<input_high>, x<input_word6>, #4
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits3>, x<input_low>
    extr x<input_low>, x<input_word7>, x<input_word6>, #34
    mov x<input_high>, x<input_word7>
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits3>.d[1], x<input_low>
    srshr v<b_digits3>.4s, v<b_digits3>.4s, #2
    lsr x<input_low>, x<input_word7>, #30
    extr x<input_high>, x<input_word8>, x<input_word7>, #60
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits4>, x<input_low>
    lsr x<input_low>, x<input_word8>, #26
    extr x<input_high>, x<input_word9>, x<input_word8>, #56
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits4>.d[1], x<input_low>
    srshr v<b_digits4>.4s, v<b_digits4>.4s, #2
    lsr x<input_low>, x<input_word9>, #22
    extr x<input_high>, x<input_word10>, x<input_word9>, #52
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits5>, x<input_low>
    lsr x<input_low>, x<input_word10>, #18
    extr x<input_high>, x<input_word11>, x<input_word10>, #48
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b_digits5>.d[1], x<input_low>
    srshr v<b_digits5>.4s, v<b_digits5>.4s, #2
    lsr x<input_low>, x<input_word11>, #14
    lsr x<input_high>, x<input_word11>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits6>, x<input_low>
    srshr v<b_digits6>.4s, v<b_digits6>.4s, #2
    addp v<pair_sums>.4s, v<a_digits0>.4s, v<a_digits0>.4s
    umov x<a_sum0>, v<pair_sums>.d[0]
    lsr x<a_sum1>, x<a_sum0>, #32
    ext v<a_odd0>.16b, v<a_digits0>.16b, v<a_digits0>.16b, #8
    addp v<pair_sums>.4s, v<a_digits1>.4s, v<a_digits1>.4s
    umov x<a_sum2>, v<pair_sums>.d[0]
    lsr x<a_sum3>, x<a_sum2>, #32
    ext v<a_odd1>.16b, v<a_digits1>.16b, v<a_digits1>.16b, #8
    addp v<pair_sums>.4s, v<a_digits2>.4s, v<a_digits2>.4s
    umov x<a_sum4>, v<pair_sums>.d[0]
    lsr x<a_sum5>, x<a_sum4>, #32
    ext v<a_odd2>.16b, v<a_digits2>.16b, v<a_digits2>.16b, #8
    addp v<pair_sums>.4s, v<a_digits3>.4s, v<a_digits3>.4s
    umov x<a_sum6>, v<pair_sums>.d[0]
    lsr x<a_sum7>, x<a_sum6>, #32
    ext v<a_odd3>.16b, v<a_digits3>.16b, v<a_digits3>.16b, #8
    addp v<pair_sums>.4s, v<a_digits4>.4s, v<a_digits4>.4s
    umov x<a_sum8>, v<pair_sums>.d[0]
    lsr x<a_sum9>, x<a_sum8>, #32
    ext v<a_odd4>.16b, v<a_digits4>.16b, v<a_digits4>.16b, #8
    addp v<pair_sums>.4s, v<a_digits5>.4s, v<a_digits5>.4s
    umov x<a_sum10>, v<pair_sums>.d[0]
    lsr x<a_sum11>, x<a_sum10>, #32
    ext v<a_odd5>.16b, v<a_digits5>.16b, v<a_digits5>.16b, #8
    addp v<pair_sums>.4s, v<a_digits6>.4s, v<a_digits6>.4s
    umov x<a_sum12>, v<pair_sums>.d[0]
    addp v<pair_sums>.4s, v<b_digits0>.4s, v<b_digits0>.4s
    umov x<b_sum_pair0>, v<pair_sums>.d[0]
    ext v<b_odd0>.16b, v<b_digits0>.16b, v<b_digits0>.16b, #8
    addp v<pair_sums>.4s, v<b_digits1>.4s, v<b_digits1>.4s
    umov x<b_sum_pair1>, v<pair_sums>.d[0]
    ext v<b_odd1>.16b, v<b_digits1>.16b, v<b_digits1>.16b, #8
    addp v<pair_sums>.4s, v<b_digits2>.4s, v<b_digits2>.4s
    umov x<b_sum_pair2>, v<pair_sums>.d[0]
    ext v<b_odd2>.16b, v<b_digits2>.16b, v<b_digits2>.16b, #8
    addp v<pair_sums>.4s, v<b_digits3>.4s, v<b_digits3>.4s
    umov x<b_sum_pair3>, v<pair_sums>.d[0]
    ext v<b_odd3>.16b, v<b_digits3>.16b, v<b_digits3>.16b, #8
    addp v<pair_sums>.4s, v<b_digits4>.4s, v<b_digits4>.4s
    umov x<b_sum_pair4>, v<pair_sums>.d[0]
    ext v<b_odd4>.16b, v<b_digits4>.16b, v<b_digits4>.16b, #8
    addp v<pair_sums>.4s, v<b_digits5>.4s, v<b_digits5>.4s
    umov x<b_sum_pair5>, v<pair_sums>.d[0]
    ext v<b_odd5>.16b, v<b_digits5>.16b, v<b_digits5>.16b, #8
    addp v<pair_sums>.4s, v<b_digits6>.4s, v<b_digits6>.4s
    umov x<b_sum_pair6>, v<pair_sums>.d[0]
    smull v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits0>.2s
    smull v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd0>.2s
    smull x<scalar_sum0>, w<a_sum0>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum1>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal0>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<zero>.16b, v<odd_diagonal0>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<carry>, v<even_coefficients>.d[0]
    mov x<pack0>, x<carry>
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #30, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #60, #4
    str x<pack0>, [x0, #0]
    ubfx x<pack1>, x<carry>, #4, #26
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #26, #30
    smull v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits1>.2s
    smull v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd1>.2s
    smull x<scalar_sum0>, w<a_sum2>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum3>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal2>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal0>.16b, v<odd_diagonal2>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #56, #8
    str x<pack1>, [x0, #8]
    ubfx x<pack0>, x<carry>, #8, #22
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #22, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #52, #12
    str x<pack0>, [x0, #16]
    ubfx x<pack1>, x<carry>, #12, #18
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #18, #30
    smull v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits2>.2s
    smull v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd2>.2s
    smull x<scalar_sum0>, w<a_sum4>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum5>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal4>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal2>.16b, v<odd_diagonal4>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #48, #16
    str x<pack1>, [x0, #24]
    ubfx x<pack0>, x<carry>, #16, #14
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #14, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #44, #20
    str x<pack0>, [x0, #32]
    ubfx x<pack1>, x<carry>, #20, #10
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #10, #30
    smull v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits3>.2s
    smull v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd3>.2s
    smull x<scalar_sum0>, w<a_sum6>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum7>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal6>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal4>.16b, v<odd_diagonal6>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #40, #24
    str x<pack1>, [x0, #40]
    ubfx x<pack0>, x<carry>, #24, #6
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #6, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #36, #28
    str x<pack0>, [x0, #48]
    ubfx x<pack1>, x<carry>, #28, #2
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #2, #30
    smull v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits4>.2s
    smull v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd4>.2s
    smull x<scalar_sum0>, w<a_sum8>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum9>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal8>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal6>.16b, v<odd_diagonal8>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #32, #30
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #62, #2
    str x<pack1>, [x0, #56]
    ubfx x<pack0>, x<carry>, #2, #28
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #28, #30
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #58, #6
    str x<pack0>, [x0, #64]
    ubfx x<pack1>, x<carry>, #6, #24
    smull v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits5>.2s
    smull v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits0>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits0>.2s, v<b_odd5>.2s
    smull x<scalar_sum0>, w<a_sum10>, w<b_sum_pair0>
    smull x<scalar_sum1>, w<a_sum11>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum1>, w<a_sum0>, w<b_sum_high>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal10>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal8>.16b, v<odd_diagonal10>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #24, #30
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #54, #10
    str x<pack1>, [x0, #72]
    ubfx x<pack0>, x<carry>, #10, #20
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #20, #30
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #50, #14
    str x<pack0>, [x0, #80]
    ubfx x<pack1>, x<carry>, #14, #16
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits0>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd0>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd0>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits0>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd0>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits1>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits1>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd0>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair0>
    lsr x<b_sum_high>, x<b_sum_pair0>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair1>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair1>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum1>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum2>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum0>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum1>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal12>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal10>.16b, v<odd_diagonal12>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #16, #30
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #46, #18
    str x<pack1>, [x0, #88]
    ubfx x<pack0>, x<carry>, #18, #12
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #12, #30
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #42, #22
    str x<pack0>, [x0, #96]
    ubfx x<pack1>, x<carry>, #22, #8
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits1>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd1>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd1>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits1>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd1>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits2>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits2>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd1>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair1>
    lsr x<b_sum_high>, x<b_sum_pair1>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair2>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair2>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum3>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum4>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum2>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum3>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal14>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal12>.16b, v<odd_diagonal14>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #8, #30
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #38, #26
    str x<pack1>, [x0, #104]
    ubfx x<pack0>, x<carry>, #26, #4
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #4, #30
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #34, #30
    str x<pack0>, [x0, #112]
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits2>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd2>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd2>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits2>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd2>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits3>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits3>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd2>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair2>
    lsr x<b_sum_high>, x<b_sum_pair2>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair3>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair3>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum5>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum6>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum4>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum5>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal16>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal14>.16b, v<odd_diagonal16>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    mov x<pack1>, x<carry>
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #30, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #60, #4
    str x<pack1>, [x0, #120]
    ubfx x<pack0>, x<carry>, #4, #26
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #26, #30
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits3>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd3>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd3>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits3>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd3>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits4>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits4>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd3>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair3>
    lsr x<b_sum_high>, x<b_sum_pair3>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair4>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair4>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum7>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum8>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum6>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum7>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal18>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal16>.16b, v<odd_diagonal18>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #56, #8
    str x<pack0>, [x0, #128]
    ubfx x<pack1>, x<carry>, #8, #22
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #22, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #52, #12
    str x<pack1>, [x0, #136]
    ubfx x<pack0>, x<carry>, #12, #18
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #18, #30
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits4>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd4>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd4>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits4>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd4>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits5>.2s
    smlal v<diagonal1>.2d, v<a_digits5>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd4>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair4>
    lsr x<b_sum_high>, x<b_sum_pair4>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair5>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair5>, x<scalar_sum1>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum9>, w<b_sum_high>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum10>, w<b_sum_high>, x<scalar_sum1>
    smaddl x<scalar_sum0>, w<a_sum8>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum9>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal20>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal18>.16b, v<odd_diagonal20>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #48, #16
    str x<pack0>, [x0, #144]
    ubfx x<pack1>, x<carry>, #16, #14
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #14, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #44, #20
    str x<pack1>, [x0, #152]
    ubfx x<pack0>, x<carry>, #20, #10
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #10, #30
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits5>.2s
    smlal v<diagonal0>.2d, v<a_odd5>.2s, v<b_odd5>.2s
    smlal v<diagonal0>.2d, v<a_digits5>.2s, v<b_digits6>.2s
    smull v<diagonal1>.2d, v<a_digits6>.2s, v<b_odd5>.2s
    smlal v<diagonal1>.2d, v<a_odd5>.2s, v<b_digits6>.2s
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair5>
    lsr x<b_sum_high>, x<b_sum_pair5>, #32
    smaddl x<scalar_sum0>, w<a_sum11>, w<b_sum_high>, x<scalar_sum0>
    smull x<scalar_sum1>, w<a_sum12>, w<b_sum_high>
    smaddl x<scalar_sum0>, w<a_sum10>, w<b_sum_pair6>, x<scalar_sum0>
    smaddl x<scalar_sum1>, w<a_sum11>, w<b_sum_pair6>, x<scalar_sum1>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal22>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal20>.16b, v<odd_diagonal22>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #40, #24
    str x<pack0>, [x0, #160]
    ubfx x<pack1>, x<carry>, #24, #6
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #6, #30
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #36, #28
    str x<pack1>, [x0, #168]
    ubfx x<pack0>, x<carry>, #28, #2
    umov x<raw>, v<total_diagonals>.d[1]
    sub x<raw>, x<scalar_sum1>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #2, #30
    smull v<diagonal0>.2d, v<a_digits6>.2s, v<b_digits6>.2s
    movi v<diagonal1>.16b, #0
    smull x<scalar_sum0>, w<a_sum12>, w<b_sum_pair6>
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal24>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    ext v<delayed_odd>.16b, v<odd_diagonal22>.16b, v<odd_diagonal24>.16b, #8
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<raw>, v<even_coefficients>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #32, #30
    umov x<raw>, v<total_diagonals>.d[0]
    sub x<raw>, x<scalar_sum0>, x<raw>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #62, #2
    str x<pack0>, [x0, #176]
    ubfx x<pack1>, x<carry>, #2, #28
    umov x<raw>, v<even_coefficients>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #28, #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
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
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
