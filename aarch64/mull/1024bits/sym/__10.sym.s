// @id: mull_1024bits__10
// @tags: karatsuba, neon, radix30, signed-differences, scatter-output
// @parent: mull_1024bits__0
// @note: Full 1024-bit signed-block Karatsuba with radix-2^30 NEON 256-bit leaves and register-resident output scatter.

// ABI: x0 = out[32], x1 = a[16], x2 = b[16].
// Full unsigned little-endian product; disjoint eight-byte-aligned buffers.
// Each region computes a leaf entirely in registers and updates the mathematical output.
// Signed scatter is finite-width arithmetic modulo the full output width.
// Diagonal 512-bit tiles need at most one public carry word above each tile.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    adr x3, mul1024_poly_shifts__10
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
    stp xzr, xzr, [x0, #0]
    stp xzr, xzr, [x0, #16]
    stp xzr, xzr, [x0, #32]
    stp xzr, xzr, [x0, #48]
    stp xzr, xzr, [x0, #64]
    stp xzr, xzr, [x0, #80]
    stp xzr, xzr, [x0, #96]
    stp xzr, xzr, [x0, #112]
    stp xzr, xzr, [x0, #128]
    stp xzr, xzr, [x0, #144]
    stp xzr, xzr, [x0, #160]
    stp xzr, xzr, [x0, #176]
    stp xzr, xzr, [x0, #192]
    stp xzr, xzr, [x0, #208]
    stp xzr, xzr, [x0, #224]
    stp xzr, xzr, [x0, #240]

// Leaf 0: A chunks (0,), B chunks (0,), coefficient 1.
slothy_zone0_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<nv_aorig0>, q<nv_aorig1>, [x1, #0]
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<nv_borig0>, q<nv_borig1>, [x2, #0]
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 0; public propagation ends at limb 32.
    ldr x<old>, [x0, #0]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #0]
    ldr x<old>, [x0, #8]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #8]
    ldr x<old>, [x0, #16]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #16]
    ldr x<old>, [x0, #24]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #24]
    ldr x<old>, [x0, #32]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #32]
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #40]
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #48]
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #56]
    ldr x<old>, [x0, #64]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 256; public propagation ends at limb 32.
    ldr x<old>, [x0, #32]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #32]
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #40]
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #48]
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #56]
    ldr x<old>, [x0, #64]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 512; public propagation ends at limb 32.
    ldr x<old>, [x0, #64]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    ldr x<old>, [x0, #96]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
slothy_zone0_end:

// Leaf 1: A chunks (1,), B chunks (1,), coefficient 1.
slothy_zone1_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<nv_aorig0>, q<nv_aorig1>, [x1, #32]
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<nv_borig0>, q<nv_borig1>, [x2, #32]
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 256; public propagation ends at limb 32.
    ldr x<old>, [x0, #32]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #32]
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #40]
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #48]
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #56]
    ldr x<old>, [x0, #64]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 512; public propagation ends at limb 32.
    ldr x<old>, [x0, #64]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    ldr x<old>, [x0, #96]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1024; public propagation ends at limb 32.
    ldr x<old>, [x0, #128]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
slothy_zone1_end:

// Leaf 2: A chunks (1, 0), B chunks (1, 0), coefficient -1.
slothy_zone2_begin:
    // Form the exact absolute 256-bit difference of input chunks 1 and 0.
    ldr x<read_hi>, [x1, #32]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #40]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #48]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #56]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 1 and 0.
    ldr x<read_hi>, [x2, #32]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #40]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #48]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #56]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 256; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #32]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #32]
    ldr x<old>, [x0, #40]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #40]
    ldr x<old>, [x0, #48]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #48]
    ldr x<old>, [x0, #56]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #56]
    ldr x<old>, [x0, #64]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone2_end:

// Leaf 3: A chunks (2,), B chunks (2,), coefficient 1.
slothy_zone3_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<nv_aorig0>, q<nv_aorig1>, [x1, #64]
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<nv_borig0>, q<nv_borig1>, [x2, #64]
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 512; public propagation ends at limb 32.
    ldr x<old>, [x0, #64]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    ldr x<old>, [x0, #96]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1024; public propagation ends at limb 32.
    ldr x<old>, [x0, #128]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1280; public propagation ends at limb 32.
    ldr x<old>, [x0, #160]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
slothy_zone3_end:

// Leaf 4: A chunks (3,), B chunks (3,), coefficient 1.
slothy_zone4_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<nv_aorig0>, q<nv_aorig1>, [x1, #96]
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<nv_borig0>, q<nv_borig1>, [x2, #96]
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    ldr x<old>, [x0, #96]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1024; public propagation ends at limb 32.
    ldr x<old>, [x0, #128]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1280; public propagation ends at limb 32.
    ldr x<old>, [x0, #160]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<product7>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1536; public propagation ends at limb 32.
    ldr x<old>, [x0, #192]
    adds x<old>, x<old>, x<product0>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<product1>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<product2>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<product3>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<product4>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<product5>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<product6>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<product7>
    str x<old>, [x0, #248]
slothy_zone4_end:

// Leaf 5: A chunks (3, 2), B chunks (3, 2), coefficient -1.
slothy_zone5_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 2.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #64]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #72]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #80]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #88]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 2.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #64]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #72]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #80]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #88]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
    // Accumulate this product at bit 1280; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #160]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone5_end:

// Leaf 6: A chunks (2, 0), B chunks (2, 0), coefficient -1.
slothy_zone6_begin:
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x1, #64]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #72]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #80]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #88]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x2, #64]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #72]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #80]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #88]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 512; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #64]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #64]
    ldr x<old>, [x0, #72]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #72]
    ldr x<old>, [x0, #80]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #80]
    ldr x<old>, [x0, #88]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #88]
    ldr x<old>, [x0, #96]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone6_end:

// Leaf 7: A chunks (2, 0), B chunks (3, 1), coefficient -1.
slothy_zone7_begin:
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x1, #64]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #72]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #80]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #88]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #32]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #40]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #48]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #56]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone7_end:

// Leaf 8: A chunks (3, 1), B chunks (2, 0), coefficient -1.
slothy_zone8_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #32]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #40]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #48]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #56]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x2, #64]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #72]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #80]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #88]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96]
    ldr x<old>, [x0, #104]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104]
    ldr x<old>, [x0, #112]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112]
    ldr x<old>, [x0, #120]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120]
    ldr x<old>, [x0, #128]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone8_end:

// Leaf 9: A chunks (3, 1), B chunks (3, 1), coefficient -1.
slothy_zone9_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #32]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #40]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #48]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #56]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #32]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #40]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #48]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #56]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<nv_zero>.16b, #0
    movi v<nv_mask>.16b, #255
    ushr v<nv_mask>.4s, v<nv_mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ins v<nv_aorig0>.d[0], x<a0>
    ins v<nv_aorig0>.d[1], x<a1>
    ins v<nv_aorig1>.d[0], x<a2>
    ins v<nv_aorig1>.d[1], x<a3>
    ext v<nv_aprev>.16b, v<nv_zero>.16b, v<nv_aorig0>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig0>.4s, v28.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v29.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a0>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ext v<nv_aprev>.16b, v<nv_aorig0>.16b, v<nv_aorig1>.16b, #12
    ushl v<nv_alo>.4s, v<nv_aorig1>.4s, v30.4s
    ushl v<nv_ahi>.4s, v<nv_aprev>.4s, v31.4s
    orr v<nv_alo>.16b, v<nv_alo>.16b, v<nv_ahi>.16b
    and v<nv_a1>.16b, v<nv_alo>.16b, v<nv_mask>.16b
    ushr v<nv_ahi>.4s, v<nv_aorig1>.4s, #16
    ext v<nv_a2>.16b, v<nv_ahi>.16b, v<nv_zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ins v<nv_borig0>.d[0], x<b0>
    ins v<nv_borig0>.d[1], x<b1>
    ins v<nv_borig1>.d[0], x<b2>
    ins v<nv_borig1>.d[1], x<b3>
    ext v<nv_bprev>.16b, v<nv_zero>.16b, v<nv_borig0>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig0>.4s, v28.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v29.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b0>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ext v<nv_bprev>.16b, v<nv_borig0>.16b, v<nv_borig1>.16b, #12
    ushl v<nv_blo>.4s, v<nv_borig1>.4s, v30.4s
    ushl v<nv_bhi>.4s, v<nv_bprev>.4s, v31.4s
    orr v<nv_blo>.16b, v<nv_blo>.16b, v<nv_bhi>.16b
    and v<nv_b1>.16b, v<nv_blo>.16b, v<nv_mask>.16b
    ushr v<nv_bhi>.4s, v<nv_borig1>.4s, #16
    ext v<nv_b2>.16b, v<nv_bhi>.16b, v<nv_zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<nv_s0>.16b, v<nv_zero>.16b, v<nv_a0>.16b, #12
    ext v<nv_s1>.16b, v<nv_a0>.16b, v<nv_a1>.16b, #12
    ext v<nv_s2>.16b, v<nv_a1>.16b, v<nv_a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<nv_c4>.2d, v<nv_a0>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c5>.2d, v<nv_a0>.4s, v<nv_b2>.s[0]
    umull v<nv_c6>.2d, v<nv_a1>.2s, v<nv_b2>.s[0]
    umull2 v<nv_c7>.2d, v<nv_a1>.4s, v<nv_b2>.s[0]
    umull v<nv_c8>.2d, v<nv_a2>.2s, v<nv_b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<nv_c3>.2d, v<nv_s0>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s0>.4s, v<nv_b1>.s[3]
    umlal v<nv_c5>.2d, v<nv_s1>.2s, v<nv_b1>.s[3]
    umlal2 v<nv_c6>.2d, v<nv_s1>.4s, v<nv_b1>.s[3]
    umlal v<nv_c7>.2d, v<nv_s2>.2s, v<nv_b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<nv_c3>.2d, v<nv_a0>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a0>.4s, v<nv_b1>.s[2]
    umlal v<nv_c5>.2d, v<nv_a1>.2s, v<nv_b1>.s[2]
    umlal2 v<nv_c6>.2d, v<nv_a1>.4s, v<nv_b1>.s[2]
    umlal v<nv_c7>.2d, v<nv_a2>.2s, v<nv_b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<nv_c2>.2d, v<nv_s0>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s0>.4s, v<nv_b1>.s[1]
    umlal v<nv_c4>.2d, v<nv_s1>.2s, v<nv_b1>.s[1]
    umlal2 v<nv_c5>.2d, v<nv_s1>.4s, v<nv_b1>.s[1]
    umlal v<nv_c6>.2d, v<nv_s2>.2s, v<nv_b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<nv_c2>.2d, v<nv_a0>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a0>.4s, v<nv_b1>.s[0]
    umlal v<nv_c4>.2d, v<nv_a1>.2s, v<nv_b1>.s[0]
    umlal2 v<nv_c5>.2d, v<nv_a1>.4s, v<nv_b1>.s[0]
    umlal v<nv_c6>.2d, v<nv_a2>.2s, v<nv_b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<nv_c1>.2d, v<nv_s0>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c2>.2d, v<nv_s0>.4s, v<nv_b0>.s[3]
    umlal v<nv_c3>.2d, v<nv_s1>.2s, v<nv_b0>.s[3]
    umlal2 v<nv_c4>.2d, v<nv_s1>.4s, v<nv_b0>.s[3]
    umlal v<nv_c5>.2d, v<nv_s2>.2s, v<nv_b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<nv_c1>.2d, v<nv_a0>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c2>.2d, v<nv_a0>.4s, v<nv_b0>.s[2]
    umlal v<nv_c3>.2d, v<nv_a1>.2s, v<nv_b0>.s[2]
    umlal2 v<nv_c4>.2d, v<nv_a1>.4s, v<nv_b0>.s[2]
    umlal v<nv_c5>.2d, v<nv_a2>.2s, v<nv_b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<nv_c0>.2d, v<nv_s0>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c1>.2d, v<nv_s0>.4s, v<nv_b0>.s[1]
    umlal v<nv_c2>.2d, v<nv_s1>.2s, v<nv_b0>.s[1]
    umlal2 v<nv_c3>.2d, v<nv_s1>.4s, v<nv_b0>.s[1]
    umlal v<nv_c4>.2d, v<nv_s2>.2s, v<nv_b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<nv_c0>.2d, v<nv_a0>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c1>.2d, v<nv_a0>.4s, v<nv_b0>.s[0]
    umlal v<nv_c2>.2d, v<nv_a1>.2s, v<nv_b0>.s[0]
    umlal2 v<nv_c3>.2d, v<nv_a1>.4s, v<nv_b0>.s[0]
    umlal v<nv_c4>.2d, v<nv_a2>.2s, v<nv_b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<nv_c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<nv_c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<nv_c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    mov x<product0>, x<packed0>
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<nv_c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<nv_c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    mov x<product1>, x<packed1>
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<nv_c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<nv_c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    mov x<product2>, x<packed0>
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<nv_c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<nv_c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    mov x<product3>, x<packed1>
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<nv_c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<nv_c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    mov x<product4>, x<packed0>
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<nv_c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<nv_c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    mov x<product5>, x<packed1>
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<nv_c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<nv_c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    mov x<product6>, x<packed0>
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<nv_c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<nv_c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    mov x<product7>, x<packed1>
    // Accumulate this product at bit 1024; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #128]
    eor x<signed_digit>, x<product0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128]
    ldr x<old>, [x0, #136]
    eor x<signed_digit>, x<product1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136]
    ldr x<old>, [x0, #144]
    eor x<signed_digit>, x<product2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144]
    ldr x<old>, [x0, #152]
    eor x<signed_digit>, x<product3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152]
    ldr x<old>, [x0, #160]
    eor x<signed_digit>, x<product4>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #160]
    ldr x<old>, [x0, #168]
    eor x<signed_digit>, x<product5>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #168]
    ldr x<old>, [x0, #176]
    eor x<signed_digit>, x<product6>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #176]
    ldr x<old>, [x0, #184]
    eor x<signed_digit>, x<product7>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #184]
    ldr x<old>, [x0, #192]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192]
    ldr x<old>, [x0, #200]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200]
    ldr x<old>, [x0, #208]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208]
    ldr x<old>, [x0, #216]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216]
    ldr x<old>, [x0, #224]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224]
    ldr x<old>, [x0, #232]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232]
    ldr x<old>, [x0, #240]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240]
    ldr x<old>, [x0, #248]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248]
slothy_zone9_end:
    ret
.size mul1024, .-mul1024
.section .rodata
.p2align 4
mul1024_poly_shifts__10:
    .word 0, 2, 4, 6
    .word -32, -30, -28, -26
    .word 8, 10, 12, 14
    .word -24, -22, -20, -18
.section .note.GNU-stack,"",%progbits
