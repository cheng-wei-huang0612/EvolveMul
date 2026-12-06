// @id: mull_768bits__15
// @tags: karatsuba, signed-radix30, radix60-carry, neon, fmov-pack
// @parent: mull_768bits__14
// @note: Fold two signed coefficients into each radix-60 carry step.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned product, disjoint eight-byte-aligned buffers.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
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
    addp v<pair_sums>.4s, v<a_digits0>.4s, v<a_digits1>.4s
    zip1 v<a0>.2d, v<a_digits0>.2d, v<pair_sums>.2d
    ext v<before_a>.16b, v<zero>.16b, v<pair_sums>.16b, #12
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a1>.2d, v<a_digits0>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits1>.4s, v<a_digits2>.4s
    zip1 v<a2>.2d, v<a_digits1>.2d, v<pair_sums>.2d
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a3>.2d, v<a_digits1>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits2>.4s, v<a_digits3>.4s
    zip1 v<a4>.2d, v<a_digits2>.2d, v<pair_sums>.2d
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a5>.2d, v<a_digits2>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits3>.4s, v<a_digits4>.4s
    zip1 v<a6>.2d, v<a_digits3>.2d, v<pair_sums>.2d
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a7>.2d, v<a_digits3>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits4>.4s, v<a_digits5>.4s
    zip1 v<a8>.2d, v<a_digits4>.2d, v<pair_sums>.2d
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a9>.2d, v<a_digits4>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits5>.4s, v<a_digits6>.4s
    zip1 v<a10>.2d, v<a_digits5>.2d, v<pair_sums>.2d
    ext v<shifted_sums>.16b, v<pair_sums>.16b, v<pair_sums>.16b, #12
    zip2 v<a11>.2d, v<a_digits5>.2d, v<shifted_sums>.2d
    addp v<pair_sums>.4s, v<a_digits6>.4s, v<zero>.4s
    zip1 v<a12>.2d, v<a_digits6>.2d, v<pair_sums>.2d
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
    addp v<pair_sums>.4s, v<b_digits0>.4s, v<b_digits0>.4s
    zip1 v<b0>.2d, v<b_digits0>.2d, v<pair_sums>.2d
    ext v<b1>.16b, v<b_digits0>.16b, v<b_digits0>.16b, #8
    addp v<pair_sums>.4s, v<b_digits1>.4s, v<b_digits1>.4s
    zip1 v<b2>.2d, v<b_digits1>.2d, v<pair_sums>.2d
    ext v<b3>.16b, v<b_digits1>.16b, v<b_digits1>.16b, #8
    addp v<pair_sums>.4s, v<b_digits2>.4s, v<b_digits2>.4s
    zip1 v<b4>.2d, v<b_digits2>.2d, v<pair_sums>.2d
    ext v<b5>.16b, v<b_digits2>.16b, v<b_digits2>.16b, #8
    addp v<pair_sums>.4s, v<b_digits3>.4s, v<b_digits3>.4s
    zip1 v<b6>.2d, v<b_digits3>.2d, v<pair_sums>.2d
    ext v<b7>.16b, v<b_digits3>.16b, v<b_digits3>.16b, #8
    addp v<pair_sums>.4s, v<b_digits4>.4s, v<b_digits4>.4s
    zip1 v<b8>.2d, v<b_digits4>.2d, v<pair_sums>.2d
    ext v<b9>.16b, v<b_digits4>.16b, v<b_digits4>.16b, #8
    addp v<pair_sums>.4s, v<b_digits5>.4s, v<b_digits5>.4s
    zip1 v<b10>.2d, v<b_digits5>.2d, v<pair_sums>.2d
    ext v<b11>.16b, v<b_digits5>.16b, v<b_digits5>.16b, #8
    addp v<pair_sums>.4s, v<b_digits6>.4s, v<b_digits6>.4s
    zip1 v<b12>.2d, v<b_digits6>.2d, v<pair_sums>.2d
    smull v<diagonal0>.2d, v<a0>.2s, v<b0>.2s
    smull v<diagonal1>.2d, v<a1>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b1>.2s
    smull2 v<sum_product>.2d, v<a0>.4s, v<b0>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b0>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal0>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<zero>.2d, v<odd_diagonal0>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<zero>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state0>.2d, v<odd_diagonal0>.2d, v<pair_high>.2d
    umov x<carry>, v<chunks>.d[0]
    mov x<pack0>, x<carry>
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #60, #4
    str x<pack0>, [x0, #0]
    ubfx x<pack1>, x<carry>, #4, #56
    smull v<diagonal0>.2d, v<a2>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b2>.2s
    smull v<diagonal1>.2d, v<a3>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b3>.2s
    smull2 v<sum_product>.2d, v<a2>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b2>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b2>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal2>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state0>.2d, v<odd_diagonal2>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state0>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state2>.2d, v<odd_diagonal2>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #56, #8
    str x<pack1>, [x0, #8]
    ubfx x<pack0>, x<carry>, #8, #52
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #52, #12
    str x<pack0>, [x0, #16]
    ubfx x<pack1>, x<carry>, #12, #48
    smull v<diagonal0>.2d, v<a4>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b4>.2s
    smull v<diagonal1>.2d, v<a5>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b5>.2s
    smull2 v<sum_product>.2d, v<a4>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b4>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b4>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal4>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state2>.2d, v<odd_diagonal4>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state2>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state4>.2d, v<odd_diagonal4>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #48, #16
    str x<pack1>, [x0, #24]
    ubfx x<pack0>, x<carry>, #16, #44
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #44, #20
    str x<pack0>, [x0, #32]
    ubfx x<pack1>, x<carry>, #20, #40
    smull v<diagonal0>.2d, v<a6>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b6>.2s
    smull v<diagonal1>.2d, v<a7>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b7>.2s
    smull2 v<sum_product>.2d, v<a6>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b6>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b6>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal6>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state4>.2d, v<odd_diagonal6>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state4>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state6>.2d, v<odd_diagonal6>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #40, #24
    str x<pack1>, [x0, #40]
    ubfx x<pack0>, x<carry>, #24, #36
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #36, #28
    str x<pack0>, [x0, #48]
    ubfx x<pack1>, x<carry>, #28, #32
    smull v<diagonal0>.2d, v<a8>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b8>.2s
    smull v<diagonal1>.2d, v<a9>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b9>.2s
    smull2 v<sum_product>.2d, v<a8>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b8>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b8>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal8>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state6>.2d, v<odd_diagonal8>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state6>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state8>.2d, v<odd_diagonal8>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #32, #32
    str x<pack1>, [x0, #56]
    ubfx x<pack0>, x<carry>, #32, #28
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #28, #36
    str x<pack0>, [x0, #64]
    ubfx x<pack1>, x<carry>, #36, #24
    smull v<diagonal0>.2d, v<a10>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b10>.2s
    smull v<diagonal1>.2d, v<a11>.2s, v<b0>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a0>.2s, v<b11>.2s
    smull2 v<sum_product>.2d, v<a10>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b10>.s[2]
    smlal v<sum_product>.2d, v<before_a>.2s, v<b10>.s[3]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal10>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state8>.2d, v<odd_diagonal10>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state8>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state10>.2d, v<odd_diagonal10>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #24, #40
    str x<pack1>, [x0, #72]
    ubfx x<pack0>, x<carry>, #40, #20
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #20, #44
    str x<pack0>, [x0, #80]
    ubfx x<pack1>, x<carry>, #44, #16
    smull v<diagonal0>.2d, v<a12>.2s, v<b0>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b1>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a1>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a0>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b1>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b2>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a2>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a1>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b0>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b0>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a1>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a0>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal12>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state10>.2d, v<odd_diagonal12>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state10>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state12>.2d, v<odd_diagonal12>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #16, #48
    str x<pack1>, [x0, #88]
    ubfx x<pack0>, x<carry>, #48, #12
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #12, #52
    str x<pack0>, [x0, #96]
    ubfx x<pack1>, x<carry>, #52, #8
    smull v<diagonal0>.2d, v<a12>.2s, v<b2>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b3>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a3>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a2>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b3>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b4>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a4>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a3>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b2>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b2>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a3>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a2>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal14>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state12>.2d, v<odd_diagonal14>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state12>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state14>.2d, v<odd_diagonal14>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #8, #56
    str x<pack1>, [x0, #104]
    ubfx x<pack0>, x<carry>, #56, #4
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #4, #60
    str x<pack0>, [x0, #112]
    smull v<diagonal0>.2d, v<a12>.2s, v<b4>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b5>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a5>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a4>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b5>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b6>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a6>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a5>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b4>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b4>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a5>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a4>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal16>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state14>.2d, v<odd_diagonal16>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state14>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state16>.2d, v<odd_diagonal16>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    mov x<pack1>, x<carry>
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #60, #4
    str x<pack1>, [x0, #120]
    ubfx x<pack0>, x<carry>, #4, #56
    smull v<diagonal0>.2d, v<a12>.2s, v<b6>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b7>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a7>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a6>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b7>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b8>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a8>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a7>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b6>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b6>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a7>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a6>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal18>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state16>.2d, v<odd_diagonal18>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state16>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state18>.2d, v<odd_diagonal18>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #56, #8
    str x<pack0>, [x0, #128]
    ubfx x<pack1>, x<carry>, #8, #52
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #52, #12
    str x<pack1>, [x0, #136]
    ubfx x<pack0>, x<carry>, #12, #48
    smull v<diagonal0>.2d, v<a12>.2s, v<b8>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b9>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a9>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a8>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b9>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b10>.2s
    smlal v<diagonal1>.2d, v<a10>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a9>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b8>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b8>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a9>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a8>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal20>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state18>.2d, v<odd_diagonal20>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state18>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state20>.2d, v<odd_diagonal20>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #48, #16
    str x<pack0>, [x0, #144]
    ubfx x<pack1>, x<carry>, #16, #44
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #44, #20
    str x<pack1>, [x0, #152]
    ubfx x<pack0>, x<carry>, #20, #40
    smull v<diagonal0>.2d, v<a12>.2s, v<b10>.2s
    smlal v<diagonal0>.2d, v<a11>.2s, v<b11>.2s
    smlal v<diagonal0>.2d, v<a10>.2s, v<b12>.2s
    smull v<diagonal1>.2d, v<a12>.2s, v<b11>.2s
    smlal v<diagonal1>.2d, v<a11>.2s, v<b12>.2s
    smull2 v<sum_product>.2d, v<a12>.4s, v<b10>.s[2]
    smlal2 v<sum_product>.2d, v<a11>.4s, v<b10>.s[3]
    smlal2 v<sum_product>.2d, v<a10>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal22>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state20>.2d, v<odd_diagonal22>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state20>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    zip2 v<state22>.2d, v<odd_diagonal22>.2d, v<pair_high>.2d
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #40, #24
    str x<pack0>, [x0, #160]
    ubfx x<pack1>, x<carry>, #24, #36
    umov x<raw>, v<chunks>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #36, #28
    str x<pack1>, [x0, #168]
    ubfx x<pack0>, x<carry>, #28, #32
    smull v<diagonal0>.2d, v<a12>.2s, v<b12>.2s
    movi v<diagonal1>.16b, #0
    smull2 v<sum_product>.2d, v<a12>.4s, v<b12>.s[2]
    addp v<total_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    sub v<odd_coefficients>.2d, v<sum_product>.2d, v<total_diagonals>.2d
    uzp1 v<even_diagonals>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    uzp2 v<odd_diagonal24>.2d, v<diagonal0>.2d, v<diagonal1>.2d
    zip1 v<delayed_odd>.2d, v<state22>.2d, v<odd_diagonal24>.2d
    add v<even_coefficients>.2d, v<even_diagonals>.2d, v<delayed_odd>.2d
    umov x<tail>, v<even_coefficients>.d[1]
    ssra v<odd_coefficients>.2d, v<even_coefficients>.2d, #30
    sshr v<pair_high>.2d, v<odd_coefficients>.2d, #30
    sli v<even_coefficients>.2d, v<odd_coefficients>.2d, #30
    shl v<low_bits>.2d, v<even_coefficients>.2d, #4
    ushr v<low_bits>.2d, v<low_bits>.2d, #4
    ext v<delayed_high>.16b, v<state22>.16b, v<pair_high>.16b, #8
    add v<chunks>.2d, v<low_bits>.2d, v<delayed_high>.2d
    umov x<high_tail>, v<pair_high>.d[0]
    add x<tail>, x<tail>, x<high_tail>
    umov x<raw>, v<chunks>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #60
    bfi x<pack0>, x<carry>, #32, #32
    str x<pack0>, [x0, #176]
    ubfx x<pack1>, x<carry>, #32, #28
    add x<carry>, x<tail>, x<carry>, asr #60
    bfi x<pack1>, x<carry>, #28, #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
