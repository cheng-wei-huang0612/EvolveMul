// @id: mull_768bits__21
// @tags: karatsuba, nested-parity, signed-radix30, neon, scalar-sum, vector-pack, scalar-row-state, streaming-input, limb-carry-blocked-fused, early-row-work-zip
// @parent: mull_768bits__20
// @note: Refine the vector-packed Karatsuba dataflow with scalar-row-state, streaming-input, limb-carry-blocked-fused, early-row-work-zip.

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
    smull2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum0>, w<b_sum0>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high0>, v<leaf_rows>.d[1]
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
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high0>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    mov x<limb_low>, x<even_coefficient>
    asr x<limb_high0>, x<even_coefficient>, #63
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<even_row>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #34
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #30
    adc x<limb_high0>, x<limb_high0>, x<high_part>
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #4
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #60
    adc x<limb_high0>, x<limb_high0>, x<high_part>
    str x<limb_low>, [x0, #0]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #26
    asr x<limb_high1>, x<odd_coefficient>, #38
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
    smull2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum1>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum1>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high1>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high0>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high1>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #8
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #56
    adc x<limb_high1>, x<limb_high1>, x<high_part>
    asr x<previous_sign>, x<limb_high0>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high0>
    adc x<limb_high1>, x<limb_high1>, x<previous_sign>
    str x<limb_low>, [x0, #8]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #22
    asr x<limb_high2>, x<odd_coefficient>, #42
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #12
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #52
    adc x<limb_high2>, x<limb_high2>, x<high_part>
    asr x<previous_sign>, x<limb_high1>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high1>
    adc x<limb_high2>, x<limb_high2>, x<previous_sign>
    str x<limb_low>, [x0, #16]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #18
    asr x<limb_high3>, x<odd_coefficient>, #46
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
    smull2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum2>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum2>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high2>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high1>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high2>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #16
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #48
    adc x<limb_high3>, x<limb_high3>, x<high_part>
    asr x<previous_sign>, x<limb_high2>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high2>
    adc x<limb_high3>, x<limb_high3>, x<previous_sign>
    str x<limb_low>, [x0, #24]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #14
    asr x<limb_high4>, x<odd_coefficient>, #50
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #20
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #44
    adc x<limb_high4>, x<limb_high4>, x<high_part>
    asr x<previous_sign>, x<limb_high3>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high3>
    adc x<limb_high4>, x<limb_high4>, x<previous_sign>
    str x<limb_low>, [x0, #32]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #10
    asr x<limb_high5>, x<odd_coefficient>, #54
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
    smull2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum3>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum3>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high3>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high2>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high3>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #24
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #40
    adc x<limb_high5>, x<limb_high5>, x<high_part>
    asr x<previous_sign>, x<limb_high4>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high4>
    adc x<limb_high5>, x<limb_high5>, x<previous_sign>
    str x<limb_low>, [x0, #40]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #6
    asr x<limb_high6>, x<odd_coefficient>, #58
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #28
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #36
    adc x<limb_high6>, x<limb_high6>, x<high_part>
    asr x<previous_sign>, x<limb_high5>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high5>
    adc x<limb_high6>, x<limb_high6>, x<previous_sign>
    str x<limb_low>, [x0, #48]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #2
    asr x<limb_high7>, x<odd_coefficient>, #62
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
    smull2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum4>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high4>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high3>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high4>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #32
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #32
    adc x<limb_high7>, x<limb_high7>, x<high_part>
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #2
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #62
    adc x<limb_high7>, x<limb_high7>, x<high_part>
    asr x<previous_sign>, x<limb_high6>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high6>
    adc x<limb_high7>, x<limb_high7>, x<previous_sign>
    str x<limb_low>, [x0, #56]
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    lsl x<limb_low>, x<even_coefficient>, #28
    asr x<limb_high8>, x<even_coefficient>, #36
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #6
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #58
    adc x<limb_high8>, x<limb_high8>, x<high_part>
    asr x<previous_sign>, x<limb_high7>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high7>
    adc x<limb_high8>, x<limb_high8>, x<previous_sign>
    str x<limb_low>, [x0, #64]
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
    smull2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum5>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum4>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum5>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high5>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high4>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high5>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    lsl x<limb_low>, x<even_coefficient>, #24
    asr x<limb_high9>, x<even_coefficient>, #40
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #10
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #54
    adc x<limb_high9>, x<limb_high9>, x<high_part>
    asr x<previous_sign>, x<limb_high8>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high8>
    adc x<limb_high9>, x<limb_high9>, x<previous_sign>
    str x<limb_low>, [x0, #72]
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    lsl x<limb_low>, x<even_coefficient>, #20
    asr x<limb_high10>, x<even_coefficient>, #44
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #14
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #50
    adc x<limb_high10>, x<limb_high10>, x<high_part>
    asr x<previous_sign>, x<limb_high9>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high9>
    adc x<limb_high10>, x<limb_high10>, x<previous_sign>
    str x<limb_low>, [x0, #80]
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum4>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum5>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high6>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high5>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high6>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    lsl x<limb_low>, x<even_coefficient>, #16
    asr x<limb_high11>, x<even_coefficient>, #48
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #18
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #46
    adc x<limb_high11>, x<limb_high11>, x<high_part>
    asr x<previous_sign>, x<limb_high10>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high10>
    adc x<limb_high11>, x<limb_high11>, x<previous_sign>
    str x<limb_low>, [x0, #88]
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    lsl x<limb_low>, x<even_coefficient>, #12
    asr x<limb_high12>, x<even_coefficient>, #52
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #22
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #42
    adc x<limb_high12>, x<limb_high12>, x<high_part>
    asr x<previous_sign>, x<limb_high11>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high11>
    adc x<limb_high12>, x<limb_high12>, x<previous_sign>
    str x<limb_low>, [x0, #96]
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold1>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum1>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum4>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum5>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high7>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high6>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high7>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    lsl x<limb_low>, x<even_coefficient>, #8
    asr x<limb_high13>, x<even_coefficient>, #56
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #26
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #38
    adc x<limb_high13>, x<limb_high13>, x<high_part>
    asr x<previous_sign>, x<limb_high12>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high12>
    adc x<limb_high13>, x<limb_high13>, x<previous_sign>
    str x<limb_low>, [x0, #104]
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    lsl x<limb_low>, x<even_coefficient>, #4
    asr x<limb_high14>, x<even_coefficient>, #60
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #30
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #34
    adc x<limb_high14>, x<limb_high14>, x<high_part>
    asr x<previous_sign>, x<limb_high13>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high13>
    adc x<limb_high14>, x<limb_high14>, x<previous_sign>
    str x<limb_low>, [x0, #112]
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold2>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum2>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum4>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum5>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high8>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high7>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high8>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    mov x<limb_low>, x<even_coefficient>
    asr x<limb_high15>, x<even_coefficient>, #63
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    asr x<high_part>, x<odd_coefficient>, #34
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #30
    adc x<limb_high15>, x<limb_high15>, x<high_part>
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #4
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #60
    adc x<limb_high15>, x<limb_high15>, x<high_part>
    asr x<previous_sign>, x<limb_high14>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high14>
    adc x<limb_high15>, x<limb_high15>, x<previous_sign>
    str x<limb_low>, [x0, #120]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #26
    asr x<limb_high16>, x<odd_coefficient>, #38
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold3>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum3>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum4>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum5>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high9>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high8>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high9>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #8
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #56
    adc x<limb_high16>, x<limb_high16>, x<high_part>
    asr x<previous_sign>, x<limb_high15>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high15>
    adc x<limb_high16>, x<limb_high16>, x<previous_sign>
    str x<limb_low>, [x0, #128]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #22
    asr x<limb_high17>, x<odd_coefficient>, #42
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #12
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #52
    adc x<limb_high17>, x<limb_high17>, x<high_part>
    asr x<previous_sign>, x<limb_high16>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high16>
    adc x<limb_high17>, x<limb_high17>, x<previous_sign>
    str x<limb_low>, [x0, #136]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #18
    asr x<limb_high18>, x<odd_coefficient>, #46
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold4>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum4>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum5>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high10>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high9>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high10>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #16
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #48
    adc x<limb_high18>, x<limb_high18>, x<high_part>
    asr x<previous_sign>, x<limb_high17>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high17>
    adc x<limb_high18>, x<limb_high18>, x<previous_sign>
    str x<limb_low>, [x0, #144]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #14
    asr x<limb_high19>, x<odd_coefficient>, #50
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #20
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #44
    adc x<limb_high19>, x<limb_high19>, x<high_part>
    asr x<previous_sign>, x<limb_high18>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high18>
    adc x<limb_high19>, x<limb_high19>, x<previous_sign>
    str x<limb_low>, [x0, #152]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #10
    asr x<limb_high20>, x<odd_coefficient>, #54
    smull2 v<leaf_rows>.2d, v<a_fold6>.4s, v<b_fold5>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum5>
    smlal2 v<leaf_rows>.2d, v<a_fold5>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum6>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_high11>, v<leaf_rows>.d[1]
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
    add x<scalar_sum0>, x<even_row>, x<row_high10>
    sub x<total_row>, x<sum_leaf>, x<even_row>
    sub x<scalar_sum1>, x<total_row>, x<row_high11>
    umov x<even_coefficient>, v<even_coefficients>.d[0]
    asr x<high_part>, x<even_coefficient>, #24
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #40
    adc x<limb_high20>, x<limb_high20>, x<high_part>
    asr x<previous_sign>, x<limb_high19>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high19>
    adc x<limb_high20>, x<limb_high20>, x<previous_sign>
    str x<limb_low>, [x0, #160]
    umov x<diagonal_total>, v<total_diagonals>.d[0]
    sub x<odd_coefficient>, x<scalar_sum0>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #6
    asr x<limb_high21>, x<odd_coefficient>, #58
    umov x<even_coefficient>, v<even_coefficients>.d[1]
    asr x<high_part>, x<even_coefficient>, #28
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #36
    adc x<limb_high21>, x<limb_high21>, x<high_part>
    asr x<previous_sign>, x<limb_high20>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high20>
    adc x<limb_high21>, x<limb_high21>, x<previous_sign>
    str x<limb_low>, [x0, #168]
    umov x<diagonal_total>, v<total_diagonals>.d[1]
    sub x<odd_coefficient>, x<scalar_sum1>, x<diagonal_total>
    lsl x<limb_low>, x<odd_coefficient>, #2
    asr x<limb_high22>, x<odd_coefficient>, #62
    smull v<last_diag>.2d, v<a_fold6>.2s, v<b_fold6>.2s
    smull2 v<last_row>.2d, v<a_fold6>.4s, v<b_fold6>.4s
    umov x<odd_before>, v<diagonal_odd11>.d[1]
    umov x<raw>, v<last_diag>.d[0]
    add x<even_coefficient>, x<raw>, x<odd_before>
    asr x<high_part>, x<even_coefficient>, #32
    adds x<limb_low>, x<limb_low>, x<even_coefficient>, lsl #32
    adc x<limb_high22>, x<limb_high22>, x<high_part>
    addp v<last_totals>.2d, v<last_diag>.2d, v<last_diag>.2d
    umov x<last_row>, v<last_row>.d[0]
    umov x<diag_total>, v<last_totals>.d[0]
    sub x<odd_coefficient>, x<last_row>, x<diag_total>
    asr x<high_part>, x<odd_coefficient>, #2
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #62
    adc x<limb_high22>, x<limb_high22>, x<high_part>
    asr x<previous_sign>, x<limb_high21>, #63
    adds x<limb_low>, x<limb_low>, x<limb_high21>
    adc x<limb_high22>, x<limb_high22>, x<previous_sign>
    str x<limb_low>, [x0, #176]
    umov x<raw>, v<last_diag>.d[1]
    lsl x<limb_low>, x<raw>, #28
    add x<limb_low>, x<limb_low>, x<limb_high22>
    str x<limb_low>, [x0, #184]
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
