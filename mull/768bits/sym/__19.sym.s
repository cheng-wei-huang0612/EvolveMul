// @id: mull_768bits__19
// @tags: karatsuba, nested-parity, signed-radix30, neon, scalar-sum, vector-pack, scalar-row-state, streaming-input
// @parent: mull_768bits__18
// @note: Refine the vector-packed Karatsuba dataflow with scalar-row-state, streaming-input.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned product, disjoint eight-byte-aligned buffers.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
slothy_zone0_begin:
    movi v<zero>.16b, #0
    mov x<shift_low>, #250
    movk x<shift_low>, #252, lsl #32
    fmov d<shift_right>, x<shift_low>
    mov x<shift_high>, #254
    ins v<shift_right>.d[1], x<shift_high>
    movi v<word_width>.4s, #32
    add v<shift_left>.4s, v<shift_right>.4s, v<word_width>.4s
    ldr q<load>, [x1]
    ext v<window>.16b, v<zero>.16b, v<load>.16b, #15
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits0>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits0>.16b, v<a_digits0>.16b, #8
    add v<vertical>.4s, v<a_digits0>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits0>.4s, v<a_digits0>.4s
    zip1 v<a_fold0>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum0>, v<all_sums>.s[0]
    ldr q<load>, [x2]
    ext v<window>.16b, v<zero>.16b, v<load>.16b, #15
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits0>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits0>.16b, v<b_digits0>.16b, #8
    add v<vertical>.4s, v<b_digits0>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits0>.4s, v<b_digits0>.4s
    zip1 v<b_fold0>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum0>, v<all_sums>.s[0]
    ldr q<window>, [x1, #14]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits1>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits1>.16b, v<a_digits1>.16b, #8
    add v<vertical>.4s, v<a_digits1>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits1>.4s, v<a_digits1>.4s
    zip1 v<a_fold1>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum1>, v<all_sums>.s[0]
    ldr q<window>, [x2, #14]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits1>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits1>.16b, v<b_digits1>.16b, #8
    add v<vertical>.4s, v<b_digits1>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits1>.4s, v<b_digits1>.4s
    zip1 v<b_fold1>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum1>, v<all_sums>.s[0]
    smull2 v<leaf_odd0>.2d, v<a_digits0>.4s, v<b_digits0>.4s
    smull v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits0>.2s
    smull v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold0>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<zero>.2d
    sub v<diagonal_odd0>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd0>.2d, v<diagonal_odd0>.2d, v<leaf_odd0>.2d
    uzp2 v<odd_diag_delay>.2d, v<zero>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd0>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd0>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum0>, w<b_sum0>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high0>, v<leaf_rows>.d[1]
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high0>
    umov x<carry>, v<even_coefficients>.d[0]
    mov x<pack0>, x<carry>
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<even_row>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #30, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #60, #4
    str x<pack0>, [x0, #0]
    ubfx x<pack1>, x<carry>, #4, #26
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #26, #30
    ldr q<window>, [x1, #29]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits2>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits2>.16b, v<a_digits2>.16b, #8
    add v<vertical>.4s, v<a_digits2>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits2>.4s, v<a_digits2>.4s
    zip1 v<a_fold2>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum2>, v<all_sums>.s[0]
    ldr q<window>, [x2, #29]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits2>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits2>.16b, v<b_digits2>.16b, #8
    add v<vertical>.4s, v<b_digits2>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits2>.4s, v<b_digits2>.4s
    zip1 v<b_fold2>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum2>, v<all_sums>.s[0]
    smull2 v<leaf_odd1>.2d, v<a_digits1>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd1>.2d, v<a_digits0>.4s, v<b_digits1>.4s
    smull v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits1>.2s
    smull v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold1>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd0>.2d
    sub v<diagonal_odd1>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd1>.2d, v<diagonal_odd1>.2d, v<leaf_odd1>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd0>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd1>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd1>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold1>.4s
    smull x<sum_leaf>, w<a_sum1>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum1>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high1>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high0>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high1>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #56, #8
    str x<pack1>, [x0, #8]
    ubfx x<pack0>, x<carry>, #8, #22
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #22, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #52, #12
    str x<pack0>, [x0, #16]
    ubfx x<pack1>, x<carry>, #12, #18
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #18, #30
    ldr q<window>, [x1, #44]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits3>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits3>.16b, v<a_digits3>.16b, #8
    add v<vertical>.4s, v<a_digits3>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits3>.4s, v<a_digits3>.4s
    zip1 v<a_fold3>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum3>, v<all_sums>.s[0]
    ldr q<window>, [x2, #44]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits3>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits3>.16b, v<b_digits3>.16b, #8
    add v<vertical>.4s, v<b_digits3>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits3>.4s, v<b_digits3>.4s
    zip1 v<b_fold3>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum3>, v<all_sums>.s[0]
    smull2 v<leaf_odd2>.2d, v<a_digits2>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits1>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits0>.4s, v<b_digits2>.4s
    smull v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits2>.2s
    smull v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold2>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd1>.2d
    sub v<diagonal_odd2>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd2>.2d, v<diagonal_odd2>.2d, v<leaf_odd2>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd1>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd2>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd2>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold2>.4s
    smull x<sum_leaf>, w<a_sum2>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum2>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high2>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high1>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high2>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #48, #16
    str x<pack1>, [x0, #24]
    ubfx x<pack0>, x<carry>, #16, #14
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #14, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #44, #20
    str x<pack0>, [x0, #32]
    ubfx x<pack1>, x<carry>, #20, #10
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #10, #30
    ldr q<window>, [x1, #59]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits4>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits4>.16b, v<a_digits4>.16b, #8
    add v<vertical>.4s, v<a_digits4>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits4>.4s, v<a_digits4>.4s
    zip1 v<a_fold4>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum4>, v<all_sums>.s[0]
    ldr q<window>, [x2, #59]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits4>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits4>.16b, v<b_digits4>.16b, #8
    add v<vertical>.4s, v<b_digits4>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits4>.4s, v<b_digits4>.4s
    zip1 v<b_fold4>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum4>, v<all_sums>.s[0]
    smull2 v<leaf_odd3>.2d, v<a_digits3>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits2>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits1>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd3>.2d, v<a_digits0>.4s, v<b_digits3>.4s
    smull v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits3>.2s
    smull v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold3>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd2>.2d
    sub v<diagonal_odd3>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd3>.2d, v<diagonal_odd3>.2d, v<leaf_odd3>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd2>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd3>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd3>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold0>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold1>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold2>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold3>.4s
    smull x<sum_leaf>, w<a_sum3>, w<b_sum0>
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum1>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum2>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum3>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high3>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high2>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high3>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #40, #24
    str x<pack1>, [x0, #40]
    ubfx x<pack0>, x<carry>, #24, #6
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #6, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #36, #28
    str x<pack0>, [x0, #48]
    ubfx x<pack1>, x<carry>, #28, #2
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #2, #30
    ldr q<window>, [x1, #74]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits5>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<a_digits5>.16b, v<a_digits5>.16b, #8
    add v<vertical>.4s, v<a_digits5>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<a_digits5>.4s, v<a_digits5>.4s
    zip1 v<a_fold5>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum5>, v<all_sums>.s[0]
    ldr q<window>, [x2, #74]
    ext v<next_word>.16b, v<window>.16b, v<window>.16b, #4
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits5>.4s, v<recoding_window>.4s, #2
    ext v<rotated_digits>.16b, v<b_digits5>.16b, v<b_digits5>.16b, #8
    add v<vertical>.4s, v<b_digits5>.4s, v<rotated_digits>.4s
    addp v<horizontal>.4s, v<b_digits5>.4s, v<b_digits5>.4s
    zip1 v<b_fold5>.2d, v<vertical>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum5>, v<all_sums>.s[0]
    smull2 v<leaf_odd4>.2d, v<a_digits4>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits3>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits2>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits1>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits0>.4s, v<b_digits4>.4s
    smull v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits4>.2s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold4>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd3>.2d
    sub v<diagonal_odd4>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd4>.2d, v<diagonal_odd4>.2d, v<leaf_odd4>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd3>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd4>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd4>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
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
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high4>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high3>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high4>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #32, #30
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #62, #2
    str x<pack1>, [x0, #56]
    ubfx x<pack0>, x<carry>, #2, #28
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #28, #30
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #58, #6
    str x<pack0>, [x0, #64]
    ubfx x<pack1>, x<carry>, #6, #24
    ldr x<input_tail>, [x1, #88]
    lsr x<input_low>, x<input_tail>, #14
    lsr x<input_high>, x<input_tail>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a_digits6>, x<input_low>
    srshr v<a_digits6>.4s, v<a_digits6>.4s, #2
    addp v<horizontal>.4s, v<a_digits6>.4s, v<a_digits6>.4s
    zip1 v<a_fold6>.2d, v<a_digits6>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<a_sum6>, v<all_sums>.s[0]
    ldr x<input_tail>, [x2, #88]
    lsr x<input_low>, x<input_tail>, #14
    lsr x<input_high>, x<input_tail>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b_digits6>, x<input_low>
    srshr v<b_digits6>.4s, v<b_digits6>.4s, #2
    addp v<horizontal>.4s, v<b_digits6>.4s, v<b_digits6>.4s
    zip1 v<b_fold6>.2d, v<b_digits6>.2d, v<horizontal>.2d
    addp v<all_sums>.4s, v<horizontal>.4s, v<horizontal>.4s
    umov w<b_sum6>, v<all_sums>.s[0]
    smull2 v<leaf_odd5>.2d, v<a_digits5>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits4>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits3>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits2>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits1>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits0>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits5>.2s
    smull v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold5>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd4>.2d
    sub v<diagonal_odd5>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd5>.2d, v<diagonal_odd5>.2d, v<leaf_odd5>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd4>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd5>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd5>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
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
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high5>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high4>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high5>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #24, #30
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #54, #10
    str x<pack1>, [x0, #72]
    ubfx x<pack0>, x<carry>, #10, #20
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #20, #30
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #50, #14
    str x<pack0>, [x0, #80]
    ubfx x<pack1>, x<carry>, #14, #16
    smull2 v<leaf_odd6>.2d, v<a_digits5>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits4>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits3>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits2>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd6>.2d, v<a_digits1>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd5>.2d
    sub v<diagonal_odd6>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd6>.2d, v<diagonal_odd6>.2d, v<leaf_odd6>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd5>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd6>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd6>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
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
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high6>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high5>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high6>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #16, #30
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #46, #18
    str x<pack1>, [x0, #88]
    ubfx x<pack0>, x<carry>, #18, #12
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #12, #30
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #42, #22
    str x<pack0>, [x0, #96]
    ubfx x<pack1>, x<carry>, #22, #8
    smull2 v<leaf_odd7>.2d, v<a_digits5>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits4>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits3>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd7>.2d, v<a_digits2>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd6>.2d
    sub v<diagonal_odd7>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd7>.2d, v<diagonal_odd7>.2d, v<leaf_odd7>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd6>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd7>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd7>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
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
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high7>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high6>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high7>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #8, #30
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #38, #26
    str x<pack1>, [x0, #104]
    ubfx x<pack0>, x<carry>, #26, #4
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #4, #30
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #34, #30
    str x<pack0>, [x0, #112]
    smull2 v<leaf_odd8>.2d, v<a_digits5>.4s, v<b_digits3>.4s
    smlal2 v<leaf_odd8>.2d, v<a_digits4>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd8>.2d, v<a_digits3>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd7>.2d
    sub v<diagonal_odd8>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd8>.2d, v<diagonal_odd8>.2d, v<leaf_odd8>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd7>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd8>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd8>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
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
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high8>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high7>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high8>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    mov x<pack1>, x<carry>
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #30, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #60, #4
    str x<pack1>, [x0, #120]
    ubfx x<pack0>, x<carry>, #4, #26
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #26, #30
    smull2 v<leaf_odd9>.2d, v<a_digits5>.4s, v<b_digits4>.4s
    smlal2 v<leaf_odd9>.2d, v<a_digits4>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd8>.2d
    sub v<diagonal_odd9>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd9>.2d, v<diagonal_odd9>.2d, v<leaf_odd9>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd8>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd9>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd9>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold3>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum3>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum4>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high9>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high8>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high9>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #56, #8
    str x<pack0>, [x0, #128]
    ubfx x<pack1>, x<carry>, #8, #22
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #22, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #52, #12
    str x<pack1>, [x0, #136]
    ubfx x<pack0>, x<carry>, #12, #18
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #18, #30
    smull2 v<leaf_odd10>.2d, v<a_digits5>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd9>.2d
    sub v<diagonal_odd10>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd10>.2d, v<diagonal_odd10>.2d, v<leaf_odd10>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd9>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd10>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd10>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold4>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum4>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum5>, x<sum_leaf>
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high10>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high9>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high10>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #48, #16
    str x<pack0>, [x0, #144]
    ubfx x<pack1>, x<carry>, #16, #14
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #14, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #44, #20
    str x<pack1>, [x0, #152]
    ubfx x<pack0>, x<carry>, #20, #10
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #10, #30
    movi v<leaf_odd11>.16b, #0
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold6>.2s
    add v<diagonal_even>.2d, v<leaf_even>.2d, v<leaf_odd10>.2d
    sub v<diagonal_odd11>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<diagonal_odd11>.2d, v<diagonal_odd11>.2d, v<leaf_odd11>.2d
    uzp2 v<odd_diag_delay>.2d, v<diagonal_odd10>.2d, v<diagonal_even>.2d
    addp v<total_diagonals>.2d, v<diagonal_even>.2d, v<diagonal_odd11>.2d
    uzp1 v<even_diag_seq>.2d, v<diagonal_even>.2d, v<diagonal_odd11>.2d
    add v<even_coefficients>.2d, v<even_diag_seq>.2d, v<odd_diag_delay>.2d
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold5>.4s
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold6>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum5>
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high11>, v<leaf_rows>.d[1]
    add x<scalar_sum0>, x<even_row>, x<row_high10>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high11>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #40, #24
    str x<pack0>, [x0, #160]
    ubfx x<pack1>, x<carry>, #24, #6
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #6, #30
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #36, #28
    str x<pack1>, [x0, #168]
    ubfx x<pack0>, x<carry>, #28, #2
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #2, #30
    smull v<last_diag>.2d, v<a_fold6>.2s, v<b_fold6>.2s
    smull2 v<last_row>.2d, v<a_fold6>.4s, v<b_fold6>.4s
    umov x<odd_before>, v<diagonal_odd11>.d[1]
    umov x<raw>, v<last_diag>.d[0]
    add x<even_coefficient>, x<raw>, x<odd_before>
    add x<carry>, x<even_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #32, #30
    addp v<last_totals>.2d, v<last_diag>.2d, v<last_diag>.2d
    umov x<last_row>, v<last_row>.d[0]
    umov x<diag_total>, v<last_totals>.d[0]
    sub x<odd_coefficient>, x<last_row>, x<diag_total>
    add x<carry>, x<odd_coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #62, #2
    str x<pack0>, [x0, #176]
    ubfx x<pack1>, x<carry>, #2, #28
    umov x<raw>, v<last_diag>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #28, #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
