// @id: mull_1024bits__34
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_1024bits__30
// @note: Prepare signed sum differences in groups of four inside future output slots.
// @wide-recipe: short9-front 448 3 2 1 short9-splice 3 2 0 short9-vector pointer 0 0 0 1 58 18 9 1 0 0
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v30, v31, v20, v21, v22, v23, v24
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 18 centered pairs with 29 and 29 bits in radix U=2^58.
// Each digit is its signed bit field plus the sign bit of the prior uncorrected field.
// The short top field is unsigned. Every adjacent carry therefore cancels exactly.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// Retain the reference child arithmetic, forwarding selected four-way signed sums.
// For 29/29, E and O in one input cannot both be +2^28 or both be -2^28.
// The raw sign of E added to O excludes these endpoints. Thus |E+O| <= 2^29-1.
// Every four-term signed combination fits 32 bits. The 29/28 bound is smaller.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
// |T| and |M| are at most 72*2^56. Adding one split digit and carry still fits.
// Split M at log2(U)-29. Merge its low part above bit 28 and propagate the high part.
// Stack [0,160) saves X19-X30 and D8-D15. x30 holds the output pointer.
// [160,304) holds prepared S records. [304,1152) holds EO and S products.
// v30 retains the last even/odd pair and v31 retains the last two mixed coefficients.
// ADDP yields each E+O. Subtraction from S recovers signed M in the 64-bit word ring.
// Shift M left by 64-q to retain only its q low bits. Unsigned accumulation by
// 64-r inserts those bits at position 29. Signed accumulation supplies Mprev>>q.
// Extract each unnormalized total in order and only then propagate the signed carry.
// Four digits span 116 bits. Read a 16-byte window containing those fields.
// For lane j the left shift is 32*j plus its padding minus its starting bit.
// Two USHLs combine the original word and a neighboring word shifted by 32 more
// or fewer bits. Signed rounding adds the preceding sign bit without a carry chain.
// Trim the final read at the operand boundary and fill missing high bytes with zero.
// Reserve temporary EO slots for the differences of selected S input vectors.
// Leaf x0[-112,-64) spans exactly 3 four-word records.
// Each scalar load precedes the first output write to every byte of its record.
// These differences are signed 32-bit values. No high product word is discarded.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    sub sp, sp, #1152
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x30, x0
    // Form input half 0 and both signed pair sums.
    add x0, sp, #160
    adr x12, .Lsplice_shifts
    ldp q20, q21, [x12, #0]
    ldp q22, q23, [x12, #32]
    movi v24.2d, #0
slothy_zone0_begin:
// CFGpreprocessor v1 input=2b206c161a4d3a07f621868b74be246b4c4c3f2b50519a36cad135f0378105ce preset=gq2 seed=24 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<splice_source_0_1>, [x1, #13]
    ldr q<splice_source_1_0>, [x2, #0]
    ldr q<splice_source_0_0>, [x1, #0]
    ldr q<splice_source_1_1>, [x2, #13]
    ext v<splice_mate_0_0>.16b, v24.16b, v<splice_source_0_0>.16b, #12
    ext v<splice_mate_0_1>.16b, v<splice_source_0_1>.16b, v24.16b, #4
    ushl v<splice_low_0_0>.4s, v<splice_mate_0_0>.4s, v21.4s
    ext v<splice_mate_1_1>.16b, v<splice_source_1_1>.16b, v24.16b, #4
    ushl v<splice_low_1_1>.4s, v<splice_mate_1_1>.4s, v23.4s
    ushl v<splice_high_0_0>.4s, v<splice_source_0_0>.4s, v20.4s
    ushl v<splice_low_0_1>.4s, v<splice_mate_0_1>.4s, v23.4s
    eor v<splice_joined_0_0>.16b, v<splice_high_0_0>.16b, v<splice_low_0_0>.16b
    ext v<splice_mate_1_0>.16b, v24.16b, v<splice_source_1_0>.16b, #12
    ushl v<splice_high_1_0>.4s, v<splice_source_1_0>.4s, v20.4s
    ushl v<splice_low_1_0>.4s, v<splice_mate_1_0>.4s, v21.4s
    eor v<splice_joined_1_0>.16b, v<splice_high_1_0>.16b, v<splice_low_1_0>.16b
    ushl v<splice_high_1_1>.4s, v<splice_source_1_1>.4s, v22.4s
    eor v<splice_joined_1_1>.16b, v<splice_high_1_1>.16b, v<splice_low_1_1>.16b
    ushl v<splice_high_0_1>.4s, v<splice_source_0_1>.4s, v22.4s
    eor v<splice_joined_0_1>.16b, v<splice_high_0_1>.16b, v<splice_low_0_1>.16b
    srshr v3.4s, v<splice_joined_1_0>.4s, #3
    srshr v4.4s, v<splice_joined_1_1>.4s, #3
    srshr v1.4s, v<splice_joined_0_1>.4s, #3
    srshr v0.4s, v<splice_joined_0_0>.4s, #3
    addp v<cell_in0_2_0>.4s, v0.4s, v3.4s
    addp v<cell_in0_2_2>.4s, v1.4s, v4.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #0]
    ldr q<splice_source_1_2>, [x2, #29]
    ldr q<splice_source_1_3>, [x2, #42]
    ldr q<splice_source_0_3>, [x1, #42]
    ext v<splice_mate_1_2>.16b, v<splice_source_1_1>.16b, v<splice_source_1_2>.16b, #12
    ushl v<splice_low_1_2>.4s, v<splice_mate_1_2>.4s, v21.4s
    ushl v<splice_high_1_2>.4s, v<splice_source_1_2>.4s, v20.4s
    eor v<splice_joined_1_2>.16b, v<splice_high_1_2>.16b, v<splice_low_1_2>.16b
    ldr q<splice_source_0_2>, [x1, #29]
    ext v<splice_mate_0_2>.16b, v<splice_source_0_1>.16b, v<splice_source_0_2>.16b, #12
    ushl v<splice_high_0_2>.4s, v<splice_source_0_2>.4s, v20.4s
    ushl v<splice_low_0_2>.4s, v<splice_mate_0_2>.4s, v21.4s
    eor v<splice_joined_0_2>.16b, v<splice_high_0_2>.16b, v<splice_low_0_2>.16b
    ext v<splice_mate_1_3>.16b, v<splice_source_1_3>.16b, v24.16b, #4
    ushl v<splice_low_1_3>.4s, v<splice_mate_1_3>.4s, v23.4s
    srshr v7.4s, v<splice_joined_1_2>.4s, #3
    ext v<splice_mate_0_3>.16b, v<splice_source_0_3>.16b, v24.16b, #4
    ushl v<splice_low_0_3>.4s, v<splice_mate_0_3>.4s, v23.4s
    srshr v5.4s, v<splice_joined_0_2>.4s, #3
    ushl v<splice_high_0_3>.4s, v<splice_source_0_3>.4s, v22.4s
    eor v<splice_joined_0_3>.16b, v<splice_high_0_3>.16b, v<splice_low_0_3>.16b
    ushl v<splice_high_1_3>.4s, v<splice_source_1_3>.4s, v22.4s
    eor v<splice_joined_1_3>.16b, v<splice_high_1_3>.16b, v<splice_low_1_3>.16b
    addp v<cell_in0_2_4>.4s, v5.4s, v7.4s
    srshr v8.4s, v<splice_joined_1_3>.4s, #3
    srshr v6.4s, v<splice_joined_0_3>.4s, #3
    addp v<cell_in0_2_6>.4s, v6.4s, v8.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #32]
    ldr q<splice_source_1_4>, [x2, #58]
    ext v<splice_mate_1_4>.16b, v<splice_source_1_3>.16b, v<splice_source_1_4>.16b, #12
    ushl v<splice_high_1_4>.4s, v<splice_source_1_4>.4s, v20.4s
    ushl v<splice_low_1_4>.4s, v<splice_mate_1_4>.4s, v21.4s
    eor v<splice_joined_1_4>.16b, v<splice_high_1_4>.16b, v<splice_low_1_4>.16b
    ldr q<splice_source_0_4>, [x1, #58]
    ext v<splice_mate_0_4>.16b, v<splice_source_0_3>.16b, v<splice_source_0_4>.16b, #12
    ushl v<splice_low_0_4>.4s, v<splice_mate_0_4>.4s, v21.4s
    ushl v<splice_high_0_4>.4s, v<splice_source_0_4>.4s, v20.4s
    eor v<splice_joined_0_4>.16b, v<splice_high_0_4>.16b, v<splice_low_0_4>.16b
    srshr v12.4s, v<splice_joined_0_4>.4s, #3
    srshr v9.4s, v<splice_joined_1_4>.4s, #3
    addp v<cell_in0_2_8>.4s, v12.4s, v9.4s
    sub v<rank_0_0_3>.4s, v<cell_in0_2_0>.4s, v<cell_in0_2_6>.4s
    sub v<rank_0_1_4>.4s, v<cell_in0_2_2>.4s, v<cell_in0_2_8>.4s
    stp q<rank_0_0_3>, q<rank_0_1_4>, [x0, #352]
    ldr q<splice_source_1_5>, [x2, #71]
    ldr q<splice_source_0_5>, [x1, #71]
    ext v<splice_mate_0_5>.16b, v<splice_source_0_5>.16b, v24.16b, #4
    ushl v<splice_high_0_5>.4s, v<splice_source_0_5>.4s, v22.4s
    ext v<splice_mate_1_5>.16b, v<splice_source_1_5>.16b, v24.16b, #4
    ushl v<splice_low_1_5>.4s, v<splice_mate_1_5>.4s, v23.4s
    ushl v<splice_low_0_5>.4s, v<splice_mate_0_5>.4s, v23.4s
    eor v<splice_joined_0_5>.16b, v<splice_high_0_5>.16b, v<splice_low_0_5>.16b
    ushl v<splice_high_1_5>.4s, v<splice_source_1_5>.4s, v22.4s
    eor v<splice_joined_1_5>.16b, v<splice_high_1_5>.16b, v<splice_low_1_5>.16b
    srshr v13.4s, v<splice_joined_0_5>.4s, #3
    srshr v10.4s, v<splice_joined_1_5>.4s, #3
    addp v<cell_in0_2_10>.4s, v13.4s, v10.4s
    sub v<rank_0_2_5>.4s, v<cell_in0_2_4>.4s, v<cell_in0_2_10>.4s
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #64]
    ldr q<splice_source_0_6>, [x1, #87]
    ldr q<splice_source_0_7>, [x1, #100]
    ldr q<splice_source_1_6>, [x2, #87]
    ldr q<splice_source_1_7>, [x2, #100]
    ext v<splice_mate_0_6>.16b, v<splice_source_0_5>.16b, v<splice_source_0_6>.16b, #12
    ext v<splice_mate_1_6>.16b, v<splice_source_1_5>.16b, v<splice_source_1_6>.16b, #12
    ushl v<splice_high_1_6>.4s, v<splice_source_1_6>.4s, v20.4s
    ushl v<splice_low_0_6>.4s, v<splice_mate_0_6>.4s, v21.4s
    ushl v<splice_high_0_6>.4s, v<splice_source_0_6>.4s, v20.4s
    ushl v<splice_low_1_6>.4s, v<splice_mate_1_6>.4s, v21.4s
    eor v<splice_joined_1_6>.16b, v<splice_high_1_6>.16b, v<splice_low_1_6>.16b
    ext v<splice_mate_0_7>.16b, v<splice_source_0_7>.16b, v24.16b, #4
    ushl v<splice_low_0_7>.4s, v<splice_mate_0_7>.4s, v23.4s
    eor v<splice_joined_0_6>.16b, v<splice_high_0_6>.16b, v<splice_low_0_6>.16b
    ext v<splice_mate_1_7>.16b, v<splice_source_1_7>.16b, v24.16b, #4
    ushl v<splice_low_1_7>.4s, v<splice_mate_1_7>.4s, v23.4s
    srshr v16.4s, v<splice_joined_1_6>.4s, #3
    ushl v<splice_high_1_7>.4s, v<splice_source_1_7>.4s, v22.4s
    eor v<splice_joined_1_7>.16b, v<splice_high_1_7>.16b, v<splice_low_1_7>.16b
    ushl v<splice_high_0_7>.4s, v<splice_source_0_7>.4s, v22.4s
    eor v<splice_joined_0_7>.16b, v<splice_high_0_7>.16b, v<splice_low_0_7>.16b
    srshr v17.4s, v<splice_joined_1_7>.4s, #3
    srshr v15.4s, v<splice_joined_0_7>.4s, #3
    srshr v14.4s, v<splice_joined_0_6>.4s, #3
    addp v<cell_in0_2_12>.4s, v14.4s, v16.4s
    addp v<cell_in0_2_14>.4s, v15.4s, v17.4s
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #96]
    ldr q<splice_source_1_8>, [x2, #112]
    ldr q<splice_source_0_8>, [x1, #112]
    str q<rank_0_2_5>, [x0, #384]
    ext v<splice_final_1_8>.16b, v<splice_source_1_8>.16b, v24.16b, #4
    ext v<splice_final_0_8>.16b, v<splice_source_0_8>.16b, v24.16b, #4
    ext v<splice_mate_1_8>.16b, v<splice_source_1_7>.16b, v<splice_final_1_8>.16b, #12
    ext v<splice_mate_0_8>.16b, v<splice_source_0_7>.16b, v<splice_final_0_8>.16b, #12
    ushl v<splice_low_1_8>.4s, v<splice_mate_1_8>.4s, v21.4s
    ushl v<splice_high_0_8>.4s, v<splice_final_0_8>.4s, v20.4s
    ushl v<splice_high_1_8>.4s, v<splice_final_1_8>.4s, v20.4s
    ushl v<splice_low_0_8>.4s, v<splice_mate_0_8>.4s, v21.4s
    eor v<splice_joined_1_8>.16b, v<splice_high_1_8>.16b, v<splice_low_1_8>.16b
    eor v<splice_joined_0_8>.16b, v<splice_high_0_8>.16b, v<splice_low_0_8>.16b
    srshr v11.4s, v<splice_joined_1_8>.4s, #3
    srshr v2.4s, v<splice_joined_0_8>.4s, #3
    addp v<cell_in0_2_16>.4s, v2.4s, v11.4s
    str q<cell_in0_2_16>, [x0, #128]
slothy_zone0_end:
    mov x3, x0
    add x0, sp, #624
    ldp w29, w28, [x3, #40]
    ldp w27, w26, [x3, #16]
    ldp w25, w24, [x3, #24]
    ldp w23, w22, [x3, #32]
    ldp w21, w20, [x3, #0]
    ext v18.16b, v0.16b, v0.16b, #8
    smull2 v19.2d, v18.4s, v3.4s
    ldp w19, w17, [x3, #8]
    smull v20.2d, v1.2s, v4.2s
    ext v21.16b, v1.16b, v1.16b, #8
    smull v22.2d, v0.2s, v3.2s
    ext v23.16b, v1.16b, v5.16b, #8
    smull2 v24.2d, v1.4s, v7.4s
    smlal v19.2d, v18.2s, v3.2s
    smull x16, w27, w25
    smull v18.2d, v18.2s, v4.2s
    smlal v20.2d, v21.2s, v7.2s
    smull x15, w26, w28
    smlal2 v20.2d, v23.4s, v4.4s
    smaddl x16, w26, w29, x16
    smull v25.2d, v0.2s, v4.2s
    smull x14, w23, w28
    sub v26.4s, v0.4s, v23.4s
    smlal2 v18.2d, v21.4s, v3.4s
    smull x13, w22, w28
    smlal2 v18.2d, v1.4s, v4.4s
    ext v27.16b, v4.16b, v7.16b, #8
    smaddl x15, w23, w29, x15
    ext v28.16b, v4.16b, v4.16b, #8
    smlal v24.2d, v5.2s, v7.2s
    smull x12, w21, w19
    sub v21.4s, v21.4s, v5.4s
    sub v28.4s, v28.4s, v7.4s
    smull x11, w21, w17
    smlal2 v25.2d, v0.4s, v3.4s
    sub v29.4s, v3.4s, v27.4s
    smull x10, w21, w25
    add v30.2d, v19.2d, v20.2d
    smull x9, w20, w25
    smaddl x10, w20, w17, x10
    sub w21, w21, w26
    add v31.2d, v22.2d, v18.2d
    smaddl x9, w27, w17, x9
    smlsl2 v18.2d, v26.4s, v28.4s
    smlsl2 v18.2d, v21.4s, v29.4s
    smlsl2 v20.2d, v21.4s, v28.4s
    smlal2 v24.2d, v5.4s, v4.4s
    smaddl x15, w22, w24, x15
    sub w17, w17, w29
    smaddl x11, w20, w19, x11
    ext v21.16b, v21.16b, v26.16b, #8
    smull2 v28.2d, v21.4s, v28.4s
    smaddl x29, w22, w29, x14
    smlsl v31.2d, v26.2s, v29.2s
    sub w28, w25, w28
    ldp w25, w14, [x3, #88]
    smlal v25.2d, v1.2s, v3.2s
    smaddl x26, w26, w24, x9
    sub w20, w20, w23
    ext v29.16b, v29.16b, v29.16b, #8
    smaddl x10, w27, w19, x10
    smull2 v23.2d, v23.4s, v7.4s
    stp q22, q19, [x0, #-320]
    smaddl x23, w23, w24, x16
    ldp w16, w9, [x3, #80]
    smlsl v30.2d, v26.2s, v29.2s
    sub w24, w19, w24
    sub w27, w27, w22
    smlsl2 v30.2d, v26.4s, v29.4s
    add x22, x10, x15
    smsubl x22, w21, w28, x22
    smull2 v19.2d, v12.4s, v10.4s
    smsubl x22, w27, w24, x22
    smull v22.2d, v6.2s, v9.2s
    ext v29.16b, v29.16b, v29.16b, #8
    sub v28.2d, v24.2d, v28.2d
    add x19, x12, x26
    smsubl x22, w20, w17, x22
    add x8, x11, x23
    smsubl x8, w21, w17, x8
    stp x12, x11, [x0, #240]
    add v28.2d, v25.2d, v28.2d
    smlsl v28.2d, v21.2s, v29.2s
    smlsl2 v28.2d, v26.4s, v29.4s
    smsubl x12, w20, w24, x8
    smlal2 v23.2d, v5.4s, v27.4s
    ext v27.16b, v9.16b, v10.16b, #8
    smsubl x26, w20, w28, x26
    smsubl x24, w21, w24, x19
    ldp w21, w20, [x3, #48]
    smull2 v29.2d, v5.4s, v7.4s
    ext v26.16b, v12.16b, v13.16b, #8
    smsubl x28, w27, w28, x23
    ldp w23, w19, [x3, #72]
    stp q25, q31, [x0, #-288]
    smlal v19.2d, v13.2s, v10.2s
    smsubl x27, w27, w17, x26
    ldp w26, w17, [x3, #64]
    ldp w11, w8, [x3, #56]
    smlal2 v22.2d, v6.4s, v8.4s
    smull x7, w16, w14
    smull x6, w9, w14
    ext v31.16b, v6.16b, v6.16b, #8
    sub v25.4s, v8.4s, v27.4s
    smull x5, w20, w23
    smlal v22.2d, v12.2s, v8.2s
    smull x4, w17, w14
    smlal2 v29.2d, v31.4s, v8.4s
    smaddl x7, w9, w25, x7
    sub v21.4s, v6.4s, v26.4s
    smull x2, w26, w23
    smlal v29.2d, v31.2s, v8.2s
    stp x12, x22, [x0, #272]
    stp x10, x24, [x0, #256]
    smull v31.2d, v31.2s, v9.2s
    stp q30, q28, [x0, #-256]
    smaddl x24, w21, w8, x13
    smaddl x24, w20, w11, x24
    ext v28.16b, v6.16b, v12.16b, #8
    smlal v23.2d, v6.2s, v8.2s
    smull x22, w21, w23
    add v24.2d, v24.2d, v22.2d
    sub w23, w23, w14
    smaddl x14, w26, w8, x5
    smull v30.2d, v12.2s, v9.2s
    add x28, x28, x24
    smlal2 v19.2d, v13.4s, v9.4s
    smaddl x22, w20, w8, x22
    smlal2 v31.2d, v28.4s, v8.4s
    sub w20, w20, w16
    add v20.2d, v20.2d, v29.2d
    smaddl x22, w26, w11, x22
    sub w13, w8, w25
    add v18.2d, v18.2d, v23.2d
    smaddl x12, w16, w25, x4
    smlal2 v31.2d, v12.4s, v9.4s
    sub w26, w26, w9
    smlal v30.2d, v26.2s, v10.2s
    smaddl x12, w9, w19, x12
    add x15, x15, x22
    sub v28.4s, v28.4s, v13.4s
    smlal2 v30.2d, v26.4s, v9.4s
    smaddl x29, w21, w11, x29
    add v22.2d, v22.2d, v19.2d
    sub w11, w11, w19
    add x22, x22, x12
    add v23.2d, v23.2d, v31.2d
    smlsl2 v31.2d, v28.4s, v25.4s
    smaddl x14, w17, w19, x14
    smlsl2 v22.2d, v21.4s, v25.4s
    smsubl x22, w20, w13, x22
    smlsl v23.2d, v21.2s, v25.2s
    add v29.2d, v29.2d, v30.2d
    add x27, x27, x29
    stp x27, x28, [x0, #288]
    smsubl x28, w26, w11, x22
    smull2 v26.2d, v26.4s, v10.4s
    stp q24, q23, [x0, #-192]
    ldp w27, w22, [x3, #136]
    sub w21, w21, w17
    add x29, x29, x14
    ext v23.16b, v28.16b, v21.16b, #8
    ldp w10, w9, [x3, #128]
    smsubl x14, w26, w13, x14
    smlsl v22.2d, v23.2s, v25.2s
    smlsl2 v29.2d, v23.4s, v25.4s
    smaddl x25, w17, w25, x2
    ldp w17, w8, [x3, #112]
    smaddl x25, w16, w19, x25
    ldp w19, w16, [x3, #120]
    smlsl v29.2d, v28.2s, v25.2s
    stp q18, q20, [x0, #-224]
    smull v20.2d, v14.2s, v17.2s
    smlal2 v26.2d, v13.4s, v27.4s
    smsubl x29, w21, w11, x29
    stp x15, x29, [x0, #304]
    sub v0.4s, v0.4s, v6.4s
    smsubl x29, w21, w23, x28
    smlal v26.2d, v14.2s, v16.2s
    smull2 v27.2d, v13.4s, v10.4s
    ldp w28, w15, [x3, #96]
    smsubl x14, w20, w23, x14
    ext v18.16b, v9.16b, v9.16b, #8
    add x24, x24, x25
    smsubl x24, w21, w13, x24
    sub v18.4s, v18.4s, v10.4s
    ldp w21, w13, [x3, #104]
    smlsl2 v22.2d, v23.4s, v18.4s
    smlsl2 v31.2d, v21.4s, v18.4s
    smsubl x26, w26, w23, x25
    sub v1.4s, v1.4s, v12.4s
    smull x25, w8, w22
    smlal2 v20.2d, v14.4s, v16.4s
    smsubl x24, w20, w11, x24
    stp q29, q22, [x0, #-160]
    stp x24, x29, [x0, #320]
    smlal v20.2d, v15.2s, v16.2s
    sub w29, w28, w8
    smull2 v22.2d, v15.4s, v11.4s
    smaddl x25, w10, w27, x25
    ext v29.16b, v16.16b, v17.16b, #8
    smlsl2 v30.2d, v28.4s, v18.4s
    smull x24, w10, w22
    ext v18.16b, v14.16b, v15.16b, #8
    smlal v27.2d, v14.2s, v29.2s
    smlal v27.2d, v18.2s, v16.2s
    ext v28.16b, v15.16b, v2.16b, #8
    ext v21.16b, v17.16b, v11.16b, #8
    smull2 v23.2d, v14.4s, v29.4s
    smull x23, w17, w19
    smull x20, w28, w19
    sub w11, w19, w22
    smlal2 v22.2d, v28.4s, v21.4s
    sub v5.4s, v5.4s, v13.4s
    smlal2 v22.2d, v2.4s, v17.4s
    add v31.2d, v31.2d, v26.2d
    smaddl x6, w28, w13, x6
    smlal2 v23.2d, v18.4s, v16.4s
    smaddl x28, w28, w21, x7
    smull2 v25.2d, v18.4s, v29.4s
    sub v3.4s, v3.4s, v8.4s
    sub v8.4s, v8.4s, v16.4s
    sub w7, w21, w16
    smull x19, w15, w19
    smlal2 v23.2d, v15.4s, v17.4s
    sub v7.4s, v7.4s, v10.4s
    add v19.2d, v19.2d, v20.2d
    smaddl x20, w15, w13, x20
    add x14, x14, x28
    smull2 v24.2d, v28.4s, v11.4s
    smaddl x19, w17, w13, x19
    smlal2 v25.2d, v15.4s, v21.4s
    smaddl x19, w8, w16, x19
    smlal2 v25.2d, v28.4s, v17.4s
    smaddl x20, w17, w21, x20
    add v20.2d, v20.2d, v22.2d
    add x28, x28, x19
    smaddl x21, w15, w21, x6
    smlal2 v24.2d, v2.4s, v21.4s
    add x12, x12, x20
    add v26.2d, v26.2d, v23.2d
    add x26, x26, x21
    smaddl x25, w9, w16, x25
    smsubl x28, w29, w7, x28
    sub v4.4s, v4.4s, v9.4s
    sub w15, w15, w10
    ldp w6, w5, [x3, #80]
    sub v28.4s, v14.4s, v28.4s
    sub w13, w13, w27
    sub w17, w17, w9
    smaddl x24, w9, w27, x24
    add x20, x20, x25
    smaddl x23, w8, w27, x23
    add x8, x12, x25
    sub v21.4s, v16.4s, v21.4s
    smull2 v16.2d, v2.4s, v11.4s
    add v23.2d, v23.2d, v24.2d
    add x19, x19, x24
    sub v18.4s, v18.4s, v2.4s
    add x4, x28, x24
    add v30.2d, v30.2d, v27.2d
    stp x25, x24, [x0, #496]
    smlsl v26.2d, v28.2s, v21.2s
    smsubl x25, w15, w13, x20
    sub v29.4s, v29.4s, v11.4s
    smlsl2 v23.2d, v18.4s, v21.4s
    stp x14, x26, [x0, #336]
    smull x24, w9, w22
    add v27.2d, v27.2d, v25.2d
    smlsl2 v20.2d, v28.4s, v21.4s
    ext v21.16b, v29.16b, v21.16b, #8
    sub w20, w5, w9
    smaddl x23, w10, w16, x23
    smlsl2 v20.2d, v18.4s, v21.4s
    sub w16, w6, w10
    str x24, [x0, #512]
    sub v14.4s, v6.4s, v14.4s
    smsubl x25, w17, w7, x25
    smsubl x19, w17, w13, x19
    sub v15.4s, v12.4s, v15.4s
    add x21, x21, x23
    ldp w10, w9, [x3, #88]
    add x23, x23, x24
    smlsl v27.2d, v28.2s, v29.2s
    smsubl x23, w17, w11, x23
    ldp w17, w6, [x3, #112]
    smlsl2 v27.2d, v28.4s, v21.4s
    smsubl x21, w29, w13, x21
    ldp x13, x5, [x0, #320]
    stp q22, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v22.2d, v19.2d, v22.2d
    smsubl x29, w29, w11, x25
    add x26, x26, x23
    ldp w25, w2, [x3, #64]
    smsubl x19, w15, w11, x19
    sub w22, w9, w22
    smlsl2 v23.2d, v28.4s, v29.4s
    sub v11.4s, v10.4s, v11.4s
    sub w27, w10, w27
    smsubl x21, w15, w7, x21
    sub v17.4s, v9.4s, v17.4s
    ldp q9, q10, [x0, #-160]
    str x29, [x0, #472]
    stp x19, x23, [x0, #480]
    ldp x23, x15, [x0, #288]
    stp x21, x29, [x0, #368]
    add v12.2d, v12.2d, v22.2d
    smlsl v20.2d, v28.2s, v21.2s
    add x29, x29, x5
    add x19, x14, x19
    ldp w14, w11, [x3, #96]
    ldp w10, w9, [x3, #48]
    add x24, x21, x24
    add v25.2d, v25.2d, v16.2d
    sub w25, w25, w17
    sub w21, w2, w6
    smlsl v12.2d, v14.2s, v17.2s
    str q16, [x0, #224]
    ldp w17, w7, [x3, #120]
    smlsl2 v22.2d, v15.4s, v11.4s
    sub v2.4s, v13.4s, v2.4s
    smlsl2 v12.2d, v14.4s, v8.4s
    add v16.2d, v27.2d, v16.2d
    add x15, x15, x26
    smsubl x26, w25, w22, x26
    smlsl v12.2d, v15.2s, v8.2s
    add x23, x23, x19
    ldp w6, w5, [x3, #104]
    smsubl x26, w21, w27, x26
    ldp w2, w1, [x3, #72]
    sub w14, w10, w14
    smlsl v22.2d, v2.2s, v11.2s
    add x13, x13, x24
    smsubl x24, w20, w22, x24
    smsubl x29, w14, w22, x29
    add v10.2d, v20.2d, v10.2d
    sub w11, w9, w11
    smlsl2 v25.2d, v18.4s, v29.4s
    smsubl x19, w11, w22, x19
    ldp w10, w9, [x3, #56]
    sub w7, w1, w7
    ext v29.16b, v14.16b, v14.16b, #8
    ldp q18, q13, [x0, #-224]
    smsubl x19, w25, w27, x19
    smlsl2 v22.2d, v2.4s, v17.4s
    sub w17, w2, w17
    add v9.2d, v9.2d, v16.2d
    smsubl x29, w11, w27, x29
    smlsl2 v16.2d, v2.4s, v11.4s
    ext v21.16b, v15.16b, v15.16b, #8
    smlsl2 v10.2d, v29.4s, v11.4s
    smsubl x29, w25, w7, x29
    stp q23, q25, [x0, #160]
    smsubl x13, w14, w27, x13
    smlsl v10.2d, v29.2s, v11.2s
    add v25.2d, v30.2d, v25.2d
    str q20, [x0, #144]
    smlsl2 v10.2d, v21.4s, v17.4s
    ext v28.16b, v2.16b, v2.16b, #8
    smsubl x29, w21, w17, x29
    smlsl v10.2d, v21.2s, v17.2s
    add v23.2d, v31.2d, v23.2d
    ldp x2, x1, [x0, #304]
    smsubl x13, w11, w7, x13
    sub w10, w10, w6
    smlsl v9.2d, v14.2s, v11.2s
    smsubl x26, w16, w7, x26
    sub w9, w9, w5
    add v13.2d, v13.2d, v25.2d
    smlsl2 v9.2d, v14.4s, v17.4s
    smsubl x23, w14, w10, x23
    add v18.2d, v18.2d, v23.2d
    smlsl2 v23.2d, v14.4s, v11.4s
    add v24.2d, v26.2d, v24.2d
    smsubl x15, w14, w9, x15
    smlsl2 v10.2d, v28.4s, v8.4s
    smlsl2 v13.2d, v29.4s, v8.4s
    smsubl x26, w20, w17, x26
    smsubl x15, w11, w10, x15
    add v6.2d, v6.2d, v24.2d
    add x6, x1, x4
    smlsl v23.2d, v15.2s, v11.2s
    smsubl x5, w16, w22, x4
    add x4, x2, x8
    smlsl v9.2d, v15.2s, v17.2s
    smsubl x5, w20, w27, x5
    smsubl x22, w21, w22, x8
    smlsl2 v24.2d, v28.4s, v11.4s
    stp x5, x24, [x0, #456]
    ldp w24, w8, [x3, #40]
    smsubl x27, w16, w27, x22
    ldp w22, w5, [x3, #136]
    smlsl v24.2d, v28.2s, v11.2s
    smsubl x6, w14, w7, x6
    smlsl2 v9.2d, v15.4s, v8.4s
    smsubl x6, w11, w17, x6
    smlsl2 v25.2d, v21.4s, v11.4s
    smsubl x14, w14, w17, x4
    smlsl v25.2d, v21.2s, v11.2s
    smsubl x14, w11, w9, x14
    ldp w11, w4, [x3, #0]
    sub w24, w24, w22
    smlsl v13.2d, v29.2s, v8.2s
    stp q24, q16, [x0, #112]
    sub w22, w8, w5
    ldp w8, w5, [x3, #96]
    add v11.4s, v7.4s, v11.4s
    smsubl x13, w25, w17, x13
    smlsl2 v23.2d, v15.4s, v17.4s
    add v15.4s, v1.4s, v15.4s
    smlsl v23.2d, v2.2s, v17.2s
    smsubl x27, w20, w7, x27
    smsubl x19, w21, w7, x19
    smlsl v18.2d, v14.2s, v8.2s
    smsubl x19, w16, w17, x19
    ldp w17, w7, [x3, #24]
    stp x26, x27, [x0, #440]
    ldp w27, w26, [x3, #120]
    smlsl v10.2d, v28.2s, v8.2s
    sub w11, w11, w8
    smsubl x14, w25, w10, x14
    add v14.4s, v0.4s, v14.4s
    sub w8, w4, w5
    smlsl2 v23.2d, v2.4s, v8.4s
    smsubl x13, w21, w9, x13
    ext v16.16b, v15.16b, v15.16b, #8
    smlsl2 v6.2d, v29.4s, v17.4s
    ext v24.16b, v14.16b, v14.16b, #8
    smlsl2 v25.2d, v28.4s, v17.4s
    ldp w5, w4, [x3, #112]
    smsubl x25, w25, w9, x6
    smlsl v25.2d, v28.2s, v17.2s
    smsubl x29, w16, w9, x29
    smlsl v6.2d, v29.2s, v17.2s
    sub w26, w7, w26
    add v17.4s, v4.4s, v17.4s
    ldp w7, w6, [x3, #104]
    sub w27, w17, w27
    stp q10, q23, [x0, #48]
    smlsl v27.2d, v14.2s, v11.2s
    smsubl x19, w20, w9, x19
    ldp w17, w9, [x3, #16]
    smlsl v9.2d, v2.2s, v8.2s
    smsubl x25, w21, w10, x25
    stp q25, q22, [x0, #80]
    smlsl2 v20.2d, v24.4s, v11.4s
    smsubl x29, w20, w10, x29
    ldp w21, w20, [x3, #32]
    add v2.4s, v5.4s, v2.4s
    smsubl x28, w11, w26, x28
    smlsl v19.2d, v14.2s, v17.2s
    smsubl x16, w16, w10, x13
    ldp x13, x10, [x0, #336]
    sub w9, w9, w4
    sub w17, w17, w5
    ldp w5, w4, [x3, #8]
    ext v22.16b, v2.16b, v2.16b, #8
    stp x29, x19, [x0, #424]
    ldp w29, w19, [x3, #128]
    sub w6, w4, w6
    sub w7, w5, w7
    ldp x5, x4, [x0, #368]
    smlsl2 v26.2d, v24.4s, v17.4s
    smlsl v26.2d, v24.2s, v17.2s
    smsubl x23, w8, w22, x23
    smlsl2 v9.2d, v2.4s, v11.4s
    str q9, [x0, #32]
    sub w20, w20, w19
    smlsl v20.2d, v24.2s, v11.2s
    smsubl x19, w9, w22, x14
    sub w29, w21, w29
    smlsl2 v18.2d, v14.4s, v11.4s
    smsubl x23, w17, w24, x23
    add v9.4s, v3.4s, v8.4s
    smlsl2 v27.2d, v14.4s, v17.4s
    smlsl2 v20.2d, v16.4s, v17.4s
    smsubl x21, w17, w22, x15
    smlsl2 v6.2d, v21.4s, v8.4s
    ldp q25, q23, [x0, #-256]
    smsubl x21, w9, w24, x21
    smsubl x15, w11, w27, x12
    smlsl v20.2d, v16.2s, v17.2s
    smlsl v18.2d, v15.2s, v11.2s
    smsubl x23, w9, w26, x23
    smlsl2 v12.2d, v15.4s, v11.4s
    smsubl x16, w20, w22, x16
    str x16, [x0, #416]
    smlsl v6.2d, v21.2s, v8.2s
    smsubl x23, w29, w27, x23
    smlsl v27.2d, v15.2s, v17.2s
    smsubl x21, w29, w26, x21
    smlsl2 v13.2d, v16.4s, v11.4s
    smsubl x23, w20, w6, x23
    smlsl v12.2d, v2.2s, v11.2s
    smsubl x19, w29, w24, x19
    smlsl2 v12.2d, v2.4s, v17.4s
    smlsl2 v18.2d, v15.4s, v17.4s
    smsubl x19, w20, w26, x19
    smlsl2 v30.2d, v24.4s, v9.4s
    smsubl x16, w11, w24, x5
    smsubl x14, w11, w22, x4
    smlsl2 v6.2d, v22.4s, v11.4s
    ldp q8, q21, [x0, #-160]
    smsubl x25, w29, w22, x25
    ldp x22, x12, [x0, #272]
    smlsl v6.2d, v22.2s, v11.2s
    stp q12, q6, [x0, #0]
    smsubl x16, w8, w26, x16
    ldp q6, q12, [x0, #-224]
    smlsl2 v20.2d, v22.4s, v9.4s
    smsubl x14, w8, w24, x14
    smlsl v20.2d, v22.2s, v9.2s
    smsubl x26, w17, w26, x14
    smlsl v18.2d, v2.2s, v17.2s
    smsubl x25, w20, w24, x25
    stp x19, x25, [x0, #400]
    ldp x25, x24, [x0, #256]
    smsubl x19, w17, w27, x16
    smlsl2 v19.2d, v14.4s, v9.4s
    smsubl x26, w9, w27, x26
    smlsl2 v26.2d, v16.4s, v9.4s
    ldp w16, w14, [x0, #-88]
    smsubl x28, w8, w27, x28
    smlsl2 v18.2d, v2.4s, v9.4s
    ldp x5, x4, [x0, #320]
    smlsl2 v27.2d, v15.4s, v9.4s
    smsubl x27, w20, w27, x21
    stp x23, x27, [x0, #384]
    ldp q10, q29, [x0, #-192]
    smsubl x27, w29, w6, x26
    smlsl v27.2d, v2.2s, v9.2s
    ldp q2, q28, [x0, #-288]
    smlsl v26.2d, v16.2s, v9.2s
    smsubl x27, w20, w7, x27
    add x26, x22, x5
    smlsl v30.2d, v24.2s, v9.2s
    smsubl x23, w9, w6, x19
    add x22, x12, x4
    ldp x21, x20, [x0, #288]
    smlsl v31.2d, v14.2s, v9.2s
    smsubl x29, w29, w7, x23
    add x29, x29, x26
    add v8.2d, v25.2d, v8.2d
    add x27, x27, x22
    smsubl x23, w8, w6, x15
    smlsl v19.2d, v15.2s, v9.2s
    smlsl v13.2d, v16.2s, v11.2s
    add v21.2d, v23.2d, v21.2d
    smsubl x19, w11, w6, x10
    str x27, [x0, #376]
    ldp w27, w15, [x0, #-80]
    ldp x12, x10, [x0, #240]
    smsubl x19, w8, w7, x19
    add v27.2d, v27.2d, v8.2d
    smlsl2 v13.2d, v22.4s, v17.4s
    smsubl x28, w17, w6, x28
    ldp w8, w6, [x0, #-104]
    smlsl v13.2d, v22.2s, v17.2s
    stp q18, q13, [x0, #-32]
    smsubl x28, w9, w7, x28
    add x21, x12, x21
    smsubl x13, w11, w7, x13
    add x20, x10, x20
    ldp q13, q18, [x0, #-320]
    smsubl x23, w17, w7, x23
    ext v17.16b, v0.16b, v0.16b, #8
    add x19, x19, x20
    ldp w17, w12, [x0, #-112]
    add x13, x13, x21
    add v20.2d, v20.2d, v21.2d
    smlsl v8.2d, v0.2s, v7.2s
    smlsl2 v8.2d, v0.4s, v4.4s
    smlsl2 v27.2d, v5.4s, v7.4s
    add v29.2d, v28.2d, v29.2d
    add x25, x25, x2
    add x24, x24, x1
    add v10.2d, v2.2d, v10.2d
    smsubl x21, w17, w8, x21
    smlsl v8.2d, v1.2s, v4.2s
    smsubl x20, w17, w6, x20
    smsubl x20, w12, w8, x20
    stp x21, x20, [x0, #288]
    add x23, x23, x25
    add v19.2d, v19.2d, v10.2d
    add x28, x28, x24
    smlsl v10.2d, v0.2s, v4.2s
    add v26.2d, v26.2d, v29.2d
    smsubl x25, w17, w16, x25
    ldp w21, w20, [x0, #-96]
    smlsl2 v29.2d, v17.4s, v4.4s
    smsubl x25, w12, w6, x25
    add v6.2d, v13.2d, v6.2d
    ext v13.16b, v1.16b, v1.16b, #8
    smsubl x24, w17, w14, x24
    smlsl2 v10.2d, v0.4s, v3.4s
    ldp w11, w10, [x0, #-72]
    smlsl2 v19.2d, v1.4s, v7.4s
    smsubl x24, w12, w16, x24
    smsubl x25, w21, w8, x25
    add v12.2d, v18.2d, v12.2d
    smsubl x24, w21, w6, x24
    smlsl v10.2d, v1.2s, v3.2s
    smlsl2 v21.2d, v17.4s, v7.4s
    smsubl x24, w20, w8, x24
    smlsl v19.2d, v5.2s, v7.2s
    add v30.2d, v30.2d, v12.2d
    smsubl x26, w17, w11, x26
    smlsl v29.2d, v17.2s, v4.2s
    smsubl x22, w17, w10, x22
    add v31.2d, v31.2d, v6.2d
    ext v18.16b, v5.16b, v5.16b, #8
    smsubl x26, w12, w14, x26
    smsubl x22, w12, w11, x22
    smlsl v21.2d, v17.2s, v7.2s
    smlsl2 v31.2d, v0.4s, v7.4s
    smsubl x19, w21, w10, x19
    smsubl x17, w12, w10, x13
    smlsl2 v29.2d, v13.4s, v3.4s
    smsubl x26, w21, w16, x26
    smlsl2 v21.2d, v13.4s, v4.4s
    smlsl2 v30.2d, v13.4s, v7.4s
    smsubl x22, w21, w14, x22
    smlsl2 v8.2d, v1.4s, v3.4s
    smsubl x21, w21, w11, x17
    smlsl v21.2d, v13.2s, v4.2s
    smsubl x26, w20, w6, x26
    stp x25, x24, [x0, #304]
    smsubl x25, w20, w14, x21
    smlsl v30.2d, v13.2s, v7.2s
    smlsl2 v12.2d, v17.4s, v3.4s
    smsubl x24, w20, w16, x22
    smlsl v6.2d, v0.2s, v3.2s
    smsubl x23, w20, w10, x23
    smlsl2 v30.2d, v18.4s, v4.4s
    smsubl x26, w27, w8, x26
    smlsl v12.2d, v17.2s, v3.2s
    stp q6, q12, [x0, #-224]
    smsubl x22, w20, w11, x19
    smsubl x24, w27, w6, x24
    smlsl v30.2d, v18.2s, v4.2s
    smlsl v31.2d, v1.2s, v7.2s
    smsubl x25, w27, w16, x25
    smlsl2 v31.2d, v1.4s, v4.4s
    smsubl x22, w27, w14, x22
    smsubl x28, w27, w10, x28
    smlsl v31.2d, v5.2s, v4.2s
    smlsl2 v21.2d, v18.4s, v3.4s
    smsubl x24, w15, w8, x24
    stp x26, x24, [x0, #320]
    smlsl2 v26.2d, v18.4s, v7.4s
    stp q27, q20, [x0, #-64]
    smlsl v21.2d, v18.2s, v3.2s
    smsubl x29, w15, w10, x29
    str x29, [x0, #368]
    smsubl x29, w15, w6, x25
    smlsl2 v31.2d, v5.4s, v3.4s
    stp q31, q30, [x0, #-128]
    smlsl2 v19.2d, v5.4s, v4.4s
    smsubl x26, w15, w16, x22
    stp x29, x26, [x0, #336]
    smsubl x29, w27, w11, x23
    smlsl v26.2d, v18.2s, v7.2s
    stp q19, q26, [x0, #-96]
    smsubl x28, w15, w11, x28
    smlsl v29.2d, v13.2s, v3.2s
    stp q10, q29, [x0, #-192]
    smsubl x29, w15, w14, x29
    stp x29, x28, [x0, #352]
    smlsl v8.2d, v5.2s, v3.2s
    stp q8, q21, [x0, #-160]
    mov x0, x30
    movi v30.2d, #0
    movi v31.2d, #0
    mov x5, xzr
    // Reuse the dead prepared rows. Every pair has a writer and reader tag.
    add x8, sp, #160
    add x1, sp, #560
    add x2, sp, #864
    // Fold columns 0 to 17.
slothy_zone1_begin:
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    ldr q<fold_sum_0>, [x2, #0]
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    ext v<fold_next0_0>.16b, v30.16b, v<fold_even_0>.16b, #8
    ext v<fold_next1_0>.16b, v<fold_even_0>.16b, v<fold_odd_0>.16b, #8
    addp v<fold_main_0>.2d, v<fold_next0_0>.2d, v<fold_next1_0>.2d
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #35
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #29
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #6
    str q<fold_main_0>, [x8, #0] // @slothy:writes=[pair_0]
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    ext v<fold_next0_2>.16b, v<fold_odd_0>.16b, v<fold_even_2>.16b, #8
    ldr q<fold_sum_2>, [x2, #16]
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    ext v<fold_next1_2>.16b, v<fold_even_2>.16b, v<fold_odd_2>.16b, #8
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    addp v<fold_main_2>.2d, v<fold_next0_2>.2d, v<fold_next1_2>.2d
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #35
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #29
    ldp x<fold_raw_0>, x<fold_raw_1>, [x8, #0] // @slothy:reads=[pair_0]
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #6
    add x5, x<fold_raw_0>, x5, asr #58
    and x6, x5, #0x3ffffffffffffff
    str q<fold_main_2>, [x8, #16] // @slothy:writes=[pair_2]
    add x5, x<fold_raw_1>, x5, asr #58
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    ldp x<fold_raw_2>, x<fold_raw_3>, [x8, #16] // @slothy:reads=[pair_2]
    add x5, x<fold_raw_2>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #0]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    ldr q<fold_sum_4>, [x2, #32]
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    ext v<fold_next0_4>.16b, v<fold_odd_2>.16b, v<fold_even_4>.16b, #8
    ext v<fold_next1_4>.16b, v<fold_even_4>.16b, v<fold_odd_4>.16b, #8
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    addp v<fold_main_4>.2d, v<fold_next0_4>.2d, v<fold_next1_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #29
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #35
    ubfx x6, x5, #12, #46
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #6
    str q<fold_main_4>, [x8, #32] // @slothy:writes=[pair_4]
    add x5, x<fold_raw_3>, x5, asr #58
    orr x7, x6, x5, lsl #46
    ldp x<fold_raw_4>, x<fold_raw_5>, [x8, #32] // @slothy:reads=[pair_4]
    ubfx x6, x5, #18, #40
    add x5, x<fold_raw_4>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #16]
    ldp q<fold_even_6>, q<fold_odd_6>, [x1, #-160]
    ldr q<fold_sum_6>, [x2, #48]
    addp v<fold_hor_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    ext v<fold_next1_6>.16b, v<fold_even_6>.16b, v<fold_odd_6>.16b, #8
    ext v<fold_next0_6>.16b, v<fold_odd_4>.16b, v<fold_even_6>.16b, #8
    addp v<fold_main_6>.2d, v<fold_next0_6>.2d, v<fold_next1_6>.2d
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #29
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #35
    ubfx x6, x5, #24, #34
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #6
    add x5, x<fold_raw_5>, x5, asr #58
    orr x7, x6, x5, lsl #34
    str q<fold_main_6>, [x8, #48] // @slothy:writes=[pair_6]
    ubfx x6, x5, #30, #28
    ldp x<fold_raw_6>, x<fold_raw_7>, [x8, #48] // @slothy:reads=[pair_6]
    add x5, x<fold_raw_6>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #32]
    ldp q<fold_even_8>, q<fold_odd_8>, [x1, #-128]
    ldr q<fold_sum_8>, [x2, #64]
    addp v<fold_hor_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    ext v<fold_next1_8>.16b, v<fold_even_8>.16b, v<fold_odd_8>.16b, #8
    ext v<fold_next0_8>.16b, v<fold_odd_6>.16b, v<fold_even_8>.16b, #8
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    addp v<fold_main_8>.2d, v<fold_next0_8>.2d, v<fold_next1_8>.2d
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #35
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #29
    ubfx x6, x5, #36, #22
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #6
    add x5, x<fold_raw_7>, x5, asr #58
    orr x7, x6, x5, lsl #22
    str q<fold_main_8>, [x8, #64] // @slothy:writes=[pair_8]
    ldp x<fold_raw_8>, x<fold_raw_9>, [x8, #64] // @slothy:reads=[pair_8]
    ubfx x6, x5, #42, #16
    add x5, x<fold_raw_8>, x5, asr #58
    orr x6, x6, x5, lsl #16
    stp x7, x6, [x0, #48]
    ldp q<fold_even_10>, q<fold_odd_10>, [x1, #-96]
    ldr q<fold_sum_10>, [x2, #80]
    addp v<fold_hor_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    ext v<fold_next1_10>.16b, v<fold_even_10>.16b, v<fold_odd_10>.16b, #8
    ext v<fold_next0_10>.16b, v<fold_odd_8>.16b, v<fold_even_10>.16b, #8
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    addp v<fold_main_10>.2d, v<fold_next0_10>.2d, v<fold_next1_10>.2d
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #35
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #29
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #6
    str q<fold_main_10>, [x8, #80] // @slothy:writes=[pair_10]
    ubfx x6, x5, #48, #10
    add x5, x<fold_raw_9>, x5, asr #58
    orr x7, x6, x5, lsl #10
    ubfx x6, x5, #54, #4
    ldp x<fold_raw_10>, x<fold_raw_11>, [x8, #80] // @slothy:reads=[pair_10]
    add x5, x<fold_raw_10>, x5, asr #58
    bfi x6, x5, #4, #58
    add x5, x<fold_raw_11>, x5, asr #58
    orr x6, x6, x5, lsl #62
    stp x7, x6, [x0, #64]
    ldp q<fold_even_12>, q<fold_odd_12>, [x1, #-64]
    addp v<fold_hor_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    ldr q<fold_sum_12>, [x2, #96]
    sub v<fold_mix_12>.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    ext v<fold_next0_12>.16b, v<fold_odd_10>.16b, v<fold_even_12>.16b, #8
    ext v<fold_next1_12>.16b, v<fold_even_12>.16b, v<fold_odd_12>.16b, #8
    addp v<fold_main_12>.2d, v<fold_next0_12>.2d, v<fold_next1_12>.2d
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v<fold_mix_12>.16b, #8
    shl v<fold_tail_12>.2d, v<fold_mix_12>.2d, #35
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #29
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #6
    str q<fold_main_12>, [x8, #96] // @slothy:writes=[pair_12]
    ldp x<fold_raw_12>, x<fold_raw_13>, [x8, #96] // @slothy:reads=[pair_12]
    ubfx x6, x5, #2, #56
    add x5, x<fold_raw_12>, x5, asr #58
    orr x7, x6, x5, lsl #56
    ubfx x6, x5, #8, #50
    add x5, x<fold_raw_13>, x5, asr #58
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #80]
    ldp q<fold_even_14>, q<fold_odd_14>, [x1, #-32]
    ldr q<fold_sum_14>, [x2, #112]
    addp v<fold_hor_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    sub v<fold_mix_14>.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    ext v<fold_next1_14>.16b, v<fold_even_14>.16b, v<fold_odd_14>.16b, #8
    ext v<fold_next0_14>.16b, v<fold_odd_12>.16b, v<fold_even_14>.16b, #8
    addp v<fold_main_14>.2d, v<fold_next0_14>.2d, v<fold_next1_14>.2d
    ext v<fold_previous_14>.16b, v<fold_mix_12>.16b, v<fold_mix_14>.16b, #8
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #29
    shl v<fold_tail_14>.2d, v<fold_mix_14>.2d, #35
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #6
    str q<fold_main_14>, [x8, #112] // @slothy:writes=[pair_14]
    ldp x<fold_raw_14>, x<fold_raw_15>, [x8, #112] // @slothy:reads=[pair_14]
    ubfx x6, x5, #14, #44
    add x5, x<fold_raw_14>, x5, asr #58
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #38
    add x5, x<fold_raw_15>, x5, asr #58
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #96]
    ldp q<fold_even_16>, q30, [x1, #0]
    addp v<fold_hor_16>.2d, v<fold_even_16>.2d, v30.2d
    ldr q<fold_sum_16>, [x2, #128]
    ext v<fold_next1_16>.16b, v<fold_even_16>.16b, v30.16b, #8
    sub v31.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    ext v<fold_next0_16>.16b, v<fold_odd_14>.16b, v<fold_even_16>.16b, #8
    addp v<fold_main_16>.2d, v<fold_next0_16>.2d, v<fold_next1_16>.2d
    ext v<fold_previous_16>.16b, v<fold_mix_14>.16b, v31.16b, #8
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #29
    shl v<fold_tail_16>.2d, v31.2d, #35
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #6
    str q<fold_main_16>, [x8, #128] // @slothy:writes=[pair_16]
    ubfx x6, x5, #26, #32
    ldp x<fold_raw_16>, x<fold_raw_17>, [x8, #128] // @slothy:reads=[pair_16]
    add x5, x<fold_raw_16>, x5, asr #58
    orr x7, x6, x5, lsl #32
    ubfx x6, x5, #32, #26
    add x5, x<fold_raw_17>, x5, asr #58
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #38, #20
slothy_zone1_end:
    // Fold columns 18 to 33.
slothy_zone2_begin:
    ldp q<fold_even_18>, q<fold_odd_18>, [x1, #32]
    ldr q<fold_sum_18>, [x2, #144]
    addp v<fold_hor_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    sub v<fold_mix_18>.2d, v<fold_sum_18>.2d, v<fold_hor_18>.2d
    ext v<fold_next0_18>.16b, v30.16b, v<fold_even_18>.16b, #8
    ext v<fold_next1_18>.16b, v<fold_even_18>.16b, v<fold_odd_18>.16b, #8
    addp v<fold_main_18>.2d, v<fold_next0_18>.2d, v<fold_next1_18>.2d
    ext v<fold_previous_18>.16b, v31.16b, v<fold_mix_18>.16b, #8
    shl v<fold_tail_18>.2d, v<fold_mix_18>.2d, #35
    ssra v<fold_main_18>.2d, v<fold_previous_18>.2d, #29
    usra v<fold_main_18>.2d, v<fold_tail_18>.2d, #6
    str q<fold_main_18>, [x8, #0] // @slothy:writes=[pair_18]
    ldp x<fold_raw_18>, x<fold_raw_19>, [x8, #0] // @slothy:reads=[pair_18]
    add x5, x<fold_raw_18>, x5, asr #58
    orr x7, x6, x5, lsl #20
    ubfx x6, x5, #44, #14
    add x5, x<fold_raw_19>, x5, asr #58
    orr x6, x6, x5, lsl #14
    stp x7, x6, [x0, #128]
    ldp q<fold_even_20>, q<fold_odd_20>, [x1, #64]
    addp v<fold_hor_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    ldr q<fold_sum_20>, [x2, #160]
    sub v<fold_mix_20>.2d, v<fold_sum_20>.2d, v<fold_hor_20>.2d
    ext v<fold_next0_20>.16b, v<fold_odd_18>.16b, v<fold_even_20>.16b, #8
    ext v<fold_next1_20>.16b, v<fold_even_20>.16b, v<fold_odd_20>.16b, #8
    addp v<fold_main_20>.2d, v<fold_next0_20>.2d, v<fold_next1_20>.2d
    ext v<fold_previous_20>.16b, v<fold_mix_18>.16b, v<fold_mix_20>.16b, #8
    shl v<fold_tail_20>.2d, v<fold_mix_20>.2d, #35
    ssra v<fold_main_20>.2d, v<fold_previous_20>.2d, #29
    usra v<fold_main_20>.2d, v<fold_tail_20>.2d, #6
    str q<fold_main_20>, [x8, #16] // @slothy:writes=[pair_20]
    ldp q<fold_even_22>, q<fold_odd_22>, [x1, #96]
    ldr q<fold_sum_22>, [x2, #176]
    addp v<fold_hor_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    ext v<fold_next0_22>.16b, v<fold_odd_20>.16b, v<fold_even_22>.16b, #8
    ext v<fold_next1_22>.16b, v<fold_even_22>.16b, v<fold_odd_22>.16b, #8
    sub v<fold_mix_22>.2d, v<fold_sum_22>.2d, v<fold_hor_22>.2d
    addp v<fold_main_22>.2d, v<fold_next0_22>.2d, v<fold_next1_22>.2d
    ext v<fold_previous_22>.16b, v<fold_mix_20>.16b, v<fold_mix_22>.16b, #8
    ssra v<fold_main_22>.2d, v<fold_previous_22>.2d, #29
    ldp x<fold_raw_20>, x<fold_raw_21>, [x8, #16] // @slothy:reads=[pair_20]
    shl v<fold_tail_22>.2d, v<fold_mix_22>.2d, #35
    ubfx x6, x5, #50, #8
    add x5, x<fold_raw_20>, x5, asr #58
    orr x7, x6, x5, lsl #8
    usra v<fold_main_22>.2d, v<fold_tail_22>.2d, #6
    str q<fold_main_22>, [x8, #32] // @slothy:writes=[pair_22]
    ubfx x6, x5, #56, #2
    add x5, x<fold_raw_21>, x5, asr #58
    ldp x<fold_raw_22>, x<fold_raw_23>, [x8, #32] // @slothy:reads=[pair_22]
    bfi x6, x5, #2, #58
    add x5, x<fold_raw_22>, x5, asr #58
    orr x6, x6, x5, lsl #60
    stp x7, x6, [x0, #144]
    ldp q<fold_even_24>, q<fold_odd_24>, [x1, #128]
    ldr q<fold_sum_24>, [x2, #192]
    addp v<fold_hor_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    sub v<fold_mix_24>.2d, v<fold_sum_24>.2d, v<fold_hor_24>.2d
    ext v<fold_next1_24>.16b, v<fold_even_24>.16b, v<fold_odd_24>.16b, #8
    ext v<fold_next0_24>.16b, v<fold_odd_22>.16b, v<fold_even_24>.16b, #8
    addp v<fold_main_24>.2d, v<fold_next0_24>.2d, v<fold_next1_24>.2d
    ext v<fold_previous_24>.16b, v<fold_mix_22>.16b, v<fold_mix_24>.16b, #8
    ssra v<fold_main_24>.2d, v<fold_previous_24>.2d, #29
    shl v<fold_tail_24>.2d, v<fold_mix_24>.2d, #35
    ubfx x6, x5, #4, #54
    usra v<fold_main_24>.2d, v<fold_tail_24>.2d, #6
    add x5, x<fold_raw_23>, x5, asr #58
    orr x7, x6, x5, lsl #54
    str q<fold_main_24>, [x8, #48] // @slothy:writes=[pair_24]
    ubfx x6, x5, #10, #48
    ldp x<fold_raw_24>, x<fold_raw_25>, [x8, #48] // @slothy:reads=[pair_24]
    add x5, x<fold_raw_24>, x5, asr #58
    orr x6, x6, x5, lsl #48
    stp x7, x6, [x0, #160]
    ldp q<fold_even_26>, q<fold_odd_26>, [x1, #160]
    ldr q<fold_sum_26>, [x2, #208]
    addp v<fold_hor_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    sub v<fold_mix_26>.2d, v<fold_sum_26>.2d, v<fold_hor_26>.2d
    ext v<fold_next1_26>.16b, v<fold_even_26>.16b, v<fold_odd_26>.16b, #8
    ext v<fold_next0_26>.16b, v<fold_odd_24>.16b, v<fold_even_26>.16b, #8
    ext v<fold_previous_26>.16b, v<fold_mix_24>.16b, v<fold_mix_26>.16b, #8
    addp v<fold_main_26>.2d, v<fold_next0_26>.2d, v<fold_next1_26>.2d
    shl v<fold_tail_26>.2d, v<fold_mix_26>.2d, #35
    ssra v<fold_main_26>.2d, v<fold_previous_26>.2d, #29
    ubfx x6, x5, #16, #42
    usra v<fold_main_26>.2d, v<fold_tail_26>.2d, #6
    add x5, x<fold_raw_25>, x5, asr #58
    orr x7, x6, x5, lsl #42
    str q<fold_main_26>, [x8, #64] // @slothy:writes=[pair_26]
    ldp x<fold_raw_26>, x<fold_raw_27>, [x8, #64] // @slothy:reads=[pair_26]
    ubfx x6, x5, #22, #36
    add x5, x<fold_raw_26>, x5, asr #58
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #176]
    ldp q<fold_even_28>, q<fold_odd_28>, [x1, #192]
    ldr q<fold_sum_28>, [x2, #224]
    addp v<fold_hor_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    sub v<fold_mix_28>.2d, v<fold_sum_28>.2d, v<fold_hor_28>.2d
    ext v<fold_next1_28>.16b, v<fold_even_28>.16b, v<fold_odd_28>.16b, #8
    ext v<fold_next0_28>.16b, v<fold_odd_26>.16b, v<fold_even_28>.16b, #8
    ext v<fold_previous_28>.16b, v<fold_mix_26>.16b, v<fold_mix_28>.16b, #8
    addp v<fold_main_28>.2d, v<fold_next0_28>.2d, v<fold_next1_28>.2d
    shl v<fold_tail_28>.2d, v<fold_mix_28>.2d, #35
    ssra v<fold_main_28>.2d, v<fold_previous_28>.2d, #29
    usra v<fold_main_28>.2d, v<fold_tail_28>.2d, #6
    str q<fold_main_28>, [x8, #80] // @slothy:writes=[pair_28]
    ubfx x6, x5, #28, #30
    add x5, x<fold_raw_27>, x5, asr #58
    orr x7, x6, x5, lsl #30
    ubfx x6, x5, #34, #24
    ldp x<fold_raw_28>, x<fold_raw_29>, [x8, #80] // @slothy:reads=[pair_28]
    add x5, x<fold_raw_28>, x5, asr #58
    orr x6, x6, x5, lsl #24
    stp x7, x6, [x0, #192]
    ldr q<fold_sum_30>, [x2, #240]
    ldp q<fold_even_30>, q<fold_odd_30>, [x1, #224]
    addp v<fold_hor_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    sub v<fold_mix_30>.2d, v<fold_sum_30>.2d, v<fold_hor_30>.2d
    ext v<fold_next1_30>.16b, v<fold_even_30>.16b, v<fold_odd_30>.16b, #8
    ext v<fold_next0_30>.16b, v<fold_odd_28>.16b, v<fold_even_30>.16b, #8
    ext v<fold_previous_30>.16b, v<fold_mix_28>.16b, v<fold_mix_30>.16b, #8
    addp v<fold_main_30>.2d, v<fold_next0_30>.2d, v<fold_next1_30>.2d
    shl v<fold_tail_30>.2d, v<fold_mix_30>.2d, #35
    ssra v<fold_main_30>.2d, v<fold_previous_30>.2d, #29
    usra v<fold_main_30>.2d, v<fold_tail_30>.2d, #6
    ubfx x6, x5, #40, #18
    add x5, x<fold_raw_29>, x5, asr #58
    str q<fold_main_30>, [x8, #96] // @slothy:writes=[pair_30]
    orr x7, x6, x5, lsl #18
    ldp x<fold_raw_30>, x<fold_raw_31>, [x8, #96] // @slothy:reads=[pair_30]
    ubfx x6, x5, #46, #12
    add x5, x<fold_raw_30>, x5, asr #58
    orr x6, x6, x5, lsl #12
    stp x7, x6, [x0, #208]
    ldp q<fold_even_32>, q<fold_odd_32>, [x1, #256]
    umov x3, v<fold_odd_32>.d[1]
    ldr q<fold_sum_32>, [x2, #256]
    addp v<fold_hor_32>.2d, v<fold_even_32>.2d, v<fold_odd_32>.2d
    sub v<fold_mix_32>.2d, v<fold_sum_32>.2d, v<fold_hor_32>.2d
    ext v<fold_next1_32>.16b, v<fold_even_32>.16b, v<fold_odd_32>.16b, #8
    ext v<fold_next0_32>.16b, v<fold_odd_30>.16b, v<fold_even_32>.16b, #8
    umov x4, v<fold_mix_32>.d[1]
    addp v<fold_main_32>.2d, v<fold_next0_32>.2d, v<fold_next1_32>.2d
    ext v<fold_previous_32>.16b, v<fold_mix_30>.16b, v<fold_mix_32>.16b, #8
    ssra v<fold_main_32>.2d, v<fold_previous_32>.2d, #29
    shl v<fold_tail_32>.2d, v<fold_mix_32>.2d, #35
    usra v<fold_main_32>.2d, v<fold_tail_32>.2d, #6
    ubfx x6, x5, #52, #6
    add x5, x<fold_raw_31>, x5, asr #58
    str q<fold_main_32>, [x8, #112] // @slothy:writes=[pair_32]
    ldp x<fold_raw_32>, x<fold_raw_33>, [x8, #112] // @slothy:reads=[pair_32]
    orr x7, x6, x5, lsl #6
    add x5, x<fold_raw_32>, x5, asr #58
    and x6, x5, #0x3ffffffffffffff
    add x5, x<fold_raw_33>, x5, asr #58
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #224]
    ubfx x6, x5, #6, #52
slothy_zone2_end:
    // Restore the endpoint from the signed remainder.
slothy_zone3_begin:
    ldp x<fold_even34>, x<fold_odd34>, [x1, #288]
    add x<fold_sumdiff34>, x<fold_even34>, x<fold_odd34>
    ldr x<fold_total34>, [x2, #272]
    sub x<fold_mix34>, x<fold_total34>, x<fold_sumdiff34>
    and x<fold_low34>, x<fold_mix34>, #0x1fffffff
    add x<fold_first34>, x<fold_even34>, x<fold_low34>, lsl #29
    add x<fold_second34>, x<fold_first34>, x4, asr #29
    add x<fold_full34>, x<fold_second34>, x3
    add x5, x<fold_full34>, x5, asr #58
    orr x7, x6, x5, lsl #52
    add x<fold_combined>, x<fold_odd34>, x<fold_mix34>, asr #29
    ubfx x6, x5, #12, #46
    add x5, x<fold_combined>, x5, asr #58
    orr x6, x6, x5, lsl #46
    stp x7, x6, [x0, #240]
slothy_zone3_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    ldp x29, x30, [sp, #80]
    ldp d8, d9, [sp, #96]
    ldp d10, d11, [sp, #112]
    ldp d12, d13, [sp, #128]
    ldp d14, d15, [sp, #144]
    add sp, sp, #1152
    ret
.size mul1024, .-mul1024
.section .rodata
.p2align 4
.Lsplice_shifts:
.word 3, 6, 9, 12
.word -29, -26, -23, -20
.word -9, -6, -3, 0
.word 23, 26, 29, 32
.section .note.GNU-stack,"",%progbits
