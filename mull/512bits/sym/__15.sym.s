// @id: mull_512bits__15
// @tags: karatsuba, nested-parity, signed-radix30, scalar-row-state, neon, fmov-pack
// @parent: mull_512bits__13
// @note: Adapt the 768-bit scalar row state and early diagonal output to five groups with paired carries False.

// Full unsigned product of disjoint eight-byte-aligned input buffers.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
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
    mov x<shift_low>, #250
    movk x<shift_low>, #252, lsl #32
    fmov d<shift_right>, x<shift_low>
    mov x<shift_high>, #254
    ins v<shift_right>.d[1], x<shift_high>
    movi v<word_width>.4s, #32
    add v<shift_left>.4s, v<shift_right>.4s, v<word_width>.4s
    ldr q<load>, [x1]
    ext v<window>.16b, v<zero>.16b, v<load>.16b, #15
    ldr q<next_word>, [x1, #3]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits0>.4s, v<recoding_window>.4s, #2
    ldr q<load>, [x2]
    ext v<window>.16b, v<zero>.16b, v<load>.16b, #15
    ldr q<next_word>, [x2, #3]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits0>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits0>.2d, v<b_digits0>.2d
    addp v<rows>.4s, v<a_digits0>.4s, v<b_digits0>.4s
    zip2 v<upper_columns>.2d, v<a_digits0>.2d, v<b_digits0>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold0>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold0>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum0>, v<all_sums>.d[0]
    lsr x<b_sum0>, x<a_sum0>, #32
    ldr q<window>, [x1, #14]
    ldr q<next_word>, [x1, #18]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits1>.4s, v<recoding_window>.4s, #2
    ldr q<window>, [x2, #14]
    ldr q<next_word>, [x2, #18]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits1>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits1>.2d, v<b_digits1>.2d
    addp v<rows>.4s, v<a_digits1>.4s, v<b_digits1>.4s
    zip2 v<upper_columns>.2d, v<a_digits1>.2d, v<b_digits1>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold1>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold1>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum1>, v<all_sums>.d[0]
    lsr x<b_sum1>, x<a_sum1>, #32
    ldr q<window>, [x1, #29]
    ldr q<next_word>, [x1, #33]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits2>.4s, v<recoding_window>.4s, #2
    ldr q<window>, [x2, #29]
    ldr q<next_word>, [x2, #33]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits2>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits2>.2d, v<b_digits2>.2d
    addp v<rows>.4s, v<a_digits2>.4s, v<b_digits2>.4s
    zip2 v<upper_columns>.2d, v<a_digits2>.2d, v<b_digits2>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold2>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold2>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum2>, v<all_sums>.d[0]
    lsr x<b_sum2>, x<a_sum2>, #32
    smull2 v<leaf_odd0>.2d, v<a_digits0>.4s, v<b_digits0>.4s
    smull v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits0>.2s
    smull v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold0>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<zero>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd0>.2d
    umov x<early_even>, v<diag_even>.d[0]
    mov x<limb_low>, x<early_even>
    asr x<limb_hi0>, x<early_even>, #63
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high0>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum0>, w<b_sum0>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi0>, v<leaf_rows>.d[1]
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi0>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<even_row>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #34
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #30
    adc x<limb_hi0>, x<limb_hi0>, x<next_hi>
    asr x<next_hi>, x<pending_even>, #4
    adds x<limb_low>, x<limb_low>, x<pending_even>, lsl #60
    adc x<limb_hi0>, x<limb_hi0>, x<next_hi>
    str x<limb_low>, [x0, #0]
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #26
    asr x<limb_hi1>, x<odd_coefficient>, #38
    ldr q<window>, [x1, #44]
    ldr q<next_word>, [x1, #48]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits3>.4s, v<recoding_window>.4s, #2
    ldr q<window>, [x2, #44]
    ldr q<next_word>, [x2, #48]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits3>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits3>.2d, v<b_digits3>.2d
    addp v<rows>.4s, v<a_digits3>.4s, v<b_digits3>.4s
    zip2 v<upper_columns>.2d, v<a_digits3>.2d, v<b_digits3>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold3>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold3>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum3>, v<all_sums>.d[0]
    lsr x<b_sum3>, x<a_sum3>, #32
    smull2 v<leaf_odd1>.2d, v<a_digits1>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd1>.2d, v<a_digits0>.4s, v<b_digits1>.4s
    smull v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits1>.2s
    smull v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold1>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd0>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd1>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high0>
    asr x<next_hi>, x<early_even>, #8
    adds x<limb_low>, x<limb_low>, x<early_even>, lsl #56
    adc x<limb_hi1>, x<limb_hi1>, x<next_hi>
    asr x<previous_sign>, x<limb_hi0>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi0>
    adc x<limb_hi1>, x<limb_hi1>, x<previous_sign>
    str x<limb_low>, [x0, #8]
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high1>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum1>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum1>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi1>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi0>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi1>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #22
    asr x<limb_hi2>, x<odd_coefficient>, #42
    asr x<next_hi>, x<pending_even>, #12
    adds x<limb_low>, x<limb_low>, x<pending_even>, lsl #52
    adc x<limb_hi2>, x<limb_hi2>, x<next_hi>
    asr x<previous_sign>, x<limb_hi1>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi1>
    adc x<limb_hi2>, x<limb_hi2>, x<previous_sign>
    str x<limb_low>, [x0, #16]
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #18
    asr x<limb_hi3>, x<odd_coefficient>, #46
    ldr d<a_tail>, [x1, #56]
    ldr d<b_tail>, [x2, #56]
    zip1 v<input_tails>.2d, v<a_tail>.2d, v<b_tail>.2d
    ushr v<first_windows>.2d, v<input_tails>.2d, #30
    ushr v<second_windows>.2d, v<input_tails>.2d, #60
    trn1 v<tail_windows>.4s, v<first_windows>.4s, v<second_windows>.4s
    srshr v<columns>.4s, v<tail_windows>.4s, #2
    addp v<all_sums>.4s, v<columns>.4s, v<columns>.4s
    zip1 v<rows>.4s, v<all_sums>.4s, v<zero>.4s
    zip1 v<a_fold4>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold4>.2d, v<columns>.2d, v<rows>.2d
    umov x<a_sum4>, v<all_sums>.d[0]
    lsr x<b_sum4>, x<a_sum4>, #32
    smull2 v<leaf_odd2>.2d, v<a_digits2>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits1>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits0>.4s, v<b_digits2>.4s
    smull v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits2>.2s
    smull v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold2>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd1>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd2>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high1>
    asr x<next_hi>, x<early_even>, #16
    adds x<limb_low>, x<limb_low>, x<early_even>, lsl #48
    adc x<limb_hi3>, x<limb_hi3>, x<next_hi>
    asr x<previous_sign>, x<limb_hi2>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi2>
    adc x<limb_hi3>, x<limb_hi3>, x<previous_sign>
    str x<limb_low>, [x0, #24]
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high2>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum2>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum2>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi2>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi1>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi2>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #14
    asr x<limb_hi4>, x<odd_coefficient>, #50
    asr x<next_hi>, x<pending_even>, #20
    adds x<limb_low>, x<limb_low>, x<pending_even>, lsl #44
    adc x<limb_hi4>, x<limb_hi4>, x<next_hi>
    asr x<previous_sign>, x<limb_hi3>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi3>
    adc x<limb_hi4>, x<limb_hi4>, x<previous_sign>
    str x<limb_low>, [x0, #32]
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #10
    asr x<limb_hi5>, x<odd_coefficient>, #54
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
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd2>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd3>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high2>
    asr x<next_hi>, x<early_even>, #24
    adds x<limb_low>, x<limb_low>, x<early_even>, lsl #40
    adc x<limb_hi5>, x<limb_hi5>, x<next_hi>
    asr x<previous_sign>, x<limb_hi4>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi4>
    adc x<limb_hi5>, x<limb_hi5>, x<previous_sign>
    str x<limb_low>, [x0, #40]
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high3>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum3>, w<b_sum0>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum1>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold0>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum3>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi3>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi2>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi3>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #6
    asr x<limb_hi6>, x<odd_coefficient>, #58
    asr x<next_hi>, x<pending_even>, #28
    adds x<limb_low>, x<limb_low>, x<pending_even>, lsl #36
    adc x<limb_hi6>, x<limb_hi6>, x<next_hi>
    asr x<previous_sign>, x<limb_hi5>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi5>
    adc x<limb_hi6>, x<limb_hi6>, x<previous_sign>
    str x<limb_low>, [x0, #48]
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    lsl x<limb_low>, x<odd_coefficient>, #2
    asr x<limb_hi7>, x<odd_coefficient>, #62
    smull2 v<leaf_odd4>.2d, v<a_digits3>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits2>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd4>.2d, v<a_digits1>.4s, v<b_digits3>.4s
    smull v<leaf_even>.2d, v<a_fold4>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_fold4>.2s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold4>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd3>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd4>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high3>
    asr x<next_hi>, x<early_even>, #32
    adds x<limb_low>, x<limb_low>, x<early_even>, lsl #32
    adc x<limb_hi7>, x<limb_hi7>, x<next_hi>
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high4>, v<middle>.d[1]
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
    umov x<row_hi4>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi3>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi4>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #2
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #62
    adc x<limb_hi7>, x<limb_hi7>, x<next_hi>
    asr x<previous_sign>, x<limb_hi6>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi6>
    adc x<limb_hi7>, x<limb_hi7>, x<previous_sign>
    str x<limb_low>, [x0, #56]
    lsl x<limb_low>, x<pending_even>, #28
    asr x<limb_hi8>, x<pending_even>, #36
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #6
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #58
    adc x<limb_hi8>, x<limb_hi8>, x<next_hi>
    asr x<previous_sign>, x<limb_hi7>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi7>
    adc x<limb_hi8>, x<limb_hi8>, x<previous_sign>
    str x<limb_low>, [x0, #64]
    smull2 v<leaf_odd5>.2d, v<a_digits3>.4s, v<b_digits2>.4s
    smlal2 v<leaf_odd5>.2d, v<a_digits2>.4s, v<b_digits3>.4s
    smull v<leaf_even>.2d, v<a_fold4>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_fold4>.2s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold4>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd4>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd5>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high4>
    lsl x<limb_low>, x<early_even>, #24
    asr x<limb_hi9>, x<early_even>, #40
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high5>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold1>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum1>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum2>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold1>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum4>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi5>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi4>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi5>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #10
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #54
    adc x<limb_hi9>, x<limb_hi9>, x<next_hi>
    asr x<previous_sign>, x<limb_hi8>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi8>
    adc x<limb_hi9>, x<limb_hi9>, x<previous_sign>
    str x<limb_low>, [x0, #72]
    lsl x<limb_low>, x<pending_even>, #20
    asr x<limb_hi10>, x<pending_even>, #44
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #14
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #50
    adc x<limb_hi10>, x<limb_hi10>, x<next_hi>
    asr x<previous_sign>, x<limb_hi9>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi9>
    adc x<limb_hi10>, x<limb_hi10>, x<previous_sign>
    str x<limb_low>, [x0, #80]
    smull2 v<leaf_odd6>.2d, v<a_digits3>.4s, v<b_digits3>.4s
    smull v<leaf_even>.2d, v<a_fold4>.2s, v<b_digits2>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits2>.2s, v<b_fold4>.2s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold2>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold4>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd5>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd6>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high5>
    lsl x<limb_low>, x<early_even>, #16
    asr x<limb_hi11>, x<early_even>, #48
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high6>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold2>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum2>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum3>, x<sum_leaf>
    smlal2 v<leaf_rows>.2d, v<a_fold2>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum4>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi6>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi5>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi6>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #18
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #46
    adc x<limb_hi11>, x<limb_hi11>, x<next_hi>
    asr x<previous_sign>, x<limb_hi10>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi10>
    adc x<limb_hi11>, x<limb_hi11>, x<previous_sign>
    str x<limb_low>, [x0, #88]
    lsl x<limb_low>, x<pending_even>, #12
    asr x<limb_hi12>, x<pending_even>, #52
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #22
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #42
    adc x<limb_hi12>, x<limb_hi12>, x<next_hi>
    asr x<previous_sign>, x<limb_hi11>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi11>
    adc x<limb_hi12>, x<limb_hi12>, x<previous_sign>
    str x<limb_low>, [x0, #96]
    movi v<leaf_odd7>.16b, #0
    smull v<leaf_even>.2d, v<a_fold4>.2s, v<b_digits3>.2s
    smlal v<leaf_even>.2d, v<a_digits3>.2s, v<b_fold4>.2s
    smull v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold3>.2s
    smlal v<leaf_sum>.2d, v<a_fold3>.2s, v<b_fold4>.2s
    add v<diag_even>.2d, v<leaf_even>.2d, v<leaf_odd6>.2d
    sub v<middle>.2d, v<leaf_sum>.2d, v<leaf_even>.2d
    sub v<middle>.2d, v<middle>.2d, v<leaf_odd7>.2d
    umov x<early_even>, v<diag_even>.d[0]
    add x<early_even>, x<early_even>, x<diag_high6>
    lsl x<limb_low>, x<early_even>, #8
    asr x<limb_hi13>, x<early_even>, #56
    umov x<even_high>, v<diag_even>.d[1]
    umov x<pending_even>, v<middle>.d[0]
    add x<pending_even>, x<pending_even>, x<even_high>
    addp v<diag_totals>.2d, v<diag_even>.2d, v<middle>.2d
    umov x<diag_high7>, v<middle>.d[1]
    smull2 v<leaf_rows>.2d, v<a_fold4>.4s, v<b_fold3>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum3>
    smlal2 v<leaf_rows>.2d, v<a_fold3>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum4>, x<sum_leaf>
    umov x<even_row>, v<leaf_rows>.d[0]
    umov x<row_hi7>, v<leaf_rows>.d[1]
    add x<row_sum0>, x<even_row>, x<row_hi6>
    sub x<row_sum1>, x<sum_leaf>, x<even_row>
    sub x<row_sum1>, x<row_sum1>, x<row_hi7>
    umov x<diagonal>, v<diag_totals>.d[0]
    sub x<odd_coefficient>, x<row_sum0>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #26
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #38
    adc x<limb_hi13>, x<limb_hi13>, x<next_hi>
    asr x<previous_sign>, x<limb_hi12>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi12>
    adc x<limb_hi13>, x<limb_hi13>, x<previous_sign>
    str x<limb_low>, [x0, #104]
    lsl x<limb_low>, x<pending_even>, #4
    asr x<limb_hi14>, x<pending_even>, #60
    umov x<diagonal>, v<diag_totals>.d[1]
    sub x<odd_coefficient>, x<row_sum1>, x<diagonal>
    asr x<next_hi>, x<odd_coefficient>, #30
    adds x<limb_low>, x<limb_low>, x<odd_coefficient>, lsl #34
    adc x<limb_hi14>, x<limb_hi14>, x<next_hi>
    asr x<previous_sign>, x<limb_hi13>, #63
    adds x<limb_low>, x<limb_low>, x<limb_hi13>
    adc x<limb_hi14>, x<limb_hi14>, x<previous_sign>
    str x<limb_low>, [x0, #112]
    smull v<tail_diag>.2d, v<a_fold4>.2s, v<b_fold4>.2s
    smull2 v<tail_row>.2d, v<a_fold4>.4s, v<b_fold4>.4s
    umov x<tail_raw>, v<tail_diag>.d[0]
    add x<tail_even>, x<tail_raw>, x<diag_high7>
    mov x<limb_low>, x<tail_even>
    addp v<tail_total>.2d, v<tail_diag>.2d, v<tail_diag>.2d
    umov x<tail_row_value>, v<tail_row>.d[0]
    umov x<tail_diag_total>, v<tail_total>.d[0]
    sub x<tail_odd>, x<tail_row_value>, x<tail_diag_total>
    add x<limb_low>, x<limb_low>, x<tail_odd>, lsl #30
    umov x<tail_raw>, v<tail_diag>.d[1]
    add x<limb_low>, x<limb_low>, x<tail_raw>, lsl #60
    add x<limb_low>, x<limb_low>, x<limb_hi14>
    str x<limb_low>, [x0, #120]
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
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
