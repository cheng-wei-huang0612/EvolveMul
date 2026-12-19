// @id: mull_1024bits__38
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_1024bits__36
// @note: Consume the packed diagonals before the three six-pair sum blocks.
// @m4-leaf: EO then three S blocks from T017 E C, SHA-256 3846d8287843b2dfb75614eaaa45412b7329964568d711cbe657b85edb9efbc3.
// @wide-recipe: short9-leading 12 4 0 255 16 7 0 0 short9-gather 255 0 0 0 16 0 52 0 0
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v30, v31, v20, v21, v22, v23, v24
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05
// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 18 pairs with 29 and 29 bits in radix U=2^58.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// The archived 18-pair arithmetic consumes v0 through v17 directly in place of 18 Q loads.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
// Split M at log2(U)-29. Merge its low part above bit 28 and propagate the high part.
// Stack [0,160) saves X19-X28, the output pointer, X30 and D8-D15.
// [160,304) holds prepared S records. [304,1152) holds EO and S products.
// v30 retains the last even/odd pair and v31 retains the last two mixed coefficients.
// ADDP yields each E+O. Subtraction from S recovers signed M in the 64-bit word ring.
// Shift M left by 64-q to retain only its q low bits. Unsigned accumulation by
// 64-r inserts those bits at position 29. Signed accumulation supplies Mprev>>q.
// Extract each unnormalized total in order and only then propagate the signed carry.
// Four digits span 116 bits. Read a 16-byte window containing those fields.
// For lane j the left shift is 32*j plus its padding minus its starting bit.
// The low 12 pairs of the left operand and 4 of the right operand are unsigned.
// Every later field uses its signed value plus the preceding raw sign, zero at the cut.
// Successive carries telescope. The high field fits without an outgoing correction.
// Within each short row the signed differences fit 32 bits. E, O and S use 64-bit residues.
// Both T and M have absolute value at most 120*2^56. The packed sum fits signed 64 bits.
// Combine 8 adjacent 16-byte accesses while preserving scratch dependencies.
// Start with the first raw total directly, since its incoming carry is zero.
// For r-bit digits, LSL by 64-r drops all carry bits. EXTR by 64-t inserts
// the t upper bits of the old digit below the next 64-t low bits.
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
    stp x0, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    // Form input half 0 and both signed pair sums.
    add x0, sp, #160
    adr x12, .Lsplice_shifts
    ldp q20, q21, [x12, #0]
    ldp q22, q23, [x12, #32]
    movi v24.2d, #0
slothy_zone0_begin:
// CFGpreprocessor v1 input=adada2fd81412f35e4b7dedbd18018f99ea58e9c5aaaba38e05e35cf73eaad5c preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldr q<splice_source_0_0>, [x1, #0]
    ldr q<splice_source_1_0>, [x2, #0]
    ext v<splice_mate_1_0>.16b, v24.16b, v<splice_source_1_0>.16b, #12
    ushl v<splice_high_1_0>.4s, v<splice_source_1_0>.4s, v20.4s
    ushl v<splice_low_1_0>.4s, v<splice_mate_1_0>.4s, v21.4s
    eor v<splice_joined_1_0>.16b, v<splice_high_1_0>.16b, v<splice_low_1_0>.16b
    ushr v3.4s, v<splice_joined_1_0>.4s, #3
    ext v<splice_mate_0_0>.16b, v24.16b, v<splice_source_0_0>.16b, #12
    ushl v<splice_high_0_0>.4s, v<splice_source_0_0>.4s, v20.4s
    ushl v<splice_low_0_0>.4s, v<splice_mate_0_0>.4s, v21.4s
    eor v<splice_joined_0_0>.16b, v<splice_high_0_0>.16b, v<splice_low_0_0>.16b
    ushr v0.4s, v<splice_joined_0_0>.4s, #3
    ldr q<splice_source_0_1>, [x1, #13]
    ldr q<splice_mate_0_1>, [x1, #17]
    ushl v<splice_high_0_1>.4s, v<splice_source_0_1>.4s, v22.4s
    ushl v<splice_low_0_1>.4s, v<splice_mate_0_1>.4s, v23.4s
    eor v<splice_joined_0_1>.16b, v<splice_high_0_1>.16b, v<splice_low_0_1>.16b
    ushr v1.4s, v<splice_joined_0_1>.4s, #3
    ldr q<splice_mate_1_1>, [x2, #17]
    ldr q<splice_source_1_1>, [x2, #13]
    ushl v<splice_low_1_1>.4s, v<splice_mate_1_1>.4s, v23.4s
    ushl v<splice_high_1_1>.4s, v<splice_source_1_1>.4s, v22.4s
    eor v<splice_joined_1_1>.16b, v<splice_high_1_1>.16b, v<splice_low_1_1>.16b
    ushr v4.4s, v<splice_joined_1_1>.4s, #3
    addp v<cell_in0_2_0>.4s, v0.4s, v3.4s
    addp v<cell_in0_2_2>.4s, v1.4s, v4.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #0]
    ldr q<splice_source_0_2>, [x1, #29]
    ldr q<splice_mate_0_2>, [x1, #25]
    ushl v<splice_low_0_2>.4s, v<splice_mate_0_2>.4s, v21.4s
    ushl v<splice_high_0_2>.4s, v<splice_source_0_2>.4s, v20.4s
    eor v<splice_joined_0_2>.16b, v<splice_high_0_2>.16b, v<splice_low_0_2>.16b
    ushr v5.4s, v<splice_joined_0_2>.4s, #3
    ldr q<splice_source_1_2>, [x2, #29]
    ushl v<splice_high_1_2>.4s, v<splice_source_1_2>.4s, v20.4s
    ext v<splice_mate_1_2>.16b, v24.16b, v<splice_source_1_2>.16b, #12
    ushl v<splice_low_1_2>.4s, v<splice_mate_1_2>.4s, v21.4s
    eor v<splice_joined_1_2>.16b, v<splice_high_1_2>.16b, v<splice_low_1_2>.16b
    ldr q<splice_source_0_3>, [x1, #42]
    ldr q<splice_mate_0_3>, [x1, #46]
    ushl v<splice_high_0_3>.4s, v<splice_source_0_3>.4s, v22.4s
    ushl v<splice_low_0_3>.4s, v<splice_mate_0_3>.4s, v23.4s
    eor v<splice_joined_0_3>.16b, v<splice_high_0_3>.16b, v<splice_low_0_3>.16b
    ushr v6.4s, v<splice_joined_0_3>.4s, #3
    ldr q<splice_mate_1_3>, [x2, #46]
    ldr q<splice_source_1_3>, [x2, #42]
    ushl v<splice_high_1_3>.4s, v<splice_source_1_3>.4s, v22.4s
    ushl v<splice_low_1_3>.4s, v<splice_mate_1_3>.4s, v23.4s
    eor v<splice_joined_1_3>.16b, v<splice_high_1_3>.16b, v<splice_low_1_3>.16b
    srshr v7.4s, v<splice_joined_1_2>.4s, #3
    srshr v8.4s, v<splice_joined_1_3>.4s, #3
    addp v<cell_in0_2_4>.4s, v5.4s, v7.4s
    addp v<cell_in0_2_6>.4s, v6.4s, v8.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #32]
    ldr q<splice_source_0_5>, [x1, #71]
    ushl v<splice_high_0_5>.4s, v<splice_source_0_5>.4s, v22.4s
    ldr q<splice_mate_0_4>, [x1, #54]
    ldr q<splice_source_0_4>, [x1, #58]
    ushl v<splice_low_0_4>.4s, v<splice_mate_0_4>.4s, v21.4s
    ushl v<splice_high_0_4>.4s, v<splice_source_0_4>.4s, v20.4s
    eor v<splice_joined_0_4>.16b, v<splice_high_0_4>.16b, v<splice_low_0_4>.16b
    ushr v12.4s, v<splice_joined_0_4>.4s, #3
    ldr q<splice_mate_1_4>, [x2, #54]
    ldr q<splice_source_1_4>, [x2, #58]
    ushl v<splice_low_1_4>.4s, v<splice_mate_1_4>.4s, v21.4s
    ushl v<splice_high_1_4>.4s, v<splice_source_1_4>.4s, v20.4s
    eor v<splice_joined_1_4>.16b, v<splice_high_1_4>.16b, v<splice_low_1_4>.16b
    ldr q<splice_mate_0_5>, [x1, #75]
    ushl v<splice_low_0_5>.4s, v<splice_mate_0_5>.4s, v23.4s
    eor v<splice_joined_0_5>.16b, v<splice_high_0_5>.16b, v<splice_low_0_5>.16b
    ushr v13.4s, v<splice_joined_0_5>.4s, #3
    ldr q<splice_source_1_5>, [x2, #71]
    ldr q<splice_mate_1_5>, [x2, #75]
    ushl v<splice_low_1_5>.4s, v<splice_mate_1_5>.4s, v23.4s
    ushl v<splice_high_1_5>.4s, v<splice_source_1_5>.4s, v22.4s
    eor v<splice_joined_1_5>.16b, v<splice_high_1_5>.16b, v<splice_low_1_5>.16b
    srshr v10.4s, v<splice_joined_1_5>.4s, #3
    srshr v9.4s, v<splice_joined_1_4>.4s, #3
    addp v<cell_in0_2_8>.4s, v12.4s, v9.4s
    addp v<cell_in0_2_10>.4s, v13.4s, v10.4s
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #64]
    ldr q<splice_source_1_6>, [x2, #87]
    ldr q<splice_mate_1_6>, [x2, #83]
    ushl v<splice_high_1_6>.4s, v<splice_source_1_6>.4s, v20.4s
    ushl v<splice_low_1_6>.4s, v<splice_mate_1_6>.4s, v21.4s
    eor v<splice_joined_1_6>.16b, v<splice_high_1_6>.16b, v<splice_low_1_6>.16b
    ldr q<splice_source_0_6>, [x1, #87]
    ext v<splice_mate_0_6>.16b, v24.16b, v<splice_source_0_6>.16b, #12
    ushl v<splice_high_0_6>.4s, v<splice_source_0_6>.4s, v20.4s
    ushl v<splice_low_0_6>.4s, v<splice_mate_0_6>.4s, v21.4s
    eor v<splice_joined_0_6>.16b, v<splice_high_0_6>.16b, v<splice_low_0_6>.16b
    srshr v14.4s, v<splice_joined_0_6>.4s, #3
    ldr q<splice_mate_0_7>, [x1, #104]
    ldr q<splice_source_0_7>, [x1, #100]
    ushl v<splice_high_0_7>.4s, v<splice_source_0_7>.4s, v22.4s
    ushl v<splice_low_0_7>.4s, v<splice_mate_0_7>.4s, v23.4s
    eor v<splice_joined_0_7>.16b, v<splice_high_0_7>.16b, v<splice_low_0_7>.16b
    srshr v15.4s, v<splice_joined_0_7>.4s, #3
    ldr q<splice_source_1_7>, [x2, #100]
    ldr q<splice_mate_1_7>, [x2, #104]
    ushl v<splice_high_1_7>.4s, v<splice_source_1_7>.4s, v22.4s
    ushl v<splice_low_1_7>.4s, v<splice_mate_1_7>.4s, v23.4s
    eor v<splice_joined_1_7>.16b, v<splice_high_1_7>.16b, v<splice_low_1_7>.16b
    srshr v16.4s, v<splice_joined_1_6>.4s, #3
    srshr v17.4s, v<splice_joined_1_7>.4s, #3
    addp v<cell_in0_2_14>.4s, v15.4s, v17.4s
    addp v<cell_in0_2_12>.4s, v14.4s, v16.4s
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #96]
    ldr q<splice_source_1_8>, [x2, #112]
    ldr q<splice_source_0_8>, [x1, #112]
    ldr q<splice_mate_0_8>, [x1, #112]
    ext v<splice_final_1_8>.16b, v<splice_source_1_8>.16b, v24.16b, #4
    ushl v<splice_high_1_8>.4s, v<splice_final_1_8>.4s, v20.4s
    ext v<splice_final_0_8>.16b, v<splice_source_0_8>.16b, v24.16b, #4
    ushl v<splice_high_0_8>.4s, v<splice_final_0_8>.4s, v20.4s
    ushl v<splice_low_0_8>.4s, v<splice_mate_0_8>.4s, v21.4s
    eor v<splice_joined_0_8>.16b, v<splice_high_0_8>.16b, v<splice_low_0_8>.16b
    srshr v2.4s, v<splice_joined_0_8>.4s, #3
    ldr q<splice_mate_1_8>, [x2, #112]
    ushl v<splice_low_1_8>.4s, v<splice_mate_1_8>.4s, v21.4s
    eor v<splice_joined_1_8>.16b, v<splice_high_1_8>.16b, v<splice_low_1_8>.16b
    srshr v11.4s, v<splice_joined_1_8>.4s, #3
    addp v<cell_in0_2_16>.4s, v2.4s, v11.4s
    str q<cell_in0_2_16>, [x0, #128]
slothy_zone0_end:
    mov x3, x0
    add x0, sp, #624
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    smull v20.2D, v1.2S, v4.2S
    smull2 v19.2D, v18.4S, v3.4S
    ext v23.16B, v1.16B, v5.16B, #8
    ext v28.16B, v4.16B, v4.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    smlal v20.2D, v21.2S, v7.2S
    sub v26.4S, v0.4S, v23.4S
    ext v27.16B, v4.16B, v7.16B, #8
    sub v28.4S, v28.4S, v7.4S
    smull2 v24.2D, v1.4S, v7.4S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v29.4S, v3.4S, v27.4S
    smlal2 v20.2D, v23.4S, v4.4S
    sub v21.4S, v21.4S, v5.4S
    smlal2 v18.2D, v1.4S, v4.4S
    add v30.2D, v19.2D, v20.2D
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    ext v21.16B, v21.16B, v26.16B, #8
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smull2 v28.2D, v21.4S, v28.4S
    sub v28.2D, v24.2D, v28.2D
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    add v28.2D, v25.2D, v28.2D
    stp q22, q19, [x0, #-320]
    smull v22.2D, v6.2S, v9.2S
    smlsl v28.2D, v21.2S, v29.2S
    smull2 v23.2D, v23.4S, v7.4S
    smull2 v19.2D, v12.4S, v10.4S
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal2 v23.2D, v5.4S, v27.4S
    ext v27.16B, v9.16B, v10.16B, #8
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v23.2D, v6.2S, v8.2S
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v22.2D, v6.4S, v8.4S
    sub v25.4S, v8.4S, v27.4S
    smull v30.2D, v12.2S, v9.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    add v18.2D, v18.2D, v23.2D
    smlal v22.2D, v12.2S, v8.2S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v30.2D, v26.2S, v10.2S
    add v24.2D, v24.2D, v22.2D
    sub v28.4S, v28.4S, v13.4S
    add v20.2D, v20.2D, v29.2D
    smlal2 v31.2D, v12.4S, v9.4S
    add v22.2D, v22.2D, v19.2D
    stp q18, q20, [x0, #-224]
    smlal2 v30.2D, v26.4S, v9.4S
    ext v18.16B, v9.16B, v9.16B, #8
    add v23.2D, v23.2D, v31.2D
    smlsl2 v31.2D, v28.4S, v25.4S
    smull v20.2D, v14.2S, v17.2S
    sub v18.4S, v18.4S, v10.4S
    smull2 v26.2D, v26.4S, v10.4S
    smlsl v23.2D, v21.2S, v25.2S
    add v29.2D, v29.2D, v30.2D
    smlsl2 v31.2D, v21.4S, v18.4S
    smlsl2 v22.2D, v21.4S, v25.4S
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl v29.2D, v28.2S, v25.2S
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v27.2D, v13.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub v3.4S, v3.4S, v8.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal v26.2D, v14.2S, v16.2S
    ext v18.16B, v14.16B, v15.16B, #8
    add v31.2D, v31.2D, v26.2D
    sub v8.4S, v8.4S, v16.4S
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal v20.2D, v15.2S, v16.2S
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v23.2D, v14.4S, v29.4S
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smlal2 v24.2D, v2.4S, v21.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal v27.2D, v18.2S, v16.2S
    sub v18.4S, v18.4S, v2.4S
    sub v21.4S, v16.4S, v21.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smlal2 v25.2D, v28.4S, v17.4S
    sub v28.4S, v14.4S, v28.4S
    smlal2 v23.2D, v15.4S, v17.4S
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    smull2 v16.2D, v2.4S, v11.4S
    add v26.2D, v26.2D, v23.2D
    add v23.2D, v23.2D, v24.2D
    stp q22, q24, [x0, #192]
    sub v17.4S, v9.4S, v17.4S
    add v20.2D, v20.2D, v22.2D
    smlsl v26.2D, v28.2S, v21.2S
    sub v0.4S, v0.4S, v6.4S
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl v27.2D, v28.2S, v29.2S
    sub v2.4S, v13.4S, v2.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    str q16, [x0, #224]
    smlsl2 v23.2D, v28.4S, v29.4S
    sub v11.4S, v10.4S, v11.4S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v14.4S, v6.4S, v14.4S
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    sub v4.4S, v4.4S, v9.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v15.4S, v12.4S, v15.4S
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    ldp q9, q10, [x0, #-160]
    ext v29.16B, v14.16B, v14.16B, #8
    sub v1.4S, v1.4S, v12.4S
    ldp q12, q6, [x0, #-192]
    add v24.2D, v26.2D, v24.2D
    add v16.2D, v27.2D, v16.2D
    smlsl v20.2D, v28.2S, v21.2S
    stp q23, q25, [x0, #160]
    add v25.2D, v30.2D, v25.2D
    add v23.2D, v31.2D, v23.2D
    add v12.2D, v12.2D, v22.2D
    str q20, [x0, #144]
    add v9.2D, v9.2D, v16.2D
    ldp q18, q13, [x0, #-224]
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v9.2D, v14.2S, v11.2S
    ext v21.16B, v15.16B, v15.16B, #8
    add v10.2D, v20.2D, v10.2D
    add v18.2D, v18.2D, v23.2D
    smlsl2 v22.2D, v15.4S, v11.4S
    smlsl2 v24.2D, v28.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v23.2D, v14.4S, v11.4S
    smlsl2 v10.2D, v29.4S, v11.4S
    smlsl v18.2D, v14.2S, v8.2S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v9.2D, v14.4S, v17.4S
    add v14.4S, v0.4S, v14.4S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v22.2D, v2.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl v10.2D, v29.2S, v11.2S
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v23.2D, v2.2S, v17.2S
    stp q24, q16, [x0, #112]
    smlsl2 v22.2D, v2.4S, v17.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    add v15.4S, v1.4S, v15.4S
    smlsl2 v23.2D, v2.4S, v8.4S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl v27.2D, v14.2S, v11.2S
    smlsl v13.2D, v29.2S, v8.2S
    smlsl2 v20.2D, v24.4S, v11.4S
    add v2.4S, v5.4S, v2.4S
    smlsl v25.2D, v28.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    ext v16.16B, v15.16B, v15.16B, #8
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl2 v12.2D, v15.4S, v11.4S
    stp q25, q22, [x0, #80]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl2 v13.2D, v16.4S, v11.4S
    ext v22.16B, v2.16B, v2.16B, #8
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v6.2D, v21.2S, v8.2S
    smlsl v27.2D, v15.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v26.2D, v24.2S, v17.2S
    str q9, [x0, #32]
    add v9.4S, v3.4S, v8.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    stp q10, q23, [x0, #48]
    ldp q25, q23, [x0, #-256]
    smlsl v19.2D, v14.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smlsl2 v12.2D, v2.4S, v17.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v26.2D, v16.4S, v9.4S
    ldp q8, q21, [x0, #-160]
    smlsl2 v27.2D, v15.4S, v9.4S
    add v21.2D, v23.2D, v21.2D
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp q10, q29, [x0, #-192]
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v22.4S, v17.4S
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl v27.2D, v2.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    ldp q2, q28, [x0, #-288]
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    stp q12, q6, [x0, #0]
    ldp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v14.4S, v9.4S
    add v27.2D, v27.2D, v8.2D
    smlsl v8.2D, v0.2S, v7.2S
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v10.2D, v2.2D, v10.2D
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl2 v27.2D, v5.4S, v7.4S
    stp q18, q13, [x0, #-32]
    smlsl v19.2D, v15.2S, v9.2S
    add v29.2D, v28.2D, v29.2D
    smlsl v21.2D, v17.2S, v7.2S
    ldp q13, q18, [x0, #-320]
    smlsl2 v8.2D, v0.4S, v4.4S
    smlsl v30.2D, v24.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smlsl v31.2D, v14.2S, v9.2S
    stp q27, q20, [x0, #-64]
    add v19.2D, v19.2D, v10.2D
    smlsl v10.2D, v0.2S, v4.2S
    add v6.2D, v13.2D, v6.2D
    smlsl v8.2D, v1.2S, v4.2S
    add v12.2D, v18.2D, v12.2D
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v13.16B, v1.16B, v1.16B, #8
    smlsl2 v19.2D, v1.4S, v7.4S
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl v6.2D, v0.2S, v3.2S
    stp q10, q29, [x0, #-192]
    smlsl2 v19.2D, v5.4S, v4.4S
    stp q6, q12, [x0, #-224]
    smlsl v31.2D, v1.2S, v7.2S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl2 v21.2D, v18.4S, v3.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    stp q8, q21, [x0, #-160]
    stp q31, q30, [x0, #-128]
    // The last EO write ends at x0+239. S starts at x0+240.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    trn2 v23.2D, v2.2D, v2.2D
    ushr v25.2D, v2.2D, #32
    trn2 v22.2D, v0.2D, v1.2D
    smull2 v11.2D, v2.4S, v0.S[0]
    smull2 v12.2D, v25.4S, v0.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v13.2D, v25.4S, v1.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v12.2D, v2.4S, v1.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v13.2D, v2.4S, v2.S[0]
    smlal2 v12.2D, v24.4S, v1.S[1]
    trn2 v23.2D, v5.2D, v5.2D
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v1.4S, v2.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v17.2D, v25.4S, v5.S[1]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v9.2D, v0.4S, v0.S[0]
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v16.2D, v5.4S, v5.S[0]
    shl v21.2D, v0.2D, #32
    smlal2 v15.2D, v24.4S, v4.S[1]
    trn2 v22.2D, v6.2D, v7.2D
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v10.2D, v0.4S, v1.S[0]
    ushr v25.2D, v8.2D, #32
    smlal2 v14.2D, v4.4S, v4.S[0]
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v16.2D, v7.4S, v6.S[0]
    smlal v15.2D, v24.2S, v5.S[1]
    smlal v14.2D, v24.2S, v4.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v11.2D, v21.4S, v2.S[1]
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v3.2D, #32
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v17.2D, v24.4S, v6.S[1]
    smlal2 v18.2D, v8.4S, v7.S[0]
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal v16.2D, v24.2S, v6.S[1]
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v17.2D, v7.4S, v7.S[0]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    shl v21.2D, v6.2D, #32
    smull2 v19.2D, v25.4S, v7.S[1]
    smlal v17.2D, v24.2S, v7.S[1]
    smlal2 v15.2D, v21.4S, v6.S[1]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    stp q9, q10, [x0, #240]
    sub v26.4S, v0.4S, v3.4S
    sub v28.4S, v2.4S, v5.4S
    smlal2 v18.2D, v24.4S, v7.S[1]
    smlal2 v16.2D, v6.4S, v7.S[0]
    add v29.2D, v12.2D, v15.2D
    add v12.2D, v12.2D, v9.2D
    smlal2 v17.2D, v21.4S, v8.S[1]
    smlal2 v18.2D, v7.4S, v8.S[0]
    smull2 v20.2D, v25.4S, v8.S[1]
    ushr v25.2D, v28.2D, #32
    add v9.2D, v9.2D, v29.2D
    smlal v18.2D, v24.2S, v8.S[1]
    trn2 v23.2D, v28.2D, v28.2D
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v16.2D, v21.4S, v7.S[1]
    add v31.2D, v14.2D, v17.2D
    add v14.2D, v14.2D, v11.2D
    smlsl2 v9.2D, v25.4S, v26.S[1]
    trn2 v22.2D, v26.2D, v27.2D
    smlsl2 v14.2D, v28.4S, v26.S[0]
    smlal2 v19.2D, v24.4S, v8.S[1]
    add v30.2D, v13.2D, v16.2D
    add v13.2D, v13.2D, v10.2D
    str q11, [x0, #272]
    smlsl2 v9.2D, v28.4S, v27.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v13.2D, v27.4S, v26.S[0]
    smlsl2 v12.2D, v26.4S, v26.S[0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v14.2D, v24.4S, v26.S[1]
    add v11.2D, v11.2D, v31.2D
    smlsl2 v10.2D, v25.4S, v27.S[1]
    smlsl v13.2D, v24.2S, v26.S[1]
    smlsl2 v9.2D, v24.4S, v27.S[1]
    str q18, [x0, #480]
    smlsl2 v14.2D, v27.4S, v27.S[0]
    shl v21.2D, v26.2D, #32
    smlsl2 v11.2D, v25.4S, v28.S[1]
    smlsl2 v13.2D, v26.4S, v27.S[0]
    smlsl2 v12.2D, v21.4S, v26.S[1]
    smlsl2 v10.2D, v28.4S, v28.S[0]
    smlsl v14.2D, v24.2S, v27.S[1]
    smlsl2 v9.2D, v27.4S, v28.S[0]
    smlsl2 v13.2D, v21.4S, v27.S[1]
    smlsl2 v14.2D, v26.4S, v28.S[0]
    smlsl2 v10.2D, v24.4S, v28.S[1]
    stp q12, q13, [x0, #288]
    sub v26.4S, v0.4S, v6.4S
    smlsl v9.2D, v24.2S, v28.S[1]
    sub v27.4S, v1.4S, v7.4S
    add v15.2D, v15.2D, v18.2D
    add v18.2D, v18.2D, v29.2D
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    smlsl2 v14.2D, v21.4S, v28.S[1]
    sub v28.4S, v2.4S, v8.4S
    trn2 v22.2D, v26.2D, v27.2D
    ushr v25.2D, v28.2D, #32
    trn2 v23.2D, v28.2D, v28.2D
    smlsl2 v10.2D, v27.4S, v26.S[0]
    smlsl2 v11.2D, v28.4S, v26.S[0]
    add v19.2D, v19.2D, v30.2D
    smlsl2 v18.2D, v25.4S, v26.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    add v17.2D, v17.2D, v20.2D
    shl v21.2D, v26.2D, #32
    smlsl2 v19.2D, v25.4S, v27.S[1]
    smlsl v10.2D, v24.2S, v26.S[1]
    smlsl2 v11.2D, v24.4S, v26.S[1]
    smlsl2 v18.2D, v28.4S, v27.S[0]
    add v20.2D, v20.2D, v31.2D
    smlsl2 v9.2D, v26.4S, v26.S[0]
    smlsl2 v19.2D, v28.4S, v28.S[0]
    smlsl2 v11.2D, v27.4S, v27.S[0]
    smlsl2 v18.2D, v24.4S, v27.S[1]
    smlsl2 v9.2D, v21.4S, v26.S[1]
    smlsl2 v10.2D, v26.4S, v27.S[0]
    smlsl2 v18.2D, v27.4S, v28.S[0]
    smlsl v11.2D, v24.2S, v27.S[1]
    stp q14, q9, [x0, #320]
    smlsl2 v10.2D, v21.4S, v27.S[1]
    smlsl2 v11.2D, v26.4S, v28.S[0]
    sub v26.4S, v3.4S, v6.4S
    sub v27.4S, v4.4S, v7.4S
    smlsl2 v20.2D, v25.4S, v28.S[1]
    smlsl v18.2D, v24.2S, v28.S[1]
    smlsl2 v19.2D, v24.4S, v28.S[1]
    smlsl2 v11.2D, v21.4S, v28.S[1]
    trn2 v22.2D, v26.2D, v27.2D
    sub v28.4S, v5.4S, v8.4S
    smlsl2 v18.2D, v26.4S, v26.S[0]
    trn2 v23.2D, v28.2D, v28.2D
    smlsl2 v20.2D, v28.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    ushr v25.2D, v28.2D, #32
    stp q10, q11, [x0, #352]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v16.2D, v28.4S, v28.S[0]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    shl v21.2D, v26.2D, #32
    smlsl2 v15.2D, v24.4S, v27.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    stp q16, q17, [x0, #448]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    stp q18, q19, [x0, #384]
    stp q20, q15, [x0, #416]
    ldr x0, [sp, #80]
    movi v30.2d, #0
    movi v31.2d, #0
    // Reuse the dead prepared rows. Every pair has a writer and reader tag.
    add x8, sp, #160
    add x1, sp, #560
    add x2, sp, #864
    // Fold columns 0 to 15.
slothy_zone1_begin:
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    ldp q<fold_sum_0>, q<fold_sum_2>, [x2, #0]
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    ext v<fold_next1_0>.16b, v<fold_even_0>.16b, v<fold_odd_0>.16b, #8
    ext v<fold_next0_0>.16b, v30.16b, v<fold_even_0>.16b, #8
    addp v<fold_main_0>.2d, v<fold_next0_0>.2d, v<fold_next1_0>.2d
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #35
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #29
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #6
    str q<fold_main_0>, [x8, #0] // @slothy:writes=[pair_0]
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    ext v<fold_next0_2>.16b, v<fold_odd_0>.16b, v<fold_even_2>.16b, #8
    ext v<fold_next1_2>.16b, v<fold_even_2>.16b, v<fold_odd_2>.16b, #8
    addp v<fold_main_2>.2d, v<fold_next0_2>.2d, v<fold_next1_2>.2d
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #29
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #35
    ldp x<fold_raw_0>, x<fold_raw_1>, [x8, #0] // @slothy:reads=[pair_0]
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #6
    str q<fold_main_2>, [x8, #16] // @slothy:writes=[pair_2]
    and x6, x<fold_raw_0>, #0x3ffffffffffffff
    add x<column_carry_894>, x<fold_raw_1>, x<fold_raw_0>, asr #58
    orr x7, x6, x<column_carry_894>, lsl #58
    ldp x<fold_raw_2>, x<fold_raw_3>, [x8, #16] // @slothy:reads=[pair_2]
    ubfx x6, x<column_carry_894>, #6, #52
    add x<column_carry_910>, x<fold_raw_2>, x<column_carry_894>, asr #58
    orr x6, x6, x<column_carry_910>, lsl #52
    stp x7, x6, [x0, #0]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    ldp q<fold_sum_4>, q<fold_sum_6>, [x2, #32]
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    ext v<fold_next0_4>.16b, v<fold_odd_2>.16b, v<fold_even_4>.16b, #8
    ext v<fold_next1_4>.16b, v<fold_even_4>.16b, v<fold_odd_4>.16b, #8
    addp v<fold_main_4>.2d, v<fold_next0_4>.2d, v<fold_next1_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #29
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #35
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #6
    lsl x6, x<column_carry_910>, #6
    str q<fold_main_4>, [x8, #32] // @slothy:writes=[pair_4]
    add x<column_carry_914>, x<fold_raw_3>, x<column_carry_910>, asr #58
    ldp x<fold_raw_4>, x<fold_raw_5>, [x8, #32] // @slothy:reads=[pair_4]
    extr x7, x<column_carry_914>, x6, #18
    ubfx x6, x<column_carry_914>, #18, #40
    add x<column_carry_930>, x<fold_raw_4>, x<column_carry_914>, asr #58
    orr x6, x6, x<column_carry_930>, lsl #40
    stp x7, x6, [x0, #16]
    ldp q<fold_even_6>, q<fold_odd_6>, [x1, #-160]
    addp v<fold_hor_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    ext v<fold_next0_6>.16b, v<fold_odd_4>.16b, v<fold_even_6>.16b, #8
    ext v<fold_next1_6>.16b, v<fold_even_6>.16b, v<fold_odd_6>.16b, #8
    addp v<fold_main_6>.2d, v<fold_next0_6>.2d, v<fold_next1_6>.2d
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #35
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #29
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #6
    add x<column_carry_934>, x<fold_raw_5>, x<column_carry_930>, asr #58
    str q<fold_main_6>, [x8, #48] // @slothy:writes=[pair_6]
    lsl x6, x<column_carry_930>, #6
    extr x7, x<column_carry_934>, x6, #30
    ldp x<fold_raw_6>, x<fold_raw_7>, [x8, #48] // @slothy:reads=[pair_6]
    lsl x6, x<column_carry_934>, #6
    add x<column_carry_950>, x<fold_raw_6>, x<column_carry_934>, asr #58
    extr x6, x<column_carry_950>, x6, #36
    stp x7, x6, [x0, #32]
    ldp q<fold_even_8>, q<fold_odd_8>, [x1, #-128]
    addp v<fold_hor_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    ldp q<fold_sum_8>, q<fold_sum_10>, [x2, #64]
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    ubfx x6, x<column_carry_950>, #36, #22
    ext v<fold_next1_8>.16b, v<fold_even_8>.16b, v<fold_odd_8>.16b, #8
    ext v<fold_next0_8>.16b, v<fold_odd_6>.16b, v<fold_even_8>.16b, #8
    addp v<fold_main_8>.2d, v<fold_next0_8>.2d, v<fold_next1_8>.2d
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #35
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #29
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #6
    str q<fold_main_8>, [x8, #64] // @slothy:writes=[pair_8]
    add x<column_carry_954>, x<fold_raw_7>, x<column_carry_950>, asr #58
    orr x7, x6, x<column_carry_954>, lsl #22
    ldp x<fold_raw_8>, x<fold_raw_9>, [x8, #64] // @slothy:reads=[pair_8]
    ubfx x6, x<column_carry_954>, #42, #16
    add x<column_carry_970>, x<fold_raw_8>, x<column_carry_954>, asr #58
    orr x6, x6, x<column_carry_970>, lsl #16
    stp x7, x6, [x0, #48]
    ldp q<fold_even_10>, q<fold_odd_10>, [x1, #-96]
    addp v<fold_hor_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    ext v<fold_next0_10>.16b, v<fold_odd_8>.16b, v<fold_even_10>.16b, #8
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    ext v<fold_next1_10>.16b, v<fold_even_10>.16b, v<fold_odd_10>.16b, #8
    addp v<fold_main_10>.2d, v<fold_next0_10>.2d, v<fold_next1_10>.2d
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #35
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #29
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #6
    add x<column_carry_974>, x<fold_raw_9>, x<column_carry_970>, asr #58
    ubfx x6, x<column_carry_970>, #48, #10
    str q<fold_main_10>, [x8, #80] // @slothy:writes=[pair_10]
    ldp x<fold_raw_10>, x<fold_raw_11>, [x8, #80] // @slothy:reads=[pair_10]
    orr x7, x6, x<column_carry_974>, lsl #10
    ubfx x6, x<column_carry_974>, #54, #4
    add x<column_carry_990>, x<fold_raw_10>, x<column_carry_974>, asr #58
    add x<column_carry_992>, x<fold_raw_11>, x<column_carry_990>, asr #58
    bfi x6, x<column_carry_990>, #4, #58
    orr x6, x6, x<column_carry_992>, lsl #62
    stp x7, x6, [x0, #64]
    ldp q<fold_even_12>, q<fold_odd_12>, [x1, #-64]
    ldp q<fold_sum_12>, q<fold_sum_14>, [x2, #96]
    addp v<fold_hor_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    sub v<fold_mix_12>.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    ext v<fold_next1_12>.16b, v<fold_even_12>.16b, v<fold_odd_12>.16b, #8
    ext v<fold_next0_12>.16b, v<fold_odd_10>.16b, v<fold_even_12>.16b, #8
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v<fold_mix_12>.16b, #8
    addp v<fold_main_12>.2d, v<fold_next0_12>.2d, v<fold_next1_12>.2d
    shl v<fold_tail_12>.2d, v<fold_mix_12>.2d, #35
    ubfx x6, x<column_carry_992>, #2, #56
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #29
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #6
    str q<fold_main_12>, [x8, #96] // @slothy:writes=[pair_12]
    ldp x<fold_raw_12>, x<fold_raw_13>, [x8, #96] // @slothy:reads=[pair_12]
    add x<column_carry_1009>, x<fold_raw_12>, x<column_carry_992>, asr #58
    orr x7, x6, x<column_carry_1009>, lsl #56
    lsl x6, x<column_carry_1009>, #6
    add x<column_carry_1012>, x<fold_raw_13>, x<column_carry_1009>, asr #58
    extr x6, x<column_carry_1012>, x6, #14
    stp x7, x6, [x0, #80]
    ldp q<fold_even_14>, q30, [x1, #-32]
    addp v<fold_hor_14>.2d, v<fold_even_14>.2d, v30.2d
    ext v<fold_next1_14>.16b, v<fold_even_14>.16b, v30.16b, #8
    sub v31.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    ext v<fold_next0_14>.16b, v<fold_odd_12>.16b, v<fold_even_14>.16b, #8
    ext v<fold_previous_14>.16b, v<fold_mix_12>.16b, v31.16b, #8
    addp v<fold_main_14>.2d, v<fold_next0_14>.2d, v<fold_next1_14>.2d
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #29
    shl v<fold_tail_14>.2d, v31.2d, #35
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #6
    str q<fold_main_14>, [x8, #112] // @slothy:writes=[pair_14]
    ldp x<fold_raw_14>, x<fold_raw_15>, [x8, #112] // @slothy:reads=[pair_14]
    ubfx x6, x<column_carry_1012>, #14, #44
    add x<column_carry_1029>, x<fold_raw_14>, x<column_carry_1012>, asr #58
    orr x7, x6, x<column_carry_1029>, lsl #44
    add x5, x<fold_raw_15>, x<column_carry_1029>, asr #58
    lsl x6, x<column_carry_1029>, #6
    extr x6, x5, x6, #26
    stp x7, x6, [x0, #96]
    lsl x6, x5, #6
slothy_zone1_end:
    // Fold columns 16 to 33.
slothy_zone2_begin:
    ldp q<fold_sum_16>, q<fold_sum_18>, [x2, #128]
    ldp q<fold_even_16>, q<fold_odd_16>, [x1, #0]
    addp v<fold_hor_16>.2d, v<fold_even_16>.2d, v<fold_odd_16>.2d
    sub v<fold_mix_16>.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    ext v<fold_next1_16>.16b, v<fold_even_16>.16b, v<fold_odd_16>.16b, #8
    ext v<fold_next0_16>.16b, v30.16b, v<fold_even_16>.16b, #8
    addp v<fold_main_16>.2d, v<fold_next0_16>.2d, v<fold_next1_16>.2d
    ext v<fold_previous_16>.16b, v31.16b, v<fold_mix_16>.16b, #8
    shl v<fold_tail_16>.2d, v<fold_mix_16>.2d, #35
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #29
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #6
    str q<fold_main_16>, [x8, #0] // @slothy:writes=[pair_16]
    ldp x<fold_raw_16>, x<fold_raw_17>, [x8, #0] // @slothy:reads=[pair_16]
    add x<column_carry_1052>, x<fold_raw_16>, x5, asr #58
    extr x7, x<column_carry_1052>, x6, #32
    ubfx x6, x<column_carry_1052>, #32, #26
    add x<column_carry_1055>, x<fold_raw_17>, x<column_carry_1052>, asr #58
    orr x6, x6, x<column_carry_1055>, lsl #26
    stp x7, x6, [x0, #112]
    ldp q<fold_even_18>, q<fold_odd_18>, [x1, #32]
    addp v<fold_hor_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    sub v<fold_mix_18>.2d, v<fold_sum_18>.2d, v<fold_hor_18>.2d
    ext v<fold_next0_18>.16b, v<fold_odd_16>.16b, v<fold_even_18>.16b, #8
    ext v<fold_next1_18>.16b, v<fold_even_18>.16b, v<fold_odd_18>.16b, #8
    addp v<fold_main_18>.2d, v<fold_next0_18>.2d, v<fold_next1_18>.2d
    ext v<fold_previous_18>.16b, v<fold_mix_16>.16b, v<fold_mix_18>.16b, #8
    shl v<fold_tail_18>.2d, v<fold_mix_18>.2d, #35
    ssra v<fold_main_18>.2d, v<fold_previous_18>.2d, #29
    usra v<fold_main_18>.2d, v<fold_tail_18>.2d, #6
    str q<fold_main_18>, [x8, #16] // @slothy:writes=[pair_18]
    ldp x<fold_raw_18>, x<fold_raw_19>, [x8, #16] // @slothy:reads=[pair_18]
    ubfx x6, x<column_carry_1055>, #38, #20
    add x<column_carry_1072>, x<fold_raw_18>, x<column_carry_1055>, asr #58
    orr x7, x6, x<column_carry_1072>, lsl #20
    ubfx x6, x<column_carry_1072>, #44, #14
    add x<column_carry_1075>, x<fold_raw_19>, x<column_carry_1072>, asr #58
    orr x6, x6, x<column_carry_1075>, lsl #14
    stp x7, x6, [x0, #128]
    ldp q<fold_even_20>, q<fold_odd_20>, [x1, #64]
    ldp q<fold_sum_20>, q<fold_sum_22>, [x2, #160]
    addp v<fold_hor_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    sub v<fold_mix_20>.2d, v<fold_sum_20>.2d, v<fold_hor_20>.2d
    ext v<fold_next0_20>.16b, v<fold_odd_18>.16b, v<fold_even_20>.16b, #8
    ext v<fold_next1_20>.16b, v<fold_even_20>.16b, v<fold_odd_20>.16b, #8
    addp v<fold_main_20>.2d, v<fold_next0_20>.2d, v<fold_next1_20>.2d
    ext v<fold_previous_20>.16b, v<fold_mix_18>.16b, v<fold_mix_20>.16b, #8
    ssra v<fold_main_20>.2d, v<fold_previous_20>.2d, #29
    shl v<fold_tail_20>.2d, v<fold_mix_20>.2d, #35
    usra v<fold_main_20>.2d, v<fold_tail_20>.2d, #6
    str q<fold_main_20>, [x8, #32] // @slothy:writes=[pair_20]
    ldp q<fold_even_22>, q<fold_odd_22>, [x1, #96]
    addp v<fold_hor_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    ext v<fold_next1_22>.16b, v<fold_even_22>.16b, v<fold_odd_22>.16b, #8
    sub v<fold_mix_22>.2d, v<fold_sum_22>.2d, v<fold_hor_22>.2d
    ext v<fold_next0_22>.16b, v<fold_odd_20>.16b, v<fold_even_22>.16b, #8
    ext v<fold_previous_22>.16b, v<fold_mix_20>.16b, v<fold_mix_22>.16b, #8
    addp v<fold_main_22>.2d, v<fold_next0_22>.2d, v<fold_next1_22>.2d
    ldp x<fold_raw_20>, x<fold_raw_21>, [x8, #32] // @slothy:reads=[pair_20]
    shl v<fold_tail_22>.2d, v<fold_mix_22>.2d, #35
    ssra v<fold_main_22>.2d, v<fold_previous_22>.2d, #29
    ubfx x6, x<column_carry_1075>, #50, #8
    usra v<fold_main_22>.2d, v<fold_tail_22>.2d, #6
    add x<column_carry_1092>, x<fold_raw_20>, x<column_carry_1075>, asr #58
    orr x7, x6, x<column_carry_1092>, lsl #8
    str q<fold_main_22>, [x8, #48] // @slothy:writes=[pair_22]
    add x<column_carry_1095>, x<fold_raw_21>, x<column_carry_1092>, asr #58
    ubfx x6, x<column_carry_1092>, #56, #2
    ldp x<fold_raw_22>, x<fold_raw_23>, [x8, #48] // @slothy:reads=[pair_22]
    bfi x6, x<column_carry_1095>, #2, #58
    add x<column_carry_1110>, x<fold_raw_22>, x<column_carry_1095>, asr #58
    orr x6, x6, x<column_carry_1110>, lsl #60
    stp x7, x6, [x0, #144]
    ldp q<fold_even_24>, q<fold_odd_24>, [x1, #128]
    addp v<fold_hor_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    ldp q<fold_sum_24>, q<fold_sum_26>, [x2, #192]
    ext v<fold_next0_24>.16b, v<fold_odd_22>.16b, v<fold_even_24>.16b, #8
    ext v<fold_next1_24>.16b, v<fold_even_24>.16b, v<fold_odd_24>.16b, #8
    sub v<fold_mix_24>.2d, v<fold_sum_24>.2d, v<fold_hor_24>.2d
    ext v<fold_previous_24>.16b, v<fold_mix_22>.16b, v<fold_mix_24>.16b, #8
    addp v<fold_main_24>.2d, v<fold_next0_24>.2d, v<fold_next1_24>.2d
    ssra v<fold_main_24>.2d, v<fold_previous_24>.2d, #29
    shl v<fold_tail_24>.2d, v<fold_mix_24>.2d, #35
    usra v<fold_main_24>.2d, v<fold_tail_24>.2d, #6
    add x<column_carry_1114>, x<fold_raw_23>, x<column_carry_1110>, asr #58
    lsl x6, x<column_carry_1110>, #6
    str q<fold_main_24>, [x8, #64] // @slothy:writes=[pair_24]
    extr x7, x<column_carry_1114>, x6, #10
    ldp x<fold_raw_24>, x<fold_raw_25>, [x8, #64] // @slothy:reads=[pair_24]
    add x<column_carry_1130>, x<fold_raw_24>, x<column_carry_1114>, asr #58
    ubfx x6, x<column_carry_1114>, #10, #48
    orr x6, x6, x<column_carry_1130>, lsl #48
    stp x7, x6, [x0, #160]
    ldp q<fold_even_26>, q<fold_odd_26>, [x1, #160]
    addp v<fold_hor_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    sub v<fold_mix_26>.2d, v<fold_sum_26>.2d, v<fold_hor_26>.2d
    ext v<fold_next1_26>.16b, v<fold_even_26>.16b, v<fold_odd_26>.16b, #8
    ext v<fold_next0_26>.16b, v<fold_odd_24>.16b, v<fold_even_26>.16b, #8
    ext v<fold_previous_26>.16b, v<fold_mix_24>.16b, v<fold_mix_26>.16b, #8
    addp v<fold_main_26>.2d, v<fold_next0_26>.2d, v<fold_next1_26>.2d
    ssra v<fold_main_26>.2d, v<fold_previous_26>.2d, #29
    shl v<fold_tail_26>.2d, v<fold_mix_26>.2d, #35
    usra v<fold_main_26>.2d, v<fold_tail_26>.2d, #6
    lsl x6, x<column_carry_1130>, #6
    str q<fold_main_26>, [x8, #80] // @slothy:writes=[pair_26]
    add x<column_carry_1134>, x<fold_raw_25>, x<column_carry_1130>, asr #58
    extr x7, x<column_carry_1134>, x6, #22
    ldp x<fold_raw_26>, x<fold_raw_27>, [x8, #80] // @slothy:reads=[pair_26]
    lsl x6, x<column_carry_1134>, #6
    add x<column_carry_1150>, x<fold_raw_26>, x<column_carry_1134>, asr #58
    extr x6, x<column_carry_1150>, x6, #28
    stp x7, x6, [x0, #176]
    ldp q<fold_even_28>, q<fold_odd_28>, [x1, #192]
    ldp q<fold_sum_28>, q<fold_sum_30>, [x2, #224]
    addp v<fold_hor_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    ext v<fold_next0_28>.16b, v<fold_odd_26>.16b, v<fold_even_28>.16b, #8
    ext v<fold_next1_28>.16b, v<fold_even_28>.16b, v<fold_odd_28>.16b, #8
    sub v<fold_mix_28>.2d, v<fold_sum_28>.2d, v<fold_hor_28>.2d
    addp v<fold_main_28>.2d, v<fold_next0_28>.2d, v<fold_next1_28>.2d
    ext v<fold_previous_28>.16b, v<fold_mix_26>.16b, v<fold_mix_28>.16b, #8
    shl v<fold_tail_28>.2d, v<fold_mix_28>.2d, #35
    ssra v<fold_main_28>.2d, v<fold_previous_28>.2d, #29
    usra v<fold_main_28>.2d, v<fold_tail_28>.2d, #6
    ubfx x6, x<column_carry_1150>, #28, #30
    add x<column_carry_1154>, x<fold_raw_27>, x<column_carry_1150>, asr #58
    str q<fold_main_28>, [x8, #96] // @slothy:writes=[pair_28]
    ldp x<fold_raw_28>, x<fold_raw_29>, [x8, #96] // @slothy:reads=[pair_28]
    orr x7, x6, x<column_carry_1154>, lsl #30
    ubfx x6, x<column_carry_1154>, #34, #24
    add x<column_carry_1170>, x<fold_raw_28>, x<column_carry_1154>, asr #58
    orr x6, x6, x<column_carry_1170>, lsl #24
    stp x7, x6, [x0, #192]
    ldp q<fold_even_30>, q<fold_odd_30>, [x1, #224]
    addp v<fold_hor_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    sub v<fold_mix_30>.2d, v<fold_sum_30>.2d, v<fold_hor_30>.2d
    add x<column_carry_1174>, x<fold_raw_29>, x<column_carry_1170>, asr #58
    ext v<fold_next1_30>.16b, v<fold_even_30>.16b, v<fold_odd_30>.16b, #8
    ext v<fold_next0_30>.16b, v<fold_odd_28>.16b, v<fold_even_30>.16b, #8
    ext v<fold_previous_30>.16b, v<fold_mix_28>.16b, v<fold_mix_30>.16b, #8
    addp v<fold_main_30>.2d, v<fold_next0_30>.2d, v<fold_next1_30>.2d
    ssra v<fold_main_30>.2d, v<fold_previous_30>.2d, #29
    shl v<fold_tail_30>.2d, v<fold_mix_30>.2d, #35
    usra v<fold_main_30>.2d, v<fold_tail_30>.2d, #6
    ubfx x6, x<column_carry_1170>, #40, #18
    str q<fold_main_30>, [x8, #112] // @slothy:writes=[pair_30]
    orr x7, x6, x<column_carry_1174>, lsl #18
    ldp x<fold_raw_30>, x<fold_raw_31>, [x8, #112] // @slothy:reads=[pair_30]
    ubfx x6, x<column_carry_1174>, #46, #12
    add x<column_carry_1190>, x<fold_raw_30>, x<column_carry_1174>, asr #58
    orr x6, x6, x<column_carry_1190>, lsl #12
    stp x7, x6, [x0, #208]
    ldp q<fold_even_32>, q<fold_odd_32>, [x1, #256]
    ldr q<fold_sum_32>, [x2, #256]
    addp v<fold_hor_32>.2d, v<fold_even_32>.2d, v<fold_odd_32>.2d
    umov x3, v<fold_odd_32>.d[1]
    ext v<fold_next1_32>.16b, v<fold_even_32>.16b, v<fold_odd_32>.16b, #8
    ext v<fold_next0_32>.16b, v<fold_odd_30>.16b, v<fold_even_32>.16b, #8
    sub v<fold_mix_32>.2d, v<fold_sum_32>.2d, v<fold_hor_32>.2d
    addp v<fold_main_32>.2d, v<fold_next0_32>.2d, v<fold_next1_32>.2d
    umov x4, v<fold_mix_32>.d[1]
    ext v<fold_previous_32>.16b, v<fold_mix_30>.16b, v<fold_mix_32>.16b, #8
    ssra v<fold_main_32>.2d, v<fold_previous_32>.2d, #29
    shl v<fold_tail_32>.2d, v<fold_mix_32>.2d, #35
    usra v<fold_main_32>.2d, v<fold_tail_32>.2d, #6
    str q<fold_main_32>, [x8, #128] // @slothy:writes=[pair_32]
    add x<column_carry_1194>, x<fold_raw_31>, x<column_carry_1190>, asr #58
    lsl x6, x<column_carry_1190>, #6
    ldp x<fold_raw_32>, x<fold_raw_33>, [x8, #128] // @slothy:reads=[pair_32]
    extr x7, x<column_carry_1194>, x6, #58
    add x<column_carry_1209>, x<fold_raw_32>, x<column_carry_1194>, asr #58
    add x5, x<fold_raw_33>, x<column_carry_1209>, asr #58
    and x6, x<column_carry_1209>, #0x3ffffffffffffff
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #224]
    lsl x6, x5, #6
slothy_zone2_end:
    // Restore the endpoint from the signed remainder.
slothy_zone3_begin:
    ldp x<fold_even34>, x<fold_odd34>, [x1, #288]
    ldr x<fold_total34>, [x2, #272]
    sub x<fold_sumdiff34>, x<fold_total34>, x<fold_even34>
    sub x<fold_mix34>, x<fold_sumdiff34>, x<fold_odd34>
    add x<fold_first34>, x<fold_even34>, x4, asr #29
    and x<fold_low34>, x<fold_mix34>, #0x1fffffff
    add x<fold_second34>, x<fold_first34>, x3
    add x<fold_full34>, x<fold_second34>, x<fold_low34>, lsl #29
    add x<fold_combined>, x<fold_odd34>, x<fold_mix34>, asr #29
    add x5, x<fold_full34>, x5, asr #58
    extr x7, x5, x6, #12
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
    ldr x30, [sp, #88]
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
