// @id: mull_2048bits__1
// @tags: karatsuba, neon, radix29, fixed-workspace
// @parent: mull_2048bits__0
// @note: 1-level subtractive Karatsuba with 1024-bit direct NEON leaves.
// @region-live-gprs: x3, x4, x5, x6
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]. Inputs are preserved.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #784
    add x3, sp, #0

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone0_begin:
    ldp x<word0>, x<word1>, [x1, #0]
    ldp x<word2>, x<word3>, [x1, #16]
    ldp x<word4>, x<word5>, [x1, #32]
    ldp x<word6>, x<word7>, [x1, #48]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d0, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v0.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d1, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v1.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d2, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v2.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d3, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v3.d[1], x<pair_word>
slothy_zone0_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone1_begin:
    ldp x<word0>, x<word1>, [x1, #56]
    ldp x<word2>, x<word3>, [x1, #72]
    ldp x<word4>, x<word5>, [x1, #88]
    ldp x<word6>, x<word7>, [x1, #104]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d4, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v4.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d5, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v5.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d6, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v6.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d7, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v7.d[1], x<pair_word>
slothy_zone1_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone2_begin:
    ldp x<word0>, x<word1>, [x1, #112]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d8, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v8.d[1], x<pair_word>
slothy_zone2_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone3_begin:
    ldp x<word0>, x<word1>, [x2, #0]
    ldp x<word2>, x<word3>, [x2, #16]
    ldp x<word4>, x<word5>, [x2, #32]
    ldp x<word6>, x<word7>, [x2, #48]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d9, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v9.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d10, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v10.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d11, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v11.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d12, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v12.d[1], x<pair_word>
slothy_zone3_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone4_begin:
    ldp x<word0>, x<word1>, [x2, #56]
    ldp x<word2>, x<word3>, [x2, #72]
    ldp x<word4>, x<word5>, [x2, #88]
    ldp x<word6>, x<word7>, [x2, #104]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d13, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v13.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d14, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v14.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d15, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v15.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d16, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v16.d[1], x<pair_word>
slothy_zone4_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone5_begin:
    ldp x<word0>, x<word1>, [x2, #112]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d17, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v17.d[1], x<pair_word>
slothy_zone5_end:

    // Build the reusable odd-aligned A vectors for the leaf.
slothy_zone6_begin:
    movi v<zero>.16b, #0
    ext v18.16b, v<zero>.16b, v0.16b, #12
    ext v19.16b, v0.16b, v1.16b, #12
    ext v20.16b, v1.16b, v2.16b, #12
    ext v21.16b, v2.16b, v3.16b, #12
    ext v22.16b, v3.16b, v4.16b, #12
    ext v23.16b, v4.16b, v5.16b, #12
    ext v24.16b, v5.16b, v6.16b, #12
    ext v25.16b, v6.16b, v7.16b, #12
    ext v26.16b, v7.16b, v8.16b, #12
    ext v27.16b, v8.16b, v<zero>.16b, #12
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone6_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone7_begin:
    umull v<coefficient_pair0>.2d, v0.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v9.s[1]
    umull2 v<coefficient_pair1>.2d, v0.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v9.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #58
    str x5, [x0, #0]
    lsr x6, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #23
slothy_zone7_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone8_begin:
    umull v<coefficient_pair0>.2d, v1.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v10.s[1]
    umull2 v<coefficient_pair1>.2d, v1.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v10.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #52
    str x6, [x0, #8]
    lsr x5, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #46
    str x5, [x0, #16]
    lsr x6, x<digit>, #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #11
slothy_zone8_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone9_begin:
    umull v<coefficient_pair0>.2d, v2.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v11.s[1]
    umull2 v<coefficient_pair1>.2d, v2.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v11.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #40
    str x6, [x0, #24]
    lsr x5, x<digit>, #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #5
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #34
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #63
    str x5, [x0, #32]
    lsr x6, x<digit>, #1
slothy_zone9_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone10_begin:
    umull v<coefficient_pair0>.2d, v3.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v12.s[1]
    umull2 v<coefficient_pair1>.2d, v3.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v12.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #57
    str x6, [x0, #40]
    lsr x5, x<digit>, #7
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #51
    str x5, [x0, #48]
    lsr x6, x<digit>, #13
slothy_zone10_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone11_begin:
    umull v<coefficient_pair0>.2d, v4.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v13.s[1]
    umull2 v<coefficient_pair1>.2d, v4.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v13.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #45
    str x6, [x0, #56]
    lsr x5, x<digit>, #19
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #39
    str x5, [x0, #64]
    lsr x6, x<digit>, #25
slothy_zone11_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone12_begin:
    umull v<coefficient_pair0>.2d, v5.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v14.s[1]
    umull2 v<coefficient_pair1>.2d, v5.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v14.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #33
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #62
    str x6, [x0, #72]
    lsr x5, x<digit>, #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #27
slothy_zone12_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone13_begin:
    umull v<coefficient_pair0>.2d, v6.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v15.s[1]
    umull2 v<coefficient_pair1>.2d, v6.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v15.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #56
    str x5, [x0, #80]
    lsr x6, x<digit>, #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #21
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #50
    str x6, [x0, #88]
    lsr x5, x<digit>, #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #15
slothy_zone13_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone14_begin:
    umull v<coefficient_pair0>.2d, v7.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v16.s[1]
    umull2 v<coefficient_pair1>.2d, v7.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v16.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit>, #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #9
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #38
    str x6, [x0, #104]
    lsr x5, x<digit>, #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #3
slothy_zone14_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone15_begin:
    umull v<coefficient_pair0>.2d, v8.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v17.s[1]
    umull2 v<coefficient_pair1>.2d, v8.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #32
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #61
    str x5, [x0, #112]
    lsr x6, x<digit>, #3
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #55
    str x6, [x0, #120]
    lsr x5, x<digit>, #9
slothy_zone15_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone16_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #49
    str x5, [x0, #128]
    lsr x6, x<digit>, #15
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #43
    str x6, [x0, #136]
    lsr x5, x<digit>, #21
slothy_zone16_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone17_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #37
    str x5, [x0, #144]
    lsr x6, x<digit>, #27
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #31
slothy_zone17_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone18_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #60
    str x6, [x0, #152]
    lsr x5, x<digit>, #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #25
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #54
    str x5, [x0, #160]
    lsr x6, x<digit>, #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #19
slothy_zone18_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone19_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #48
    str x6, [x0, #168]
    lsr x5, x<digit>, #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #13
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #42
    str x5, [x0, #176]
    lsr x6, x<digit>, #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #7
slothy_zone19_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone20_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #36
    str x6, [x0, #184]
    lsr x5, x<digit>, #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #1
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #30
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #59
    str x5, [x0, #192]
    lsr x6, x<digit>, #5
slothy_zone20_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone21_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #53
    str x6, [x0, #200]
    lsr x5, x<digit>, #11
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #47
    str x5, [x0, #208]
    lsr x6, x<digit>, #17
slothy_zone21_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone22_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #41
    str x6, [x0, #216]
    lsr x5, x<digit>, #23
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #35
    str x5, [x0, #224]
    lsr x6, x<digit>, #29
slothy_zone22_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone23_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #58
    str x6, [x0, #232]
    lsr x5, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #23
slothy_zone23_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone24_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #52
    str x5, [x0, #240]
    lsr x6, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    mov x<digit>, x4
    orr x6, x6, x<digit>, lsl #46
    str x6, [x0, #248]
slothy_zone24_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone25_begin:
    ldp x<word0>, x<word1>, [x1, #128]
    ldp x<word2>, x<word3>, [x1, #144]
    ldp x<word4>, x<word5>, [x1, #160]
    ldp x<word6>, x<word7>, [x1, #176]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d0, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v0.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d1, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v1.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d2, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v2.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d3, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v3.d[1], x<pair_word>
slothy_zone25_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone26_begin:
    ldp x<word0>, x<word1>, [x1, #184]
    ldp x<word2>, x<word3>, [x1, #200]
    ldp x<word4>, x<word5>, [x1, #216]
    ldp x<word6>, x<word7>, [x1, #232]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d4, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v4.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d5, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v5.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d6, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v6.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d7, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v7.d[1], x<pair_word>
slothy_zone26_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone27_begin:
    ldp x<word0>, x<word1>, [x1, #240]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d8, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v8.d[1], x<pair_word>
slothy_zone27_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone28_begin:
    ldp x<word0>, x<word1>, [x2, #128]
    ldp x<word2>, x<word3>, [x2, #144]
    ldp x<word4>, x<word5>, [x2, #160]
    ldp x<word6>, x<word7>, [x2, #176]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d9, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v9.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d10, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v10.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d11, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v11.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d12, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v12.d[1], x<pair_word>
slothy_zone28_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone29_begin:
    ldp x<word0>, x<word1>, [x2, #184]
    ldp x<word2>, x<word3>, [x2, #200]
    ldp x<word4>, x<word5>, [x2, #216]
    ldp x<word6>, x<word7>, [x2, #232]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d13, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v13.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d14, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v14.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d15, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v15.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d16, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v16.d[1], x<pair_word>
slothy_zone29_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone30_begin:
    ldp x<word0>, x<word1>, [x2, #240]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d17, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v17.d[1], x<pair_word>
slothy_zone30_end:

    // Build the reusable odd-aligned A vectors for the leaf.
slothy_zone31_begin:
    movi v<zero>.16b, #0
    ext v18.16b, v<zero>.16b, v0.16b, #12
    ext v19.16b, v0.16b, v1.16b, #12
    ext v20.16b, v1.16b, v2.16b, #12
    ext v21.16b, v2.16b, v3.16b, #12
    ext v22.16b, v3.16b, v4.16b, #12
    ext v23.16b, v4.16b, v5.16b, #12
    ext v24.16b, v5.16b, v6.16b, #12
    ext v25.16b, v6.16b, v7.16b, #12
    ext v26.16b, v7.16b, v8.16b, #12
    ext v27.16b, v8.16b, v<zero>.16b, #12
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone31_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone32_begin:
    umull v<coefficient_pair0>.2d, v0.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v9.s[1]
    umull2 v<coefficient_pair1>.2d, v0.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v9.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #58
    str x5, [x0, #256]
    lsr x6, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #23
slothy_zone32_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone33_begin:
    umull v<coefficient_pair0>.2d, v1.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v10.s[1]
    umull2 v<coefficient_pair1>.2d, v1.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v10.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #52
    str x6, [x0, #264]
    lsr x5, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #46
    str x5, [x0, #272]
    lsr x6, x<digit>, #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #11
slothy_zone33_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone34_begin:
    umull v<coefficient_pair0>.2d, v2.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v11.s[1]
    umull2 v<coefficient_pair1>.2d, v2.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v11.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #40
    str x6, [x0, #280]
    lsr x5, x<digit>, #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #5
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #34
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #63
    str x5, [x0, #288]
    lsr x6, x<digit>, #1
slothy_zone34_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone35_begin:
    umull v<coefficient_pair0>.2d, v3.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v12.s[1]
    umull2 v<coefficient_pair1>.2d, v3.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v12.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #57
    str x6, [x0, #296]
    lsr x5, x<digit>, #7
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #51
    str x5, [x0, #304]
    lsr x6, x<digit>, #13
slothy_zone35_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone36_begin:
    umull v<coefficient_pair0>.2d, v4.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v13.s[1]
    umull2 v<coefficient_pair1>.2d, v4.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v13.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #45
    str x6, [x0, #312]
    lsr x5, x<digit>, #19
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #39
    str x5, [x0, #320]
    lsr x6, x<digit>, #25
slothy_zone36_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone37_begin:
    umull v<coefficient_pair0>.2d, v5.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v14.s[1]
    umull2 v<coefficient_pair1>.2d, v5.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v14.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #33
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #62
    str x6, [x0, #328]
    lsr x5, x<digit>, #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #27
slothy_zone37_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone38_begin:
    umull v<coefficient_pair0>.2d, v6.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v15.s[1]
    umull2 v<coefficient_pair1>.2d, v6.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v15.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #56
    str x5, [x0, #336]
    lsr x6, x<digit>, #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #21
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #50
    str x6, [x0, #344]
    lsr x5, x<digit>, #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #15
slothy_zone38_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone39_begin:
    umull v<coefficient_pair0>.2d, v7.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v16.s[1]
    umull2 v<coefficient_pair1>.2d, v7.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v16.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #44
    str x5, [x0, #352]
    lsr x6, x<digit>, #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #9
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #38
    str x6, [x0, #360]
    lsr x5, x<digit>, #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #3
slothy_zone39_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone40_begin:
    umull v<coefficient_pair0>.2d, v8.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v17.s[1]
    umull2 v<coefficient_pair1>.2d, v8.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #32
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #61
    str x5, [x0, #368]
    lsr x6, x<digit>, #3
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #55
    str x6, [x0, #376]
    lsr x5, x<digit>, #9
slothy_zone40_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone41_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #49
    str x5, [x0, #384]
    lsr x6, x<digit>, #15
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #43
    str x6, [x0, #392]
    lsr x5, x<digit>, #21
slothy_zone41_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone42_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #37
    str x5, [x0, #400]
    lsr x6, x<digit>, #27
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #31
slothy_zone42_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone43_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #60
    str x6, [x0, #408]
    lsr x5, x<digit>, #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #25
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #54
    str x5, [x0, #416]
    lsr x6, x<digit>, #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #19
slothy_zone43_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone44_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #48
    str x6, [x0, #424]
    lsr x5, x<digit>, #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #13
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #42
    str x5, [x0, #432]
    lsr x6, x<digit>, #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #7
slothy_zone44_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone45_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #36
    str x6, [x0, #440]
    lsr x5, x<digit>, #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #1
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #30
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #59
    str x5, [x0, #448]
    lsr x6, x<digit>, #5
slothy_zone45_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone46_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #53
    str x6, [x0, #456]
    lsr x5, x<digit>, #11
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #47
    str x5, [x0, #464]
    lsr x6, x<digit>, #17
slothy_zone46_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone47_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #41
    str x6, [x0, #472]
    lsr x5, x<digit>, #23
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #35
    str x5, [x0, #480]
    lsr x6, x<digit>, #29
slothy_zone47_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone48_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #58
    str x6, [x0, #488]
    lsr x5, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #23
slothy_zone48_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone49_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #52
    str x5, [x0, #496]
    lsr x6, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    mov x<digit>, x4
    orr x6, x6, x<digit>, lsl #46
    str x6, [x0, #504]
slothy_zone49_end:

    // Subtract the low operand half from the high half.
slothy_zone50_begin:
    ldr x<high>, [x1, #128]
    ldr x<low>, [x1, #0]
    subs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #0]
    ldr x<high>, [x1, #136]
    ldr x<low>, [x1, #8]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #8]
    ldr x<high>, [x1, #144]
    ldr x<low>, [x1, #16]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #16]
    ldr x<high>, [x1, #152]
    ldr x<low>, [x1, #24]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #24]
    ldr x<high>, [x1, #160]
    ldr x<low>, [x1, #32]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #32]
    ldr x<high>, [x1, #168]
    ldr x<low>, [x1, #40]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #40]
    ldr x<high>, [x1, #176]
    ldr x<low>, [x1, #48]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #48]
    ldr x<high>, [x1, #184]
    ldr x<low>, [x1, #56]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #56]
    ldr x<high>, [x1, #192]
    ldr x<low>, [x1, #64]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #64]
    ldr x<high>, [x1, #200]
    ldr x<low>, [x1, #72]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #72]
    ldr x<high>, [x1, #208]
    ldr x<low>, [x1, #80]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #80]
    ldr x<high>, [x1, #216]
    ldr x<low>, [x1, #88]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #88]
    ldr x<high>, [x1, #224]
    ldr x<low>, [x1, #96]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #96]
    ldr x<high>, [x1, #232]
    ldr x<low>, [x1, #104]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #104]
    ldr x<high>, [x1, #240]
    ldr x<low>, [x1, #112]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #112]
    ldr x<high>, [x1, #248]
    ldr x<low>, [x1, #120]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #120]
    csetm x5, cc
slothy_zone50_end:

    // Convert the difference to a magnitude with a fixed carry chain.
slothy_zone51_begin:
    cmp x5, #1
    ldr x<value>, [x3, #0]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #0]
    ldr x<value>, [x3, #8]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #8]
    ldr x<value>, [x3, #16]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #16]
    ldr x<value>, [x3, #24]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #24]
    ldr x<value>, [x3, #32]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #32]
    ldr x<value>, [x3, #40]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #40]
    ldr x<value>, [x3, #48]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #48]
    ldr x<value>, [x3, #56]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #56]
    ldr x<value>, [x3, #64]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #64]
    ldr x<value>, [x3, #72]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #72]
    ldr x<value>, [x3, #80]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #80]
    ldr x<value>, [x3, #88]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #88]
    ldr x<value>, [x3, #96]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #96]
    ldr x<value>, [x3, #104]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #104]
    ldr x<value>, [x3, #112]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #112]
    ldr x<value>, [x3, #120]
    eor x<value>, x<value>, x5
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #120]
slothy_zone51_end:

    // Subtract the low operand half from the high half.
slothy_zone52_begin:
    ldr x<high>, [x2, #128]
    ldr x<low>, [x2, #0]
    subs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #128]
    ldr x<high>, [x2, #136]
    ldr x<low>, [x2, #8]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #136]
    ldr x<high>, [x2, #144]
    ldr x<low>, [x2, #16]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #144]
    ldr x<high>, [x2, #152]
    ldr x<low>, [x2, #24]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #152]
    ldr x<high>, [x2, #160]
    ldr x<low>, [x2, #32]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #160]
    ldr x<high>, [x2, #168]
    ldr x<low>, [x2, #40]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #168]
    ldr x<high>, [x2, #176]
    ldr x<low>, [x2, #48]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #176]
    ldr x<high>, [x2, #184]
    ldr x<low>, [x2, #56]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #184]
    ldr x<high>, [x2, #192]
    ldr x<low>, [x2, #64]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #192]
    ldr x<high>, [x2, #200]
    ldr x<low>, [x2, #72]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #200]
    ldr x<high>, [x2, #208]
    ldr x<low>, [x2, #80]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #208]
    ldr x<high>, [x2, #216]
    ldr x<low>, [x2, #88]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #216]
    ldr x<high>, [x2, #224]
    ldr x<low>, [x2, #96]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #224]
    ldr x<high>, [x2, #232]
    ldr x<low>, [x2, #104]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #232]
    ldr x<high>, [x2, #240]
    ldr x<low>, [x2, #112]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #240]
    ldr x<high>, [x2, #248]
    ldr x<low>, [x2, #120]
    sbcs x<difference>, x<high>, x<low>
    str x<difference>, [x3, #248]
    csetm x6, cc
slothy_zone52_end:

    // Convert the difference to a magnitude with a fixed carry chain.
slothy_zone53_begin:
    cmp x6, #1
    ldr x<value>, [x3, #128]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #128]
    ldr x<value>, [x3, #136]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #136]
    ldr x<value>, [x3, #144]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #144]
    ldr x<value>, [x3, #152]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #152]
    ldr x<value>, [x3, #160]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #160]
    ldr x<value>, [x3, #168]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #168]
    ldr x<value>, [x3, #176]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #176]
    ldr x<value>, [x3, #184]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #184]
    ldr x<value>, [x3, #192]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #192]
    ldr x<value>, [x3, #200]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #200]
    ldr x<value>, [x3, #208]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #208]
    ldr x<value>, [x3, #216]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #216]
    ldr x<value>, [x3, #224]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #224]
    ldr x<value>, [x3, #232]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #232]
    ldr x<value>, [x3, #240]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #240]
    ldr x<value>, [x3, #248]
    eor x<value>, x<value>, x6
    adcs x<value>, x<value>, xzr
    str x<value>, [x3, #248]
slothy_zone53_end:

    // Save the mask for subtracting the signed product.
slothy_zone54_begin:
    eon x<sign>, x5, x6
    str x<sign>, [x3, #776]
slothy_zone54_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone55_begin:
    ldp x<word0>, x<word1>, [x3, #0]
    ldp x<word2>, x<word3>, [x3, #16]
    ldp x<word4>, x<word5>, [x3, #32]
    ldp x<word6>, x<word7>, [x3, #48]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d0, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v0.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d1, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v1.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d2, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v2.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d3, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v3.d[1], x<pair_word>
slothy_zone55_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone56_begin:
    ldp x<word0>, x<word1>, [x3, #56]
    ldp x<word2>, x<word3>, [x3, #72]
    ldp x<word4>, x<word5>, [x3, #88]
    ldp x<word6>, x<word7>, [x3, #104]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d4, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v4.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d5, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v5.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d6, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v6.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d7, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v7.d[1], x<pair_word>
slothy_zone56_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone57_begin:
    ldp x<word0>, x<word1>, [x3, #112]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d8, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v8.d[1], x<pair_word>
slothy_zone57_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone58_begin:
    ldp x<word0>, x<word1>, [x3, #128]
    ldp x<word2>, x<word3>, [x3, #144]
    ldp x<word4>, x<word5>, [x3, #160]
    ldp x<word6>, x<word7>, [x3, #176]
    and x<digit>, x<word0>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word0>, #29, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d9, x<pair_word>
    lsr x<digit>, x<word0>, #58
    orr x<digit>, x<digit>, x<word1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #23, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v9.d[1], x<pair_word>
    lsr x<digit>, x<word1>, #52
    orr x<digit>, x<digit>, x<word2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #17, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d10, x<pair_word>
    lsr x<digit>, x<word2>, #46
    orr x<digit>, x<digit>, x<word3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #11, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v10.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #40
    orr x<digit>, x<digit>, x<word4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #5, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d11, x<pair_word>
    ubfx x<digit>, x<word4>, #34, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word4>, #63
    orr x<digit>, x<digit>, x<word5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v11.d[1], x<pair_word>
    ubfx x<digit>, x<word5>, #28, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word5>, #57
    orr x<digit>, x<digit>, x<word6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d12, x<pair_word>
    ubfx x<digit>, x<word6>, #22, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word6>, #51
    orr x<digit>, x<digit>, x<word7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v12.d[1], x<pair_word>
slothy_zone58_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone59_begin:
    ldp x<word0>, x<word1>, [x3, #184]
    ldp x<word2>, x<word3>, [x3, #200]
    ldp x<word4>, x<word5>, [x3, #216]
    ldp x<word6>, x<word7>, [x3, #232]
    ubfx x<digit>, x<word0>, #16, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #45
    orr x<digit>, x<digit>, x<word1>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d13, x<pair_word>
    ubfx x<digit>, x<word1>, #10, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word1>, #39
    orr x<digit>, x<digit>, x<word2>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v13.d[1], x<pair_word>
    ubfx x<digit>, x<word2>, #4, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word2>, #33, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d14, x<pair_word>
    lsr x<digit>, x<word2>, #62
    orr x<digit>, x<digit>, x<word3>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word3>, #27, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v14.d[1], x<pair_word>
    lsr x<digit>, x<word3>, #56
    orr x<digit>, x<digit>, x<word4>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word4>, #21, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d15, x<pair_word>
    lsr x<digit>, x<word4>, #50
    orr x<digit>, x<digit>, x<word5>, lsl #14
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word5>, #15, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v15.d[1], x<pair_word>
    lsr x<digit>, x<word5>, #44
    orr x<digit>, x<digit>, x<word6>, lsl #20
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word6>, #9, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d16, x<pair_word>
    lsr x<digit>, x<word6>, #38
    orr x<digit>, x<digit>, x<word7>, lsl #26
    and x<digit>, x<digit>, #0x1fffffff
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word7>, #3, #29
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v16.d[1], x<pair_word>
slothy_zone59_end:

    // Pack a fixed operand slice using the existing radix-29 layout.
slothy_zone60_begin:
    ldp x<word0>, x<word1>, [x3, #240]
    ubfx x<digit>, x<word0>, #32, #29
    mov x<pair_word>, x<digit>
    lsr x<digit>, x<word0>, #61
    orr x<digit>, x<digit>, x<word1>, lsl #3
    and x<digit>, x<digit>, #0x1fffffff
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    fmov d17, x<pair_word>
    ubfx x<digit>, x<word1>, #26, #29
    mov x<pair_word>, x<digit>
    ubfx x<digit>, x<word1>, #55, #9
    orr x<pair_word>, x<pair_word>, x<digit>, lsl #32
    ins v17.d[1], x<pair_word>
slothy_zone60_end:

    // Build the reusable odd-aligned A vectors for the leaf.
slothy_zone61_begin:
    movi v<zero>.16b, #0
    ext v18.16b, v<zero>.16b, v0.16b, #12
    ext v19.16b, v0.16b, v1.16b, #12
    ext v20.16b, v1.16b, v2.16b, #12
    ext v21.16b, v2.16b, v3.16b, #12
    ext v22.16b, v3.16b, v4.16b, #12
    ext v23.16b, v4.16b, v5.16b, #12
    ext v24.16b, v5.16b, v6.16b, #12
    ext v25.16b, v6.16b, v7.16b, #12
    ext v26.16b, v7.16b, v8.16b, #12
    ext v27.16b, v8.16b, v<zero>.16b, #12
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone61_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone62_begin:
    umull v<coefficient_pair0>.2d, v0.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v9.s[1]
    umull2 v<coefficient_pair1>.2d, v0.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v9.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #58
    str x5, [x3, #256]
    lsr x6, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #23
slothy_zone62_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone63_begin:
    umull v<coefficient_pair0>.2d, v1.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v10.s[1]
    umull2 v<coefficient_pair1>.2d, v1.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v10.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #52
    str x6, [x3, #264]
    lsr x5, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #46
    str x5, [x3, #272]
    lsr x6, x<digit>, #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #11
slothy_zone63_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone64_begin:
    umull v<coefficient_pair0>.2d, v2.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v11.s[1]
    umull2 v<coefficient_pair1>.2d, v2.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v11.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #40
    str x6, [x3, #280]
    lsr x5, x<digit>, #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #5
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #34
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #63
    str x5, [x3, #288]
    lsr x6, x<digit>, #1
slothy_zone64_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone65_begin:
    umull v<coefficient_pair0>.2d, v3.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v12.s[1]
    umull2 v<coefficient_pair1>.2d, v3.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v12.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #57
    str x6, [x3, #296]
    lsr x5, x<digit>, #7
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #51
    str x5, [x3, #304]
    lsr x6, x<digit>, #13
slothy_zone65_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone66_begin:
    umull v<coefficient_pair0>.2d, v4.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v13.s[1]
    umull2 v<coefficient_pair1>.2d, v4.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v13.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #45
    str x6, [x3, #312]
    lsr x5, x<digit>, #19
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #39
    str x5, [x3, #320]
    lsr x6, x<digit>, #25
slothy_zone66_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone67_begin:
    umull v<coefficient_pair0>.2d, v5.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v14.s[1]
    umull2 v<coefficient_pair1>.2d, v5.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v14.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #33
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #62
    str x6, [x3, #328]
    lsr x5, x<digit>, #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #27
slothy_zone67_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone68_begin:
    umull v<coefficient_pair0>.2d, v6.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v15.s[1]
    umull2 v<coefficient_pair1>.2d, v6.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v15.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #56
    str x5, [x3, #336]
    lsr x6, x<digit>, #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #21
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #50
    str x6, [x3, #344]
    lsr x5, x<digit>, #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #15
slothy_zone68_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone69_begin:
    umull v<coefficient_pair0>.2d, v7.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v16.s[1]
    umull2 v<coefficient_pair1>.2d, v7.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v16.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #44
    str x5, [x3, #352]
    lsr x6, x<digit>, #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #9
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #38
    str x6, [x3, #360]
    lsr x5, x<digit>, #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #3
slothy_zone69_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone70_begin:
    umull v<coefficient_pair0>.2d, v8.2s, v9.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v0.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v18.2s, v17.s[1]
    umull2 v<coefficient_pair1>.2d, v8.4s, v9.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v9.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v9.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v0.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v18.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v0.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v18.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #32
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #61
    str x5, [x3, #368]
    lsr x6, x<digit>, #3
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #55
    str x6, [x3, #376]
    lsr x5, x<digit>, #9
slothy_zone70_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone71_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v9.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v9.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v9.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v10.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v1.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v19.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v0.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v18.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v9.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v10.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v10.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v10.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v1.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v19.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v1.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v19.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #20
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #49
    str x5, [x3, #384]
    lsr x6, x<digit>, #15
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #14
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #43
    str x6, [x3, #392]
    lsr x5, x<digit>, #21
slothy_zone71_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone72_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v10.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v10.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v10.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v11.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v2.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v20.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v1.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v19.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v10.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v11.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v11.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v11.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v2.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v20.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v2.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v20.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #8
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #37
    str x5, [x3, #400]
    lsr x6, x<digit>, #27
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #2
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #31
slothy_zone72_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone73_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v11.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v11.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v11.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v12.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v3.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v21.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v2.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v20.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v11.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v12.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v12.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v12.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v3.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v21.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v3.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v21.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #60
    str x6, [x3, #408]
    lsr x5, x<digit>, #4
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #25
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #54
    str x5, [x3, #416]
    lsr x6, x<digit>, #10
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #19
slothy_zone73_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone74_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v12.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v12.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v12.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v13.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v4.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v22.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v3.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v21.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v12.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v13.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v13.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v13.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v4.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v22.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v4.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v22.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #48
    str x6, [x3, #424]
    lsr x5, x<digit>, #16
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #13
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #42
    str x5, [x3, #432]
    lsr x6, x<digit>, #22
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #7
slothy_zone74_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone75_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v13.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v13.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v13.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v14.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v5.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v23.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v4.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v22.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v13.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v14.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v14.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v14.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v5.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v23.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v5.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v23.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #36
    str x6, [x3, #440]
    lsr x5, x<digit>, #28
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #1
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #30
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #59
    str x5, [x3, #448]
    lsr x6, x<digit>, #5
slothy_zone75_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone76_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v14.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v14.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v14.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v15.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v6.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v24.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v5.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v23.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v14.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v15.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v15.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v15.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v6.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v24.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v6.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v24.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #24
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #53
    str x6, [x3, #456]
    lsr x5, x<digit>, #11
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #18
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #47
    str x5, [x3, #464]
    lsr x6, x<digit>, #17
slothy_zone76_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone77_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v15.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v15.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v15.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v16.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v7.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v25.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v6.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v24.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v15.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v16.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v16.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v16.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v7.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v25.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v7.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v25.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #41
    str x6, [x3, #472]
    lsr x5, x<digit>, #23
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #35
    str x5, [x3, #480]
    lsr x6, x<digit>, #29
slothy_zone77_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone78_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v16.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v16.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v16.s[3]
    umlal v<coefficient_pair0>.2d, v8.2s, v17.s[0]
    umlal v<coefficient_pair0>.2d, v26.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v7.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v25.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v16.s[3]
    umlal2 v<coefficient_pair1>.2d, v8.4s, v17.s[0]
    umlal2 v<coefficient_pair1>.2d, v26.4s, v17.s[1]
    umlal v<coefficient_pair1>.2d, v8.2s, v17.s[2]
    umlal v<coefficient_pair1>.2d, v26.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #58
    str x6, [x3, #488]
    lsr x5, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #23
slothy_zone78_end:

    // Compute adjacent coefficient pairs with independent NEON accumulators.
slothy_zone79_begin:
    umull v<coefficient_pair0>.2d, v27.2s, v17.s[1]
    umlal2 v<coefficient_pair0>.2d, v8.4s, v17.s[2]
    umlal2 v<coefficient_pair0>.2d, v26.4s, v17.s[3]
    umull v<coefficient_pair1>.2d, v27.2s, v17.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x5, x5, x<digit>, lsl #52
    str x5, [x3, #496]
    lsr x6, x<digit>, #12
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x4, x<raw>, x4, lsr #29
    and x<digit>, x4, #0x1fffffff
    orr x6, x6, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x4, x<raw>, x4, lsr #29
    mov x<digit>, x4
    orr x6, x6, x<digit>, lsl #46
    str x6, [x3, #504]
slothy_zone79_end:

    // Add the two diagonal products, keeping the high carry limb.
slothy_zone80_begin:
    ldr x<lo>, [x0, #0]
    ldr x<hi>, [x0, #256]
    adds x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #512]
    ldr x<lo>, [x0, #8]
    ldr x<hi>, [x0, #264]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #520]
    ldr x<lo>, [x0, #16]
    ldr x<hi>, [x0, #272]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #528]
    ldr x<lo>, [x0, #24]
    ldr x<hi>, [x0, #280]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #536]
    ldr x<lo>, [x0, #32]
    ldr x<hi>, [x0, #288]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #544]
    ldr x<lo>, [x0, #40]
    ldr x<hi>, [x0, #296]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #552]
    ldr x<lo>, [x0, #48]
    ldr x<hi>, [x0, #304]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #560]
    ldr x<lo>, [x0, #56]
    ldr x<hi>, [x0, #312]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #568]
    ldr x<lo>, [x0, #64]
    ldr x<hi>, [x0, #320]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #576]
    ldr x<lo>, [x0, #72]
    ldr x<hi>, [x0, #328]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #584]
    ldr x<lo>, [x0, #80]
    ldr x<hi>, [x0, #336]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #592]
    ldr x<lo>, [x0, #88]
    ldr x<hi>, [x0, #344]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #600]
    ldr x<lo>, [x0, #96]
    ldr x<hi>, [x0, #352]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #608]
    ldr x<lo>, [x0, #104]
    ldr x<hi>, [x0, #360]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #616]
    ldr x<lo>, [x0, #112]
    ldr x<hi>, [x0, #368]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #624]
    ldr x<lo>, [x0, #120]
    ldr x<hi>, [x0, #376]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #632]
    cset x4, cs
slothy_zone80_end:

    // Add the two diagonal products, keeping the high carry limb.
slothy_zone81_begin:
    cmp x4, #1
    ldr x<lo>, [x0, #128]
    ldr x<hi>, [x0, #384]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #640]
    ldr x<lo>, [x0, #136]
    ldr x<hi>, [x0, #392]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #648]
    ldr x<lo>, [x0, #144]
    ldr x<hi>, [x0, #400]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #656]
    ldr x<lo>, [x0, #152]
    ldr x<hi>, [x0, #408]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #664]
    ldr x<lo>, [x0, #160]
    ldr x<hi>, [x0, #416]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #672]
    ldr x<lo>, [x0, #168]
    ldr x<hi>, [x0, #424]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #680]
    ldr x<lo>, [x0, #176]
    ldr x<hi>, [x0, #432]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #688]
    ldr x<lo>, [x0, #184]
    ldr x<hi>, [x0, #440]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #696]
    ldr x<lo>, [x0, #192]
    ldr x<hi>, [x0, #448]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #704]
    ldr x<lo>, [x0, #200]
    ldr x<hi>, [x0, #456]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #712]
    ldr x<lo>, [x0, #208]
    ldr x<hi>, [x0, #464]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #720]
    ldr x<lo>, [x0, #216]
    ldr x<hi>, [x0, #472]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #728]
    ldr x<lo>, [x0, #224]
    ldr x<hi>, [x0, #480]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #736]
    ldr x<lo>, [x0, #232]
    ldr x<hi>, [x0, #488]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #744]
    ldr x<lo>, [x0, #240]
    ldr x<hi>, [x0, #496]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #752]
    ldr x<lo>, [x0, #248]
    ldr x<hi>, [x0, #504]
    adcs x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #760]
    adc x<high>, xzr, xzr
    str x<high>, [x3, #768]
slothy_zone81_end:

    // Add the signed difference product to obtain the cross term.
slothy_zone82_begin:
    ldr x<sign>, [x3, #776]
    cmp x<sign>, #1
    ldr x<correction>, [x3, #256]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #512]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #512]
    ldr x<correction>, [x3, #264]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #520]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #520]
    ldr x<correction>, [x3, #272]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #528]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #528]
    ldr x<correction>, [x3, #280]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #536]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #536]
    ldr x<correction>, [x3, #288]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #544]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #544]
    ldr x<correction>, [x3, #296]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #552]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #552]
    ldr x<correction>, [x3, #304]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #560]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #560]
    ldr x<correction>, [x3, #312]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #568]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #568]
    ldr x<correction>, [x3, #320]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #576]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #576]
    ldr x<correction>, [x3, #328]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #584]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #584]
    ldr x<correction>, [x3, #336]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #592]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #592]
    ldr x<correction>, [x3, #344]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #600]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #600]
    ldr x<correction>, [x3, #352]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #608]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #608]
    ldr x<correction>, [x3, #360]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #616]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #616]
    ldr x<correction>, [x3, #368]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #624]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #624]
    ldr x<correction>, [x3, #376]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #632]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #632]
    cset x4, cs
slothy_zone82_end:

    // Add the signed difference product to obtain the cross term.
slothy_zone83_begin:
    ldr x<sign>, [x3, #776]
    cmp x4, #1
    ldr x<correction>, [x3, #384]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #640]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #640]
    ldr x<correction>, [x3, #392]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #648]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #648]
    ldr x<correction>, [x3, #400]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #656]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #656]
    ldr x<correction>, [x3, #408]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #664]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #664]
    ldr x<correction>, [x3, #416]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #672]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #672]
    ldr x<correction>, [x3, #424]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #680]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #680]
    ldr x<correction>, [x3, #432]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #688]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #688]
    ldr x<correction>, [x3, #440]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #696]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #696]
    ldr x<correction>, [x3, #448]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #704]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #704]
    ldr x<correction>, [x3, #456]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #712]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #712]
    ldr x<correction>, [x3, #464]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #720]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #720]
    ldr x<correction>, [x3, #472]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #728]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #728]
    ldr x<correction>, [x3, #480]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #736]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #736]
    ldr x<correction>, [x3, #488]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #744]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #744]
    ldr x<correction>, [x3, #496]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #752]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #752]
    ldr x<correction>, [x3, #504]
    eor x<correction>, x<correction>, x<sign>
    ldr x<value>, [x3, #760]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #760]
    cset x4, cs
slothy_zone83_end:

    // Add the signed difference product to obtain the cross term.
slothy_zone84_begin:
    ldr x<sign>, [x3, #776]
    cmp x4, #1
    mov x<correction>, x<sign>
    ldr x<value>, [x3, #768]
    adcs x<value>, x<value>, x<correction>
    str x<value>, [x3, #768]
slothy_zone84_end:

    // Add the cross term at the half-product offset.
slothy_zone85_begin:
    ldr x<term>, [x3, #512]
    ldr x<value>, [x0, #128]
    adds x<value>, x<value>, x<term>
    str x<value>, [x0, #128]
    ldr x<term>, [x3, #520]
    ldr x<value>, [x0, #136]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #136]
    ldr x<term>, [x3, #528]
    ldr x<value>, [x0, #144]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #144]
    ldr x<term>, [x3, #536]
    ldr x<value>, [x0, #152]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #152]
    ldr x<term>, [x3, #544]
    ldr x<value>, [x0, #160]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #160]
    ldr x<term>, [x3, #552]
    ldr x<value>, [x0, #168]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #168]
    ldr x<term>, [x3, #560]
    ldr x<value>, [x0, #176]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #176]
    ldr x<term>, [x3, #568]
    ldr x<value>, [x0, #184]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #184]
    ldr x<term>, [x3, #576]
    ldr x<value>, [x0, #192]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #192]
    ldr x<term>, [x3, #584]
    ldr x<value>, [x0, #200]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #200]
    ldr x<term>, [x3, #592]
    ldr x<value>, [x0, #208]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #208]
    ldr x<term>, [x3, #600]
    ldr x<value>, [x0, #216]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #216]
    ldr x<term>, [x3, #608]
    ldr x<value>, [x0, #224]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #224]
    ldr x<term>, [x3, #616]
    ldr x<value>, [x0, #232]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #232]
    ldr x<term>, [x3, #624]
    ldr x<value>, [x0, #240]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #240]
    ldr x<term>, [x3, #632]
    ldr x<value>, [x0, #248]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #248]
    cset x4, cs
slothy_zone85_end:

    // Add the cross term at the half-product offset.
slothy_zone86_begin:
    cmp x4, #1
    ldr x<term>, [x3, #640]
    ldr x<value>, [x0, #256]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #256]
    ldr x<term>, [x3, #648]
    ldr x<value>, [x0, #264]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #264]
    ldr x<term>, [x3, #656]
    ldr x<value>, [x0, #272]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #272]
    ldr x<term>, [x3, #664]
    ldr x<value>, [x0, #280]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #280]
    ldr x<term>, [x3, #672]
    ldr x<value>, [x0, #288]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #288]
    ldr x<term>, [x3, #680]
    ldr x<value>, [x0, #296]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #296]
    ldr x<term>, [x3, #688]
    ldr x<value>, [x0, #304]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #304]
    ldr x<term>, [x3, #696]
    ldr x<value>, [x0, #312]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #312]
    ldr x<term>, [x3, #704]
    ldr x<value>, [x0, #320]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #320]
    ldr x<term>, [x3, #712]
    ldr x<value>, [x0, #328]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #328]
    ldr x<term>, [x3, #720]
    ldr x<value>, [x0, #336]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #336]
    ldr x<term>, [x3, #728]
    ldr x<value>, [x0, #344]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #344]
    ldr x<term>, [x3, #736]
    ldr x<value>, [x0, #352]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #352]
    ldr x<term>, [x3, #744]
    ldr x<value>, [x0, #360]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #360]
    ldr x<term>, [x3, #752]
    ldr x<value>, [x0, #368]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #368]
    ldr x<term>, [x3, #760]
    ldr x<value>, [x0, #376]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #376]
    cset x4, cs
slothy_zone86_end:

    // Add the cross term at the half-product offset.
slothy_zone87_begin:
    cmp x4, #1
    ldr x<term>, [x3, #768]
    ldr x<value>, [x0, #384]
    adcs x<value>, x<value>, x<term>
    str x<value>, [x0, #384]
    ldr x<value>, [x0, #392]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #392]
    ldr x<value>, [x0, #400]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #400]
    ldr x<value>, [x0, #408]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #408]
    ldr x<value>, [x0, #416]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #416]
    ldr x<value>, [x0, #424]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #424]
    ldr x<value>, [x0, #432]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #432]
    ldr x<value>, [x0, #440]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #440]
    ldr x<value>, [x0, #448]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #448]
    ldr x<value>, [x0, #456]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #456]
    ldr x<value>, [x0, #464]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #464]
    ldr x<value>, [x0, #472]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #472]
    ldr x<value>, [x0, #480]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #480]
    ldr x<value>, [x0, #488]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #488]
    ldr x<value>, [x0, #496]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #496]
    ldr x<value>, [x0, #504]
    adcs x<value>, x<value>, xzr
    str x<value>, [x0, #504]
slothy_zone87_end:
    add sp, sp, #784
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
