// @id: mull_768bits__23
// @tags: karatsuba, nested-parity, signed-radix30, neon, adjust-reflect-post-a1
// @parent: mull_768bits__22
// @note: Subtract a delayed negative diagonal and fuse the two row corrections with adjust-reflect-post-a1.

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
    smull2 v<leaf_odd0>.2d, v<a_digits0>.4s, v<b_digits0>.4s
    smull v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits0>.2s
    smull v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold0>.2s
    add v<p>.2d, v<leaf_even>.2d, v<zero>.2d
    add v<n0>.2d, v<leaf_even>.2d, v<leaf_odd0>.2d
    sub v<n0>.2d, v<n0>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<zero>.16b, v<n0>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n0>.2d
    smull2 v<r0>.2d, v<a_fold0>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum0>, w<b_sum0>
    ext v<drow>.16b, v<zero>.16b, v<r0>.16b, #8
    add v<row_sum>.2d, v<r0>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    mov x<lo>, x<digit>
    asr x<hi0>, x<digit>, #63
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #34
    adds x<lo>, x<lo>, x<digit>, lsl #30
    adc x<hi0>, x<hi0>, x<next>
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #4
    adds x<lo>, x<lo>, x<digit>, lsl #60
    adc x<hi0>, x<hi0>, x<next>
    str x<lo>, [x0, #0]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi0>, asr #26
    asr x<hi1>, x<adjusted>, #38
    add x<lo>, x<hi0>, x<digit>, lsl #26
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
    smull2 v<leaf_odd1>.2d, v<a_digits1>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd1>.2d, v<a_digits0>.4s, v<b_digits1>.4s
    smull v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits1>.2s
    smull v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold1>.2s
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd0>.2d
    add v<n1>.2d, v<leaf_even>.2d, v<leaf_odd1>.2d
    sub v<n1>.2d, v<n1>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n0>.16b, v<n1>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n1>.2d
    smull2 v<r1>.2d, v<a_fold1>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum1>, w<b_sum0>
    smlal2 v<r1>.2d, v<a_fold0>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum1>, x<sum_leaf>
    ext v<drow>.16b, v<r0>.16b, v<r1>.16b, #8
    add v<row_sum>.2d, v<r1>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #8
    adds x<lo>, x<lo>, x<digit>, lsl #56
    adc x<hi1>, x<hi1>, x<next>
    str x<lo>, [x0, #8]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi1>, asr #22
    asr x<hi2>, x<adjusted>, #42
    add x<lo>, x<hi1>, x<digit>, lsl #22
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #12
    adds x<lo>, x<lo>, x<digit>, lsl #52
    adc x<hi2>, x<hi2>, x<next>
    str x<lo>, [x0, #16]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi2>, asr #18
    asr x<hi3>, x<adjusted>, #46
    add x<lo>, x<hi2>, x<digit>, lsl #18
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
    smull2 v<leaf_odd2>.2d, v<a_digits2>.4s, v<b_digits0>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits1>.4s, v<b_digits1>.4s
    smlal2 v<leaf_odd2>.2d, v<a_digits0>.4s, v<b_digits2>.4s
    smull v<leaf_even>.2d, v<a_digits2>.2s, v<b_digits0>.2s
    smlal v<leaf_even>.2d, v<a_digits1>.2s, v<b_digits1>.2s
    smlal v<leaf_even>.2d, v<a_digits0>.2s, v<b_digits2>.2s
    smull v<leaf_sum>.2d, v<a_fold2>.2s, v<b_fold0>.2s
    smlal v<leaf_sum>.2d, v<a_fold1>.2s, v<b_fold1>.2s
    smlal v<leaf_sum>.2d, v<a_fold0>.2s, v<b_fold2>.2s
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd1>.2d
    add v<n2>.2d, v<leaf_even>.2d, v<leaf_odd2>.2d
    sub v<n2>.2d, v<n2>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n1>.16b, v<n2>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n2>.2d
    smull2 v<r2>.2d, v<a_fold2>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum2>, w<b_sum0>
    smlal2 v<r2>.2d, v<a_fold1>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum1>, x<sum_leaf>
    smlal2 v<r2>.2d, v<a_fold0>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum2>, x<sum_leaf>
    ext v<drow>.16b, v<r1>.16b, v<r2>.16b, #8
    add v<row_sum>.2d, v<r2>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #16
    adds x<lo>, x<lo>, x<digit>, lsl #48
    adc x<hi3>, x<hi3>, x<next>
    str x<lo>, [x0, #24]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi3>, asr #14
    asr x<hi4>, x<adjusted>, #50
    add x<lo>, x<hi3>, x<digit>, lsl #14
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #20
    adds x<lo>, x<lo>, x<digit>, lsl #44
    adc x<hi4>, x<hi4>, x<next>
    str x<lo>, [x0, #32]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi4>, asr #10
    asr x<hi5>, x<adjusted>, #54
    add x<lo>, x<hi4>, x<digit>, lsl #10
    ldr q<window>, [x1, #59]
    ldr q<next_word>, [x1, #63]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits4>.4s, v<recoding_window>.4s, #2
    ldr q<window>, [x2, #59]
    ldr q<next_word>, [x2, #63]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits4>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits4>.2d, v<b_digits4>.2d
    addp v<rows>.4s, v<a_digits4>.4s, v<b_digits4>.4s
    zip2 v<upper_columns>.2d, v<a_digits4>.2d, v<b_digits4>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold4>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold4>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum4>, v<all_sums>.d[0]
    lsr x<b_sum4>, x<a_sum4>, #32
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd2>.2d
    add v<n3>.2d, v<leaf_even>.2d, v<leaf_odd3>.2d
    sub v<n3>.2d, v<n3>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n2>.16b, v<n3>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n3>.2d
    smull2 v<r3>.2d, v<a_fold3>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum3>, w<b_sum0>
    smlal2 v<r3>.2d, v<a_fold2>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum1>, x<sum_leaf>
    smlal2 v<r3>.2d, v<a_fold1>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum2>, x<sum_leaf>
    smlal2 v<r3>.2d, v<a_fold0>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum3>, x<sum_leaf>
    ext v<drow>.16b, v<r2>.16b, v<r3>.16b, #8
    add v<row_sum>.2d, v<r3>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #24
    adds x<lo>, x<lo>, x<digit>, lsl #40
    adc x<hi5>, x<hi5>, x<next>
    str x<lo>, [x0, #40]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi5>, asr #6
    asr x<hi6>, x<adjusted>, #58
    add x<lo>, x<hi5>, x<digit>, lsl #6
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #28
    adds x<lo>, x<lo>, x<digit>, lsl #36
    adc x<hi6>, x<hi6>, x<next>
    str x<lo>, [x0, #48]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi6>, asr #2
    asr x<hi7>, x<adjusted>, #62
    add x<lo>, x<hi6>, x<digit>, lsl #2
    ldr q<window>, [x1, #74]
    ldr q<next_word>, [x1, #78]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<a_digits5>.4s, v<recoding_window>.4s, #2
    ldr q<window>, [x2, #74]
    ldr q<next_word>, [x2, #78]
    ushl v<low_word>.4s, v<window>.4s, v<shift_right>.4s
    ushl v<high_word>.4s, v<next_word>.4s, v<shift_left>.4s
    orr v<recoding_window>.16b, v<low_word>.16b, v<high_word>.16b
    srshr v<b_digits5>.4s, v<recoding_window>.4s, #2
    zip1 v<columns>.2d, v<a_digits5>.2d, v<b_digits5>.2d
    addp v<rows>.4s, v<a_digits5>.4s, v<b_digits5>.4s
    zip2 v<upper_columns>.2d, v<a_digits5>.2d, v<b_digits5>.2d
    add v<columns>.4s, v<columns>.4s, v<upper_columns>.4s
    zip1 v<a_fold5>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold5>.2d, v<columns>.2d, v<rows>.2d
    addp v<all_sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<a_sum5>, v<all_sums>.d[0]
    lsr x<b_sum5>, x<a_sum5>, #32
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd3>.2d
    add v<n4>.2d, v<leaf_even>.2d, v<leaf_odd4>.2d
    sub v<n4>.2d, v<n4>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n3>.16b, v<n4>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n4>.2d
    smull2 v<r4>.2d, v<a_fold4>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum4>, w<b_sum0>
    smlal2 v<r4>.2d, v<a_fold3>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum1>, x<sum_leaf>
    smlal2 v<r4>.2d, v<a_fold2>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum2>, x<sum_leaf>
    smlal2 v<r4>.2d, v<a_fold1>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum3>, x<sum_leaf>
    smlal2 v<r4>.2d, v<a_fold0>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum4>, x<sum_leaf>
    ext v<drow>.16b, v<r3>.16b, v<r4>.16b, #8
    add v<row_sum>.2d, v<r4>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #32
    adds x<lo>, x<lo>, x<digit>, lsl #32
    adc x<hi7>, x<hi7>, x<next>
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #2
    adds x<lo>, x<lo>, x<digit>, lsl #62
    adc x<hi7>, x<hi7>, x<next>
    str x<lo>, [x0, #56]
    umov x<digit>, v<even>.d[1]
    add x<adjusted>, x<digit>, x<hi7>, asr #28
    asr x<hi8>, x<adjusted>, #36
    add x<lo>, x<hi7>, x<digit>, lsl #28
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    asr x<next>, x<digit>, #6
    adds x<lo>, x<lo>, x<digit>, lsl #58
    adc x<hi8>, x<hi8>, x<next>
    str x<lo>, [x0, #64]
    ldr d<a_tail>, [x1, #88]
    ldr d<b_tail>, [x2, #88]
    zip1 v<input_tails>.2d, v<a_tail>.2d, v<b_tail>.2d
    ushr v<first_windows>.2d, v<input_tails>.2d, #14
    ushr v<second_windows>.2d, v<input_tails>.2d, #44
    trn1 v<tail_windows>.4s, v<first_windows>.4s, v<second_windows>.4s
    srshr v<columns>.4s, v<tail_windows>.4s, #2
    addp v<all_sums>.4s, v<columns>.4s, v<columns>.4s
    zip1 v<rows>.4s, v<all_sums>.4s, v<zero>.4s
    zip1 v<a_fold6>.2d, v<columns>.2d, v<rows>.2d
    zip2 v<b_fold6>.2d, v<columns>.2d, v<rows>.2d
    umov x<a_sum6>, v<all_sums>.d[0]
    lsr x<b_sum6>, x<a_sum6>, #32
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd4>.2d
    add v<n5>.2d, v<leaf_even>.2d, v<leaf_odd5>.2d
    sub v<n5>.2d, v<n5>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n4>.16b, v<n5>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n5>.2d
    smull2 v<r5>.2d, v<a_fold5>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum5>, w<b_sum0>
    smlal2 v<r5>.2d, v<a_fold4>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum1>, x<sum_leaf>
    smlal2 v<r5>.2d, v<a_fold3>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum2>, x<sum_leaf>
    smlal2 v<r5>.2d, v<a_fold2>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum3>, x<sum_leaf>
    smlal2 v<r5>.2d, v<a_fold1>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum4>, x<sum_leaf>
    smlal2 v<r5>.2d, v<a_fold0>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum5>, x<sum_leaf>
    ext v<drow>.16b, v<r4>.16b, v<r5>.16b, #8
    add v<row_sum>.2d, v<r5>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    add x<adjusted>, x<digit>, x<hi8>, asr #24
    asr x<hi9>, x<adjusted>, #40
    add x<lo>, x<hi8>, x<digit>, lsl #24
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #10
    adds x<lo>, x<lo>, x<digit>, lsl #54
    adc x<hi9>, x<hi9>, x<next>
    str x<lo>, [x0, #72]
    umov x<digit>, v<even>.d[1]
    add x<adjusted>, x<digit>, x<hi9>, asr #20
    asr x<hi10>, x<adjusted>, #44
    add x<lo>, x<hi9>, x<digit>, lsl #20
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    asr x<next>, x<digit>, #14
    adds x<lo>, x<lo>, x<digit>, lsl #50
    adc x<hi10>, x<hi10>, x<next>
    str x<lo>, [x0, #80]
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd5>.2d
    add v<n6>.2d, v<leaf_even>.2d, v<leaf_odd6>.2d
    sub v<n6>.2d, v<n6>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n5>.16b, v<n6>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n6>.2d
    smull2 v<r6>.2d, v<a_fold6>.4s, v<b_fold0>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum0>
    smlal2 v<r6>.2d, v<a_fold5>.4s, v<b_fold1>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum1>, x<sum_leaf>
    smlal2 v<r6>.2d, v<a_fold4>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum2>, x<sum_leaf>
    smlal2 v<r6>.2d, v<a_fold3>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum3>, x<sum_leaf>
    smlal2 v<r6>.2d, v<a_fold2>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum4>, x<sum_leaf>
    smlal2 v<r6>.2d, v<a_fold1>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum5>, x<sum_leaf>
    smlal2 v<r6>.2d, v<a_fold0>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum0>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r5>.16b, v<r6>.16b, #8
    add v<row_sum>.2d, v<r6>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    add x<adjusted>, x<digit>, x<hi10>, asr #16
    asr x<hi11>, x<adjusted>, #48
    add x<lo>, x<hi10>, x<digit>, lsl #16
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #18
    adds x<lo>, x<lo>, x<digit>, lsl #46
    adc x<hi11>, x<hi11>, x<next>
    str x<lo>, [x0, #88]
    umov x<digit>, v<even>.d[1]
    add x<adjusted>, x<digit>, x<hi11>, asr #12
    asr x<hi12>, x<adjusted>, #52
    add x<lo>, x<hi11>, x<digit>, lsl #12
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    asr x<next>, x<digit>, #22
    adds x<lo>, x<lo>, x<digit>, lsl #42
    adc x<hi12>, x<hi12>, x<next>
    str x<lo>, [x0, #96]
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd6>.2d
    add v<n7>.2d, v<leaf_even>.2d, v<leaf_odd7>.2d
    sub v<n7>.2d, v<n7>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n6>.16b, v<n7>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n7>.2d
    smull2 v<r7>.2d, v<a_fold6>.4s, v<b_fold1>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum1>
    smlal2 v<r7>.2d, v<a_fold5>.4s, v<b_fold2>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum2>, x<sum_leaf>
    smlal2 v<r7>.2d, v<a_fold4>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum3>, x<sum_leaf>
    smlal2 v<r7>.2d, v<a_fold3>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum4>, x<sum_leaf>
    smlal2 v<r7>.2d, v<a_fold2>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum5>, x<sum_leaf>
    smlal2 v<r7>.2d, v<a_fold1>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum1>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r6>.16b, v<r7>.16b, #8
    add v<row_sum>.2d, v<r7>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    add x<adjusted>, x<digit>, x<hi12>, asr #8
    asr x<hi13>, x<adjusted>, #56
    add x<lo>, x<hi12>, x<digit>, lsl #8
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #26
    adds x<lo>, x<lo>, x<digit>, lsl #38
    adc x<hi13>, x<hi13>, x<next>
    str x<lo>, [x0, #104]
    umov x<digit>, v<even>.d[1]
    add x<adjusted>, x<digit>, x<hi13>, asr #4
    asr x<hi14>, x<adjusted>, #60
    add x<lo>, x<hi13>, x<digit>, lsl #4
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    asr x<next>, x<digit>, #30
    adds x<lo>, x<lo>, x<digit>, lsl #34
    adc x<hi14>, x<hi14>, x<next>
    str x<lo>, [x0, #112]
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd7>.2d
    add v<n8>.2d, v<leaf_even>.2d, v<leaf_odd8>.2d
    sub v<n8>.2d, v<n8>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n7>.16b, v<n8>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n8>.2d
    smull2 v<r8>.2d, v<a_fold6>.4s, v<b_fold2>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum2>
    smlal2 v<r8>.2d, v<a_fold5>.4s, v<b_fold3>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum3>, x<sum_leaf>
    smlal2 v<r8>.2d, v<a_fold4>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum4>, x<sum_leaf>
    smlal2 v<r8>.2d, v<a_fold3>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum5>, x<sum_leaf>
    smlal2 v<r8>.2d, v<a_fold2>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum2>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r7>.16b, v<r8>.16b, #8
    add v<row_sum>.2d, v<r8>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    add x<lo>, x<digit>, x<hi14>
    asr x<hi15>, x<lo>, #63
    umov x<digit>, v<mixed>.d[0]
    asr x<next>, x<digit>, #34
    adds x<lo>, x<lo>, x<digit>, lsl #30
    adc x<hi15>, x<hi15>, x<next>
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #4
    adds x<lo>, x<lo>, x<digit>, lsl #60
    adc x<hi15>, x<hi15>, x<next>
    str x<lo>, [x0, #120]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi15>, asr #26
    asr x<hi16>, x<adjusted>, #38
    add x<lo>, x<hi15>, x<digit>, lsl #26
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
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd8>.2d
    add v<n9>.2d, v<leaf_even>.2d, v<leaf_odd9>.2d
    sub v<n9>.2d, v<n9>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n8>.16b, v<n9>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n9>.2d
    smull2 v<r9>.2d, v<a_fold6>.4s, v<b_fold3>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum3>
    smlal2 v<r9>.2d, v<a_fold5>.4s, v<b_fold4>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum4>, x<sum_leaf>
    smlal2 v<r9>.2d, v<a_fold4>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum5>, x<sum_leaf>
    smlal2 v<r9>.2d, v<a_fold3>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum3>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r8>.16b, v<r9>.16b, #8
    add v<row_sum>.2d, v<r9>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #8
    adds x<lo>, x<lo>, x<digit>, lsl #56
    adc x<hi16>, x<hi16>, x<next>
    str x<lo>, [x0, #128]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi16>, asr #22
    asr x<hi17>, x<adjusted>, #42
    add x<lo>, x<hi16>, x<digit>, lsl #22
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #12
    adds x<lo>, x<lo>, x<digit>, lsl #52
    adc x<hi17>, x<hi17>, x<next>
    str x<lo>, [x0, #136]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi17>, asr #18
    asr x<hi18>, x<adjusted>, #46
    add x<lo>, x<hi17>, x<digit>, lsl #18
    smull2 v<leaf_odd10>.2d, v<a_digits5>.4s, v<b_digits5>.4s
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits4>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits4>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold4>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold4>.2s, v<b_fold6>.2s
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd9>.2d
    add v<n10>.2d, v<leaf_even>.2d, v<leaf_odd10>.2d
    sub v<n10>.2d, v<n10>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n9>.16b, v<n10>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n10>.2d
    smull2 v<r10>.2d, v<a_fold6>.4s, v<b_fold4>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum4>
    smlal2 v<r10>.2d, v<a_fold5>.4s, v<b_fold5>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum5>, x<sum_leaf>
    smlal2 v<r10>.2d, v<a_fold4>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum4>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r9>.16b, v<r10>.16b, #8
    add v<row_sum>.2d, v<r10>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #16
    adds x<lo>, x<lo>, x<digit>, lsl #48
    adc x<hi18>, x<hi18>, x<next>
    str x<lo>, [x0, #144]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi18>, asr #14
    asr x<hi19>, x<adjusted>, #50
    add x<lo>, x<hi18>, x<digit>, lsl #14
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #20
    adds x<lo>, x<lo>, x<digit>, lsl #44
    adc x<hi19>, x<hi19>, x<next>
    str x<lo>, [x0, #152]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi19>, asr #10
    asr x<hi20>, x<adjusted>, #54
    add x<lo>, x<hi19>, x<digit>, lsl #10
    movi v<leaf_odd11>.16b, #0
    smull v<leaf_even>.2d, v<a_fold6>.2s, v<b_digits5>.2s
    smlal v<leaf_even>.2d, v<a_digits5>.2s, v<b_fold6>.2s
    smull v<leaf_sum>.2d, v<a_fold6>.2s, v<b_fold5>.2s
    smlal v<leaf_sum>.2d, v<a_fold5>.2s, v<b_fold6>.2s
    add v<p>.2d, v<leaf_even>.2d, v<leaf_odd10>.2d
    add v<n11>.2d, v<leaf_even>.2d, v<leaf_odd11>.2d
    sub v<n11>.2d, v<n11>.2d, v<leaf_sum>.2d
    ext v<ndelay>.16b, v<n10>.16b, v<n11>.16b, #8
    sub v<even>.2d, v<p>.2d, v<ndelay>.2d
    addp v<totals>.2d, v<p>.2d, v<n11>.2d
    smull2 v<r11>.2d, v<a_fold6>.4s, v<b_fold5>.4s
    smull x<sum_leaf>, w<a_sum6>, w<b_sum5>
    smlal2 v<r11>.2d, v<a_fold5>.4s, v<b_fold6>.4s
    smaddl x<sum_leaf>, w<a_sum5>, w<b_sum6>, x<sum_leaf>
    ext v<drow>.16b, v<r10>.16b, v<r11>.16b, #8
    add v<row_sum>.2d, v<r11>.2d, v<drow>.2d
    sub v<mixed>.2d, v<row_sum>.2d, v<totals>.2d
    umov x<digit>, v<even>.d[0]
    asr x<next>, x<digit>, #24
    adds x<lo>, x<lo>, x<digit>, lsl #40
    adc x<hi20>, x<hi20>, x<next>
    str x<lo>, [x0, #160]
    umov x<digit>, v<mixed>.d[0]
    add x<adjusted>, x<digit>, x<hi20>, asr #6
    asr x<hi21>, x<adjusted>, #58
    add x<lo>, x<hi20>, x<digit>, lsl #6
    umov x<digit>, v<even>.d[1]
    asr x<next>, x<digit>, #28
    adds x<lo>, x<lo>, x<digit>, lsl #36
    adc x<hi21>, x<hi21>, x<next>
    str x<lo>, [x0, #168]
    umov x<digit>, v<mixed>.d[1]
    sub x<digit>, x<sum_leaf>, x<digit>
    add x<adjusted>, x<digit>, x<hi21>, asr #2
    asr x<hi22>, x<adjusted>, #62
    add x<lo>, x<hi21>, x<digit>, lsl #2
    smull v<last>.2d, v<a_fold6>.2s, v<b_fold6>.2s
    smull2 v<lastrow>.2d, v<a_fold6>.4s, v<b_fold6>.4s
    umov x<last0>, v<last>.d[0]
    umov x<last1>, v<last>.d[1]
    umov x<lastsum>, v<lastrow>.d[0]
    umov x<neg>, v<n11>.d[1]
    sub x<first>, x<last0>, x<neg>
    sub x<middle>, x<lastsum>, x<last0>
    sub x<middle>, x<middle>, x<last1>
    asr x<next>, x<first>, #32
    adds x<lo>, x<lo>, x<first>, lsl #32
    adc x<hi22>, x<hi22>, x<next>
    asr x<next>, x<middle>, #2
    adds x<lo>, x<lo>, x<middle>, lsl #62
    adc x<hi22>, x<hi22>, x<next>
    str x<lo>, [x0, #176]
    add x<lo>, x<hi22>, x<last1>, lsl #28
    str x<lo>, [x0, #184]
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
