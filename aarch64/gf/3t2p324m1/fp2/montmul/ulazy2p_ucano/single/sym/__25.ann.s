// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__25
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, nested-split
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__24
// @note: Split long radix-28 columns into two independent widening chains beside the native shift/add fold and its nested leaves.

// x0 = out, x1 = a, x2 = b. Each buffer holds one Fp2 element. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
//
// p = 3*2^324-1. Each Fp2 element stores the real coefficient at byte 0 and the
// imaginary coefficient at byte 48, both in little-endian 64-bit words.
// x<name> and v<name> are symbolic. Names such as x0 and v16 refer to architectural
// registers in this source.
//
// For a = a0 + i*a1 and b = b0 + i*b1, i^2 = -1. Each input coefficient may be as
// large as 2p-1. The scalar and vector paths compute these products.
//
// C = (a0 + a1)*b0
// D = (4p - a1)*(b0 + b1)       [NEON lane 0]
// E = a0*(4p - b0 + b1)         [NEON lane 1]
//
// C+D and C+E give the real and imaginary numerators modulo p. The native product
// carries an extra R so both outputs gain the unit bias consumed at the end.
//
// With W = 2^64 and Z = W^5, 48*Z = p+1 and R = W*Z. For T = L + Z*H, F(T) = H + 48*L
// represents T/Z in the field. Fold the common product once, fold D and E in their
// own lanes, then divide each combined fold by W.
//
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.type fe3t2p324m1_xp2a1_montmul_ulazy_ucano, %function
fe3t2p324m1_xp2a1_montmul_ulazy_ucano:
    // The 128-byte frame saves the callee-saved registers used by this schedule. x1
    // and x2 become product words once their last input loads have issued.
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    // v28/v29 select and shift bytes. v30 masks each radix-2^28 digit and v31
    // supplies the last four digits of the unreduced 4p lift.
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    // Each 14-byte step spans four 28-bit digits. TBL selects overlapping four-byte
    // pieces, USHL aligns them by zero or four bits, and AND masks the result. Three
    // windows cover all twelve digit positions of a coefficient.
    ldr q<block0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v20.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v21.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v22.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v23.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v24.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v25.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    // Build the two Gauss products digit by digit. Four times each digit of p
    // dominates the matching input digit, so each subtraction here is nonnegative
    // without a borrow chain. ZIP places a D digit beside an E digit. EXT rotates the
    // right-hand pairs for odd-index cross products.
    shl v30.4s, v30.4s, #2
    sub v<neg_u>.4s, v30.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v30.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v26.4s, v<neg_u>.4s, v20.4s
    zip1 v27.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v27.16b, v27.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v28.4s, v<sum>.4s, v<diff>.4s
    ext v15.16b, v28.16b, v28.16b, #8
    sub v<neg_u>.4s, v30.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v30.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v29.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v29.16b, v29.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v30.4s, v<sum>.4s, v<diff>.4s
    ext v17.16b, v30.16b, v30.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    // The integer path reads the same operands as 64-bit words. ai holds a0+a1 and bd
    // holds b0. Split each after three words at J = 2^192 for the common product C.
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[field_buffers]
    // Vector column k accumulates all digit pairs with i+j=k. UMULL/UMLAL widen
    // 32-bit digits to two 64-bit sums. USRA takes the preceding column's carry above
    // bit 27 and SLI packs the settled low bits into word pairs.
    umull v31.2d, v26.2s, v27.2s
    orr v20.16b, v31.16b, v31.16b
    // da and db hold low+high modulo J for additive Karatsuba. borrow_a and borrow_b
    // become all-ones masks when the corresponding additions carry. The masks recover
    // the missing multiples of J in the sum product.
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v26.4s, v14.4s
    umlal v<acc1>.2d, v26.2s, v14.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v31.2d, v<ga1>.2s, v27.2s
    umlal2 v31.2d, v26.4s, v27.4s
    umlal v31.2d, v26.2s, v28.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v20.2d, v31.2d, #56
    ushr v21.2d, v31.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v26.4s, v15.4s
    umlal v<acc1>.2d, v26.2s, v15.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    // Seed carry with one while building the wrapped half-sum correction. It enters
    // word 3 of the middle coefficient, which itself starts at word 3 of C. The extra
    // unit therefore lands at word 6, exactly R = 2^384.
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d12, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v31.2d, v<ga2>.2s, v27.2s
    umlal2 v31.2d, v<ga1>.4s, v27.4s
    umlal v31.2d, v<ga1>.2s, v28.2s
    umlal2 v31.2d, v26.4s, v28.4s
    umlal v31.2d, v26.2s, v29.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v21.2d, v31.2d, #48
    ushr v22.2d, v31.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v12.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    dup v13.2d, x<correction>
    // First three-word leaf, low halves. Its low 128-bit multiplication uses u0*v0,
    // u1*v1 and |u1-u0|*|v1-v0| for the low two words of each factor. The sign mask
    // reconstructs the cross term. Products involving word 2 are added explicitly.
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v15.4s
    umlal v<acc1>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc1>.2d, v26.4s, v16.4s
    umlal v<acc1>.2d, v26.2s, v16.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v31.2d, v<ga3>.2s, v27.2s
    umlal2 v31.2d, v<ga2>.4s, v27.4s
    umlal v31.2d, v<ga2>.2s, v28.2s
    umlal2 v31.2d, v<ga1>.4s, v28.4s
    umlal v31.2d, v<ga1>.2s, v29.2s
    umlal2 v31.2d, v26.4s, v29.4s
    umlal v31.2d, v26.2s, v30.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v22.2d, v31.2d, #40
    ushr v23.2d, v31.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    // The input addresses are now dead. x1 holds the low word of C and x2 the next
    // word, carried all the way to the shift/add fold.
    mul x1, x<ai0>, x<bd0>
    umulh x2, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x1
    adcs x<leaf_cross1>, x<leaf_cross1>, x2
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    // Columns 7 through 15 have eight to twelve products apiece. Alternate terms
    // between acc1 (or v31) and half_column, then ADD the partial sums before
    // importing the preceding carry. Both are bounded by the full unsigned column.
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umull v<half_column>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v15.4s
    umlal v<half_column>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<half_column>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v26.4s, v17.4s
    umlal v<half_column>.2d, v26.2s, v17.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x2, x2, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v31.2d, v<ga4>.2s, v27.2s
    umull2 v<half_column>.2d, v<ga3>.4s, v27.4s
    umlal v31.2d, v<ga3>.2s, v28.2s
    umlal2 v<half_column>.2d, v<ga2>.4s, v28.4s
    umlal v31.2d, v<ga2>.2s, v29.2s
    umlal2 v<half_column>.2d, v<ga1>.4s, v29.4s
    umlal v31.2d, v<ga1>.2s, v30.2s
    umlal2 v<half_column>.2d, v26.4s, v30.4s
    umlal v31.2d, v26.2s, v<gb4>.2s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v23.2d, v31.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umull v<half_column>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v15.4s
    umlal v<half_column>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<half_column>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v17.4s
    umlal v<half_column>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc1>.2d, v26.4s, v18.4s
    umlal v<half_column>.2d, v26.2s, v18.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v31.2d, v<ga5>.2s, v27.2s
    umull2 v<half_column>.2d, v<ga4>.4s, v27.4s
    umlal v31.2d, v<ga4>.2s, v28.2s
    umlal2 v<half_column>.2d, v<ga3>.4s, v28.4s
    umlal v31.2d, v<ga3>.2s, v29.2s
    umlal2 v<half_column>.2d, v<ga2>.4s, v29.4s
    umlal v31.2d, v<ga2>.2s, v30.2s
    umlal2 v<half_column>.2d, v<ga1>.4s, v30.4s
    umlal v31.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<half_column>.2d, v26.4s, v<gb4>.4s
    umlal v31.2d, v26.2s, v<gb5>.2s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v24.2d, v31.2d, #24
    adc x<product5>, x<product5>, x<leaf_hi>
    // Second native leaf, high halves. The top input words are short, so the high
    // diagonal occupies five words.
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umull v<half_column>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v15.4s
    umlal v<half_column>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<half_column>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v17.4s
    umlal v<half_column>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<half_column>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v26.4s, v19.4s
    umlal v<half_column>.2d, v26.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v31.2d, v<ga5>.4s, v27.4s
    umull v<half_column>.2d, v<ga5>.2s, v28.2s
    umlal2 v31.2d, v<ga4>.4s, v28.4s
    umlal v<half_column>.2d, v<ga4>.2s, v29.2s
    umlal2 v31.2d, v<ga3>.4s, v29.4s
    umlal v<half_column>.2d, v<ga3>.2s, v30.2s
    umlal2 v31.2d, v<ga2>.4s, v30.4s
    umlal v<half_column>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<half_column>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v31.2d, v26.4s, v<gb5>.4s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v25.2d, v31.2d, #16
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v15.4s
    umull v<half_column>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<half_column>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v17.4s
    umlal v<half_column>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<half_column>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v19.4s
    umlal v<half_column>.2d, v<ga1>.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v26.2d, v<acc1>.2d, #20
    // Stream the vector folds as high words of D and E become available. UZP
    // separates low and high 32-bit pieces of saved low words. UMLAL multiplies each
    // by 48 and adds the matching piece above bit 320. USRA transfers the 32-bit
    // carries within each lane.
    movi v15.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
    // Third native leaf. Multiply the wrapped half sums da and db into middle0..5,
    // using the same three-word formula.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v31.2d, v<ga5>.4s, v28.4s
    umull v<half_column>.2d, v<ga5>.2s, v29.2s
    umlal2 v31.2d, v<ga4>.4s, v29.4s
    umlal v<half_column>.2d, v<ga4>.2s, v30.2s
    umlal2 v31.2d, v<ga3>.4s, v30.4s
    umlal v<half_column>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<half_column>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb5>.4s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v26.2d, v31.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umull v<half_column>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v17.4s
    umlal v<half_column>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<half_column>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v19.4s
    umlal v<half_column>.2d, v<ga2>.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v26.2d, v<acc1>.2d, #36
    and v21.16b, v26.16b, v14.16b
    ushr v<carry1>.2d, v26.2d, #32
    umlal2 v21.2d, v<even>.4s, v15.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v15.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v31.2d, v<ga5>.4s, v29.4s
    umlal v31.2d, v<ga5>.2s, v30.2s
    umlal2 v31.2d, v<ga4>.4s, v30.4s
    umlal v31.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb4>.4s
    umlal v31.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    orr v27.16b, v31.16b, v31.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v17.4s
    umlal v<acc1>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v19.4s
    umlal v<acc1>.2d, v<ga3>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v27.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Subtract the low and high native diagonals from the half-sum product. Restore
    // its saved carry corrections, then add the middle coefficient starting at word
    // 3. The resulting product words represent C+R.
    subs x<middle0>, x<middle0>, x1
    sbcs x<middle1>, x<middle1>, x2
    sbcs x<middle2>, x<middle2>, x<product2>
    umull2 v31.2d, v<ga5>.4s, v30.4s
    umlal v31.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb4>.4s
    umlal v31.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v27.2d, v31.2d, #56
    ushr v28.2d, v31.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v27.16b, v14.16b
    ushr v<carry0>.2d, v27.2d, #32
    umlal v22.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v12.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v12.d[1]
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v13.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v19.4s
    umlal v<acc1>.2d, v<ga4>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v28.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v31.2d, v<ga5>.4s, v<gb4>.4s
    umlal v31.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v28.2d, v31.2d, #48
    ushr v29.2d, v31.2d, #16
    and v23.16b, v28.16b, v14.16b
    ushr v<carry1>.2d, v28.2d, #32
    umlal2 v23.2d, v<even>.4s, v15.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v15.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    // L is the bottom five words of C+R. EXTR supplies adjacent bits of 2*L and ADCS
    // adds L, producing the six-word value triple = 3*L.
    lsl x<shift_word>, x1, #1
    adds x<triple0>, x<shift_word>, x1
    extr x<shift_word>, x2, x1, #63
    adcs x<triple1>, x<shift_word>, x2
    extr x<shift_word>, x<product2>, x2, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v19.4s
    umlal v<acc1>.2d, v<ga5>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v29.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    umull2 v31.2d, v<ga5>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v29.2d, v31.2d, #40
    ushr v30.2d, v31.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v29.16b, v14.16b
    ushr v<carry0>.2d, v29.2d, #32
    umlal v24.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v30.2d, v<carry0>.2d, #32
    // Fold C+R. Shift triple left by four and add it into product5..10, which held H.
    // These six words now hold H+48*L and stay live for both outputs.
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    mov x<modulus_top_plus_one>, #48
    // Real output. Add the lane-0 fold F(D) to the shared F(C+R).
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v30.d[0]
    adc x<total5>, x<product10>, x<term>
    // For the combined fold W*q+r, total0 is r and total1..5 hold q. Since W^(-1) =
    // 48*W^4 modulo p, insert 48*r starting at quotient word 4. The resulting
    // representative S already includes +1 from R.
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    // p+1 has five zero low words. CMP of the top word decides S >= p+1. Carry clear
    // makes SBCS subtract the bias 1, while carry set selects subtraction of p+1.
    // Both paths produce the canonical unbiased residue.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[field_buffers]
    // Imaginary output. Reuse the same six scalar words with lane 1, F(E), then
    // rotate the low word and canonicalize.
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v30.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montmul_ulazy_ucano, .-fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.section .rodata
.p2align 6
// In table order the four vectors encode the byte shuffle, shifts [0,-4,0,-4], mask
// 2^28-1, and four times the top group of p digits. The short final digit accounts
// for the 326-bit modulus.
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
