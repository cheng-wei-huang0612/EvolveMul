// @id: mull_1024bits__36
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_1024bits__30
// @note: Combine a leading unsigned interval with paired transfers and split carry fragments.
// @wide-recipe: short9-leading 8 18 0 0 16 7 63 6 short9-gather 255 0 0 0 16 0 52 0 63
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v30, v31, v20, v21, v22, v23, v24
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05
// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 18 pairs with 29 and 29 bits in radix U=2^58.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// Retain the reference child arithmetic, forwarding selected four-way signed sums.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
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
// Reserve temporary EO slots for the differences of selected S input vectors.
// Leaf x0[-128,-80) spans exactly 3 four-word records.
// Each scalar load precedes the first output write to every byte of its record.
// These differences are signed 32-bit values. No high product word is discarded.
// @forwarded-vectors: v0, v1, v2, v6, v8, v9, v10, v11, v12, v13, v14, v15
// The paired child uses its ordinary widening operations and a last-use allocation.
// Six through seventeen are final, non-overwritten EO coordinates. The selected
// pairs stay in registers until the signed quotient and carry consume them.
// The low 8 pairs of the left operand and 18 of the right operand are unsigned.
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
// CFGpreprocessor v1 input=5c473b455ac43cd76446129a24bbea0f7ba8bc59d745d5819e35a0f37915a2fa preset=gq1 seed=7841 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<splice_source_0_0>, [x1, #0]
    ext v<splice_mate_0_0>.16b, v24.16b, v<splice_source_0_0>.16b, #12
    ushl v<splice_low_0_0>.4s, v<splice_mate_0_0>.4s, v21.4s
    ushl v<splice_high_0_0>.4s, v<splice_source_0_0>.4s, v20.4s
    eor v<splice_joined_0_0>.16b, v<splice_high_0_0>.16b, v<splice_low_0_0>.16b
    ushr v0.4s, v<splice_joined_0_0>.4s, #3
    ldr q<splice_source_1_0>, [x2, #0]
    ext v<splice_mate_1_0>.16b, v24.16b, v<splice_source_1_0>.16b, #12
    ushl v<splice_low_1_0>.4s, v<splice_mate_1_0>.4s, v21.4s
    ushl v<splice_high_1_0>.4s, v<splice_source_1_0>.4s, v20.4s
    eor v<splice_joined_1_0>.16b, v<splice_high_1_0>.16b, v<splice_low_1_0>.16b
    ldr q<splice_source_0_1>, [x1, #13]
    ext v<splice_mate_0_1>.16b, v<splice_source_0_1>.16b, v24.16b, #4
    ushl v<splice_low_0_1>.4s, v<splice_mate_0_1>.4s, v23.4s
    ushl v<splice_high_0_1>.4s, v<splice_source_0_1>.4s, v22.4s
    eor v<splice_joined_0_1>.16b, v<splice_high_0_1>.16b, v<splice_low_0_1>.16b
    ushr v1.4s, v<splice_joined_0_1>.4s, #3
    ldr q<splice_source_1_1>, [x2, #13]
    ext v<splice_mate_1_1>.16b, v<splice_source_1_1>.16b, v24.16b, #4
    ushl v<splice_high_1_1>.4s, v<splice_source_1_1>.4s, v22.4s
    ushl v<splice_low_1_1>.4s, v<splice_mate_1_1>.4s, v23.4s
    eor v<splice_joined_1_1>.16b, v<splice_high_1_1>.16b, v<splice_low_1_1>.16b
    ushr v4.4s, v<splice_joined_1_1>.4s, #3
    ushr v3.4s, v<splice_joined_1_0>.4s, #3
    addp v<cell_in0_2_0>.4s, v0.4s, v3.4s
    addp v<cell_in0_2_2>.4s, v1.4s, v4.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #0]
    ldr q<splice_source_0_2>, [x1, #29]
    ext v<splice_mate_0_2>.16b, v<splice_source_0_1>.16b, v<splice_source_0_2>.16b, #12
    ushl v<splice_high_0_2>.4s, v<splice_source_0_2>.4s, v20.4s
    ushl v<splice_low_0_2>.4s, v<splice_mate_0_2>.4s, v21.4s
    eor v<splice_joined_0_2>.16b, v<splice_high_0_2>.16b, v<splice_low_0_2>.16b
    ushr v5.4s, v<splice_joined_0_2>.4s, #3
    ldr q<splice_source_1_2>, [x2, #29]
    ext v<splice_mate_1_2>.16b, v<splice_source_1_1>.16b, v<splice_source_1_2>.16b, #12
    ushl v<splice_low_1_2>.4s, v<splice_mate_1_2>.4s, v21.4s
    ushl v<splice_high_1_2>.4s, v<splice_source_1_2>.4s, v20.4s
    eor v<splice_joined_1_2>.16b, v<splice_high_1_2>.16b, v<splice_low_1_2>.16b
    ldr q<splice_source_0_3>, [x1, #42]
    ext v<splice_mate_0_3>.16b, v<splice_source_0_3>.16b, v24.16b, #4
    ushl v<splice_high_0_3>.4s, v<splice_source_0_3>.4s, v22.4s
    ushl v<splice_low_0_3>.4s, v<splice_mate_0_3>.4s, v23.4s
    eor v<splice_joined_0_3>.16b, v<splice_high_0_3>.16b, v<splice_low_0_3>.16b
    ushr v6.4s, v<splice_joined_0_3>.4s, #3
    ldr q<splice_source_1_3>, [x2, #42]
    ext v<splice_mate_1_3>.16b, v<splice_source_1_3>.16b, v24.16b, #4
    ushl v<splice_high_1_3>.4s, v<splice_source_1_3>.4s, v22.4s
    ushl v<splice_low_1_3>.4s, v<splice_mate_1_3>.4s, v23.4s
    eor v<splice_joined_1_3>.16b, v<splice_high_1_3>.16b, v<splice_low_1_3>.16b
    ushr v7.4s, v<splice_joined_1_2>.4s, #3
    ushr v8.4s, v<splice_joined_1_3>.4s, #3
    addp v<cell_in0_2_6>.4s, v6.4s, v8.4s
    addp v<cell_in0_2_4>.4s, v5.4s, v7.4s
    sub v<rank_0_0_3>.4s, v<cell_in0_2_0>.4s, v<cell_in0_2_6>.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #32]
    ldr q<splice_source_0_4>, [x1, #58]
    ext v<splice_mate_0_4>.16b, v24.16b, v<splice_source_0_4>.16b, #12
    ushl v<splice_high_0_4>.4s, v<splice_source_0_4>.4s, v20.4s
    ushl v<splice_low_0_4>.4s, v<splice_mate_0_4>.4s, v21.4s
    eor v<splice_joined_0_4>.16b, v<splice_high_0_4>.16b, v<splice_low_0_4>.16b
    srshr v12.4s, v<splice_joined_0_4>.4s, #3
    ldr q<splice_source_1_4>, [x2, #58]
    ext v<splice_mate_1_4>.16b, v<splice_source_1_3>.16b, v<splice_source_1_4>.16b, #12
    ushl v<splice_low_1_4>.4s, v<splice_mate_1_4>.4s, v21.4s
    ushl v<splice_high_1_4>.4s, v<splice_source_1_4>.4s, v20.4s
    eor v<splice_joined_1_4>.16b, v<splice_high_1_4>.16b, v<splice_low_1_4>.16b
    ushr v9.4s, v<splice_joined_1_4>.4s, #3
    addp v<cell_in0_2_8>.4s, v12.4s, v9.4s
    sub v<rank_0_1_4>.4s, v<cell_in0_2_2>.4s, v<cell_in0_2_8>.4s
    stp q<rank_0_0_3>, q<rank_0_1_4>, [x0, #336]
    ldr q<splice_source_0_5>, [x1, #71]
    ext v<splice_mate_0_5>.16b, v<splice_source_0_5>.16b, v24.16b, #4
    ushl v<splice_low_0_5>.4s, v<splice_mate_0_5>.4s, v23.4s
    ushl v<splice_high_0_5>.4s, v<splice_source_0_5>.4s, v22.4s
    eor v<splice_joined_0_5>.16b, v<splice_high_0_5>.16b, v<splice_low_0_5>.16b
    srshr v13.4s, v<splice_joined_0_5>.4s, #3
    ldr q<splice_source_1_5>, [x2, #71]
    ext v<splice_mate_1_5>.16b, v<splice_source_1_5>.16b, v24.16b, #4
    ushl v<splice_high_1_5>.4s, v<splice_source_1_5>.4s, v22.4s
    ushl v<splice_low_1_5>.4s, v<splice_mate_1_5>.4s, v23.4s
    eor v<splice_joined_1_5>.16b, v<splice_high_1_5>.16b, v<splice_low_1_5>.16b
    ushr v10.4s, v<splice_joined_1_5>.4s, #3
    addp v<cell_in0_2_10>.4s, v13.4s, v10.4s
    sub v<rank_0_2_5>.4s, v<cell_in0_2_4>.4s, v<cell_in0_2_10>.4s
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #64]
    ldr q<splice_source_0_6>, [x1, #87]
    ext v<splice_mate_0_6>.16b, v<splice_source_0_5>.16b, v<splice_source_0_6>.16b, #12
    ushl v<splice_high_0_6>.4s, v<splice_source_0_6>.4s, v20.4s
    ushl v<splice_low_0_6>.4s, v<splice_mate_0_6>.4s, v21.4s
    eor v<splice_joined_0_6>.16b, v<splice_high_0_6>.16b, v<splice_low_0_6>.16b
    srshr v14.4s, v<splice_joined_0_6>.4s, #3
    ldr q<splice_source_1_6>, [x2, #87]
    ext v<splice_mate_1_6>.16b, v<splice_source_1_5>.16b, v<splice_source_1_6>.16b, #12
    ushl v<splice_low_1_6>.4s, v<splice_mate_1_6>.4s, v21.4s
    ushl v<splice_high_1_6>.4s, v<splice_source_1_6>.4s, v20.4s
    eor v<splice_joined_1_6>.16b, v<splice_high_1_6>.16b, v<splice_low_1_6>.16b
    ldr q<splice_source_0_7>, [x1, #100]
    ext v<splice_mate_0_7>.16b, v<splice_source_0_7>.16b, v24.16b, #4
    ushl v<splice_low_0_7>.4s, v<splice_mate_0_7>.4s, v23.4s
    ushl v<splice_high_0_7>.4s, v<splice_source_0_7>.4s, v22.4s
    eor v<splice_joined_0_7>.16b, v<splice_high_0_7>.16b, v<splice_low_0_7>.16b
    srshr v15.4s, v<splice_joined_0_7>.4s, #3
    ldr q<splice_source_1_7>, [x2, #100]
    ext v<splice_mate_1_7>.16b, v<splice_source_1_7>.16b, v24.16b, #4
    ushl v<splice_high_1_7>.4s, v<splice_source_1_7>.4s, v22.4s
    ushl v<splice_low_1_7>.4s, v<splice_mate_1_7>.4s, v23.4s
    eor v<splice_joined_1_7>.16b, v<splice_high_1_7>.16b, v<splice_low_1_7>.16b
    ushr v17.4s, v<splice_joined_1_7>.4s, #3
    ushr v16.4s, v<splice_joined_1_6>.4s, #3
    addp v<cell_in0_2_12>.4s, v14.4s, v16.4s
    addp v<cell_in0_2_14>.4s, v15.4s, v17.4s
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #96]
    ldr q<splice_source_0_8>, [x1, #112]
    ext v<splice_final_0_8>.16b, v<splice_source_0_8>.16b, v24.16b, #4
    ext v<splice_mate_0_8>.16b, v<splice_source_0_7>.16b, v<splice_final_0_8>.16b, #12
    ushl v<splice_high_0_8>.4s, v<splice_final_0_8>.4s, v20.4s
    ushl v<splice_low_0_8>.4s, v<splice_mate_0_8>.4s, v21.4s
    eor v<splice_joined_0_8>.16b, v<splice_high_0_8>.16b, v<splice_low_0_8>.16b
    srshr v2.4s, v<splice_joined_0_8>.4s, #3
    ldr q<splice_source_1_8>, [x2, #112]
    ext v<splice_final_1_8>.16b, v<splice_source_1_8>.16b, v24.16b, #4
    str q<rank_0_2_5>, [x0, #368]
    ext v<splice_mate_1_8>.16b, v<splice_source_1_7>.16b, v<splice_final_1_8>.16b, #12
    ushl v<splice_high_1_8>.4s, v<splice_final_1_8>.4s, v20.4s
    ushl v<splice_low_1_8>.4s, v<splice_mate_1_8>.4s, v21.4s
    eor v<splice_joined_1_8>.16b, v<splice_high_1_8>.16b, v<splice_low_1_8>.16b
    ushr v11.4s, v<splice_joined_1_8>.4s, #3
    addp v<cell_in0_2_16>.4s, v2.4s, v11.4s
    str q<cell_in0_2_16>, [x0, #128]
slothy_zone0_end:
    mov x3, x0
    add x0, sp, #624
    ldp w4, w5, [x3, #40]
    ldp w6, w7, [x3, #16]
    ldp w8, w9, [x3, #24]
    ldp w10, w11, [x3, #32]
    ldp w1, w2, [x3, #0]
    ext v18.16b, v0.16b, v0.16b, #8
    smull2 v19.2d, v18.4s, v3.4s
    ldp w12, w13, [x3, #8]
    smull v25.2d, v1.2s, v4.2s
    ext v26.16b, v1.16b, v1.16b, #8
    smull v27.2d, v0.2s, v3.2s
    ext v28.16b, v1.16b, v5.16b, #8
    smull2 v29.2d, v1.4s, v7.4s
    smlal v19.2d, v18.2s, v3.2s
    smull x14, w6, w8
    smull v18.2d, v18.2s, v4.2s
    smlal v25.2d, v26.2s, v7.2s
    smull x15, w7, w5
    smlal2 v25.2d, v28.4s, v4.4s
    smaddl x14, w7, w4, x14
    smull v30.2d, v0.2s, v4.2s
    smull x16, w10, w5
    sub v31.4s, v0.4s, v28.4s
    smlal2 v18.2d, v26.4s, v3.4s
    smull x17, w11, w5
    smlal2 v18.2d, v1.4s, v4.4s
    ext v20.16b, v4.16b, v7.16b, #8
    smaddl x15, w10, w4, x15
    ext v21.16b, v4.16b, v4.16b, #8
    smlal v29.2d, v5.2s, v7.2s
    smull x19, w1, w12
    sub v26.4s, v26.4s, v5.4s
    sub v21.4s, v21.4s, v7.4s
    smull x20, w1, w13
    smlal2 v30.2d, v0.4s, v3.4s
    sub v22.4s, v3.4s, v20.4s
    smull x21, w1, w8
    add v23.2d, v19.2d, v25.2d
    smull x22, w2, w8
    smaddl x21, w2, w13, x21
    sub w1, w1, w7
    add v24.2d, v27.2d, v18.2d
    smaddl x22, w6, w13, x22
    smlsl2 v18.2d, v31.4s, v21.4s
    smlsl2 v18.2d, v26.4s, v22.4s
    smlsl2 v25.2d, v26.4s, v21.4s
    smlal2 v29.2d, v5.4s, v4.4s
    smaddl x15, w11, w9, x15
    sub w13, w13, w4
    smaddl x20, w2, w12, x20
    ext v26.16b, v26.16b, v31.16b, #8
    smull2 v21.2d, v26.4s, v21.4s
    smaddl x4, w11, w4, x16
    smlsl v24.2d, v31.2s, v22.2s
    sub w5, w8, w5
    ldp w8, w16, [x3, #88]
    smlal v30.2d, v1.2s, v3.2s
    smaddl x7, w7, w9, x22
    sub w2, w2, w10
    ext v22.16b, v22.16b, v22.16b, #8
    smaddl x21, w6, w12, x21
    smull2 v28.2d, v28.4s, v7.4s
    stp q27, q19, [x0, #-320]
    smaddl x10, w10, w9, x14
    ldp w14, w22, [x3, #80]
    smlsl v23.2d, v31.2s, v22.2s
    sub w9, w12, w9
    sub w6, w6, w11
    smlsl2 v23.2d, v31.4s, v22.4s
    add x11, x21, x15
    smsubl x11, w1, w5, x11
    smull2 v19.2d, v12.4s, v10.4s
    smsubl x11, w6, w9, x11
    smull v27.2d, v6.2s, v9.2s
    ext v22.16b, v22.16b, v22.16b, #8
    sub v21.2d, v29.2d, v21.2d
    add x12, x19, x7
    smsubl x11, w2, w13, x11
    add x23, x20, x10
    smsubl x23, w1, w13, x23
    stp x19, x20, [x0, #240]
    add v21.2d, v30.2d, v21.2d
    smlsl v21.2d, v26.2s, v22.2s
    smlsl2 v21.2d, v31.4s, v22.4s
    smsubl x19, w2, w9, x23
    smlal2 v28.2d, v5.4s, v20.4s
    ext v26.16b, v9.16b, v10.16b, #8
    smsubl x2, w2, w5, x7
    smsubl x1, w1, w9, x12
    ldp w7, w9, [x3, #48]
    smull2 v31.2d, v5.4s, v7.4s
    ext v20.16b, v12.16b, v13.16b, #8
    smsubl x5, w6, w5, x10
    ldp w10, w12, [x3, #72]
    stp q30, q24, [x0, #-288]
    smlal v19.2d, v13.2s, v10.2s
    smsubl x2, w6, w13, x2
    ldp w6, w13, [x3, #64]
    ldp w20, w23, [x3, #56]
    smlal2 v27.2d, v6.4s, v8.4s
    smull x24, w14, w16
    smull x25, w22, w16
    ext v30.16b, v6.16b, v6.16b, #8
    sub v22.4s, v8.4s, v26.4s
    smull x26, w9, w10
    smlal v27.2d, v12.2s, v8.2s
    smull x27, w13, w16
    smlal2 v31.2d, v30.4s, v8.4s
    smaddl x24, w22, w8, x24
    sub v24.4s, v6.4s, v20.4s
    smull x28, w6, w10
    smlal v31.2d, v30.2s, v8.2s
    stp x19, x11, [x0, #272]
    stp x21, x1, [x0, #256]
    smull v30.2d, v30.2s, v9.2s
    stp q23, q21, [x0, #-256]
    smaddl x1, w7, w23, x17
    smaddl x1, w9, w20, x1
    ext v21.16b, v6.16b, v12.16b, #8
    smlal v28.2d, v6.2s, v8.2s
    smull x11, w7, w10
    add v29.2d, v29.2d, v27.2d
    sub w10, w10, w16
    smaddl x16, w6, w23, x26
    smull v23.2d, v12.2s, v9.2s
    add x5, x5, x1
    smlal2 v19.2d, v13.4s, v9.4s
    smaddl x11, w9, w23, x11
    smlal2 v30.2d, v21.4s, v8.4s
    sub w9, w9, w14
    add v25.2d, v25.2d, v31.2d
    smaddl x11, w6, w20, x11
    sub w17, w23, w8
    add v18.2d, v18.2d, v28.2d
    smaddl x19, w14, w8, x27
    smlal2 v30.2d, v12.4s, v9.4s
    sub w6, w6, w22
    smlal v23.2d, v20.2s, v10.2s
    smaddl x19, w22, w12, x19
    add x15, x15, x11
    sub v21.4s, v21.4s, v13.4s
    smlal2 v23.2d, v20.4s, v9.4s
    smaddl x4, w7, w20, x4
    add v27.2d, v27.2d, v19.2d
    sub w20, w20, w12
    add x11, x11, x19
    add v28.2d, v28.2d, v30.2d
    smlsl2 v30.2d, v21.4s, v22.4s
    smaddl x16, w13, w12, x16
    smlsl2 v27.2d, v24.4s, v22.4s
    smsubl x11, w9, w17, x11
    smlsl v28.2d, v24.2s, v22.2s
    add v31.2d, v31.2d, v23.2d
    add x2, x2, x4
    stp x2, x5, [x0, #288]
    smsubl x2, w6, w20, x11
    smull2 v20.2d, v20.4s, v10.4s
    stp q29, q28, [x0, #-192]
    ldp w5, w11, [x3, #136]
    sub w7, w7, w13
    add x4, x4, x16
    ext v28.16b, v21.16b, v24.16b, #8
    ldp w21, w22, [x3, #128]
    smsubl x16, w6, w17, x16
    smlsl v27.2d, v28.2s, v22.2s
    smlsl2 v31.2d, v28.4s, v22.4s
    smaddl x8, w13, w8, x28
    ldp w13, w23, [x3, #112]
    smaddl x8, w14, w12, x8
    ldp w12, w14, [x3, #120]
    smlsl v31.2d, v21.2s, v22.2s
    stp q18, q25, [x0, #-224]
    smull v18.2d, v14.2s, v17.2s
    smlal2 v20.2d, v13.4s, v26.4s
    smsubl x4, w7, w20, x4
    stp x15, x4, [x0, #304]
    sub v25.4s, v0.4s, v6.4s
    smsubl x2, w7, w10, x2
    smlal v20.2d, v14.2s, v16.2s
    smull2 v26.2d, v13.4s, v10.4s
    ldp w4, w15, [x3, #96]
    smsubl x16, w9, w10, x16
    ext v29.16b, v9.16b, v9.16b, #8
    add x1, x1, x8
    smsubl x1, w7, w17, x1
    sub v29.4s, v29.4s, v10.4s
    ldp w7, w17, [x3, #104]
    smlsl2 v27.2d, v28.4s, v29.4s
    smlsl2 v30.2d, v24.4s, v29.4s
    smsubl x6, w6, w10, x8
    sub v28.4s, v1.4s, v12.4s
    smull x8, w23, w11
    smlal2 v18.2d, v14.4s, v16.4s
    smsubl x1, w9, w20, x1
    stp q31, q27, [x0, #-160]
    stp x1, x2, [x0, #320]
    smlal v18.2d, v15.2s, v16.2s
    sub w1, w4, w23
    smull2 v27.2d, v15.4s, v11.4s
    smaddl x2, w21, w5, x8
    ext v31.16b, v16.16b, v17.16b, #8
    smlsl2 v23.2d, v21.4s, v29.4s
    smull x8, w21, w11
    ext v29.16b, v14.16b, v15.16b, #8
    smlal v26.2d, v14.2s, v31.2s
    smlal v26.2d, v29.2s, v16.2s
    ext v0.16b, v15.16b, v2.16b, #8
    ext v21.16b, v17.16b, v11.16b, #8
    smull2 v1.2d, v14.4s, v31.4s
    smull x9, w13, w12
    smull x10, w4, w12
    sub w20, w12, w11
    smlal2 v27.2d, v0.4s, v21.4s
    sub v5.4s, v5.4s, v13.4s
    smlal2 v27.2d, v2.4s, v17.4s
    add v30.2d, v30.2d, v20.2d
    smaddl x25, w4, w17, x25
    smlal2 v1.2d, v29.4s, v16.4s
    smaddl x4, w4, w7, x24
    smull2 v22.2d, v29.4s, v31.4s
    sub v3.4s, v3.4s, v8.4s
    sub v8.4s, v8.4s, v16.4s
    sub w24, w7, w14
    smull x12, w15, w12
    smlal2 v1.2d, v15.4s, v17.4s
    sub v7.4s, v7.4s, v10.4s
    add v19.2d, v19.2d, v18.2d
    smaddl x10, w15, w17, x10
    add x16, x16, x4
    smull2 v24.2d, v0.4s, v11.4s
    smaddl x12, w13, w17, x12
    smlal2 v22.2d, v15.4s, v21.4s
    smaddl x12, w23, w14, x12
    smlal2 v22.2d, v0.4s, v17.4s
    smaddl x10, w13, w7, x10
    add v18.2d, v18.2d, v27.2d
    add x4, x4, x12
    smaddl x7, w15, w7, x25
    smlal2 v24.2d, v2.4s, v21.4s
    add x19, x19, x10
    add v20.2d, v20.2d, v1.2d
    add x6, x6, x7
    smaddl x2, w22, w14, x2
    smsubl x4, w1, w24, x4
    sub v4.4s, v4.4s, v9.4s
    sub w15, w15, w21
    ldp w25, w26, [x3, #80]
    sub v0.4s, v14.4s, v0.4s
    sub w17, w17, w5
    sub w13, w13, w22
    smaddl x8, w22, w5, x8
    add x10, x10, x2
    smaddl x9, w23, w5, x9
    add x23, x19, x2
    sub v21.4s, v16.4s, v21.4s
    smull2 v16.2d, v2.4s, v11.4s
    add v1.2d, v1.2d, v24.2d
    add x12, x12, x8
    sub v29.4s, v29.4s, v2.4s
    add x27, x4, x8
    add v23.2d, v23.2d, v26.2d
    stp x2, x8, [x0, #496]
    smlsl v20.2d, v0.2s, v21.2s
    smsubl x2, w15, w17, x10
    sub v31.4s, v31.4s, v11.4s
    smlsl2 v1.2d, v29.4s, v21.4s
    stp x16, x6, [x0, #336]
    smull x8, w22, w11
    add v26.2d, v26.2d, v22.2d
    smlsl2 v18.2d, v0.4s, v21.4s
    ext v21.16b, v31.16b, v21.16b, #8
    sub w10, w26, w22
    smaddl x9, w21, w14, x9
    smlsl2 v18.2d, v29.4s, v21.4s
    sub w14, w25, w21
    str x8, [x0, #512]
    sub v14.4s, v6.4s, v14.4s
    smsubl x2, w13, w24, x2
    smsubl x12, w13, w17, x12
    sub v15.4s, v12.4s, v15.4s
    add x7, x7, x9
    ldp w21, w22, [x3, #88]
    add x9, x9, x8
    smlsl v26.2d, v0.2s, v31.2s
    smsubl x9, w13, w20, x9
    ldp w13, w25, [x3, #112]
    smlsl2 v26.2d, v0.4s, v21.4s
    smsubl x7, w1, w17, x7
    ldp x17, x26, [x0, #320]
    stp q27, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v27.2d, v19.2d, v27.2d
    smsubl x1, w1, w20, x2
    add x2, x6, x9
    ldp w6, w28, [x3, #64]
    smsubl x12, w15, w20, x12
    sub w11, w22, w11
    smlsl2 v1.2d, v0.4s, v31.4s
    sub v11.4s, v10.4s, v11.4s
    sub w5, w21, w5
    smsubl x7, w15, w24, x7
    sub v17.4s, v9.4s, v17.4s
    ldp q9, q10, [x0, #-160]
    str x1, [x0, #472]
    stp x12, x9, [x0, #480]
    ldp x9, x15, [x0, #288]
    stp x7, x1, [x0, #368]
    add v12.2d, v12.2d, v27.2d
    smlsl v18.2d, v0.2s, v21.2s
    add x1, x1, x26
    add x12, x16, x12
    ldp w16, w20, [x3, #96]
    ldp w21, w22, [x3, #48]
    add x7, x7, x8
    add v0.2d, v22.2d, v16.2d
    sub w6, w6, w13
    sub w8, w28, w25
    smlsl v12.2d, v14.2s, v17.2s
    str q16, [x0, #224]
    ldp w13, w24, [x3, #120]
    smlsl2 v27.2d, v15.4s, v11.4s
    sub v2.4s, v13.4s, v2.4s
    smlsl2 v12.2d, v14.4s, v8.4s
    add v16.2d, v26.2d, v16.2d
    add x15, x15, x2
    smsubl x2, w6, w11, x2
    smlsl v12.2d, v15.2s, v8.2s
    add x9, x9, x12
    ldp w25, w26, [x3, #104]
    smsubl x2, w8, w5, x2
    ldp w28, w29, [x3, #72]
    sub w16, w21, w16
    smlsl v27.2d, v2.2s, v11.2s
    add x17, x17, x7
    smsubl x7, w10, w11, x7
    smsubl x1, w16, w11, x1
    add v10.2d, v18.2d, v10.2d
    sub w20, w22, w20
    smlsl2 v0.2d, v29.4s, v31.4s
    smsubl x12, w20, w11, x12
    ldp w21, w22, [x3, #56]
    sub w24, w29, w24
    ext v29.16b, v14.16b, v14.16b, #8
    ldp q31, q13, [x0, #-224]
    smsubl x12, w6, w5, x12
    smlsl2 v27.2d, v2.4s, v17.4s
    sub w13, w28, w13
    add v9.2d, v9.2d, v16.2d
    smsubl x1, w20, w5, x1
    smlsl2 v16.2d, v2.4s, v11.4s
    ext v21.16b, v15.16b, v15.16b, #8
    smlsl2 v10.2d, v29.4s, v11.4s
    smsubl x1, w6, w24, x1
    stp q1, q0, [x0, #160]
    smsubl x17, w16, w5, x17
    smlsl v10.2d, v29.2s, v11.2s
    add v0.2d, v23.2d, v0.2d
    str q18, [x0, #144]
    smlsl2 v10.2d, v21.4s, v17.4s
    ext v22.16b, v2.16b, v2.16b, #8
    smsubl x1, w8, w13, x1
    smlsl v10.2d, v21.2s, v17.2s
    add v1.2d, v30.2d, v1.2d
    ldp x28, x29, [x0, #304]
    smsubl x17, w20, w24, x17
    sub w21, w21, w25
    smlsl v9.2d, v14.2s, v11.2s
    smsubl x2, w14, w24, x2
    sub w22, w22, w26
    add v13.2d, v13.2d, v0.2d
    smlsl2 v9.2d, v14.4s, v17.4s
    smsubl x9, w16, w21, x9
    add v31.2d, v31.2d, v1.2d
    smlsl2 v1.2d, v14.4s, v11.4s
    add v24.2d, v20.2d, v24.2d
    smsubl x15, w16, w22, x15
    smlsl2 v10.2d, v22.4s, v8.4s
    smlsl2 v13.2d, v29.4s, v8.4s
    smsubl x2, w10, w13, x2
    smsubl x15, w20, w21, x15
    add v6.2d, v6.2d, v24.2d
    add x25, x29, x27
    smlsl v1.2d, v15.2s, v11.2s
    smsubl x26, w14, w11, x27
    add x27, x28, x23
    smlsl v9.2d, v15.2s, v17.2s
    smsubl x26, w10, w5, x26
    smsubl x11, w8, w11, x23
    smlsl2 v24.2d, v22.4s, v11.4s
    stp x26, x7, [x0, #456]
    ldp w7, w23, [x3, #40]
    smsubl x5, w14, w5, x11
    ldp w11, w26, [x3, #136]
    smlsl v24.2d, v22.2s, v11.2s
    smsubl x25, w16, w24, x25
    smlsl2 v9.2d, v15.4s, v8.4s
    smsubl x25, w20, w13, x25
    smlsl2 v0.2d, v21.4s, v11.4s
    smsubl x16, w16, w13, x27
    smlsl v0.2d, v21.2s, v11.2s
    smsubl x16, w20, w22, x16
    ldp w20, w27, [x3, #0]
    sub w7, w7, w11
    smlsl v13.2d, v29.2s, v8.2s
    stp q24, q16, [x0, #112]
    sub w11, w23, w26
    ldp w23, w26, [x3, #96]
    add v11.4s, v7.4s, v11.4s
    smsubl x17, w6, w13, x17
    smlsl2 v1.2d, v15.4s, v17.4s
    add v15.4s, v28.4s, v15.4s
    smlsl v1.2d, v2.2s, v17.2s
    smsubl x5, w10, w24, x5
    smsubl x12, w8, w24, x12
    smlsl v31.2d, v14.2s, v8.2s
    smsubl x12, w14, w13, x12
    ldp w13, w24, [x3, #24]
    stp x2, x5, [x0, #440]
    ldp w2, w5, [x3, #120]
    smlsl v10.2d, v22.2s, v8.2s
    sub w20, w20, w23
    smsubl x16, w6, w21, x16
    add v14.4s, v25.4s, v14.4s
    sub w23, w27, w26
    smlsl2 v1.2d, v2.4s, v8.4s
    smsubl x17, w8, w22, x17
    ext v16.16b, v15.16b, v15.16b, #8
    smlsl2 v6.2d, v29.4s, v17.4s
    ext v24.16b, v14.16b, v14.16b, #8
    smlsl2 v0.2d, v22.4s, v17.4s
    ldp w26, w27, [x3, #112]
    smsubl x6, w6, w22, x25
    smlsl v0.2d, v22.2s, v17.2s
    smsubl x1, w14, w22, x1
    smlsl v6.2d, v29.2s, v17.2s
    sub w5, w24, w5
    add v29.4s, v4.4s, v17.4s
    ldp w24, w25, [x3, #104]
    sub w2, w13, w2
    stp q10, q1, [x0, #48]
    smlsl v26.2d, v14.2s, v11.2s
    smsubl x12, w10, w22, x12
    ldp w13, w22, [x3, #16]
    smlsl v9.2d, v2.2s, v8.2s
    smsubl x6, w8, w21, x6
    stp q0, q27, [x0, #80]
    smlsl2 v18.2d, v24.4s, v11.4s
    smsubl x1, w10, w21, x1
    ldp w8, w10, [x3, #32]
    add v27.4s, v5.4s, v2.4s
    smsubl x4, w20, w5, x4
    smlsl v19.2d, v14.2s, v29.2s
    smsubl x14, w14, w21, x17
    ldp x17, x21, [x0, #336]
    sub w22, w22, w27
    sub w13, w13, w26
    ldp w26, w27, [x3, #8]
    ext v22.16b, v27.16b, v27.16b, #8
    stp x1, x12, [x0, #424]
    ldp w1, w12, [x3, #128]
    sub w25, w27, w25
    sub w24, w26, w24
    ldp x26, x27, [x0, #368]
    smlsl2 v20.2d, v24.4s, v29.4s
    smlsl v20.2d, v24.2s, v29.2s
    smsubl x9, w23, w11, x9
    smlsl2 v9.2d, v27.4s, v11.4s
    str q9, [x0, #32]
    sub w10, w10, w12
    smlsl v18.2d, v24.2s, v11.2s
    smsubl x12, w22, w11, x16
    sub w1, w8, w1
    smlsl2 v31.2d, v14.4s, v11.4s
    smsubl x8, w13, w7, x9
    add v9.4s, v3.4s, v8.4s
    smlsl2 v26.2d, v14.4s, v29.4s
    smlsl2 v18.2d, v16.4s, v29.4s
    smsubl x9, w13, w11, x15
    smlsl2 v6.2d, v21.4s, v8.4s
    ldp q0, q1, [x0, #-256]
    smsubl x9, w22, w7, x9
    smsubl x15, w20, w2, x19
    smlsl v18.2d, v16.2s, v29.2s
    smlsl v31.2d, v15.2s, v11.2s
    smsubl x8, w22, w5, x8
    smlsl2 v12.2d, v15.4s, v11.4s
    smsubl x14, w10, w11, x14
    str x14, [x0, #416]
    smlsl v6.2d, v21.2s, v8.2s
    smsubl x8, w1, w2, x8
    smlsl v26.2d, v15.2s, v29.2s
    smsubl x9, w1, w5, x9
    smlsl2 v13.2d, v16.4s, v11.4s
    smsubl x8, w10, w25, x8
    smlsl v12.2d, v27.2s, v11.2s
    smsubl x12, w1, w7, x12
    smlsl2 v12.2d, v27.4s, v29.4s
    smlsl2 v31.2d, v15.4s, v29.4s
    smsubl x12, w10, w5, x12
    smlsl2 v23.2d, v24.4s, v9.4s
    smsubl x14, w20, w7, x26
    smsubl x16, w20, w11, x27
    smlsl2 v6.2d, v22.4s, v11.4s
    ldp q8, q21, [x0, #-160]
    smsubl x6, w1, w11, x6
    ldp x11, x19, [x0, #272]
    smlsl v6.2d, v22.2s, v11.2s
    stp q12, q6, [x0, #0]
    smsubl x14, w23, w5, x14
    ldp q6, q12, [x0, #-224]
    smlsl2 v18.2d, v22.4s, v9.4s
    smsubl x16, w23, w7, x16
    smlsl v18.2d, v22.2s, v9.2s
    smsubl x5, w13, w5, x16
    smlsl v31.2d, v27.2s, v29.2s
    smsubl x6, w10, w7, x6
    stp x12, x6, [x0, #400]
    ldp x6, x7, [x0, #256]
    smsubl x12, w13, w2, x14
    smlsl2 v19.2d, v14.4s, v9.4s
    smsubl x5, w22, w2, x5
    smlsl2 v20.2d, v16.4s, v9.4s
    ldp w14, w16, [x0, #-104]
    smsubl x4, w23, w2, x4
    smlsl2 v31.2d, v27.4s, v9.4s
    ldp x26, x27, [x0, #320]
    smlsl2 v26.2d, v15.4s, v9.4s
    smsubl x2, w10, w2, x9
    stp x8, x2, [x0, #384]
    ldp q10, q2, [x0, #-192]
    smsubl x2, w1, w25, x5
    smlsl v26.2d, v27.2s, v9.2s
    ldp q27, q17, [x0, #-288]
    smlsl v20.2d, v16.2s, v9.2s
    smsubl x2, w10, w24, x2
    add x5, x11, x26
    smlsl v23.2d, v24.2s, v9.2s
    smsubl x8, w22, w25, x12
    add x9, x19, x27
    ldp x10, x11, [x0, #288]
    smlsl v30.2d, v14.2s, v9.2s
    smsubl x1, w1, w24, x8
    add x1, x1, x5
    add v0.2d, v0.2d, v8.2d
    add x2, x2, x9
    smsubl x8, w23, w25, x15
    smlsl v19.2d, v15.2s, v9.2s
    smlsl v13.2d, v16.2s, v11.2s
    add v1.2d, v1.2d, v21.2d
    smsubl x12, w20, w25, x21
    str x2, [x0, #376]
    ldp w2, w15, [x0, #-96]
    ldp x19, x21, [x0, #240]
    smsubl x12, w23, w24, x12
    add v8.2d, v26.2d, v0.2d
    smlsl2 v13.2d, v22.4s, v29.4s
    smsubl x4, w13, w25, x4
    ldp w23, w25, [x0, #-120]
    smlsl v13.2d, v22.2s, v29.2s
    stp q31, q13, [x0, #-32]
    smsubl x4, w22, w24, x4
    add x10, x19, x10
    smsubl x17, w20, w24, x17
    add x11, x21, x11
    ldp q26, q29, [x0, #-320]
    smsubl x8, w13, w24, x8
    ext v31.16b, v25.16b, v25.16b, #8
    add x12, x12, x11
    ldp w13, w19, [x0, #-128]
    add x17, x17, x10
    add v9.2d, v18.2d, v1.2d
    smlsl v0.2d, v25.2s, v7.2s
    smlsl2 v0.2d, v25.4s, v4.4s
    smlsl2 v8.2d, v5.4s, v7.4s
    add v2.2d, v17.2d, v2.2d
    add x6, x6, x28
    add x7, x7, x29
    add v10.2d, v27.2d, v10.2d
    smsubl x10, w13, w23, x10
    smlsl v0.2d, v28.2s, v4.2s
    smsubl x11, w13, w25, x11
    smsubl x11, w19, w23, x11
    stp x10, x11, [x0, #288]
    add x8, x8, x6
    add v11.2d, v19.2d, v10.2d
    add x4, x4, x7
    smlsl v10.2d, v25.2s, v4.2s
    add v13.2d, v20.2d, v2.2d
    smsubl x6, w13, w14, x6
    ldp w10, w11, [x0, #-112]
    smlsl2 v2.2d, v31.4s, v4.4s
    smsubl x6, w19, w25, x6
    add v6.2d, v26.2d, v6.2d
    ext v18.16b, v28.16b, v28.16b, #8
    smsubl x7, w13, w16, x7
    smlsl2 v10.2d, v25.4s, v3.4s
    ldp w20, w21, [x0, #-88]
    smlsl2 v11.2d, v28.4s, v7.4s
    smsubl x7, w19, w14, x7
    smsubl x6, w10, w23, x6
    add v12.2d, v29.2d, v12.2d
    smsubl x7, w10, w25, x7
    smlsl v10.2d, v28.2s, v3.2s
    smlsl2 v1.2d, v31.4s, v7.4s
    smsubl x7, w11, w23, x7
    smlsl v11.2d, v5.2s, v7.2s
    add v14.2d, v23.2d, v12.2d
    smsubl x5, w13, w20, x5
    smlsl v2.2d, v31.2s, v4.2s
    smsubl x9, w13, w21, x9
    add v15.2d, v30.2d, v6.2d
    ext v19.16b, v5.16b, v5.16b, #8
    smsubl x5, w19, w16, x5
    smsubl x9, w19, w20, x9
    smlsl v1.2d, v31.2s, v7.2s
    smlsl2 v15.2d, v25.4s, v7.4s
    smsubl x12, w10, w21, x12
    smsubl x13, w19, w21, x17
    smlsl2 v2.2d, v18.4s, v3.4s
    smsubl x5, w10, w14, x5
    smlsl2 v1.2d, v18.4s, v4.4s
    smlsl2 v14.2d, v18.4s, v7.4s
    smsubl x9, w10, w16, x9
    smlsl2 v0.2d, v28.4s, v3.4s
    smsubl x10, w10, w20, x13
    smlsl v1.2d, v18.2s, v4.2s
    smsubl x5, w11, w25, x5
    stp x6, x7, [x0, #304]
    smsubl x6, w11, w16, x10
    smlsl v14.2d, v18.2s, v7.2s
    smlsl2 v12.2d, v31.4s, v3.4s
    smsubl x7, w11, w14, x9
    smlsl v6.2d, v25.2s, v3.2s
    smsubl x8, w11, w21, x8
    smlsl2 v14.2d, v19.4s, v4.4s
    smsubl x5, w2, w23, x5
    smlsl v12.2d, v31.2s, v3.2s
    smsubl x9, w11, w20, x12
    smsubl x7, w2, w25, x7
    smlsl v14.2d, v19.2s, v4.2s
    smlsl v15.2d, v28.2s, v7.2s
    smsubl x6, w2, w14, x6
    smlsl2 v15.2d, v28.4s, v4.4s
    smsubl x9, w2, w16, x9
    smsubl x4, w2, w21, x4
    smlsl v15.2d, v5.2s, v4.2s
    smlsl2 v1.2d, v19.4s, v3.4s
    smsubl x7, w15, w23, x7
    stp x5, x7, [x0, #320]
    smlsl2 v13.2d, v19.4s, v7.4s
    smlsl v1.2d, v19.2s, v3.2s
    smsubl x1, w15, w21, x1
    str x1, [x0, #368]
    smsubl x1, w15, w25, x6
    smlsl2 v15.2d, v5.4s, v3.4s
    smlsl2 v11.2d, v5.4s, v4.4s
    smsubl x5, w15, w14, x9
    stp x1, x5, [x0, #336]
    smsubl x1, w2, w20, x8
    smlsl v13.2d, v19.2s, v7.2s
    smsubl x2, w15, w20, x4
    smlsl v2.2d, v18.2s, v3.2s
    smsubl x1, w15, w16, x1
    stp x1, x2, [x0, #352]
    smlsl v0.2d, v5.2s, v3.2s
    mov x0, x30
    movi v30.2d, #0
    movi v31.2d, #0
    // Reuse the dead prepared rows. Every pair has a writer and reader tag.
    add x8, sp, #160
    add x1, sp, #560
    add x2, sp, #864
    // Fold columns 0 to 15.
slothy_zone1_begin:
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    ldp q<fold_sum_0>, q<fold_sum_2>, [x2, #0]
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    ext v<fold_next0_0>.16b, v30.16b, v<fold_even_0>.16b, #8
    ext v<fold_next1_0>.16b, v<fold_even_0>.16b, v<fold_odd_0>.16b, #8
    addp v<fold_main_0>.2d, v<fold_next0_0>.2d, v<fold_next1_0>.2d
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #35
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #6
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #29
    str q<fold_main_0>, [x8, #0] // @slothy:writes=[pair_0]
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    ext v<fold_next1_2>.16b, v<fold_even_2>.16b, v<fold_odd_2>.16b, #8
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    ext v<fold_next0_2>.16b, v<fold_odd_0>.16b, v<fold_even_2>.16b, #8
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #35
    addp v<fold_main_2>.2d, v<fold_next0_2>.2d, v<fold_next1_2>.2d
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #6
    ldp x<fold_raw_0>, x<fold_raw_1>, [x8, #0] // @slothy:reads=[pair_0]
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #29
    add x<column_carry_883>, x<fold_raw_1>, x<fold_raw_0>, asr #58
    str q<fold_main_2>, [x8, #16] // @slothy:writes=[pair_2]
    and x6, x<fold_raw_0>, #0x3ffffffffffffff
    ldp x<fold_raw_2>, x<fold_raw_3>, [x8, #16] // @slothy:reads=[pair_2]
    orr x7, x6, x<column_carry_883>, lsl #58
    add x<column_carry_899>, x<fold_raw_2>, x<column_carry_883>, asr #58
    ubfx x6, x<column_carry_883>, #6, #52
    orr x6, x6, x<column_carry_899>, lsl #52
    stp x7, x6, [x0, #0]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    ldp q<fold_sum_4>, q<fold_sum_6>, [x2, #32]
    ext v<fold_next0_4>.16b, v<fold_odd_2>.16b, v<fold_even_4>.16b, #8
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    ext v<fold_next1_4>.16b, v<fold_even_4>.16b, v<fold_odd_4>.16b, #8
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #35
    addp v<fold_main_4>.2d, v<fold_next0_4>.2d, v<fold_next1_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #6
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #29
    lsl x6, x<column_carry_899>, #6
    add x<column_carry_903>, x<fold_raw_3>, x<column_carry_899>, asr #58
    addp v<fold_hor_6>.2d, v6.2d, v12.2d
    str q<fold_main_4>, [x8, #32] // @slothy:writes=[pair_4]
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    ext v<fold_next1_6>.16b, v6.16b, v12.16b, #8
    ext v<fold_next0_6>.16b, v<fold_odd_4>.16b, v6.16b, #8
    ldp x<fold_raw_4>, x<fold_raw_5>, [x8, #32] // @slothy:reads=[pair_4]
    extr x7, x<column_carry_903>, x6, #18
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #35
    addp v<fold_main_6>.2d, v<fold_next0_6>.2d, v<fold_next1_6>.2d
    add x<column_carry_919>, x<fold_raw_4>, x<column_carry_903>, asr #58
    ubfx x6, x<column_carry_903>, #18, #40
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #6
    orr x6, x6, x<column_carry_919>, lsl #40
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #29
    stp x7, x6, [x0, #16]
    lsl x6, x<column_carry_919>, #6
    add x<column_carry_923>, x<fold_raw_5>, x<column_carry_919>, asr #58
    str q<fold_main_6>, [x8, #48] // @slothy:writes=[pair_6]
    extr x7, x<column_carry_923>, x6, #30
    ldp x<fold_raw_6>, x<fold_raw_7>, [x8, #48] // @slothy:reads=[pair_6]
    lsl x6, x<column_carry_923>, #6
    add x<column_carry_938>, x<fold_raw_6>, x<column_carry_923>, asr #58
    extr x6, x<column_carry_938>, x6, #36
    stp x7, x6, [x0, #32]
    addp v<fold_hor_8>.2d, v10.2d, v2.2d
    ldp q<fold_sum_8>, q<fold_sum_10>, [x2, #64]
    ext v<fold_next0_8>.16b, v12.16b, v10.16b, #8
    ext v<fold_next1_8>.16b, v10.16b, v2.16b, #8
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #35
    addp v<fold_main_8>.2d, v<fold_next0_8>.2d, v<fold_next1_8>.2d
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #6
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #29
    ubfx x6, x<column_carry_938>, #36, #22
    add x<column_carry_942>, x<fold_raw_7>, x<column_carry_938>, asr #58
    addp v<fold_hor_10>.2d, v0.2d, v1.2d
    str q<fold_main_8>, [x8, #64] // @slothy:writes=[pair_8]
    ldp x<fold_raw_8>, x<fold_raw_9>, [x8, #64] // @slothy:reads=[pair_8]
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    ext v<fold_next0_10>.16b, v2.16b, v0.16b, #8
    orr x7, x6, x<column_carry_942>, lsl #22
    ext v<fold_next1_10>.16b, v0.16b, v1.16b, #8
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #35
    addp v<fold_main_10>.2d, v<fold_next0_10>.2d, v<fold_next1_10>.2d
    add x<column_carry_957>, x<fold_raw_8>, x<column_carry_942>, asr #58
    ubfx x6, x<column_carry_942>, #42, #16
    orr x6, x6, x<column_carry_957>, lsl #16
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #6
    stp x7, x6, [x0, #48]
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #29
    add x<column_carry_961>, x<fold_raw_9>, x<column_carry_957>, asr #58
    ubfx x6, x<column_carry_957>, #48, #10
    str q<fold_main_10>, [x8, #80] // @slothy:writes=[pair_10]
    orr x7, x6, x<column_carry_961>, lsl #10
    ldp x<fold_raw_10>, x<fold_raw_11>, [x8, #80] // @slothy:reads=[pair_10]
    ubfx x6, x<column_carry_961>, #54, #4
    add x<column_carry_976>, x<fold_raw_10>, x<column_carry_961>, asr #58
    add x<column_carry_978>, x<fold_raw_11>, x<column_carry_976>, asr #58
    bfi x6, x<column_carry_976>, #4, #58
    orr x6, x6, x<column_carry_978>, lsl #62
    stp x7, x6, [x0, #64]
    ldp q<fold_sum_12>, q<fold_sum_14>, [x2, #96]
    addp v<fold_hor_12>.2d, v15.2d, v14.2d
    ext v<fold_next1_12>.16b, v15.16b, v14.16b, #8
    ext v<fold_next0_12>.16b, v1.16b, v15.16b, #8
    sub v<fold_mix_12>.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    shl v<fold_tail_12>.2d, v<fold_mix_12>.2d, #35
    addp v<fold_main_12>.2d, v<fold_next0_12>.2d, v<fold_next1_12>.2d
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #6
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v<fold_mix_12>.16b, #8
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #29
    str q<fold_main_12>, [x8, #96] // @slothy:writes=[pair_12]
    ldp x<fold_raw_12>, x<fold_raw_13>, [x8, #96] // @slothy:reads=[pair_12]
    orr v30.16b, v13.16b, v13.16b
    ubfx x6, x<column_carry_978>, #2, #56
    add x<column_carry_994>, x<fold_raw_12>, x<column_carry_978>, asr #58
    addp v<fold_hor_14>.2d, v11.2d, v30.2d
    ext v<fold_next1_14>.16b, v11.16b, v30.16b, #8
    ext v<fold_next0_14>.16b, v14.16b, v11.16b, #8
    sub v31.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    orr x7, x6, x<column_carry_994>, lsl #56
    shl v<fold_tail_14>.2d, v31.2d, #35
    lsl x6, x<column_carry_994>, #6
    add x<column_carry_997>, x<fold_raw_13>, x<column_carry_994>, asr #58
    addp v<fold_main_14>.2d, v<fold_next0_14>.2d, v<fold_next1_14>.2d
    extr x6, x<column_carry_997>, x6, #14
    ext v<fold_previous_14>.16b, v<fold_mix_12>.16b, v31.16b, #8
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #6
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #29
    stp x7, x6, [x0, #80]
    str q<fold_main_14>, [x8, #112] // @slothy:writes=[pair_14]
    ldp x<fold_raw_14>, x<fold_raw_15>, [x8, #112] // @slothy:reads=[pair_14]
    add x<column_carry_1014>, x<fold_raw_14>, x<column_carry_997>, asr #58
    ubfx x6, x<column_carry_997>, #14, #44
    orr x7, x6, x<column_carry_1014>, lsl #44
    lsl x6, x<column_carry_1014>, #6
    add x5, x<fold_raw_15>, x<column_carry_1014>, asr #58
    extr x6, x5, x6, #26
    stp x7, x6, [x0, #96]
    lsl x6, x5, #6
slothy_zone1_end:
    // Fold columns 16 to 33.
slothy_zone2_begin:
    addp v<fold_hor_16>.2d, v8.2d, v9.2d
    ldp q<fold_sum_16>, q<fold_sum_18>, [x2, #128]
    ext v<fold_next0_16>.16b, v30.16b, v8.16b, #8
    sub v<fold_mix_16>.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    ext v<fold_next1_16>.16b, v8.16b, v9.16b, #8
    addp v<fold_main_16>.2d, v<fold_next0_16>.2d, v<fold_next1_16>.2d
    shl v<fold_tail_16>.2d, v<fold_mix_16>.2d, #35
    ext v<fold_previous_16>.16b, v31.16b, v<fold_mix_16>.16b, #8
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #6
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #29
    str q<fold_main_16>, [x8, #0] // @slothy:writes=[pair_16]
    ldp x<fold_raw_16>, x<fold_raw_17>, [x8, #0] // @slothy:reads=[pair_16]
    add x<column_carry_1036>, x<fold_raw_16>, x5, asr #58
    extr x7, x<column_carry_1036>, x6, #32
    ubfx x6, x<column_carry_1036>, #32, #26
    add x<column_carry_1039>, x<fold_raw_17>, x<column_carry_1036>, asr #58
    orr x6, x6, x<column_carry_1039>, lsl #26
    stp x7, x6, [x0, #112]
    ldp q<fold_even_18>, q<fold_odd_18>, [x1, #32]
    addp v<fold_hor_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    sub v<fold_mix_18>.2d, v<fold_sum_18>.2d, v<fold_hor_18>.2d
    ext v<fold_next1_18>.16b, v<fold_even_18>.16b, v<fold_odd_18>.16b, #8
    ext v<fold_next0_18>.16b, v9.16b, v<fold_even_18>.16b, #8
    shl v<fold_tail_18>.2d, v<fold_mix_18>.2d, #35
    addp v<fold_main_18>.2d, v<fold_next0_18>.2d, v<fold_next1_18>.2d
    ext v<fold_previous_18>.16b, v<fold_mix_16>.16b, v<fold_mix_18>.16b, #8
    usra v<fold_main_18>.2d, v<fold_tail_18>.2d, #6
    ssra v<fold_main_18>.2d, v<fold_previous_18>.2d, #29
    str q<fold_main_18>, [x8, #16] // @slothy:writes=[pair_18]
    ldp x<fold_raw_18>, x<fold_raw_19>, [x8, #16] // @slothy:reads=[pair_18]
    ubfx x6, x<column_carry_1039>, #38, #20
    add x<column_carry_1056>, x<fold_raw_18>, x<column_carry_1039>, asr #58
    orr x7, x6, x<column_carry_1056>, lsl #20
    ubfx x6, x<column_carry_1056>, #44, #14
    add x<column_carry_1059>, x<fold_raw_19>, x<column_carry_1056>, asr #58
    orr x6, x6, x<column_carry_1059>, lsl #14
    stp x7, x6, [x0, #128]
    ldp q<fold_even_20>, q<fold_odd_20>, [x1, #64]
    addp v<fold_hor_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    ldp q<fold_sum_20>, q<fold_sum_22>, [x2, #160]
    ext v<fold_next0_20>.16b, v<fold_odd_18>.16b, v<fold_even_20>.16b, #8
    ext v<fold_next1_20>.16b, v<fold_even_20>.16b, v<fold_odd_20>.16b, #8
    sub v<fold_mix_20>.2d, v<fold_sum_20>.2d, v<fold_hor_20>.2d
    shl v<fold_tail_20>.2d, v<fold_mix_20>.2d, #35
    addp v<fold_main_20>.2d, v<fold_next0_20>.2d, v<fold_next1_20>.2d
    usra v<fold_main_20>.2d, v<fold_tail_20>.2d, #6
    ext v<fold_previous_20>.16b, v<fold_mix_18>.16b, v<fold_mix_20>.16b, #8
    ssra v<fold_main_20>.2d, v<fold_previous_20>.2d, #29
    str q<fold_main_20>, [x8, #32] // @slothy:writes=[pair_20]
    ldp q<fold_even_22>, q<fold_odd_22>, [x1, #96]
    addp v<fold_hor_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    ext v<fold_next0_22>.16b, v<fold_odd_20>.16b, v<fold_even_22>.16b, #8
    sub v<fold_mix_22>.2d, v<fold_sum_22>.2d, v<fold_hor_22>.2d
    ext v<fold_next1_22>.16b, v<fold_even_22>.16b, v<fold_odd_22>.16b, #8
    addp v<fold_main_22>.2d, v<fold_next0_22>.2d, v<fold_next1_22>.2d
    shl v<fold_tail_22>.2d, v<fold_mix_22>.2d, #35
    usra v<fold_main_22>.2d, v<fold_tail_22>.2d, #6
    ext v<fold_previous_22>.16b, v<fold_mix_20>.16b, v<fold_mix_22>.16b, #8
    ldp x<fold_raw_20>, x<fold_raw_21>, [x8, #32] // @slothy:reads=[pair_20]
    add x<column_carry_1076>, x<fold_raw_20>, x<column_carry_1059>, asr #58
    ubfx x6, x<column_carry_1059>, #50, #8
    ssra v<fold_main_22>.2d, v<fold_previous_22>.2d, #29
    orr x7, x6, x<column_carry_1076>, lsl #8
    str q<fold_main_22>, [x8, #48] // @slothy:writes=[pair_22]
    ubfx x6, x<column_carry_1076>, #56, #2
    add x<column_carry_1079>, x<fold_raw_21>, x<column_carry_1076>, asr #58
    ldp x<fold_raw_22>, x<fold_raw_23>, [x8, #48] // @slothy:reads=[pair_22]
    bfi x6, x<column_carry_1079>, #2, #58
    add x<column_carry_1094>, x<fold_raw_22>, x<column_carry_1079>, asr #58
    orr x6, x6, x<column_carry_1094>, lsl #60
    stp x7, x6, [x0, #144]
    ldp q<fold_even_24>, q<fold_odd_24>, [x1, #128]
    addp v<fold_hor_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    ldp q<fold_sum_24>, q<fold_sum_26>, [x2, #192]
    sub v<fold_mix_24>.2d, v<fold_sum_24>.2d, v<fold_hor_24>.2d
    ext v<fold_next0_24>.16b, v<fold_odd_22>.16b, v<fold_even_24>.16b, #8
    ext v<fold_next1_24>.16b, v<fold_even_24>.16b, v<fold_odd_24>.16b, #8
    addp v<fold_main_24>.2d, v<fold_next0_24>.2d, v<fold_next1_24>.2d
    shl v<fold_tail_24>.2d, v<fold_mix_24>.2d, #35
    ext v<fold_previous_24>.16b, v<fold_mix_22>.16b, v<fold_mix_24>.16b, #8
    usra v<fold_main_24>.2d, v<fold_tail_24>.2d, #6
    ssra v<fold_main_24>.2d, v<fold_previous_24>.2d, #29
    str q<fold_main_24>, [x8, #64] // @slothy:writes=[pair_24]
    lsl x6, x<column_carry_1094>, #6
    add x<column_carry_1098>, x<fold_raw_23>, x<column_carry_1094>, asr #58
    ldp x<fold_raw_24>, x<fold_raw_25>, [x8, #64] // @slothy:reads=[pair_24]
    extr x7, x<column_carry_1098>, x6, #10
    add x<column_carry_1114>, x<fold_raw_24>, x<column_carry_1098>, asr #58
    ubfx x6, x<column_carry_1098>, #10, #48
    orr x6, x6, x<column_carry_1114>, lsl #48
    stp x7, x6, [x0, #160]
    ldp q<fold_even_26>, q<fold_odd_26>, [x1, #160]
    addp v<fold_hor_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    ext v<fold_next1_26>.16b, v<fold_even_26>.16b, v<fold_odd_26>.16b, #8
    ext v<fold_next0_26>.16b, v<fold_odd_24>.16b, v<fold_even_26>.16b, #8
    sub v<fold_mix_26>.2d, v<fold_sum_26>.2d, v<fold_hor_26>.2d
    shl v<fold_tail_26>.2d, v<fold_mix_26>.2d, #35
    addp v<fold_main_26>.2d, v<fold_next0_26>.2d, v<fold_next1_26>.2d
    ext v<fold_previous_26>.16b, v<fold_mix_24>.16b, v<fold_mix_26>.16b, #8
    usra v<fold_main_26>.2d, v<fold_tail_26>.2d, #6
    ssra v<fold_main_26>.2d, v<fold_previous_26>.2d, #29
    lsl x6, x<column_carry_1114>, #6
    str q<fold_main_26>, [x8, #80] // @slothy:writes=[pair_26]
    add x<column_carry_1118>, x<fold_raw_25>, x<column_carry_1114>, asr #58
    ldp x<fold_raw_26>, x<fold_raw_27>, [x8, #80] // @slothy:reads=[pair_26]
    extr x7, x<column_carry_1118>, x6, #22
    add x<column_carry_1134>, x<fold_raw_26>, x<column_carry_1118>, asr #58
    lsl x6, x<column_carry_1118>, #6
    extr x6, x<column_carry_1134>, x6, #28
    stp x7, x6, [x0, #176]
    ldp q<fold_even_28>, q<fold_odd_28>, [x1, #192]
    ldp q<fold_sum_28>, q<fold_sum_30>, [x2, #224]
    addp v<fold_hor_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    sub v<fold_mix_28>.2d, v<fold_sum_28>.2d, v<fold_hor_28>.2d
    ext v<fold_next1_28>.16b, v<fold_even_28>.16b, v<fold_odd_28>.16b, #8
    ext v<fold_next0_28>.16b, v<fold_odd_26>.16b, v<fold_even_28>.16b, #8
    shl v<fold_tail_28>.2d, v<fold_mix_28>.2d, #35
    addp v<fold_main_28>.2d, v<fold_next0_28>.2d, v<fold_next1_28>.2d
    ext v<fold_previous_28>.16b, v<fold_mix_26>.16b, v<fold_mix_28>.16b, #8
    usra v<fold_main_28>.2d, v<fold_tail_28>.2d, #6
    ssra v<fold_main_28>.2d, v<fold_previous_28>.2d, #29
    ubfx x6, x<column_carry_1134>, #28, #30
    add x<column_carry_1138>, x<fold_raw_27>, x<column_carry_1134>, asr #58
    str q<fold_main_28>, [x8, #96] // @slothy:writes=[pair_28]
    ldp x<fold_raw_28>, x<fold_raw_29>, [x8, #96] // @slothy:reads=[pair_28]
    orr x7, x6, x<column_carry_1138>, lsl #30
    ubfx x6, x<column_carry_1138>, #34, #24
    add x<column_carry_1154>, x<fold_raw_28>, x<column_carry_1138>, asr #58
    orr x6, x6, x<column_carry_1154>, lsl #24
    stp x7, x6, [x0, #192]
    ldp q<fold_even_30>, q<fold_odd_30>, [x1, #224]
    addp v<fold_hor_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    sub v<fold_mix_30>.2d, v<fold_sum_30>.2d, v<fold_hor_30>.2d
    ext v<fold_next1_30>.16b, v<fold_even_30>.16b, v<fold_odd_30>.16b, #8
    ext v<fold_next0_30>.16b, v<fold_odd_28>.16b, v<fold_even_30>.16b, #8
    shl v<fold_tail_30>.2d, v<fold_mix_30>.2d, #35
    addp v<fold_main_30>.2d, v<fold_next0_30>.2d, v<fold_next1_30>.2d
    ext v<fold_previous_30>.16b, v<fold_mix_28>.16b, v<fold_mix_30>.16b, #8
    usra v<fold_main_30>.2d, v<fold_tail_30>.2d, #6
    ssra v<fold_main_30>.2d, v<fold_previous_30>.2d, #29
    add x<column_carry_1158>, x<fold_raw_29>, x<column_carry_1154>, asr #58
    ubfx x6, x<column_carry_1154>, #40, #18
    str q<fold_main_30>, [x8, #112] // @slothy:writes=[pair_30]
    orr x7, x6, x<column_carry_1158>, lsl #18
    ldp x<fold_raw_30>, x<fold_raw_31>, [x8, #112] // @slothy:reads=[pair_30]
    ubfx x6, x<column_carry_1158>, #46, #12
    add x<column_carry_1174>, x<fold_raw_30>, x<column_carry_1158>, asr #58
    orr x6, x6, x<column_carry_1174>, lsl #12
    stp x7, x6, [x0, #208]
    ldp q<fold_even_32>, q<fold_odd_32>, [x1, #256]
    ldr q<fold_sum_32>, [x2, #256]
    umov x3, v<fold_odd_32>.d[1]
    addp v<fold_hor_32>.2d, v<fold_even_32>.2d, v<fold_odd_32>.2d
    sub v<fold_mix_32>.2d, v<fold_sum_32>.2d, v<fold_hor_32>.2d
    ext v<fold_next1_32>.16b, v<fold_even_32>.16b, v<fold_odd_32>.16b, #8
    ext v<fold_next0_32>.16b, v<fold_odd_30>.16b, v<fold_even_32>.16b, #8
    shl v<fold_tail_32>.2d, v<fold_mix_32>.2d, #35
    addp v<fold_main_32>.2d, v<fold_next0_32>.2d, v<fold_next1_32>.2d
    umov x4, v<fold_mix_32>.d[1]
    ext v<fold_previous_32>.16b, v<fold_mix_30>.16b, v<fold_mix_32>.16b, #8
    usra v<fold_main_32>.2d, v<fold_tail_32>.2d, #6
    ssra v<fold_main_32>.2d, v<fold_previous_32>.2d, #29
    str q<fold_main_32>, [x8, #128] // @slothy:writes=[pair_32]
    add x<column_carry_1178>, x<fold_raw_31>, x<column_carry_1174>, asr #58
    lsl x6, x<column_carry_1174>, #6
    ldp x<fold_raw_32>, x<fold_raw_33>, [x8, #128] // @slothy:reads=[pair_32]
    extr x7, x<column_carry_1178>, x6, #58
    add x<column_carry_1193>, x<fold_raw_32>, x<column_carry_1178>, asr #58
    and x6, x<column_carry_1193>, #0x3ffffffffffffff
    add x5, x<fold_raw_33>, x<column_carry_1193>, asr #58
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
    add x<fold_second34>, x<fold_first34>, x3
    and x<fold_low34>, x<fold_mix34>, #0x1fffffff
    add x<fold_full34>, x<fold_second34>, x<fold_low34>, lsl #29
    add x5, x<fold_full34>, x5, asr #58
    extr x7, x5, x6, #12
    ubfx x6, x5, #12, #46
    add x<fold_combined>, x<fold_odd34>, x<fold_mix34>, asr #29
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
