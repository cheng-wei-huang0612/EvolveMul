// @id: mull_768bits__17
// @tags: karatsuba, nested-parity, signed-radix30, neon, scalar-sum, fmov-pack
// @parent: mull_768bits__16
// @note: Pack both 7+6 splits into shared vectors and stream the recursive recombination.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned product, disjoint eight-byte-aligned buffers.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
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
    ext v<rotated_digits>.16b, v<a_digits0>.16b, v<a_digits0>.16b, #8
    add v<vertical>.4s, v<a_digits0>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits0>.4s, v<a_digits0>.4s
    zip1 v<a_fold0>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum0>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<a_digits1>.16b, v<a_digits1>.16b, #8
    add v<vertical>.4s, v<a_digits1>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits1>.4s, v<a_digits1>.4s
    zip1 v<a_fold1>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum1>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<a_digits2>.16b, v<a_digits2>.16b, #8
    add v<vertical>.4s, v<a_digits2>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits2>.4s, v<a_digits2>.4s
    zip1 v<a_fold2>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum2>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<a_digits3>.16b, v<a_digits3>.16b, #8
    add v<vertical>.4s, v<a_digits3>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits3>.4s, v<a_digits3>.4s
    zip1 v<a_fold3>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum3>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<a_digits4>.16b, v<a_digits4>.16b, #8
    add v<vertical>.4s, v<a_digits4>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits4>.4s, v<a_digits4>.4s
    zip1 v<a_fold4>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum4>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<a_digits5>.16b, v<a_digits5>.16b, #8
    add v<vertical>.4s, v<a_digits5>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits5>.4s, v<a_digits5>.4s
    zip1 v<a_fold5>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum5>, v<all_sums>.s[0]
    addp v<horizontal>.4s, v<a_digits6>.4s, v<a_digits6>.4s
    zip1 v<a_fold6>.2d, v<a_digits6>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum6>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits0>.16b, v<b_digits0>.16b, #8
    add v<vertical>.4s, v<b_digits0>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits0>.4s, v<b_digits0>.4s
    zip1 v<b_fold0>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum0>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits1>.16b, v<b_digits1>.16b, #8
    add v<vertical>.4s, v<b_digits1>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits1>.4s, v<b_digits1>.4s
    zip1 v<b_fold1>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum1>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits2>.16b, v<b_digits2>.16b, #8
    add v<vertical>.4s, v<b_digits2>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits2>.4s, v<b_digits2>.4s
    zip1 v<b_fold2>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum2>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits3>.16b, v<b_digits3>.16b, #8
    add v<vertical>.4s, v<b_digits3>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits3>.4s, v<b_digits3>.4s
    zip1 v<b_fold3>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum3>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits4>.16b, v<b_digits4>.16b, #8
    add v<vertical>.4s, v<b_digits4>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits4>.4s, v<b_digits4>.4s
    zip1 v<b_fold4>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum4>, v<all_sums>.s[0]
    ext v<rotated_digits>.16b, v<b_digits5>.16b, v<b_digits5>.16b, #8
    add v<vertical>.4s, v<b_digits5>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits5>.4s, v<b_digits5>.4s
    zip1 v<b_fold5>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum5>, v<all_sums>.s[0]
    addp v<horizontal>.4s, v<b_digits6>.4s, v<b_digits6>.4s
    zip1 v<b_fold6>.2d, v<b_digits6>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum6>, v<all_sums>.s[0]
    smull v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits0>.2s
    smull2 v<leaf_odd0>.2d, v<a_digits0>.4s, v<b_digits0>.4s
    smull v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold0>.2s
    smull2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum0>, w<b_sum0>
    umov x<prev_row>, v<zero>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<zero>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd0>.2d
    zip2 v<row_and_odd0>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<zero>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits1>.2s
    smull2 v<leaf_odd1>.2d, v<a_digits1>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd1>.2d, v<a_digits0>.4s, v<b_digits1>.4s
    smull v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold1>.2s
    smull2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold1>.4s
    smull x<sum_leaf>, w<a_sum1>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum1>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd0>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd0>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd1>.2d
    zip2 v<row_and_odd1>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd0>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits2>.2s
    smull2 v<leaf_odd2>.2d, v<a_digits2>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits1>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits0>.4s, v<b_digits2>.4s
    smull v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold2>.2s
    smull2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold2>.4s
    smull x<sum_leaf>, w<a_sum2>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum2>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd1>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd1>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd2>.2d
    zip2 v<row_and_odd2>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd1>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits3>.2s
    smull2 v<leaf_odd3>.2d, v<a_digits3>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits2>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits1>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits0>.4s, v<b_digits3>.4s
    smull v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold3>.2s
    smull2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold3>.4s
    smull x<sum_leaf>, w<a_sum3>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum3>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd2>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd2>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd3>.2d
    zip2 v<row_and_odd3>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd2>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits4>.2s
    smull2 v<leaf_odd4>.2d, v<a_digits4>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits3>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits2>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits1>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits0>.4s, v<b_digits4>.4s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold4>.2s
    smull2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold4>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum3>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum4>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd3>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd3>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd4>.2d
    zip2 v<row_and_odd4>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd3>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits5>.2s
    smull2 v<leaf_odd5>.2d, v<a_digits5>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits4>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits3>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits2>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits1>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits0>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold5>.2s
    smull2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold5>.4s
    smull x<sum_leaf>, w<a_sum5>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum3>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum5>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd4>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd4>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd5>.2d
    zip2 v<row_and_odd5>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd4>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_fold6>.2s
    smull2 v<leaf_odd6>.2d, v<a_digits5>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits4>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits3>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits2>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits1>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum3>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd5>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd5>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd6>.2d
    zip2 v<row_and_odd6>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd5>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_fold6>.2s
    smull2 v<leaf_odd7>.2d, v<a_digits5>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits4>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits3>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits2>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum1>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum3>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd6>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd6>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd7>.2d
    zip2 v<row_and_odd7>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd6>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_fold6>.2s
    smull2 v<leaf_odd8>.2d, v<a_digits5>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd8>.2d, v<a_digits4>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd8>.2d, v<a_digits3>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum2>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum3>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd7>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd7>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd8>.2d
    zip2 v<row_and_odd8>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd7>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_fold6>.2s
    smull2 v<leaf_odd9>.2d, v<a_digits5>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd9>.2d, v<a_digits4>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum3>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd8>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd8>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd9>.2d
    zip2 v<row_and_odd9>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd8>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_fold6>.2s
    smull2 v<leaf_odd10>.2d, v<a_digits5>.4s, v<b_digits5>.4s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum4>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd9>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd9>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd10>.2d
    zip2 v<row_and_odd10>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd9>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_fold6>.2s
    movi v<leaf_odd11>.16b, #0
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold6>.2s
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum5>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum6>, x<sum_leaf>
    umov x<prev_row>, v<row_and_odd10>.d[0]
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<odd_row>, v<leaf_rows>.d[1]
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd10>.2d
    sub v<diagonal_odd>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd>.2d, v<diagonal_odd>.2d, v<leaf_odd11>.2d
    zip2 v<row_and_odd11>.2d, v<leaf_rows>.2d, v<diagonal_odd>.2d
    uzp2 v<odd_diag_delay>.2d, v<row_and_odd10>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    add x<scalar_sum0>, x<even_row>, x<prev_row>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<odd_row>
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
    smull v<last_diag>.2d, v<a_fold6>.2s, v<b_fold6>.2s
    smull2 v<last_row>.2d, v<a_fold6>.4s, v<b_fold6>.4s
    umov x<odd_before>, v<row_and_odd11>.d[1]
    umov x<raw>, v<last_diag>.d[0]
    add x<raw>, x<raw>, x<odd_before>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #32, #30
    addp v<last_totals>.2d, v<last_diag>.2d, v<last_diag>.2d
    umov x<raw>, v<last_row>.d[0]
    umov x<diag_total>, v<last_totals>.d[0]
    sub x<raw>, x<raw>, x<diag_total>
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #62, #2
    str x<pack0>, [x0, #176]
    ubfx x<pack1>, x<carry>, #2, #28
    umov x<raw>, v<last_diag>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #28, #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
