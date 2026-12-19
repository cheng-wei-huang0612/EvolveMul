// @id: mull_2048bits__21
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_2048bits__17
// @note: Extract adjacent odd and even lanes before the main sum. Alternate UMOV groups with fixed stack transfers.
// @m4-leaf: 8192 T017 E C, direct three-block S convolution, donor SHA-256 3846d8287843b2dfb75614eaaa45412b7329964568d711cbe657b85edb9efbc3.
// @wide-recipe: short9-fold 6 0 0 1 0 0 short9-splice 3 2 0 short9-vector stock 0 0 0 1 58 14 6 1 2 1
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// @region-live-vectors: v30, v31, v20, v21, v22, v23, v24, v28, v29
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 36 centered pairs with 29 and 29 bits in radix U=2^58.
// Each digit is its signed bit field plus the sign bit of the prior uncorrected field.
// The short top field is unsigned. Every adjacent carry therefore cancels exactly.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// The 18-pair kernel comes from the recorded 8192-bit archive with unchanged instructions.
// For 29/29, E and O in one input cannot both be +2^28 or both be -2^28.
// The raw sign of E added to O excludes these endpoints. Thus |E+O| <= 2^29-1.
// Every four-term signed combination fits 32 bits. The 29/28 bound is smaller.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
// |T| and |M| are at most 72*2^56. Adding one split digit and carry still fits.
// Split M at log2(U)-29. Merge its low part above bit 28 and propagate the high part.
// Pair 35 starts at bit 2030. Its odd digit is zero, so column 70 ends the result.
// Stack [0,160) saves X19-X28 and X30 and D8-D15. [160,176) protects the output pointer.
// [176,1472) holds prepared rows. [1472,4016) holds EO and S products.
// The two 18-pair halves L,H are joined with D=(A0-A1)*(B0-B1) in each channel.
// At each residue j below 18, share L[j+18]+H[j]. Subtract D[j] and D[j+18]
// after adding L[j] and H[j+18], respectively. Missing degree 35 is zero.
// The stack interval [1040,1344) is dead when reused for signed totals.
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
// Project [18,36) and [36,54) from the same diagonal sums. Immediately recover
// E[i]+O[i-1]+(M[i-1]>>29)+((M[i] mod 2^29)<<29) for both bands.
// The first band carries into public limbs. Save only the second signed total at each index.
// At i=36 defer O[35]+(M[35]>>29) until the last shared row returns it in v30/v31.
// Keep O[53] and M[53] for the high band in v28/v29. All carry updates are in order.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    sub sp, sp, #4016
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #88]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    str x0, [sp, #160]
    // Form both halves and their differences before releasing the input words.
    add x0, sp, #176
    adr x12, .Lsplice_shifts
    ldp q20, q21, [x12, #0]
    ldp q22, q23, [x12, #32]
    movi v24.2d, #0
slothy_zone0_begin:
// CFGpreprocessor v1 input=82fc3fdc28e5fd835cb1e99fa4bf44c26d7ed54b718dc5c47c0cb5d148318988 preset=gq5 seed=37 iterations=1024 latency=0 contention=0 ooo=0 rob=off
    ldr q<splice_source_1_0>, [x2, #0]
    ldr q<splice_source_0_9>, [x1, #129]
    ldr q<splice_source_1_9>, [x2, #129]
    ldr q<splice_source_0_0>, [x1, #0]
    ushl v<splice_high_1_0>.4s, v<splice_source_1_0>.4s, v20.4s
    ext v<splice_mate_1_9>.16b, v<splice_source_1_9>.16b, v24.16b, #4
    ext v<splice_mate_0_0>.16b, v24.16b, v<splice_source_0_0>.16b, #12
    ext v<splice_mate_1_0>.16b, v24.16b, v<splice_source_1_0>.16b, #12
    ext v<splice_mate_0_9>.16b, v<splice_source_0_9>.16b, v24.16b, #4
    ushl v<splice_high_0_0>.4s, v<splice_source_0_0>.4s, v20.4s
    ushl v<splice_high_1_9>.4s, v<splice_source_1_9>.4s, v22.4s
    ushl v<splice_high_0_9>.4s, v<splice_source_0_9>.4s, v22.4s
    ushl v<splice_low_1_0>.4s, v<splice_mate_1_0>.4s, v21.4s
    ushl v<splice_low_0_0>.4s, v<splice_mate_0_0>.4s, v21.4s
    ushl v<splice_low_0_9>.4s, v<splice_mate_0_9>.4s, v23.4s
    eor v<splice_joined_1_0>.16b, v<splice_high_1_0>.16b, v<splice_low_1_0>.16b
    ushl v<splice_low_1_9>.4s, v<splice_mate_1_9>.4s, v23.4s
    eor v<splice_joined_0_9>.16b, v<splice_high_0_9>.16b, v<splice_low_0_9>.16b
    eor v<splice_joined_0_0>.16b, v<splice_high_0_0>.16b, v<splice_low_0_0>.16b
    eor v<splice_joined_1_9>.16b, v<splice_high_1_9>.16b, v<splice_low_1_9>.16b
    srshr v<cell_in1_0_0>.4s, v<splice_joined_0_9>.4s, #3
    srshr v<cell_in1_1_0>.4s, v<splice_joined_1_9>.4s, #3
    srshr v<cell_in0_0_0>.4s, v<splice_joined_0_0>.4s, #3
    srshr v<cell_in0_1_0>.4s, v<splice_joined_1_0>.4s, #3
    sub v<cell_in2_1_0>.4s, v<cell_in0_1_0>.4s, v<cell_in1_1_0>.4s
    sub v<cell_in2_0_0>.4s, v<cell_in0_0_0>.4s, v<cell_in1_0_0>.4s
    addp v<cell_in2_2_0>.4s, v<cell_in2_0_0>.4s, v<cell_in2_1_0>.4s
    str q<cell_in2_2_0>, [x0, #1152]
    ldr q<splice_source_0_1>, [x1, #13]
    ext v<splice_mate_0_1>.16b, v<splice_source_0_1>.16b, v24.16b, #4
    ushl v<splice_high_0_1>.4s, v<splice_source_0_1>.4s, v22.4s
    ushl v<splice_low_0_1>.4s, v<splice_mate_0_1>.4s, v23.4s
    eor v<splice_joined_0_1>.16b, v<splice_high_0_1>.16b, v<splice_low_0_1>.16b
    srshr v<cell_in0_0_2>.4s, v<splice_joined_0_1>.4s, #3
    stp q<cell_in0_0_0>, q<cell_in0_0_2>, [x0, #0]
    ldr q<splice_source_0_10>, [x1, #145]
    ushl v<splice_high_0_10>.4s, v<splice_source_0_10>.4s, v20.4s
    ext v<splice_mate_0_10>.16b, v<splice_source_0_9>.16b, v<splice_source_0_10>.16b, #12
    addp v<cell_in0_2_0>.4s, v<cell_in0_0_0>.4s, v<cell_in0_1_0>.4s
    addp v<cell_in1_2_0>.4s, v<cell_in1_0_0>.4s, v<cell_in1_1_0>.4s
    ushl v<splice_low_0_10>.4s, v<splice_mate_0_10>.4s, v21.4s
    eor v<splice_joined_0_10>.16b, v<splice_high_0_10>.16b, v<splice_low_0_10>.16b
    srshr v<cell_in1_0_2>.4s, v<splice_joined_0_10>.4s, #3
    stp q<cell_in1_0_0>, q<cell_in1_0_2>, [x0, #432]
    ldr q<splice_source_1_1>, [x2, #13]
    ushl v<splice_high_1_1>.4s, v<splice_source_1_1>.4s, v22.4s
    ext v<splice_mate_1_1>.16b, v<splice_source_1_1>.16b, v24.16b, #4
    ushl v<splice_low_1_1>.4s, v<splice_mate_1_1>.4s, v23.4s
    eor v<splice_joined_1_1>.16b, v<splice_high_1_1>.16b, v<splice_low_1_1>.16b
    srshr v<cell_in0_1_2>.4s, v<splice_joined_1_1>.4s, #3
    sub v<cell_in2_0_2>.4s, v<cell_in0_0_2>.4s, v<cell_in1_0_2>.4s
    stp q<cell_in0_1_0>, q<cell_in0_1_2>, [x0, #144]
    ldr q<splice_source_1_10>, [x2, #145]
    ext v<splice_mate_1_10>.16b, v<splice_source_1_9>.16b, v<splice_source_1_10>.16b, #12
    ushl v<splice_high_1_10>.4s, v<splice_source_1_10>.4s, v20.4s
    ushl v<splice_low_1_10>.4s, v<splice_mate_1_10>.4s, v21.4s
    eor v<splice_joined_1_10>.16b, v<splice_high_1_10>.16b, v<splice_low_1_10>.16b
    srshr v<cell_in1_1_2>.4s, v<splice_joined_1_10>.4s, #3
    addp v<cell_in0_2_2>.4s, v<cell_in0_0_2>.4s, v<cell_in0_1_2>.4s
    addp v<cell_in1_2_2>.4s, v<cell_in1_0_2>.4s, v<cell_in1_1_2>.4s
    stp q<cell_in2_0_0>, q<cell_in2_0_2>, [x0, #864]
    stp q<cell_in1_2_0>, q<cell_in1_2_2>, [x0, #720]
    sub v<cell_in2_1_2>.4s, v<cell_in0_1_2>.4s, v<cell_in1_1_2>.4s
    stp q<cell_in2_1_0>, q<cell_in2_1_2>, [x0, #1008]
    addp v<cell_in2_2_2>.4s, v<cell_in2_0_2>.4s, v<cell_in2_1_2>.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #288]
    stp q<cell_in1_1_0>, q<cell_in1_1_2>, [x0, #576]
    str q<cell_in2_2_2>, [x0, #1168]
    ldr q<splice_source_1_11>, [x2, #158]
    ldr q<splice_source_0_2>, [x1, #29]
    ldr q<splice_source_0_11>, [x1, #158]
    ldr q<splice_source_1_2>, [x2, #29]
    ushl v<splice_high_0_11>.4s, v<splice_source_0_11>.4s, v22.4s
    ushl v<splice_high_1_11>.4s, v<splice_source_1_11>.4s, v22.4s
    ext v<splice_mate_0_2>.16b, v<splice_source_0_1>.16b, v<splice_source_0_2>.16b, #12
    ushl v<splice_high_1_2>.4s, v<splice_source_1_2>.4s, v20.4s
    ext v<splice_mate_1_11>.16b, v<splice_source_1_11>.16b, v24.16b, #4
    ext v<splice_mate_0_11>.16b, v<splice_source_0_11>.16b, v24.16b, #4
    ext v<splice_mate_1_2>.16b, v<splice_source_1_1>.16b, v<splice_source_1_2>.16b, #12
    ushl v<splice_low_0_2>.4s, v<splice_mate_0_2>.4s, v21.4s
    ushl v<splice_high_0_2>.4s, v<splice_source_0_2>.4s, v20.4s
    ushl v<splice_low_1_11>.4s, v<splice_mate_1_11>.4s, v23.4s
    ushl v<splice_low_1_2>.4s, v<splice_mate_1_2>.4s, v21.4s
    eor v<splice_joined_0_2>.16b, v<splice_high_0_2>.16b, v<splice_low_0_2>.16b
    ushl v<splice_low_0_11>.4s, v<splice_mate_0_11>.4s, v23.4s
    eor v<splice_joined_1_11>.16b, v<splice_high_1_11>.16b, v<splice_low_1_11>.16b
    eor v<splice_joined_1_2>.16b, v<splice_high_1_2>.16b, v<splice_low_1_2>.16b
    eor v<splice_joined_0_11>.16b, v<splice_high_0_11>.16b, v<splice_low_0_11>.16b
    srshr v<cell_in1_0_4>.4s, v<splice_joined_0_11>.4s, #3
    srshr v<cell_in0_0_4>.4s, v<splice_joined_0_2>.4s, #3
    srshr v<cell_in0_1_4>.4s, v<splice_joined_1_2>.4s, #3
    srshr v<cell_in1_1_4>.4s, v<splice_joined_1_11>.4s, #3
    sub v<cell_in2_1_4>.4s, v<cell_in0_1_4>.4s, v<cell_in1_1_4>.4s
    sub v<cell_in2_0_4>.4s, v<cell_in0_0_4>.4s, v<cell_in1_0_4>.4s
    addp v<cell_in2_2_4>.4s, v<cell_in2_0_4>.4s, v<cell_in2_1_4>.4s
    str q<cell_in2_1_4>, [x0, #1040]
    str q<cell_in2_2_4>, [x0, #1184]
    ldr q<splice_source_0_3>, [x1, #42]
    ushl v<splice_high_0_3>.4s, v<splice_source_0_3>.4s, v22.4s
    ext v<splice_mate_0_3>.16b, v<splice_source_0_3>.16b, v24.16b, #4
    ushl v<splice_low_0_3>.4s, v<splice_mate_0_3>.4s, v23.4s
    eor v<splice_joined_0_3>.16b, v<splice_high_0_3>.16b, v<splice_low_0_3>.16b
    srshr v<cell_in0_0_6>.4s, v<splice_joined_0_3>.4s, #3
    stp q<cell_in0_0_4>, q<cell_in0_0_6>, [x0, #32]
    ldr q<splice_source_0_12>, [x1, #174]
    ushl v<splice_high_0_12>.4s, v<splice_source_0_12>.4s, v20.4s
    ext v<splice_mate_0_12>.16b, v<splice_source_0_11>.16b, v<splice_source_0_12>.16b, #12
    ushl v<splice_low_0_12>.4s, v<splice_mate_0_12>.4s, v21.4s
    eor v<splice_joined_0_12>.16b, v<splice_high_0_12>.16b, v<splice_low_0_12>.16b
    srshr v<cell_in1_0_6>.4s, v<splice_joined_0_12>.4s, #3
    stp q<cell_in1_0_4>, q<cell_in1_0_6>, [x0, #464]
    ldr q<splice_source_1_3>, [x2, #42]
    ext v<splice_mate_1_3>.16b, v<splice_source_1_3>.16b, v24.16b, #4
    ushl v<splice_high_1_3>.4s, v<splice_source_1_3>.4s, v22.4s
    ushl v<splice_low_1_3>.4s, v<splice_mate_1_3>.4s, v23.4s
    eor v<splice_joined_1_3>.16b, v<splice_high_1_3>.16b, v<splice_low_1_3>.16b
    srshr v<cell_in0_1_6>.4s, v<splice_joined_1_3>.4s, #3
    stp q<cell_in0_1_4>, q<cell_in0_1_6>, [x0, #176]
    ldr q<splice_source_1_12>, [x2, #174]
    ushl v<splice_high_1_12>.4s, v<splice_source_1_12>.4s, v20.4s
    ext v<splice_mate_1_12>.16b, v<splice_source_1_11>.16b, v<splice_source_1_12>.16b, #12
    ushl v<splice_low_1_12>.4s, v<splice_mate_1_12>.4s, v21.4s
    eor v<splice_joined_1_12>.16b, v<splice_high_1_12>.16b, v<splice_low_1_12>.16b
    sub v<cell_in2_0_6>.4s, v<cell_in0_0_6>.4s, v<cell_in1_0_6>.4s
    srshr v<cell_in1_1_6>.4s, v<splice_joined_1_12>.4s, #3
    addp v<cell_in1_2_4>.4s, v<cell_in1_0_4>.4s, v<cell_in1_1_4>.4s
    addp v<cell_in0_2_6>.4s, v<cell_in0_0_6>.4s, v<cell_in0_1_6>.4s
    addp v<cell_in0_2_4>.4s, v<cell_in0_0_4>.4s, v<cell_in0_1_4>.4s
    addp v<cell_in1_2_6>.4s, v<cell_in1_0_6>.4s, v<cell_in1_1_6>.4s
    sub v<cell_in2_1_6>.4s, v<cell_in0_1_6>.4s, v<cell_in1_1_6>.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #320]
    stp q<cell_in1_2_4>, q<cell_in1_2_6>, [x0, #752]
    str q<cell_in2_1_6>, [x0, #1056]
    stp q<cell_in2_0_4>, q<cell_in2_0_6>, [x0, #896]
    stp q<cell_in1_1_4>, q<cell_in1_1_6>, [x0, #608]
    addp v<cell_in2_2_6>.4s, v<cell_in2_0_6>.4s, v<cell_in2_1_6>.4s
    str q<cell_in2_2_6>, [x0, #1200]
    ldr q<splice_source_0_4>, [x1, #58]
    ldr q<splice_source_1_4>, [x2, #58]
    ldr q<splice_source_0_13>, [x1, #187]
    ldr q<splice_source_1_13>, [x2, #187]
    ext v<splice_mate_0_4>.16b, v<splice_source_0_3>.16b, v<splice_source_0_4>.16b, #12
    ext v<splice_mate_1_4>.16b, v<splice_source_1_3>.16b, v<splice_source_1_4>.16b, #12
    ushl v<splice_high_1_13>.4s, v<splice_source_1_13>.4s, v22.4s
    ushl v<splice_high_0_4>.4s, v<splice_source_0_4>.4s, v20.4s
    ushl v<splice_high_0_13>.4s, v<splice_source_0_13>.4s, v22.4s
    ext v<splice_mate_0_13>.16b, v<splice_source_0_13>.16b, v24.16b, #4
    ext v<splice_mate_1_13>.16b, v<splice_source_1_13>.16b, v24.16b, #4
    ushl v<splice_low_1_4>.4s, v<splice_mate_1_4>.4s, v21.4s
    ushl v<splice_low_0_13>.4s, v<splice_mate_0_13>.4s, v23.4s
    ushl v<splice_high_1_4>.4s, v<splice_source_1_4>.4s, v20.4s
    ushl v<splice_low_1_13>.4s, v<splice_mate_1_13>.4s, v23.4s
    eor v<splice_joined_1_13>.16b, v<splice_high_1_13>.16b, v<splice_low_1_13>.16b
    ushl v<splice_low_0_4>.4s, v<splice_mate_0_4>.4s, v21.4s
    eor v<splice_joined_0_13>.16b, v<splice_high_0_13>.16b, v<splice_low_0_13>.16b
    eor v<splice_joined_1_4>.16b, v<splice_high_1_4>.16b, v<splice_low_1_4>.16b
    eor v<splice_joined_0_4>.16b, v<splice_high_0_4>.16b, v<splice_low_0_4>.16b
    srshr v<cell_in1_1_8>.4s, v<splice_joined_1_13>.4s, #3
    srshr v<cell_in1_0_8>.4s, v<splice_joined_0_13>.4s, #3
    srshr v<cell_in0_1_8>.4s, v<splice_joined_1_4>.4s, #3
    srshr v<cell_in0_0_8>.4s, v<splice_joined_0_4>.4s, #3
    sub v<cell_in2_0_8>.4s, v<cell_in0_0_8>.4s, v<cell_in1_0_8>.4s
    sub v<cell_in2_1_8>.4s, v<cell_in0_1_8>.4s, v<cell_in1_1_8>.4s
    addp v<cell_in2_2_8>.4s, v<cell_in2_0_8>.4s, v<cell_in2_1_8>.4s
    str q<cell_in2_1_8>, [x0, #1072]
    str q<cell_in2_2_8>, [x0, #1216]
    ldr q<splice_source_0_5>, [x1, #71]
    ext v<splice_mate_0_5>.16b, v<splice_source_0_5>.16b, v24.16b, #4
    ushl v<splice_high_0_5>.4s, v<splice_source_0_5>.4s, v22.4s
    ushl v<splice_low_0_5>.4s, v<splice_mate_0_5>.4s, v23.4s
    eor v<splice_joined_0_5>.16b, v<splice_high_0_5>.16b, v<splice_low_0_5>.16b
    srshr v<cell_in0_0_10>.4s, v<splice_joined_0_5>.4s, #3
    stp q<cell_in0_0_8>, q<cell_in0_0_10>, [x0, #64]
    ldr q<splice_source_0_14>, [x1, #203]
    ushl v<splice_high_0_14>.4s, v<splice_source_0_14>.4s, v20.4s
    ext v<splice_mate_0_14>.16b, v<splice_source_0_13>.16b, v<splice_source_0_14>.16b, #12
    ushl v<splice_low_0_14>.4s, v<splice_mate_0_14>.4s, v21.4s
    eor v<splice_joined_0_14>.16b, v<splice_high_0_14>.16b, v<splice_low_0_14>.16b
    srshr v<cell_in1_0_10>.4s, v<splice_joined_0_14>.4s, #3
    stp q<cell_in1_0_8>, q<cell_in1_0_10>, [x0, #496]
    ldr q<splice_source_1_5>, [x2, #71]
    ext v<splice_mate_1_5>.16b, v<splice_source_1_5>.16b, v24.16b, #4
    ushl v<splice_high_1_5>.4s, v<splice_source_1_5>.4s, v22.4s
    ushl v<splice_low_1_5>.4s, v<splice_mate_1_5>.4s, v23.4s
    eor v<splice_joined_1_5>.16b, v<splice_high_1_5>.16b, v<splice_low_1_5>.16b
    srshr v<cell_in0_1_10>.4s, v<splice_joined_1_5>.4s, #3
    stp q<cell_in0_1_8>, q<cell_in0_1_10>, [x0, #208]
    ldr q<splice_source_1_14>, [x2, #203]
    ushl v<splice_high_1_14>.4s, v<splice_source_1_14>.4s, v20.4s
    ext v<splice_mate_1_14>.16b, v<splice_source_1_13>.16b, v<splice_source_1_14>.16b, #12
    ushl v<splice_low_1_14>.4s, v<splice_mate_1_14>.4s, v21.4s
    eor v<splice_joined_1_14>.16b, v<splice_high_1_14>.16b, v<splice_low_1_14>.16b
    sub v<cell_in2_0_10>.4s, v<cell_in0_0_10>.4s, v<cell_in1_0_10>.4s
    srshr v<cell_in1_1_10>.4s, v<splice_joined_1_14>.4s, #3
    sub v<cell_in2_1_10>.4s, v<cell_in0_1_10>.4s, v<cell_in1_1_10>.4s
    addp v<cell_in0_2_8>.4s, v<cell_in0_0_8>.4s, v<cell_in0_1_8>.4s
    addp v<cell_in0_2_10>.4s, v<cell_in0_0_10>.4s, v<cell_in0_1_10>.4s
    addp v<cell_in1_2_10>.4s, v<cell_in1_0_10>.4s, v<cell_in1_1_10>.4s
    addp v<cell_in1_2_8>.4s, v<cell_in1_0_8>.4s, v<cell_in1_1_8>.4s
    addp v<cell_in2_2_10>.4s, v<cell_in2_0_10>.4s, v<cell_in2_1_10>.4s
    stp q<cell_in2_0_8>, q<cell_in2_0_10>, [x0, #928]
    str q<cell_in2_1_10>, [x0, #1088]
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #352]
    stp q<cell_in1_1_8>, q<cell_in1_1_10>, [x0, #640]
    stp q<cell_in1_2_8>, q<cell_in1_2_10>, [x0, #784]
    str q<cell_in2_2_10>, [x0, #1232]
    ldr q<splice_source_1_6>, [x2, #87]
    ushl v<splice_high_1_6>.4s, v<splice_source_1_6>.4s, v20.4s
    ldr q<splice_source_0_15>, [x1, #216]
    ldr q<splice_source_1_15>, [x2, #216]
    ldr q<splice_source_0_6>, [x1, #87]
    ext v<splice_mate_1_6>.16b, v<splice_source_1_5>.16b, v<splice_source_1_6>.16b, #12
    ext v<splice_mate_1_15>.16b, v<splice_source_1_15>.16b, v24.16b, #4
    ushl v<splice_high_1_15>.4s, v<splice_source_1_15>.4s, v22.4s
    ext v<splice_mate_0_15>.16b, v<splice_source_0_15>.16b, v24.16b, #4
    ushl v<splice_high_0_6>.4s, v<splice_source_0_6>.4s, v20.4s
    ushl v<splice_high_0_15>.4s, v<splice_source_0_15>.4s, v22.4s
    ext v<splice_mate_0_6>.16b, v<splice_source_0_5>.16b, v<splice_source_0_6>.16b, #12
    ushl v<splice_low_1_6>.4s, v<splice_mate_1_6>.4s, v21.4s
    ushl v<splice_low_0_15>.4s, v<splice_mate_0_15>.4s, v23.4s
    ushl v<splice_low_1_15>.4s, v<splice_mate_1_15>.4s, v23.4s
    ushl v<splice_low_0_6>.4s, v<splice_mate_0_6>.4s, v21.4s
    eor v<splice_joined_1_15>.16b, v<splice_high_1_15>.16b, v<splice_low_1_15>.16b
    eor v<splice_joined_0_15>.16b, v<splice_high_0_15>.16b, v<splice_low_0_15>.16b
    eor v<splice_joined_0_6>.16b, v<splice_high_0_6>.16b, v<splice_low_0_6>.16b
    srshr v<cell_in0_0_12>.4s, v<splice_joined_0_6>.4s, #3
    eor v<splice_joined_1_6>.16b, v<splice_high_1_6>.16b, v<splice_low_1_6>.16b
    srshr v<cell_in1_1_12>.4s, v<splice_joined_1_15>.4s, #3
    srshr v<cell_in1_0_12>.4s, v<splice_joined_0_15>.4s, #3
    srshr v<cell_in0_1_12>.4s, v<splice_joined_1_6>.4s, #3
    sub v<cell_in2_1_12>.4s, v<cell_in0_1_12>.4s, v<cell_in1_1_12>.4s
    sub v<cell_in2_0_12>.4s, v<cell_in0_0_12>.4s, v<cell_in1_0_12>.4s
    str q<cell_in2_1_12>, [x0, #1104]
    addp v<cell_in2_2_12>.4s, v<cell_in2_0_12>.4s, v<cell_in2_1_12>.4s
    str q<cell_in2_2_12>, [x0, #1248]
    ldr q<splice_source_0_7>, [x1, #100]
    ext v<splice_mate_0_7>.16b, v<splice_source_0_7>.16b, v24.16b, #4
    ushl v<splice_high_0_7>.4s, v<splice_source_0_7>.4s, v22.4s
    ushl v<splice_low_0_7>.4s, v<splice_mate_0_7>.4s, v23.4s
    eor v<splice_joined_0_7>.16b, v<splice_high_0_7>.16b, v<splice_low_0_7>.16b
    srshr v<cell_in0_0_14>.4s, v<splice_joined_0_7>.4s, #3
    stp q<cell_in0_0_12>, q<cell_in0_0_14>, [x0, #96]
    ldr q<splice_source_0_16>, [x1, #232]
    ext v<splice_mate_0_16>.16b, v<splice_source_0_15>.16b, v<splice_source_0_16>.16b, #12
    ushl v<splice_high_0_16>.4s, v<splice_source_0_16>.4s, v20.4s
    ushl v<splice_low_0_16>.4s, v<splice_mate_0_16>.4s, v21.4s
    eor v<splice_joined_0_16>.16b, v<splice_high_0_16>.16b, v<splice_low_0_16>.16b
    srshr v<cell_in1_0_14>.4s, v<splice_joined_0_16>.4s, #3
    stp q<cell_in1_0_12>, q<cell_in1_0_14>, [x0, #528]
    ldr q<splice_source_1_7>, [x2, #100]
    ushl v<splice_high_1_7>.4s, v<splice_source_1_7>.4s, v22.4s
    ext v<splice_mate_1_7>.16b, v<splice_source_1_7>.16b, v24.16b, #4
    ushl v<splice_low_1_7>.4s, v<splice_mate_1_7>.4s, v23.4s
    eor v<splice_joined_1_7>.16b, v<splice_high_1_7>.16b, v<splice_low_1_7>.16b
    srshr v<cell_in0_1_14>.4s, v<splice_joined_1_7>.4s, #3
    stp q<cell_in0_1_12>, q<cell_in0_1_14>, [x0, #240]
    ldr q<splice_source_1_16>, [x2, #232]
    ext v<splice_mate_1_16>.16b, v<splice_source_1_15>.16b, v<splice_source_1_16>.16b, #12
    ushl v<splice_high_1_16>.4s, v<splice_source_1_16>.4s, v20.4s
    ushl v<splice_low_1_16>.4s, v<splice_mate_1_16>.4s, v21.4s
    eor v<splice_joined_1_16>.16b, v<splice_high_1_16>.16b, v<splice_low_1_16>.16b
    srshr v<cell_in1_1_14>.4s, v<splice_joined_1_16>.4s, #3
    sub v<cell_in2_0_14>.4s, v<cell_in0_0_14>.4s, v<cell_in1_0_14>.4s
    sub v<cell_in2_1_14>.4s, v<cell_in0_1_14>.4s, v<cell_in1_1_14>.4s
    addp v<cell_in1_2_14>.4s, v<cell_in1_0_14>.4s, v<cell_in1_1_14>.4s
    addp v<cell_in0_2_14>.4s, v<cell_in0_0_14>.4s, v<cell_in0_1_14>.4s
    addp v<cell_in1_2_12>.4s, v<cell_in1_0_12>.4s, v<cell_in1_1_12>.4s
    addp v<cell_in0_2_12>.4s, v<cell_in0_0_12>.4s, v<cell_in0_1_12>.4s
    addp v<cell_in2_2_14>.4s, v<cell_in2_0_14>.4s, v<cell_in2_1_14>.4s
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #384]
    stp q<cell_in2_0_12>, q<cell_in2_0_14>, [x0, #960]
    str q<cell_in2_1_14>, [x0, #1120]
    stp q<cell_in1_1_12>, q<cell_in1_1_14>, [x0, #672]
    stp q<cell_in1_2_12>, q<cell_in1_2_14>, [x0, #816]
    str q<cell_in2_2_14>, [x0, #1264]
    ldr q<splice_source_0_8>, [x1, #116]
    ext v<splice_mate_0_8>.16b, v<splice_source_0_7>.16b, v<splice_source_0_8>.16b, #12
    ushl v<splice_high_0_8>.4s, v<splice_source_0_8>.4s, v20.4s
    ushl v<splice_low_0_8>.4s, v<splice_mate_0_8>.4s, v21.4s
    eor v<splice_joined_0_8>.16b, v<splice_high_0_8>.16b, v<splice_low_0_8>.16b
    srshr v<cell_in0_0_16>.4s, v<splice_joined_0_8>.4s, #3
    str q<cell_in0_0_16>, [x0, #128]
    ldr q<splice_source_0_17>, [x1, #240]
    ext v<splice_final_0_17>.16b, v<splice_source_0_17>.16b, v24.16b, #5
    ext v<splice_mate_0_17>.16b, v<splice_final_0_17>.16b, v24.16b, #4
    ushl v<splice_high_0_17>.4s, v<splice_final_0_17>.4s, v22.4s
    ushl v<splice_low_0_17>.4s, v<splice_mate_0_17>.4s, v23.4s
    eor v<splice_joined_0_17>.16b, v<splice_high_0_17>.16b, v<splice_low_0_17>.16b
    srshr v<cell_in1_0_16>.4s, v<splice_joined_0_17>.4s, #3
    str q<cell_in1_0_16>, [x0, #560]
    ldr q<splice_source_1_8>, [x2, #116]
    ext v<splice_mate_1_8>.16b, v<splice_source_1_7>.16b, v<splice_source_1_8>.16b, #12
    ushl v<splice_low_1_8>.4s, v<splice_mate_1_8>.4s, v21.4s
    ushl v<splice_high_1_8>.4s, v<splice_source_1_8>.4s, v20.4s
    eor v<splice_joined_1_8>.16b, v<splice_high_1_8>.16b, v<splice_low_1_8>.16b
    srshr v<cell_in0_1_16>.4s, v<splice_joined_1_8>.4s, #3
    addp v<cell_in0_2_16>.4s, v<cell_in0_0_16>.4s, v<cell_in0_1_16>.4s
    str q<cell_in0_1_16>, [x0, #272]
    ldr q<splice_source_1_17>, [x2, #240]
    str q<cell_in0_2_16>, [x0, #416]
    ext v<splice_final_1_17>.16b, v<splice_source_1_17>.16b, v24.16b, #5
    ext v<splice_mate_1_17>.16b, v<splice_final_1_17>.16b, v24.16b, #4
    ushl v<splice_high_1_17>.4s, v<splice_final_1_17>.4s, v22.4s
    ushl v<splice_low_1_17>.4s, v<splice_mate_1_17>.4s, v23.4s
    eor v<splice_joined_1_17>.16b, v<splice_high_1_17>.16b, v<splice_low_1_17>.16b
    sub v<cell_in2_0_16>.4s, v<cell_in0_0_16>.4s, v<cell_in1_0_16>.4s
    srshr v<cell_in1_1_16>.4s, v<splice_joined_1_17>.4s, #3
    str q<cell_in1_1_16>, [x0, #704]
    str q<cell_in2_0_16>, [x0, #992]
    addp v<cell_in1_2_16>.4s, v<cell_in1_0_16>.4s, v<cell_in1_1_16>.4s
    str q<cell_in1_2_16>, [x0, #848]
    sub v<cell_in2_1_16>.4s, v<cell_in0_1_16>.4s, v<cell_in1_1_16>.4s
    str q<cell_in2_1_16>, [x0, #1136]
    addp v<cell_in2_2_16>.4s, v<cell_in2_0_16>.4s, v<cell_in2_1_16>.4s
    str q<cell_in2_2_16>, [x0, #1280]
slothy_zone0_end:
    add x0, sp, #1792
    add x1, sp, #176
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #2312]
    // Complete E, O and S for input row 0.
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
    ldp q3, q4, [x2, #0]
    ldp q0, q1, [x1, #0]
    ldp q5, q6, [x1, #32]
    ext v18.16B, v0.16B, v0.16B, #8
    ldp q7, q8, [x2, #32]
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
    ldp q9, q10, [x2, #64]
    ldr q2, [x1, #128]
    sub v28.2D, v24.2D, v28.2D
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    ldp q16, q17, [x2, #96]
    smlsl2 v30.2D, v26.4S, v29.4S
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    add v28.2D, v25.2D, v28.2D
    ldp q14, q15, [x1, #96]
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
    add x0, sp, #2640
    add x1, sp, #608
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #3160]
    // Complete E, O and S for input row 1.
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
    ldp q3, q4, [x2, #0]
    ldp q0, q1, [x1, #0]
    ldp q5, q6, [x1, #32]
    ext v18.16B, v0.16B, v0.16B, #8
    ldp q7, q8, [x2, #32]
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
    ldp q9, q10, [x2, #64]
    ldr q2, [x1, #128]
    sub v28.2D, v24.2D, v28.2D
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    ldp q16, q17, [x2, #96]
    smlsl2 v30.2D, v26.4S, v29.4S
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    add v28.2D, v25.2D, v28.2D
    ldp q14, q15, [x1, #96]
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
    add x0, sp, #3488
    add x1, sp, #1040
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #4008]
    // Complete E, O and S for input row 2.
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
    ldp q3, q4, [x2, #0]
    ldp q0, q1, [x1, #0]
    ldp q5, q6, [x1, #32]
    ext v18.16B, v0.16B, v0.16B, #8
    ldp q7, q8, [x2, #32]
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
    ldp q9, q10, [x2, #64]
    ldr q2, [x1, #128]
    sub v28.2D, v24.2D, v28.2D
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    ldp q16, q17, [x2, #96]
    smlsl2 v30.2D, v26.4S, v29.4S
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    add v28.2D, v25.2D, v28.2D
    ldp q14, q15, [x1, #96]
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
    ldr x0, [sp, #160]
    movi v30.2d, #0
    movi v31.2d, #0
    mov x5, xzr
    // Reuse the dead prepared rows. Every pair has a writer and reader tag.
    add x8, sp, #1040
    add x1, sp, #1728
    add x2, sp, #2032
    // Fold columns 0 to 13.
slothy_zone1_begin:
    ldr q<fold_sum_0>, [x2, #0]
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    ext v<joined_0>.16b, v30.16b, v<fold_odd_0>.16b, #8
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    add v<fold_main_0>.2d, v<fold_even_0>.2d, v<joined_0>.2d
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    ext v<joined_2>.16b, v<fold_odd_0>.16b, v<fold_odd_2>.16b, #8
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #29
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    add v<fold_main_2>.2d, v<fold_even_2>.2d, v<joined_2>.2d
    ldr q<fold_sum_2>, [x2, #16]
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #35
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #6
    umov x<fold_raw_0>, v<fold_main_0>.d[0]
    add x5, x<fold_raw_0>, x5, asr #58
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    umov x<fold_raw_1>, v<fold_main_0>.d[1]
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #35
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #29
    and x6, x5, #0x3ffffffffffffff
    add x5, x<fold_raw_1>, x5, asr #58
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #6
    umov x<fold_raw_2>, v<fold_main_2>.d[0]
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    add x5, x<fold_raw_2>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #0]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    umov x<fold_raw_3>, v<fold_main_2>.d[1]
    ldr q<fold_sum_4>, [x2, #32]
    ext v<joined_4>.16b, v<fold_odd_2>.16b, v<fold_odd_4>.16b, #8
    ubfx x6, x5, #12, #46
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    add v<fold_main_4>.2d, v<fold_even_4>.2d, v<joined_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    add x5, x<fold_raw_3>, x5, asr #58
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #35
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #29
    orr x7, x6, x5, lsl #46
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #6
    str q<fold_main_4>, [x8, #32] // @slothy:writes=[pair_4]
    ubfx x6, x5, #18, #40
    ldp x<fold_raw_4>, x<fold_raw_5>, [x8, #32] // @slothy:reads=[pair_4]
    add x5, x<fold_raw_4>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #16]
    ldr q<fold_sum_6>, [x2, #48]
    ldp q<fold_even_6>, q<fold_odd_6>, [x1, #-160]
    ext v<joined_6>.16b, v<fold_odd_4>.16b, v<fold_odd_6>.16b, #8
    addp v<fold_hor_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    ubfx x6, x5, #24, #34
    add v<fold_main_6>.2d, v<fold_even_6>.2d, v<joined_6>.2d
    add x5, x<fold_raw_5>, x5, asr #58
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #35
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #29
    orr x7, x6, x5, lsl #34
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #6
    str q<fold_main_6>, [x8, #48] // @slothy:writes=[pair_6]
    ubfx x6, x5, #30, #28
    ldp x<fold_raw_6>, x<fold_raw_7>, [x8, #48] // @slothy:reads=[pair_6]
    add x5, x<fold_raw_6>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #32]
    ldr q<fold_sum_8>, [x2, #64]
    ldp q<fold_even_8>, q<fold_odd_8>, [x1, #-128]
    addp v<fold_hor_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    ext v<joined_8>.16b, v<fold_odd_6>.16b, v<fold_odd_8>.16b, #8
    add v<fold_main_8>.2d, v<fold_even_8>.2d, v<joined_8>.2d
    ubfx x6, x5, #36, #22
    add x5, x<fold_raw_7>, x5, asr #58
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #35
    orr x7, x6, x5, lsl #22
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #29
    ubfx x6, x5, #42, #16
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #6
    umov x<fold_raw_8>, v<fold_main_8>.d[0]
    add x5, x<fold_raw_8>, x5, asr #58
    orr x6, x6, x5, lsl #16
    umov x<fold_raw_9>, v<fold_main_8>.d[1]
    stp x7, x6, [x0, #48]
    ldp q<fold_even_10>, q<fold_odd_10>, [x1, #-96]
    ldr q<fold_sum_10>, [x2, #80]
    ubfx x6, x5, #48, #10
    addp v<fold_hor_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    ext v<joined_10>.16b, v<fold_odd_8>.16b, v<fold_odd_10>.16b, #8
    add x5, x<fold_raw_9>, x5, asr #58
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    add v<fold_main_10>.2d, v<fold_even_10>.2d, v<joined_10>.2d
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #35
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    orr x7, x6, x5, lsl #10
    ubfx x6, x5, #54, #4
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #29
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #6
    umov x<fold_raw_10>, v<fold_main_10>.d[0]
    add x5, x<fold_raw_10>, x5, asr #58
    bfi x6, x5, #4, #58
    umov x<fold_raw_11>, v<fold_main_10>.d[1]
    add x5, x<fold_raw_11>, x5, asr #58
    orr x6, x6, x5, lsl #62
    stp x7, x6, [x0, #64]
    ldr q<fold_sum_12>, [x2, #96]
    ldp q<fold_even_12>, q30, [x1, #-64]
    addp v<fold_hor_12>.2d, v<fold_even_12>.2d, v30.2d
    ext v<joined_12>.16b, v<fold_odd_10>.16b, v30.16b, #8
    sub v31.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    add v<fold_main_12>.2d, v<fold_even_12>.2d, v<joined_12>.2d
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v31.16b, #8
    shl v<fold_tail_12>.2d, v31.2d, #35
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #29
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #6
    ubfx x6, x5, #2, #56
    str q<fold_main_12>, [x8, #96] // @slothy:writes=[pair_12]
    ldp x<fold_raw_12>, x<fold_raw_13>, [x8, #96] // @slothy:reads=[pair_12]
    add x5, x<fold_raw_12>, x5, asr #58
    orr x7, x6, x5, lsl #56
    ubfx x6, x5, #8, #50
    add x5, x<fold_raw_13>, x5, asr #58
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #80]
    ubfx x6, x5, #14, #44
slothy_zone1_end:
    // Fold columns 14 to 17.
slothy_zone2_begin:
    ldr q<fold_sum_14>, [x2, #112]
    ldp q<fold_even_14>, q<fold_odd_14>, [x1, #-32]
    ext v<joined_14>.16b, v30.16b, v<fold_odd_14>.16b, #8
    addp v<fold_hor_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    sub v<fold_mix_14>.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    add v<fold_main_14>.2d, v<fold_even_14>.2d, v<joined_14>.2d
    ext v<fold_previous_14>.16b, v31.16b, v<fold_mix_14>.16b, #8
    shl v<fold_tail_14>.2d, v<fold_mix_14>.2d, #35
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #29
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #6
    str q<fold_main_14>, [x8, #0] // @slothy:writes=[pair_14]
    ldp x<fold_raw_14>, x<fold_raw_15>, [x8, #0] // @slothy:reads=[pair_14]
    add x5, x<fold_raw_14>, x5, asr #58
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #38
    add x5, x<fold_raw_15>, x5, asr #58
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #96]
    ldp q<fold_even_16>, q30, [x1, #0]
    ldr q<fold_sum_16>, [x2, #128]
    ext v<joined_16>.16b, v<fold_odd_14>.16b, v30.16b, #8
    addp v<fold_hor_16>.2d, v<fold_even_16>.2d, v30.2d
    add v<fold_main_16>.2d, v<fold_even_16>.2d, v<joined_16>.2d
    sub v31.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    shl v<fold_tail_16>.2d, v31.2d, #35
    ext v<fold_previous_16>.16b, v<fold_mix_14>.16b, v31.16b, #8
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #29
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #6
    ubfx x6, x5, #26, #32
    umov x<fold_raw_16>, v<fold_main_16>.d[0]
    add x5, x<fold_raw_16>, x5, asr #58
    umov x<fold_raw_17>, v<fold_main_16>.d[1]
    orr x7, x6, x5, lsl #32
    ubfx x6, x5, #32, #26
    add x5, x<fold_raw_17>, x5, asr #58
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #38, #20
slothy_zone2_end:
    // Reuse the dead signed-input bank for delayed totals.
    add x8, sp, #1040
    movi v28.2d, #0
    movi v29.2d, #0
    add x1, sp, #1472
    add x2, x1, #848
    add x3, x2, #848
slothy_zone3_begin:
    ldp q<jc_0_a_2>, q<jc_0_b_2>, [x2, #0]
    ldr q<jc_0_s_4>, [x3, #560]
    ldr q<jc_0_s_0>, [x1, #560]
    ldr q<jc_0_s_1>, [x1, #704]
    ldr q<jc_0_s_2>, [x2, #560]
    ldp q<jc_0_a_4>, q<jc_0_b_4>, [x3, #0]
    ldp q<jc_0_a_1>, q<jc_0_b_1>, [x1, #288]
    ldp q<jc_0_a_0>, q<jc_0_b_0>, [x1, #0]
    sub v<jc_0_s_pre0>.2d, v<jc_0_s_0>.2d, v<jc_0_s_4>.2d
    sub v<jc_0_b_pre0>.2d, v<jc_0_b_0>.2d, v<jc_0_b_4>.2d
    sub v<jc_0_a_pre0>.2d, v<jc_0_a_0>.2d, v<jc_0_a_4>.2d
    add v<jc_0_s_t>.2d, v<jc_0_s_1>.2d, v<jc_0_s_2>.2d
    add v<jc_0_a_t>.2d, v<jc_0_a_1>.2d, v<jc_0_a_2>.2d
    add v<jc_0_a_out0>.2d, v<jc_0_a_t>.2d, v<jc_0_a_pre0>.2d
    add v<jc_0_b_t>.2d, v<jc_0_b_1>.2d, v<jc_0_b_2>.2d
    add v<jc_0_b_out0>.2d, v<jc_0_b_t>.2d, v<jc_0_b_pre0>.2d
    add v<jc_0_s_out0>.2d, v<jc_0_s_t>.2d, v<jc_0_s_pre0>.2d
    ext v<jc_0_0_hi>.16b, v<jc_0_a_out0>.16b, v<jc_0_b_out0>.16b, #8
    addp v<jc_0_0_hor>.2d, v<jc_0_a_out0>.2d, v<jc_0_b_out0>.2d
    ext v<jc_0_0_lo>.16b, v30.16b, v<jc_0_a_out0>.16b, #8
    addp v<jc_0_0_main>.2d, v<jc_0_0_lo>.2d, v<jc_0_0_hi>.2d
    sub v<jc_0_0_mix>.2d, v<jc_0_s_out0>.2d, v<jc_0_0_hor>.2d
    ext v<jc_0_0_prev>.16b, v31.16b, v<jc_0_0_mix>.16b, #8
    shl v<jc_0_0_lower>.2d, v<jc_0_0_mix>.2d, #35
    ldr q<jc_0_s_5>, [x3, #704]
    ssra v<jc_0_0_main>.2d, v<jc_0_0_prev>.2d, #29
    ldp q<jc_0_a_3>, q<jc_0_b_3>, [x2, #288]
    ldp q<jc_0_a_5>, q<jc_0_b_5>, [x3, #288]
    sub v<jc_0_a_pre1>.2d, v<jc_0_a_3>.2d, v<jc_0_a_5>.2d
    sub v<jc_0_b_pre1>.2d, v<jc_0_b_3>.2d, v<jc_0_b_5>.2d
    ldr q<jc_0_s_3>, [x2, #704]
    add v<jc_0_a_out1>.2d, v<jc_0_a_t>.2d, v<jc_0_a_pre1>.2d
    usra v<jc_0_0_main>.2d, v<jc_0_0_lower>.2d, #6
    sub v<jc_0_s_pre1>.2d, v<jc_0_s_3>.2d, v<jc_0_s_5>.2d
    add v<jc_0_b_out1>.2d, v<jc_0_b_t>.2d, v<jc_0_b_pre1>.2d
    add v<jc_0_s_out1>.2d, v<jc_0_s_t>.2d, v<jc_0_s_pre1>.2d
    str q<jc_0_0_main>, [x8, #0] // @slothy:writes=[jc_0]
    addp v<jc_0_1_hor>.2d, v<jc_0_a_out1>.2d, v<jc_0_b_out1>.2d
    ldp x<jc_d0>, x<jc_d1>, [x8, #0] // @slothy:reads=[jc_0]
    sub v<jc_0_1_mix>.2d, v<jc_0_s_out1>.2d, v<jc_0_1_hor>.2d
    add x5, x<jc_d0>, x5, asr #58
    orr x7, x6, x5, lsl #20
    ext v<jc_0_1_hi>.16b, v<jc_0_a_out1>.16b, v<jc_0_b_out1>.16b, #8
    ext v<jc_0_1_lo>.16b, v28.16b, v<jc_0_a_out1>.16b, #8
    addp v<jc_0_1_main>.2d, v<jc_0_1_lo>.2d, v<jc_0_1_hi>.2d
    ext v<jc_0_1_prev>.16b, v29.16b, v<jc_0_1_mix>.16b, #8
    ubfx x6, x5, #44, #14
    ssra v<jc_0_1_main>.2d, v<jc_0_1_prev>.2d, #29
    shl v<jc_0_1_lower>.2d, v<jc_0_1_mix>.2d, #35
    add x5, x<jc_d1>, x5, asr #58
    orr x6, x6, x5, lsl #14
    usra v<jc_0_1_main>.2d, v<jc_0_1_lower>.2d, #6
    stp x7, x6, [x0, #128]
    str q<jc_0_1_main>, [x8, #160]
    ldp q<jc_2_a_1>, q<jc_2_b_1>, [x1, #320]
    ldr q<jc_2_s_2>, [x2, #576]
    ldr q<jc_2_s_0>, [x1, #576]
    ldr q<jc_2_s_4>, [x3, #576]
    ldr q<jc_2_s_5>, [x3, #720]
    ldr q<jc_2_s_1>, [x1, #720]
    ldp q<jc_2_a_3>, q<jc_2_b_3>, [x2, #320]
    ldr q<jc_2_s_3>, [x2, #720]
    ldp q<jc_2_a_4>, q<jc_2_b_4>, [x3, #32]
    ldp q<jc_2_a_5>, q<jc_2_b_5>, [x3, #320]
    ldp q<jc_2_a_2>, q<jc_2_b_2>, [x2, #32]
    add v<jc_2_b_t>.2d, v<jc_2_b_1>.2d, v<jc_2_b_2>.2d
    ldp q<jc_2_a_0>, q<jc_2_b_0>, [x1, #32]
    sub v<jc_2_a_pre0>.2d, v<jc_2_a_0>.2d, v<jc_2_a_4>.2d
    sub v<jc_2_s_pre0>.2d, v<jc_2_s_0>.2d, v<jc_2_s_4>.2d
    sub v<jc_2_b_pre0>.2d, v<jc_2_b_0>.2d, v<jc_2_b_4>.2d
    sub v<jc_2_b_pre1>.2d, v<jc_2_b_3>.2d, v<jc_2_b_5>.2d
    add v<jc_2_a_t>.2d, v<jc_2_a_1>.2d, v<jc_2_a_2>.2d
    sub v<jc_2_s_pre1>.2d, v<jc_2_s_3>.2d, v<jc_2_s_5>.2d
    add v<jc_2_b_out1>.2d, v<jc_2_b_t>.2d, v<jc_2_b_pre1>.2d
    sub v<jc_2_a_pre1>.2d, v<jc_2_a_3>.2d, v<jc_2_a_5>.2d
    add v<jc_2_s_t>.2d, v<jc_2_s_1>.2d, v<jc_2_s_2>.2d
    add v<jc_2_a_out1>.2d, v<jc_2_a_t>.2d, v<jc_2_a_pre1>.2d
    add v<jc_2_s_out0>.2d, v<jc_2_s_t>.2d, v<jc_2_s_pre0>.2d
    add v<jc_2_a_out0>.2d, v<jc_2_a_t>.2d, v<jc_2_a_pre0>.2d
    add v<jc_2_b_out0>.2d, v<jc_2_b_t>.2d, v<jc_2_b_pre0>.2d
    add v<jc_2_s_out1>.2d, v<jc_2_s_t>.2d, v<jc_2_s_pre1>.2d
    ext v<jc_2_0_lo>.16b, v<jc_0_b_out0>.16b, v<jc_2_a_out0>.16b, #8
    ext v<jc_2_0_hi>.16b, v<jc_2_a_out0>.16b, v<jc_2_b_out0>.16b, #8
    addp v<jc_2_0_hor>.2d, v<jc_2_a_out0>.2d, v<jc_2_b_out0>.2d
    ext v<jc_2_1_hi>.16b, v<jc_2_a_out1>.16b, v<jc_2_b_out1>.16b, #8
    ext v<jc_2_1_lo>.16b, v<jc_0_b_out1>.16b, v<jc_2_a_out1>.16b, #8
    addp v<jc_2_1_hor>.2d, v<jc_2_a_out1>.2d, v<jc_2_b_out1>.2d
    addp v<jc_2_0_main>.2d, v<jc_2_0_lo>.2d, v<jc_2_0_hi>.2d
    sub v<jc_2_0_mix>.2d, v<jc_2_s_out0>.2d, v<jc_2_0_hor>.2d
    addp v<jc_2_1_main>.2d, v<jc_2_1_lo>.2d, v<jc_2_1_hi>.2d
    sub v<jc_2_1_mix>.2d, v<jc_2_s_out1>.2d, v<jc_2_1_hor>.2d
    ext v<jc_2_1_prev>.16b, v<jc_0_1_mix>.16b, v<jc_2_1_mix>.16b, #8
    shl v<jc_2_0_lower>.2d, v<jc_2_0_mix>.2d, #35
    ext v<jc_2_0_prev>.16b, v<jc_0_0_mix>.16b, v<jc_2_0_mix>.16b, #8
    shl v<jc_2_1_lower>.2d, v<jc_2_1_mix>.2d, #35
    ssra v<jc_2_0_main>.2d, v<jc_2_0_prev>.2d, #29
    ssra v<jc_2_1_main>.2d, v<jc_2_1_prev>.2d, #29
    usra v<jc_2_1_main>.2d, v<jc_2_1_lower>.2d, #6
    usra v<jc_2_0_main>.2d, v<jc_2_0_lower>.2d, #6
    str q<jc_2_1_main>, [x8, #176]
    str q<jc_2_0_main>, [x8, #16] // @slothy:writes=[jc_2]
    ldr q<jc_4_s_0>, [x1, #592]
    ldr q<jc_4_s_4>, [x3, #592]
    ldr q<jc_4_s_1>, [x1, #736]
    ldr q<jc_4_s_2>, [x2, #592]
    ldp q<jc_4_a_4>, q<jc_4_b_4>, [x3, #64]
    ldp q<jc_4_a_2>, q<jc_4_b_2>, [x2, #64]
    ldp q<jc_4_a_0>, q<jc_4_b_0>, [x1, #64]
    ldp q<jc_4_a_1>, q<jc_4_b_1>, [x1, #352]
    add v<jc_4_a_t>.2d, v<jc_4_a_1>.2d, v<jc_4_a_2>.2d
    sub v<jc_4_s_pre0>.2d, v<jc_4_s_0>.2d, v<jc_4_s_4>.2d
    add v<jc_4_s_t>.2d, v<jc_4_s_1>.2d, v<jc_4_s_2>.2d
    add v<jc_4_b_t>.2d, v<jc_4_b_1>.2d, v<jc_4_b_2>.2d
    sub v<jc_4_a_pre0>.2d, v<jc_4_a_0>.2d, v<jc_4_a_4>.2d
    sub v<jc_4_b_pre0>.2d, v<jc_4_b_0>.2d, v<jc_4_b_4>.2d
    ldp x<jc_d2>, x<jc_d3>, [x8, #16] // @slothy:reads=[jc_2]
    ubfx x6, x5, #50, #8
    add v<jc_4_a_out0>.2d, v<jc_4_a_t>.2d, v<jc_4_a_pre0>.2d
    add x5, x<jc_d2>, x5, asr #58
    add v<jc_4_s_out0>.2d, v<jc_4_s_t>.2d, v<jc_4_s_pre0>.2d
    add v30.2d, v<jc_4_b_t>.2d, v<jc_4_b_pre0>.2d
    ext v<jc_4_0_hi>.16b, v<jc_4_a_out0>.16b, v30.16b, #8
    ext v<jc_4_0_lo>.16b, v<jc_2_b_out0>.16b, v<jc_4_a_out0>.16b, #8
    addp v<jc_4_0_hor>.2d, v<jc_4_a_out0>.2d, v30.2d
    addp v<jc_4_0_main>.2d, v<jc_4_0_lo>.2d, v<jc_4_0_hi>.2d
    orr x7, x6, x5, lsl #8
    sub v31.2d, v<jc_4_s_out0>.2d, v<jc_4_0_hor>.2d
    ubfx x6, x5, #56, #2
    ldp q<jc_4_a_5>, q<jc_4_b_5>, [x3, #352]
    shl v<jc_4_0_lower>.2d, v31.2d, #35
    ldr q<jc_4_s_3>, [x2, #736]
    ext v<jc_4_0_prev>.16b, v<jc_2_0_mix>.16b, v31.16b, #8
    ldr q<jc_4_s_5>, [x3, #736]
    ldp q<jc_4_a_3>, q<jc_4_b_3>, [x2, #352]
    sub v<jc_4_a_pre1>.2d, v<jc_4_a_3>.2d, v<jc_4_a_5>.2d
    ssra v<jc_4_0_main>.2d, v<jc_4_0_prev>.2d, #29
    usra v<jc_4_0_main>.2d, v<jc_4_0_lower>.2d, #6
    sub v<jc_4_b_pre1>.2d, v<jc_4_b_3>.2d, v<jc_4_b_5>.2d
    add v<jc_4_a_out1>.2d, v<jc_4_a_t>.2d, v<jc_4_a_pre1>.2d
    add x5, x<jc_d3>, x5, asr #58
    add v28.2d, v<jc_4_b_t>.2d, v<jc_4_b_pre1>.2d
    sub v<jc_4_s_pre1>.2d, v<jc_4_s_3>.2d, v<jc_4_s_5>.2d
    ext v<jc_4_1_hi>.16b, v<jc_4_a_out1>.16b, v28.16b, #8
    add v<jc_4_s_out1>.2d, v<jc_4_s_t>.2d, v<jc_4_s_pre1>.2d
    ext v<jc_4_1_lo>.16b, v<jc_2_b_out1>.16b, v<jc_4_a_out1>.16b, #8
    addp v<jc_4_1_hor>.2d, v<jc_4_a_out1>.2d, v28.2d
    str q<jc_4_0_main>, [x8, #32] // @slothy:writes=[jc_4]
    bfi x6, x5, #2, #58
    addp v<jc_4_1_main>.2d, v<jc_4_1_lo>.2d, v<jc_4_1_hi>.2d
    ldp x<jc_d4>, x<jc_d5>, [x8, #32] // @slothy:reads=[jc_4]
    sub v29.2d, v<jc_4_s_out1>.2d, v<jc_4_1_hor>.2d
    shl v<jc_4_1_lower>.2d, v29.2d, #35
    add x5, x<jc_d4>, x5, asr #58
    ext v<jc_4_1_prev>.16b, v<jc_2_1_mix>.16b, v29.16b, #8
    ssra v<jc_4_1_main>.2d, v<jc_4_1_prev>.2d, #29
    orr x6, x6, x5, lsl #60
    stp x7, x6, [x0, #144]
    ubfx x6, x5, #4, #54
    add x5, x<jc_d5>, x5, asr #58
    usra v<jc_4_1_main>.2d, v<jc_4_1_lower>.2d, #6
    str q<jc_4_1_main>, [x8, #192]
    orr x7, x6, x5, lsl #54
    ubfx x6, x5, #10, #48
slothy_zone3_end:
slothy_zone4_begin:
    ldp q<jc_6_a_4>, q<jc_6_b_4>, [x3, #96]
    ldp q<jc_6_a_3>, q<jc_6_b_3>, [x2, #384]
    ldp q<jc_6_a_5>, q<jc_6_b_5>, [x3, #384]
    sub v<jc_6_a_pre1>.2d, v<jc_6_a_3>.2d, v<jc_6_a_5>.2d
    ldr q<jc_6_s_4>, [x3, #608]
    ldr q<jc_6_s_0>, [x1, #608]
    ldr q<jc_6_s_1>, [x1, #752]
    ldr q<jc_6_s_2>, [x2, #608]
    ldp q<jc_6_a_1>, q<jc_6_b_1>, [x1, #384]
    ldp q<jc_6_a_0>, q<jc_6_b_0>, [x1, #96]
    ldp q<jc_6_a_2>, q<jc_6_b_2>, [x2, #96]
    sub v<jc_6_s_pre0>.2d, v<jc_6_s_0>.2d, v<jc_6_s_4>.2d
    sub v<jc_6_b_pre0>.2d, v<jc_6_b_0>.2d, v<jc_6_b_4>.2d
    sub v<jc_6_a_pre0>.2d, v<jc_6_a_0>.2d, v<jc_6_a_4>.2d
    add v<jc_6_s_t>.2d, v<jc_6_s_1>.2d, v<jc_6_s_2>.2d
    add v<jc_6_a_t>.2d, v<jc_6_a_1>.2d, v<jc_6_a_2>.2d
    sub v<jc_6_b_pre1>.2d, v<jc_6_b_3>.2d, v<jc_6_b_5>.2d
    add v<jc_6_a_out0>.2d, v<jc_6_a_t>.2d, v<jc_6_a_pre0>.2d
    add v<jc_6_b_t>.2d, v<jc_6_b_1>.2d, v<jc_6_b_2>.2d
    add v<jc_6_b_out0>.2d, v<jc_6_b_t>.2d, v<jc_6_b_pre0>.2d
    add v<jc_6_s_out0>.2d, v<jc_6_s_t>.2d, v<jc_6_s_pre0>.2d
    ext v<jc_6_0_lo>.16b, v30.16b, v<jc_6_a_out0>.16b, #8
    addp v<jc_6_0_hor>.2d, v<jc_6_a_out0>.2d, v<jc_6_b_out0>.2d
    ext v<jc_6_0_hi>.16b, v<jc_6_a_out0>.16b, v<jc_6_b_out0>.16b, #8
    add v<jc_6_a_out1>.2d, v<jc_6_a_t>.2d, v<jc_6_a_pre1>.2d
    addp v<jc_6_0_main>.2d, v<jc_6_0_lo>.2d, v<jc_6_0_hi>.2d
    sub v<jc_6_0_mix>.2d, v<jc_6_s_out0>.2d, v<jc_6_0_hor>.2d
    add v<jc_6_b_out1>.2d, v<jc_6_b_t>.2d, v<jc_6_b_pre1>.2d
    ext v<jc_6_0_prev>.16b, v31.16b, v<jc_6_0_mix>.16b, #8
    ldr q<jc_6_s_5>, [x3, #752]
    shl v<jc_6_0_lower>.2d, v<jc_6_0_mix>.2d, #35
    ldr q<jc_6_s_3>, [x2, #752]
    sub v<jc_6_s_pre1>.2d, v<jc_6_s_3>.2d, v<jc_6_s_5>.2d
    add v<jc_6_s_out1>.2d, v<jc_6_s_t>.2d, v<jc_6_s_pre1>.2d
    addp v<jc_6_1_hor>.2d, v<jc_6_a_out1>.2d, v<jc_6_b_out1>.2d
    ssra v<jc_6_0_main>.2d, v<jc_6_0_prev>.2d, #29
    sub v<jc_6_1_mix>.2d, v<jc_6_s_out1>.2d, v<jc_6_1_hor>.2d
    usra v<jc_6_0_main>.2d, v<jc_6_0_lower>.2d, #6
    ext v<jc_6_1_hi>.16b, v<jc_6_a_out1>.16b, v<jc_6_b_out1>.16b, #8
    ext v<jc_6_1_lo>.16b, v28.16b, v<jc_6_a_out1>.16b, #8
    addp v<jc_6_1_main>.2d, v<jc_6_1_lo>.2d, v<jc_6_1_hi>.2d
    str q<jc_6_0_main>, [x8, #48] // @slothy:writes=[jc_6]
    ext v<jc_6_1_prev>.16b, v29.16b, v<jc_6_1_mix>.16b, #8
    ldp x<jc_d6>, x<jc_d7>, [x8, #48] // @slothy:reads=[jc_6]
    ssra v<jc_6_1_main>.2d, v<jc_6_1_prev>.2d, #29
    shl v<jc_6_1_lower>.2d, v<jc_6_1_mix>.2d, #35
    add x5, x<jc_d6>, x5, asr #58
    orr x6, x6, x5, lsl #48
    usra v<jc_6_1_main>.2d, v<jc_6_1_lower>.2d, #6
    stp x7, x6, [x0, #160]
    str q<jc_6_1_main>, [x8, #208]
    ldr q<jc_8_s_1>, [x1, #768]
    ldr q<jc_8_s_2>, [x2, #624]
    ldr q<jc_8_s_0>, [x1, #624]
    ldp q<jc_8_a_4>, q<jc_8_b_4>, [x3, #128]
    ldp q<jc_8_a_2>, q<jc_8_b_2>, [x2, #128]
    ldp q<jc_8_a_1>, q<jc_8_b_1>, [x1, #416]
    add v<jc_8_b_t>.2d, v<jc_8_b_1>.2d, v<jc_8_b_2>.2d
    ldr q<jc_8_s_4>, [x3, #624]
    ldp q<jc_8_a_0>, q<jc_8_b_0>, [x1, #128]
    sub v<jc_8_a_pre0>.2d, v<jc_8_a_0>.2d, v<jc_8_a_4>.2d
    sub v<jc_8_s_pre0>.2d, v<jc_8_s_0>.2d, v<jc_8_s_4>.2d
    sub v<jc_8_b_pre0>.2d, v<jc_8_b_0>.2d, v<jc_8_b_4>.2d
    add v<jc_8_a_t>.2d, v<jc_8_a_1>.2d, v<jc_8_a_2>.2d
    add v<jc_8_s_t>.2d, v<jc_8_s_1>.2d, v<jc_8_s_2>.2d
    add v<jc_8_s_out0>.2d, v<jc_8_s_t>.2d, v<jc_8_s_pre0>.2d
    add v<jc_8_a_out0>.2d, v<jc_8_a_t>.2d, v<jc_8_a_pre0>.2d
    add v<jc_8_b_out0>.2d, v<jc_8_b_t>.2d, v<jc_8_b_pre0>.2d
    ldp q<jc_8_a_3>, q<jc_8_b_3>, [x2, #416]
    ext v<jc_8_0_lo>.16b, v<jc_6_b_out0>.16b, v<jc_8_a_out0>.16b, #8
    ext v<jc_8_0_hi>.16b, v<jc_8_a_out0>.16b, v<jc_8_b_out0>.16b, #8
    addp v<jc_8_0_hor>.2d, v<jc_8_a_out0>.2d, v<jc_8_b_out0>.2d
    ldp q<jc_8_a_5>, q<jc_8_b_5>, [x3, #416]
    sub v<jc_8_b_pre1>.2d, v<jc_8_b_3>.2d, v<jc_8_b_5>.2d
    sub v<jc_8_a_pre1>.2d, v<jc_8_a_3>.2d, v<jc_8_a_5>.2d
    add v<jc_8_b_out1>.2d, v<jc_8_b_t>.2d, v<jc_8_b_pre1>.2d
    add v<jc_8_a_out1>.2d, v<jc_8_a_t>.2d, v<jc_8_a_pre1>.2d
    addp v<jc_8_0_main>.2d, v<jc_8_0_lo>.2d, v<jc_8_0_hi>.2d
    sub v<jc_8_0_mix>.2d, v<jc_8_s_out0>.2d, v<jc_8_0_hor>.2d
    ubfx x6, x5, #16, #42
    ldr q<jc_8_s_5>, [x3, #768]
    shl v<jc_8_0_lower>.2d, v<jc_8_0_mix>.2d, #35
    add x5, x<jc_d7>, x5, asr #58
    ext v<jc_8_0_prev>.16b, v<jc_6_0_mix>.16b, v<jc_8_0_mix>.16b, #8
    addp v<jc_8_1_hor>.2d, v<jc_8_a_out1>.2d, v<jc_8_b_out1>.2d
    ldr q<jc_8_s_3>, [x2, #768]
    sub v<jc_8_s_pre1>.2d, v<jc_8_s_3>.2d, v<jc_8_s_5>.2d
    add v<jc_8_s_out1>.2d, v<jc_8_s_t>.2d, v<jc_8_s_pre1>.2d
    sub v<jc_8_1_mix>.2d, v<jc_8_s_out1>.2d, v<jc_8_1_hor>.2d
    ssra v<jc_8_0_main>.2d, v<jc_8_0_prev>.2d, #29
    usra v<jc_8_0_main>.2d, v<jc_8_0_lower>.2d, #6
    ext v<jc_8_1_hi>.16b, v<jc_8_a_out1>.16b, v<jc_8_b_out1>.16b, #8
    ext v<jc_8_1_lo>.16b, v<jc_6_b_out1>.16b, v<jc_8_a_out1>.16b, #8
    orr x7, x6, x5, lsl #42
    ext v<jc_8_1_prev>.16b, v<jc_6_1_mix>.16b, v<jc_8_1_mix>.16b, #8
    ubfx x6, x5, #22, #36
    str q<jc_8_0_main>, [x8, #64] // @slothy:writes=[jc_8]
    addp v<jc_8_1_main>.2d, v<jc_8_1_lo>.2d, v<jc_8_1_hi>.2d
    ldp x<jc_d8>, x<jc_d9>, [x8, #64] // @slothy:reads=[jc_8]
    shl v<jc_8_1_lower>.2d, v<jc_8_1_mix>.2d, #35
    ssra v<jc_8_1_main>.2d, v<jc_8_1_prev>.2d, #29
    add x5, x<jc_d8>, x5, asr #58
    usra v<jc_8_1_main>.2d, v<jc_8_1_lower>.2d, #6
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #176]
    str q<jc_8_1_main>, [x8, #224]
    ldr q<jc_10_s_1>, [x1, #784]
    ldr q<jc_10_s_4>, [x3, #640]
    ldr q<jc_10_s_2>, [x2, #640]
    ldp q<jc_10_a_2>, q<jc_10_b_2>, [x2, #160]
    ldp q<jc_10_a_0>, q<jc_10_b_0>, [x1, #160]
    ldp q<jc_10_a_4>, q<jc_10_b_4>, [x3, #160]
    ldr q<jc_10_s_0>, [x1, #640]
    sub v<jc_10_a_pre0>.2d, v<jc_10_a_0>.2d, v<jc_10_a_4>.2d
    ldp q<jc_10_a_1>, q<jc_10_b_1>, [x1, #448]
    add v<jc_10_a_t>.2d, v<jc_10_a_1>.2d, v<jc_10_a_2>.2d
    sub v<jc_10_b_pre0>.2d, v<jc_10_b_0>.2d, v<jc_10_b_4>.2d
    add v<jc_10_s_t>.2d, v<jc_10_s_1>.2d, v<jc_10_s_2>.2d
    add v<jc_10_b_t>.2d, v<jc_10_b_1>.2d, v<jc_10_b_2>.2d
    sub v<jc_10_s_pre0>.2d, v<jc_10_s_0>.2d, v<jc_10_s_4>.2d
    add v<jc_10_a_out0>.2d, v<jc_10_a_t>.2d, v<jc_10_a_pre0>.2d
    add v<jc_10_s_out0>.2d, v<jc_10_s_t>.2d, v<jc_10_s_pre0>.2d
    add v30.2d, v<jc_10_b_t>.2d, v<jc_10_b_pre0>.2d
    addp v<jc_10_0_hor>.2d, v<jc_10_a_out0>.2d, v30.2d
    ext v<jc_10_0_lo>.16b, v<jc_8_b_out0>.16b, v<jc_10_a_out0>.16b, #8
    sub v31.2d, v<jc_10_s_out0>.2d, v<jc_10_0_hor>.2d
    ext v<jc_10_0_hi>.16b, v<jc_10_a_out0>.16b, v30.16b, #8
    ubfx x6, x5, #28, #30
    addp v<jc_10_0_main>.2d, v<jc_10_0_lo>.2d, v<jc_10_0_hi>.2d
    shl v<jc_10_0_lower>.2d, v31.2d, #35
    add x5, x<jc_d9>, x5, asr #58
    ext v<jc_10_0_prev>.16b, v<jc_8_0_mix>.16b, v31.16b, #8
    ssra v<jc_10_0_main>.2d, v<jc_10_0_prev>.2d, #29
    ldp q<jc_10_a_3>, q<jc_10_b_3>, [x2, #448]
    ldr q<jc_10_s_5>, [x3, #784]
    ldp q<jc_10_a_5>, q<jc_10_b_5>, [x3, #448]
    sub v<jc_10_b_pre1>.2d, v<jc_10_b_3>.2d, v<jc_10_b_5>.2d
    ldr q<jc_10_s_3>, [x2, #784]
    add v28.2d, v<jc_10_b_t>.2d, v<jc_10_b_pre1>.2d
    usra v<jc_10_0_main>.2d, v<jc_10_0_lower>.2d, #6
    sub v<jc_10_a_pre1>.2d, v<jc_10_a_3>.2d, v<jc_10_a_5>.2d
    add v<jc_10_a_out1>.2d, v<jc_10_a_t>.2d, v<jc_10_a_pre1>.2d
    orr x7, x6, x5, lsl #30
    sub v<jc_10_s_pre1>.2d, v<jc_10_s_3>.2d, v<jc_10_s_5>.2d
    add v<jc_10_s_out1>.2d, v<jc_10_s_t>.2d, v<jc_10_s_pre1>.2d
    str q<jc_10_0_main>, [x8, #80] // @slothy:writes=[jc_10]
    ext v<jc_10_1_lo>.16b, v<jc_8_b_out1>.16b, v<jc_10_a_out1>.16b, #8
    addp v<jc_10_1_hor>.2d, v<jc_10_a_out1>.2d, v28.2d
    ubfx x6, x5, #34, #24
    ldp x<jc_d10>, x<jc_d11>, [x8, #80] // @slothy:reads=[jc_10]
    sub v29.2d, v<jc_10_s_out1>.2d, v<jc_10_1_hor>.2d
    ext v<jc_10_1_hi>.16b, v<jc_10_a_out1>.16b, v28.16b, #8
    addp v<jc_10_1_main>.2d, v<jc_10_1_lo>.2d, v<jc_10_1_hi>.2d
    shl v<jc_10_1_lower>.2d, v29.2d, #35
    ext v<jc_10_1_prev>.16b, v<jc_8_1_mix>.16b, v29.16b, #8
    add x5, x<jc_d10>, x5, asr #58
    ssra v<jc_10_1_main>.2d, v<jc_10_1_prev>.2d, #29
    orr x6, x6, x5, lsl #24
    usra v<jc_10_1_main>.2d, v<jc_10_1_lower>.2d, #6
    stp x7, x6, [x0, #192]
    str q<jc_10_1_main>, [x8, #240]
    ubfx x6, x5, #40, #18
    add x5, x<jc_d11>, x5, asr #58
    orr x7, x6, x5, lsl #18
    ubfx x6, x5, #46, #12
slothy_zone4_end:
slothy_zone5_begin:
    ldr q<jc_12_s_4>, [x3, #656]
    ldr q<jc_12_s_0>, [x1, #656]
    ldr q<jc_12_s_1>, [x1, #800]
    ldr q<jc_12_s_2>, [x2, #656]
    ldp q<jc_12_a_4>, q<jc_12_b_4>, [x3, #192]
    ldp q<jc_12_a_1>, q<jc_12_b_1>, [x1, #480]
    ldp q<jc_12_a_0>, q<jc_12_b_0>, [x1, #192]
    ldp q<jc_12_a_2>, q<jc_12_b_2>, [x2, #192]
    sub v<jc_12_s_pre0>.2d, v<jc_12_s_0>.2d, v<jc_12_s_4>.2d
    sub v<jc_12_b_pre0>.2d, v<jc_12_b_0>.2d, v<jc_12_b_4>.2d
    sub v<jc_12_a_pre0>.2d, v<jc_12_a_0>.2d, v<jc_12_a_4>.2d
    add v<jc_12_s_t>.2d, v<jc_12_s_1>.2d, v<jc_12_s_2>.2d
    add v<jc_12_a_t>.2d, v<jc_12_a_1>.2d, v<jc_12_a_2>.2d
    add v<jc_12_a_out0>.2d, v<jc_12_a_t>.2d, v<jc_12_a_pre0>.2d
    add v<jc_12_b_t>.2d, v<jc_12_b_1>.2d, v<jc_12_b_2>.2d
    add v<jc_12_b_out0>.2d, v<jc_12_b_t>.2d, v<jc_12_b_pre0>.2d
    add v<jc_12_s_out0>.2d, v<jc_12_s_t>.2d, v<jc_12_s_pre0>.2d
    addp v<jc_12_0_hor>.2d, v<jc_12_a_out0>.2d, v<jc_12_b_out0>.2d
    ldp q<jc_12_a_3>, q<jc_12_b_3>, [x2, #480]
    ext v<jc_12_0_lo>.16b, v30.16b, v<jc_12_a_out0>.16b, #8
    ext v<jc_12_0_hi>.16b, v<jc_12_a_out0>.16b, v<jc_12_b_out0>.16b, #8
    ldp q<jc_12_a_5>, q<jc_12_b_5>, [x3, #480]
    sub v<jc_12_a_pre1>.2d, v<jc_12_a_3>.2d, v<jc_12_a_5>.2d
    sub v<jc_12_b_pre1>.2d, v<jc_12_b_3>.2d, v<jc_12_b_5>.2d
    add v<jc_12_a_out1>.2d, v<jc_12_a_t>.2d, v<jc_12_a_pre1>.2d
    addp v<jc_12_0_main>.2d, v<jc_12_0_lo>.2d, v<jc_12_0_hi>.2d
    sub v<jc_12_0_mix>.2d, v<jc_12_s_out0>.2d, v<jc_12_0_hor>.2d
    add v<jc_12_b_out1>.2d, v<jc_12_b_t>.2d, v<jc_12_b_pre1>.2d
    ext v<jc_12_0_prev>.16b, v31.16b, v<jc_12_0_mix>.16b, #8
    ldr q<jc_12_s_5>, [x3, #800]
    shl v<jc_12_0_lower>.2d, v<jc_12_0_mix>.2d, #35
    addp v<jc_12_1_hor>.2d, v<jc_12_a_out1>.2d, v<jc_12_b_out1>.2d
    ldr q<jc_12_s_3>, [x2, #800]
    sub v<jc_12_s_pre1>.2d, v<jc_12_s_3>.2d, v<jc_12_s_5>.2d
    add v<jc_12_s_out1>.2d, v<jc_12_s_t>.2d, v<jc_12_s_pre1>.2d
    ssra v<jc_12_0_main>.2d, v<jc_12_0_prev>.2d, #29
    ext v<jc_12_1_lo>.16b, v28.16b, v<jc_12_a_out1>.16b, #8
    usra v<jc_12_0_main>.2d, v<jc_12_0_lower>.2d, #6
    sub v<jc_12_1_mix>.2d, v<jc_12_s_out1>.2d, v<jc_12_1_hor>.2d
    ext v<jc_12_1_hi>.16b, v<jc_12_a_out1>.16b, v<jc_12_b_out1>.16b, #8
    ext v<jc_12_1_prev>.16b, v29.16b, v<jc_12_1_mix>.16b, #8
    str q<jc_12_0_main>, [x8, #96] // @slothy:writes=[jc_12]
    addp v<jc_12_1_main>.2d, v<jc_12_1_lo>.2d, v<jc_12_1_hi>.2d
    ldp x<jc_d12>, x<jc_d13>, [x8, #96] // @slothy:reads=[jc_12]
    ssra v<jc_12_1_main>.2d, v<jc_12_1_prev>.2d, #29
    shl v<jc_12_1_lower>.2d, v<jc_12_1_mix>.2d, #35
    add x5, x<jc_d12>, x5, asr #58
    orr x6, x6, x5, lsl #12
    usra v<jc_12_1_main>.2d, v<jc_12_1_lower>.2d, #6
    stp x7, x6, [x0, #208]
    str q<jc_12_1_main>, [x8, #256]
    ldr q<jc_14_s_2>, [x2, #672]
    ldr q<jc_14_s_1>, [x1, #816]
    ldr q<jc_14_s_0>, [x1, #672]
    ldp q<jc_14_a_4>, q<jc_14_b_4>, [x3, #224]
    ldr q<jc_14_s_4>, [x3, #672]
    ldp q<jc_14_a_0>, q<jc_14_b_0>, [x1, #224]
    ldp q<jc_14_a_2>, q<jc_14_b_2>, [x2, #224]
    add v<jc_14_s_t>.2d, v<jc_14_s_1>.2d, v<jc_14_s_2>.2d
    sub v<jc_14_b_pre0>.2d, v<jc_14_b_0>.2d, v<jc_14_b_4>.2d
    ldp q<jc_14_a_1>, q<jc_14_b_1>, [x1, #512]
    add v<jc_14_b_t>.2d, v<jc_14_b_1>.2d, v<jc_14_b_2>.2d
    add v<jc_14_a_t>.2d, v<jc_14_a_1>.2d, v<jc_14_a_2>.2d
    ldr q<jc_14_s_3>, [x2, #816]
    sub v<jc_14_a_pre0>.2d, v<jc_14_a_0>.2d, v<jc_14_a_4>.2d
    sub v<jc_14_s_pre0>.2d, v<jc_14_s_0>.2d, v<jc_14_s_4>.2d
    add v<jc_14_a_out0>.2d, v<jc_14_a_t>.2d, v<jc_14_a_pre0>.2d
    add v<jc_14_s_out0>.2d, v<jc_14_s_t>.2d, v<jc_14_s_pre0>.2d
    add v<jc_14_b_out0>.2d, v<jc_14_b_t>.2d, v<jc_14_b_pre0>.2d
    ext v<jc_14_0_hi>.16b, v<jc_14_a_out0>.16b, v<jc_14_b_out0>.16b, #8
    ext v<jc_14_0_lo>.16b, v<jc_12_b_out0>.16b, v<jc_14_a_out0>.16b, #8
    addp v<jc_14_0_hor>.2d, v<jc_14_a_out0>.2d, v<jc_14_b_out0>.2d
    addp v<jc_14_0_main>.2d, v<jc_14_0_lo>.2d, v<jc_14_0_hi>.2d
    sub v<jc_14_0_mix>.2d, v<jc_14_s_out0>.2d, v<jc_14_0_hor>.2d
    ext v<jc_14_0_prev>.16b, v<jc_12_0_mix>.16b, v<jc_14_0_mix>.16b, #8
    shl v<jc_14_0_lower>.2d, v<jc_14_0_mix>.2d, #35
    ubfx x6, x5, #52, #6
    ldr q<jc_14_s_5>, [x3, #816]
    sub v<jc_14_s_pre1>.2d, v<jc_14_s_3>.2d, v<jc_14_s_5>.2d
    ssra v<jc_14_0_main>.2d, v<jc_14_0_prev>.2d, #29
    ldp q<jc_14_a_5>, q<jc_14_b_5>, [x3, #512]
    ldp q<jc_14_a_3>, q<jc_14_b_3>, [x2, #512]
    sub v<jc_14_a_pre1>.2d, v<jc_14_a_3>.2d, v<jc_14_a_5>.2d
    sub v<jc_14_b_pre1>.2d, v<jc_14_b_3>.2d, v<jc_14_b_5>.2d
    add v<jc_14_b_out1>.2d, v<jc_14_b_t>.2d, v<jc_14_b_pre1>.2d
    add v<jc_14_a_out1>.2d, v<jc_14_a_t>.2d, v<jc_14_a_pre1>.2d
    usra v<jc_14_0_main>.2d, v<jc_14_0_lower>.2d, #6
    add x5, x<jc_d13>, x5, asr #58
    addp v<jc_14_1_hor>.2d, v<jc_14_a_out1>.2d, v<jc_14_b_out1>.2d
    add v<jc_14_s_out1>.2d, v<jc_14_s_t>.2d, v<jc_14_s_pre1>.2d
    str q<jc_14_0_main>, [x8, #112] // @slothy:writes=[jc_14]
    orr x7, x6, x5, lsl #6
    ext v<jc_14_1_hi>.16b, v<jc_14_a_out1>.16b, v<jc_14_b_out1>.16b, #8
    ext v<jc_14_1_lo>.16b, v<jc_12_b_out1>.16b, v<jc_14_a_out1>.16b, #8
    sub v<jc_14_1_mix>.2d, v<jc_14_s_out1>.2d, v<jc_14_1_hor>.2d
    ldp x<jc_d14>, x<jc_d15>, [x8, #112] // @slothy:reads=[jc_14]
    ext v<jc_14_1_prev>.16b, v<jc_12_1_mix>.16b, v<jc_14_1_mix>.16b, #8
    add x5, x<jc_d14>, x5, asr #58
    addp v<jc_14_1_main>.2d, v<jc_14_1_lo>.2d, v<jc_14_1_hi>.2d
    and x6, x5, #0x3ffffffffffffff
    add x5, x<jc_d15>, x5, asr #58
    ssra v<jc_14_1_main>.2d, v<jc_14_1_prev>.2d, #29
    shl v<jc_14_1_lower>.2d, v<jc_14_1_mix>.2d, #35
    usra v<jc_14_1_main>.2d, v<jc_14_1_lower>.2d, #6
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #224]
    str q<jc_14_1_main>, [x8, #272]
    ldr q<jc_16_s_0>, [x1, #688]
    ldr q<jc_16_s_4>, [x3, #688]
    ldr q<jc_16_s_1>, [x1, #832]
    ldr q<jc_16_s_2>, [x2, #688]
    ldp q<jc_16_a_4>, q<jc_16_b_4>, [x3, #256]
    ldp q<jc_16_a_2>, q28, [x2, #256]
    ldp q<jc_16_a_0>, q<jc_16_b_0>, [x1, #256]
    ldr q<jc_16_a_1>, [x1, #544]
    sub v<jc_16_s_pre0>.2d, v<jc_16_s_0>.2d, v<jc_16_s_4>.2d
    add v<jc_16_a_t>.2d, v<jc_16_a_1>.2d, v<jc_16_a_2>.2d
    sub v<jc_16_b_pre0>.2d, v<jc_16_b_0>.2d, v<jc_16_b_4>.2d
    sub v<jc_16_a_pre0>.2d, v<jc_16_a_0>.2d, v<jc_16_a_4>.2d
    add v<jc_16_s_t>.2d, v<jc_16_s_1>.2d, v<jc_16_s_2>.2d
    add v<jc_16_a_out0>.2d, v<jc_16_a_t>.2d, v<jc_16_a_pre0>.2d
    add v30.2d, v28.2d, v<jc_16_b_pre0>.2d
    add v<jc_16_s_out0>.2d, v<jc_16_s_t>.2d, v<jc_16_s_pre0>.2d
    ext v<jc_16_0_lo>.16b, v<jc_14_b_out0>.16b, v<jc_16_a_out0>.16b, #8
    addp v<jc_16_0_hor>.2d, v<jc_16_a_out0>.2d, v30.2d
    ext v<jc_16_0_hi>.16b, v<jc_16_a_out0>.16b, v30.16b, #8
    addp v<jc_16_0_main>.2d, v<jc_16_0_lo>.2d, v<jc_16_0_hi>.2d
    sub v31.2d, v<jc_16_s_out0>.2d, v<jc_16_0_hor>.2d
    shl v<jc_16_0_lower>.2d, v31.2d, #35
    ext v<jc_16_0_prev>.16b, v<jc_14_0_mix>.16b, v31.16b, #8
    ldr q<jc_16_s_3>, [x2, #832]
    ssra v<jc_16_0_main>.2d, v<jc_16_0_prev>.2d, #29
    ldr q<jc_16_s_5>, [x3, #832]
    ldr q<jc_16_a_5>, [x3, #544]
    ldr q<jc_16_a_3>, [x2, #544]
    sub v<jc_16_a_pre1>.2d, v<jc_16_a_3>.2d, v<jc_16_a_5>.2d
    add v<jc_16_a_out1>.2d, v<jc_16_a_t>.2d, v<jc_16_a_pre1>.2d
    sub v<jc_16_s_pre1>.2d, v<jc_16_s_3>.2d, v<jc_16_s_5>.2d
    usra v<jc_16_0_main>.2d, v<jc_16_0_lower>.2d, #6
    addp v<jc_16_1_hor>.2d, v<jc_16_a_out1>.2d, v28.2d
    add v<jc_16_s_out1>.2d, v<jc_16_s_t>.2d, v<jc_16_s_pre1>.2d
    ubfx x6, x5, #6, #52
    sub v29.2d, v<jc_16_s_out1>.2d, v<jc_16_1_hor>.2d
    str q<jc_16_0_main>, [x8, #128] // @slothy:writes=[jc_16]
    ext v<jc_16_1_lo>.16b, v<jc_14_b_out1>.16b, v<jc_16_a_out1>.16b, #8
    ldp x<jc_d16>, x<jc_d17>, [x8, #128] // @slothy:reads=[jc_16]
    add x5, x<jc_d16>, x5, asr #58
    ext v<jc_16_1_hi>.16b, v<jc_16_a_out1>.16b, v28.16b, #8
    ext v<jc_16_1_prev>.16b, v<jc_14_1_mix>.16b, v29.16b, #8
    orr x7, x6, x5, lsl #52
    addp v<jc_16_1_main>.2d, v<jc_16_1_lo>.2d, v<jc_16_1_hi>.2d
    ubfx x6, x5, #12, #46
    add x5, x<jc_d17>, x5, asr #58
    ssra v<jc_16_1_main>.2d, v<jc_16_1_prev>.2d, #29
    shl v<jc_16_1_lower>.2d, v29.2d, #35
    orr x6, x6, x5, lsl #46
    usra v<jc_16_1_main>.2d, v<jc_16_1_lower>.2d, #6
    stp x7, x6, [x0, #240]
    str q<jc_16_1_main>, [x8, #288]
    ubfx x6, x5, #18, #40
slothy_zone5_end:
    add x1, sp, #1200
slothy_zone6_begin:
    umov x4, v31.d[1]
    ldp x<jc_last0>, x<jc_last1>, [x1, #0]
    umov x3, v30.d[1]
    add x<jc_bias>, x3, x4, asr #29
    add x<jc_first>, x<jc_last0>, x<jc_bias>
    add x5, x<jc_first>, x5, asr #58
    orr x7, x6, x5, lsl #40
    ubfx x6, x5, #24, #34
    add x5, x<jc_last1>, x5, asr #58
    orr x6, x6, x5, lsl #34
    stp x7, x6, [x0, #256]
    ldp x<jc_last2>, x<jc_last3>, [x1, #16]
    ubfx x6, x5, #30, #28
    add x5, x<jc_last2>, x5, asr #58
    orr x7, x6, x5, lsl #28
    ubfx x6, x5, #36, #22
    add x5, x<jc_last3>, x5, asr #58
    orr x6, x6, x5, lsl #22
    stp x7, x6, [x0, #272]
    ldp x<jc_last4>, x<jc_last5>, [x1, #32]
    ubfx x6, x5, #42, #16
    add x5, x<jc_last4>, x5, asr #58
    orr x7, x6, x5, lsl #16
    ubfx x6, x5, #48, #10
    add x5, x<jc_last5>, x5, asr #58
    orr x6, x6, x5, lsl #10
    stp x7, x6, [x0, #288]
    ubfx x6, x5, #54, #4
    ldp x<jc_last6>, x<jc_last7>, [x1, #48]
    add x5, x<jc_last6>, x5, asr #58
    bfi x6, x5, #4, #58
    ldp x<jc_last8>, x<jc_last9>, [x1, #64]
    add x5, x<jc_last7>, x5, asr #58
    orr x7, x6, x5, lsl #62
    ubfx x6, x5, #2, #56
    add x5, x<jc_last8>, x5, asr #58
    orr x6, x6, x5, lsl #56
    stp x7, x6, [x0, #304]
    ubfx x6, x5, #8, #50
    add x5, x<jc_last9>, x5, asr #58
    ldp x<jc_last10>, x<jc_last11>, [x1, #80]
    orr x7, x6, x5, lsl #50
    ubfx x6, x5, #14, #44
    add x5, x<jc_last10>, x5, asr #58
    orr x6, x6, x5, lsl #44
    stp x7, x6, [x0, #320]
    ubfx x6, x5, #20, #38
    add x5, x<jc_last11>, x5, asr #58
    ldp x<jc_last12>, x<jc_last13>, [x1, #96]
    orr x7, x6, x5, lsl #38
    ubfx x6, x5, #26, #32
    add x5, x<jc_last12>, x5, asr #58
    orr x6, x6, x5, lsl #32
    stp x7, x6, [x0, #336]
    ubfx x6, x5, #32, #26
    ldp x<jc_last14>, x<jc_last15>, [x1, #112]
    add x5, x<jc_last13>, x5, asr #58
    orr x7, x6, x5, lsl #26
    ubfx x6, x5, #38, #20
    add x5, x<jc_last14>, x5, asr #58
    orr x6, x6, x5, lsl #20
    stp x7, x6, [x0, #352]
    ubfx x6, x5, #44, #14
    add x5, x<jc_last15>, x5, asr #58
    ldp x<jc_last16>, x<jc_last17>, [x1, #128]
    orr x7, x6, x5, lsl #14
    ubfx x6, x5, #50, #8
    add x5, x<jc_last16>, x5, asr #58
    orr x6, x6, x5, lsl #8
    stp x7, x6, [x0, #368]
    ubfx x6, x5, #56, #2
    add x5, x<jc_last17>, x5, asr #58
    bfi x6, x5, #2, #58
slothy_zone6_end:
    mov v30.16b, v28.16b
    mov v31.16b, v29.16b
    add x1, sp, #2864
    add x2, sp, #3024
    // Fold columns 54 to 69.
slothy_zone7_begin:
    ldr q<fold_sum_54>, [x2, #0]
    ldp q<fold_even_54>, q<fold_odd_54>, [x1, #-256]
    ext v<joined_54>.16b, v30.16b, v<fold_odd_54>.16b, #8
    addp v<fold_hor_54>.2d, v<fold_even_54>.2d, v<fold_odd_54>.2d
    sub v<fold_mix_54>.2d, v<fold_sum_54>.2d, v<fold_hor_54>.2d
    add v<fold_main_54>.2d, v<fold_even_54>.2d, v<joined_54>.2d
    ext v<fold_previous_54>.16b, v31.16b, v<fold_mix_54>.16b, #8
    shl v<fold_tail_54>.2d, v<fold_mix_54>.2d, #35
    ssra v<fold_main_54>.2d, v<fold_previous_54>.2d, #29
    usra v<fold_main_54>.2d, v<fold_tail_54>.2d, #6
    str q<fold_main_54>, [x8, #0] // @slothy:writes=[pair_54]
    ldp x<fold_raw_54>, x<fold_raw_55>, [x8, #0] // @slothy:reads=[pair_54]
    add x5, x<fold_raw_54>, x5, asr #58
    orr x7, x6, x5, lsl #60
    ubfx x6, x5, #4, #54
    add x5, x<fold_raw_55>, x5, asr #58
    orr x6, x6, x5, lsl #54
    stp x7, x6, [x0, #384]
    ldp q<fold_even_56>, q<fold_odd_56>, [x1, #-224]
    ldr q<fold_sum_56>, [x2, #16]
    ext v<joined_56>.16b, v<fold_odd_54>.16b, v<fold_odd_56>.16b, #8
    addp v<fold_hor_56>.2d, v<fold_even_56>.2d, v<fold_odd_56>.2d
    add v<fold_main_56>.2d, v<fold_even_56>.2d, v<joined_56>.2d
    sub v<fold_mix_56>.2d, v<fold_sum_56>.2d, v<fold_hor_56>.2d
    shl v<fold_tail_56>.2d, v<fold_mix_56>.2d, #35
    ext v<fold_previous_56>.16b, v<fold_mix_54>.16b, v<fold_mix_56>.16b, #8
    ssra v<fold_main_56>.2d, v<fold_previous_56>.2d, #29
    usra v<fold_main_56>.2d, v<fold_tail_56>.2d, #6
    ubfx x6, x5, #10, #48
    umov x<fold_raw_56>, v<fold_main_56>.d[0]
    umov x<fold_raw_57>, v<fold_main_56>.d[1]
    add x5, x<fold_raw_56>, x5, asr #58
    orr x7, x6, x5, lsl #48
    ubfx x6, x5, #16, #42
    add x5, x<fold_raw_57>, x5, asr #58
    orr x6, x6, x5, lsl #42
    stp x7, x6, [x0, #400]
    ldr q<fold_sum_58>, [x2, #32]
    ldp q<fold_even_58>, q<fold_odd_58>, [x1, #-192]
    ext v<joined_58>.16b, v<fold_odd_56>.16b, v<fold_odd_58>.16b, #8
    addp v<fold_hor_58>.2d, v<fold_even_58>.2d, v<fold_odd_58>.2d
    sub v<fold_mix_58>.2d, v<fold_sum_58>.2d, v<fold_hor_58>.2d
    add v<fold_main_58>.2d, v<fold_even_58>.2d, v<joined_58>.2d
    ext v<fold_previous_58>.16b, v<fold_mix_56>.16b, v<fold_mix_58>.16b, #8
    shl v<fold_tail_58>.2d, v<fold_mix_58>.2d, #35
    ssra v<fold_main_58>.2d, v<fold_previous_58>.2d, #29
    ubfx x6, x5, #22, #36
    usra v<fold_main_58>.2d, v<fold_tail_58>.2d, #6
    umov x<fold_raw_58>, v<fold_main_58>.d[0]
    add x5, x<fold_raw_58>, x5, asr #58
    umov x<fold_raw_59>, v<fold_main_58>.d[1]
    orr x7, x6, x5, lsl #36
    ubfx x6, x5, #28, #30
    add x5, x<fold_raw_59>, x5, asr #58
    orr x6, x6, x5, lsl #30
    stp x7, x6, [x0, #416]
    ldr q<fold_sum_60>, [x2, #48]
    ldp q<fold_even_60>, q<fold_odd_60>, [x1, #-160]
    ext v<joined_60>.16b, v<fold_odd_58>.16b, v<fold_odd_60>.16b, #8
    addp v<fold_hor_60>.2d, v<fold_even_60>.2d, v<fold_odd_60>.2d
    add v<fold_main_60>.2d, v<fold_even_60>.2d, v<joined_60>.2d
    sub v<fold_mix_60>.2d, v<fold_sum_60>.2d, v<fold_hor_60>.2d
    ext v<fold_previous_60>.16b, v<fold_mix_58>.16b, v<fold_mix_60>.16b, #8
    ssra v<fold_main_60>.2d, v<fold_previous_60>.2d, #29
    shl v<fold_tail_60>.2d, v<fold_mix_60>.2d, #35
    ubfx x6, x5, #34, #24
    usra v<fold_main_60>.2d, v<fold_tail_60>.2d, #6
    str q<fold_main_60>, [x8, #48] // @slothy:writes=[pair_60]
    ldp x<fold_raw_60>, x<fold_raw_61>, [x8, #48] // @slothy:reads=[pair_60]
    add x5, x<fold_raw_60>, x5, asr #58
    orr x7, x6, x5, lsl #24
    ubfx x6, x5, #40, #18
    add x5, x<fold_raw_61>, x5, asr #58
    orr x6, x6, x5, lsl #18
    stp x7, x6, [x0, #432]
    ldp q<fold_even_62>, q<fold_odd_62>, [x1, #-128]
    ldr q<fold_sum_62>, [x2, #64]
    addp v<fold_hor_62>.2d, v<fold_even_62>.2d, v<fold_odd_62>.2d
    ext v<joined_62>.16b, v<fold_odd_60>.16b, v<fold_odd_62>.16b, #8
    sub v<fold_mix_62>.2d, v<fold_sum_62>.2d, v<fold_hor_62>.2d
    add v<fold_main_62>.2d, v<fold_even_62>.2d, v<joined_62>.2d
    ext v<fold_previous_62>.16b, v<fold_mix_60>.16b, v<fold_mix_62>.16b, #8
    shl v<fold_tail_62>.2d, v<fold_mix_62>.2d, #35
    ssra v<fold_main_62>.2d, v<fold_previous_62>.2d, #29
    usra v<fold_main_62>.2d, v<fold_tail_62>.2d, #6
    str q<fold_main_62>, [x8, #64] // @slothy:writes=[pair_62]
    ubfx x6, x5, #46, #12
    ldp x<fold_raw_62>, x<fold_raw_63>, [x8, #64] // @slothy:reads=[pair_62]
    add x5, x<fold_raw_62>, x5, asr #58
    orr x7, x6, x5, lsl #12
    ubfx x6, x5, #52, #6
    add x5, x<fold_raw_63>, x5, asr #58
    orr x6, x6, x5, lsl #6
    stp x7, x6, [x0, #448]
    ldr q<fold_sum_64>, [x2, #80]
    ldp q<fold_even_64>, q<fold_odd_64>, [x1, #-96]
    addp v<fold_hor_64>.2d, v<fold_even_64>.2d, v<fold_odd_64>.2d
    ext v<joined_64>.16b, v<fold_odd_62>.16b, v<fold_odd_64>.16b, #8
    sub v<fold_mix_64>.2d, v<fold_sum_64>.2d, v<fold_hor_64>.2d
    add v<fold_main_64>.2d, v<fold_even_64>.2d, v<joined_64>.2d
    ldp q<fold_even_66>, q<fold_odd_66>, [x1, #-64]
    ext v<fold_previous_64>.16b, v<fold_mix_62>.16b, v<fold_mix_64>.16b, #8
    ssra v<fold_main_64>.2d, v<fold_previous_64>.2d, #29
    ldr q<fold_sum_66>, [x2, #96]
    ext v<joined_66>.16b, v<fold_odd_64>.16b, v<fold_odd_66>.16b, #8
    add v<fold_main_66>.2d, v<fold_even_66>.2d, v<joined_66>.2d
    addp v<fold_hor_66>.2d, v<fold_even_66>.2d, v<fold_odd_66>.2d
    sub v<fold_mix_66>.2d, v<fold_sum_66>.2d, v<fold_hor_66>.2d
    shl v<fold_tail_64>.2d, v<fold_mix_64>.2d, #35
    usra v<fold_main_64>.2d, v<fold_tail_64>.2d, #6
    ext v<fold_previous_66>.16b, v<fold_mix_64>.16b, v<fold_mix_66>.16b, #8
    umov x<fold_raw_64>, v<fold_main_64>.d[0]
    add x5, x<fold_raw_64>, x5, asr #58
    ssra v<fold_main_66>.2d, v<fold_previous_66>.2d, #29
    umov x<fold_raw_65>, v<fold_main_64>.d[1]
    shl v<fold_tail_66>.2d, v<fold_mix_66>.2d, #35
    and x6, x5, #0x3ffffffffffffff
    usra v<fold_main_66>.2d, v<fold_tail_66>.2d, #6
    add x5, x<fold_raw_65>, x5, asr #58
    umov x<fold_raw_66>, v<fold_main_66>.d[0]
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    add x5, x<fold_raw_66>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #464]
    ldr q<fold_sum_68>, [x2, #112]
    ldp q<fold_even_68>, q<fold_odd_68>, [x1, #-32]
    umov x3, v<fold_odd_68>.d[1]
    ext v<joined_68>.16b, v<fold_odd_66>.16b, v<fold_odd_68>.16b, #8
    addp v<fold_hor_68>.2d, v<fold_even_68>.2d, v<fold_odd_68>.2d
    umov x<fold_raw_67>, v<fold_main_66>.d[1]
    ubfx x6, x5, #12, #46
    add v<fold_main_68>.2d, v<fold_even_68>.2d, v<joined_68>.2d
    sub v<fold_mix_68>.2d, v<fold_sum_68>.2d, v<fold_hor_68>.2d
    umov x4, v<fold_mix_68>.d[1]
    shl v<fold_tail_68>.2d, v<fold_mix_68>.2d, #35
    ext v<fold_previous_68>.16b, v<fold_mix_66>.16b, v<fold_mix_68>.16b, #8
    add x5, x<fold_raw_67>, x5, asr #58
    ssra v<fold_main_68>.2d, v<fold_previous_68>.2d, #29
    usra v<fold_main_68>.2d, v<fold_tail_68>.2d, #6
    orr x7, x6, x5, lsl #46
    ubfx x6, x5, #18, #40
    str q<fold_main_68>, [x8, #112] // @slothy:writes=[pair_68]
    ldp x<fold_raw_68>, x<fold_raw_69>, [x8, #112] // @slothy:reads=[pair_68]
    add x5, x<fold_raw_68>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #480]
    ubfx x6, x5, #24, #34
    add x5, x<fold_raw_69>, x5, asr #58
    orr x7, x6, x5, lsl #34
    ubfx x6, x5, #30, #28
slothy_zone7_end:
    // Restore the endpoint from the signed remainder.
slothy_zone8_begin:
    ldr x<fold_terminal>, [x1, #0]
    add x<fold_last>, x<fold_terminal>, x3
    add x<fold_combined>, x<fold_last>, x4, asr #29
    add x5, x<fold_combined>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #496]
slothy_zone8_end:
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
    add sp, sp, #4016
    ret
.size mul2048, .-mul2048
.section .rodata
.p2align 4
.Lsplice_shifts:
.word 3, 6, 9, 12
.word -29, -26, -23, -20
.word -9, -6, -3, 0
.word 23, 26, 29, 32
.section .note.GNU-stack,"",%progbits
