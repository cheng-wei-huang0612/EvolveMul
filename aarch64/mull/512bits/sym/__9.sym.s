// @id: mull_512bits__9
// @tags: comba, neon, radix30, tiled256, output-accumulation
// @parent: mull_512bits__0
// @note: Diagonal 256-bit tiles with NEON radix-2^30 convolution and output-space partial sums.

// ABI: x0 = out[16], x1 = a[8], x2 = b[8].
// Disjoint, eight-byte-aligned buffers; complete unsigned little-endian product.
// Each region computes a complete block product in registers, then adds it to out.
// Only the fixed public pointers and mathematical output partial sums cross regions.
// Diagonal order bounds the one extra carry word by the public tile count.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    adr x3, mul512_shifts__9
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
    // Initialize the canonical output accumulator, not a scratch/spill buffer.
    stp xzr, xzr, [x0, #0]
    stp xzr, xzr, [x0, #16]
    stp xzr, xzr, [x0, #32]
    stp xzr, xzr, [x0, #48]
    stp xzr, xzr, [x0, #64]
    stp xzr, xzr, [x0, #80]
    stp xzr, xzr, [x0, #96]
    stp xzr, xzr, [x0, #112]

// Output column 0: tile A[0] * B[0].
slothy_zone0_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<zero>.16b, #0
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<aorig0>, q<aorig1>, [x1, #0]
    ext v<aprev>.16b, v<zero>.16b, v<aorig0>.16b, #12
    ushl v<alo>.4s, v<aorig0>.4s, v28.4s
    ushl v<ahi>.4s, v<aprev>.4s, v29.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a0>.16b, v<alo>.16b, v<mask>.16b
    ext v<aprev>.16b, v<aorig0>.16b, v<aorig1>.16b, #12
    ushl v<alo>.4s, v<aorig1>.4s, v30.4s
    ushl v<ahi>.4s, v<aprev>.4s, v31.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a1>.16b, v<alo>.16b, v<mask>.16b
    ushr v<ahi>.4s, v<aorig1>.4s, #16
    ext v<a2>.16b, v<ahi>.16b, v<zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<borig0>, q<borig1>, [x2, #0]
    ext v<bprev>.16b, v<zero>.16b, v<borig0>.16b, #12
    ushl v<blo>.4s, v<borig0>.4s, v28.4s
    ushl v<bhi>.4s, v<bprev>.4s, v29.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b0>.16b, v<blo>.16b, v<mask>.16b
    ext v<bprev>.16b, v<borig0>.16b, v<borig1>.16b, #12
    ushl v<blo>.4s, v<borig1>.4s, v30.4s
    ushl v<bhi>.4s, v<bprev>.4s, v31.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b1>.16b, v<blo>.16b, v<mask>.16b
    ushr v<bhi>.4s, v<borig1>.4s, #16
    ext v<b2>.16b, v<bhi>.16b, v<zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<c4>.2d, v<a0>.2s, v<b2>.s[0]
    umull2 v<c5>.2d, v<a0>.4s, v<b2>.s[0]
    umull v<c6>.2d, v<a1>.2s, v<b2>.s[0]
    umull2 v<c7>.2d, v<a1>.4s, v<b2>.s[0]
    umull v<c8>.2d, v<a2>.2s, v<b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<c3>.2d, v<s0>.2s, v<b1>.s[3]
    umlal2 v<c4>.2d, v<s0>.4s, v<b1>.s[3]
    umlal v<c5>.2d, v<s1>.2s, v<b1>.s[3]
    umlal2 v<c6>.2d, v<s1>.4s, v<b1>.s[3]
    umlal v<c7>.2d, v<s2>.2s, v<b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<c3>.2d, v<a0>.2s, v<b1>.s[2]
    umlal2 v<c4>.2d, v<a0>.4s, v<b1>.s[2]
    umlal v<c5>.2d, v<a1>.2s, v<b1>.s[2]
    umlal2 v<c6>.2d, v<a1>.4s, v<b1>.s[2]
    umlal v<c7>.2d, v<a2>.2s, v<b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<c2>.2d, v<s0>.2s, v<b1>.s[1]
    umlal2 v<c3>.2d, v<s0>.4s, v<b1>.s[1]
    umlal v<c4>.2d, v<s1>.2s, v<b1>.s[1]
    umlal2 v<c5>.2d, v<s1>.4s, v<b1>.s[1]
    umlal v<c6>.2d, v<s2>.2s, v<b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<c2>.2d, v<a0>.2s, v<b1>.s[0]
    umlal2 v<c3>.2d, v<a0>.4s, v<b1>.s[0]
    umlal v<c4>.2d, v<a1>.2s, v<b1>.s[0]
    umlal2 v<c5>.2d, v<a1>.4s, v<b1>.s[0]
    umlal v<c6>.2d, v<a2>.2s, v<b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<c1>.2d, v<s0>.2s, v<b0>.s[3]
    umlal2 v<c2>.2d, v<s0>.4s, v<b0>.s[3]
    umlal v<c3>.2d, v<s1>.2s, v<b0>.s[3]
    umlal2 v<c4>.2d, v<s1>.4s, v<b0>.s[3]
    umlal v<c5>.2d, v<s2>.2s, v<b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<c1>.2d, v<a0>.2s, v<b0>.s[2]
    umlal2 v<c2>.2d, v<a0>.4s, v<b0>.s[2]
    umlal v<c3>.2d, v<a1>.2s, v<b0>.s[2]
    umlal2 v<c4>.2d, v<a1>.4s, v<b0>.s[2]
    umlal v<c5>.2d, v<a2>.2s, v<b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<c0>.2d, v<s0>.2s, v<b0>.s[1]
    umlal2 v<c1>.2d, v<s0>.4s, v<b0>.s[1]
    umlal v<c2>.2d, v<s1>.2s, v<b0>.s[1]
    umlal2 v<c3>.2d, v<s1>.4s, v<b0>.s[1]
    umlal v<c4>.2d, v<s2>.2s, v<b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<c0>.2d, v<a0>.2s, v<b0>.s[0]
    umlal2 v<c1>.2d, v<a0>.4s, v<b0>.s[0]
    umlal v<c2>.2d, v<a1>.2s, v<b0>.s[0]
    umlal2 v<c3>.2d, v<a1>.4s, v<b0>.s[0]
    umlal v<c4>.2d, v<a2>.2s, v<b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #0]
    adds x<old>, x<old>, x<packed0>
    str x<old>, [x0, #0]
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #8]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #8]
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #16]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #16]
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #24]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #24]
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #32]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #32]
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #40]
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #48]
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #56]
    // The carry word is at most the number of tiles in this diagonal.
    ldr x<old>, [x0, #64]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #64]
slothy_zone0_end:

// Output column 1: tile A[0] * B[1].
slothy_zone1_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<zero>.16b, #0
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<aorig0>, q<aorig1>, [x1, #0]
    ext v<aprev>.16b, v<zero>.16b, v<aorig0>.16b, #12
    ushl v<alo>.4s, v<aorig0>.4s, v28.4s
    ushl v<ahi>.4s, v<aprev>.4s, v29.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a0>.16b, v<alo>.16b, v<mask>.16b
    ext v<aprev>.16b, v<aorig0>.16b, v<aorig1>.16b, #12
    ushl v<alo>.4s, v<aorig1>.4s, v30.4s
    ushl v<ahi>.4s, v<aprev>.4s, v31.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a1>.16b, v<alo>.16b, v<mask>.16b
    ushr v<ahi>.4s, v<aorig1>.4s, #16
    ext v<a2>.16b, v<ahi>.16b, v<zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<borig0>, q<borig1>, [x2, #32]
    ext v<bprev>.16b, v<zero>.16b, v<borig0>.16b, #12
    ushl v<blo>.4s, v<borig0>.4s, v28.4s
    ushl v<bhi>.4s, v<bprev>.4s, v29.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b0>.16b, v<blo>.16b, v<mask>.16b
    ext v<bprev>.16b, v<borig0>.16b, v<borig1>.16b, #12
    ushl v<blo>.4s, v<borig1>.4s, v30.4s
    ushl v<bhi>.4s, v<bprev>.4s, v31.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b1>.16b, v<blo>.16b, v<mask>.16b
    ushr v<bhi>.4s, v<borig1>.4s, #16
    ext v<b2>.16b, v<bhi>.16b, v<zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<c4>.2d, v<a0>.2s, v<b2>.s[0]
    umull2 v<c5>.2d, v<a0>.4s, v<b2>.s[0]
    umull v<c6>.2d, v<a1>.2s, v<b2>.s[0]
    umull2 v<c7>.2d, v<a1>.4s, v<b2>.s[0]
    umull v<c8>.2d, v<a2>.2s, v<b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<c3>.2d, v<s0>.2s, v<b1>.s[3]
    umlal2 v<c4>.2d, v<s0>.4s, v<b1>.s[3]
    umlal v<c5>.2d, v<s1>.2s, v<b1>.s[3]
    umlal2 v<c6>.2d, v<s1>.4s, v<b1>.s[3]
    umlal v<c7>.2d, v<s2>.2s, v<b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<c3>.2d, v<a0>.2s, v<b1>.s[2]
    umlal2 v<c4>.2d, v<a0>.4s, v<b1>.s[2]
    umlal v<c5>.2d, v<a1>.2s, v<b1>.s[2]
    umlal2 v<c6>.2d, v<a1>.4s, v<b1>.s[2]
    umlal v<c7>.2d, v<a2>.2s, v<b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<c2>.2d, v<s0>.2s, v<b1>.s[1]
    umlal2 v<c3>.2d, v<s0>.4s, v<b1>.s[1]
    umlal v<c4>.2d, v<s1>.2s, v<b1>.s[1]
    umlal2 v<c5>.2d, v<s1>.4s, v<b1>.s[1]
    umlal v<c6>.2d, v<s2>.2s, v<b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<c2>.2d, v<a0>.2s, v<b1>.s[0]
    umlal2 v<c3>.2d, v<a0>.4s, v<b1>.s[0]
    umlal v<c4>.2d, v<a1>.2s, v<b1>.s[0]
    umlal2 v<c5>.2d, v<a1>.4s, v<b1>.s[0]
    umlal v<c6>.2d, v<a2>.2s, v<b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<c1>.2d, v<s0>.2s, v<b0>.s[3]
    umlal2 v<c2>.2d, v<s0>.4s, v<b0>.s[3]
    umlal v<c3>.2d, v<s1>.2s, v<b0>.s[3]
    umlal2 v<c4>.2d, v<s1>.4s, v<b0>.s[3]
    umlal v<c5>.2d, v<s2>.2s, v<b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<c1>.2d, v<a0>.2s, v<b0>.s[2]
    umlal2 v<c2>.2d, v<a0>.4s, v<b0>.s[2]
    umlal v<c3>.2d, v<a1>.2s, v<b0>.s[2]
    umlal2 v<c4>.2d, v<a1>.4s, v<b0>.s[2]
    umlal v<c5>.2d, v<a2>.2s, v<b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<c0>.2d, v<s0>.2s, v<b0>.s[1]
    umlal2 v<c1>.2d, v<s0>.4s, v<b0>.s[1]
    umlal v<c2>.2d, v<s1>.2s, v<b0>.s[1]
    umlal2 v<c3>.2d, v<s1>.4s, v<b0>.s[1]
    umlal v<c4>.2d, v<s2>.2s, v<b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<c0>.2d, v<a0>.2s, v<b0>.s[0]
    umlal2 v<c1>.2d, v<a0>.4s, v<b0>.s[0]
    umlal v<c2>.2d, v<a1>.2s, v<b0>.s[0]
    umlal2 v<c3>.2d, v<a1>.4s, v<b0>.s[0]
    umlal v<c4>.2d, v<a2>.2s, v<b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #32]
    adds x<old>, x<old>, x<packed0>
    str x<old>, [x0, #32]
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #40]
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #48]
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #56]
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #64]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #64]
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #72]
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #80]
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #88]
    // The carry word is at most the number of tiles in this diagonal.
    ldr x<old>, [x0, #96]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #96]
slothy_zone1_end:

// Output column 1: tile A[1] * B[0].
slothy_zone2_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<zero>.16b, #0
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<aorig0>, q<aorig1>, [x1, #32]
    ext v<aprev>.16b, v<zero>.16b, v<aorig0>.16b, #12
    ushl v<alo>.4s, v<aorig0>.4s, v28.4s
    ushl v<ahi>.4s, v<aprev>.4s, v29.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a0>.16b, v<alo>.16b, v<mask>.16b
    ext v<aprev>.16b, v<aorig0>.16b, v<aorig1>.16b, #12
    ushl v<alo>.4s, v<aorig1>.4s, v30.4s
    ushl v<ahi>.4s, v<aprev>.4s, v31.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a1>.16b, v<alo>.16b, v<mask>.16b
    ushr v<ahi>.4s, v<aorig1>.4s, #16
    ext v<a2>.16b, v<ahi>.16b, v<zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<borig0>, q<borig1>, [x2, #0]
    ext v<bprev>.16b, v<zero>.16b, v<borig0>.16b, #12
    ushl v<blo>.4s, v<borig0>.4s, v28.4s
    ushl v<bhi>.4s, v<bprev>.4s, v29.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b0>.16b, v<blo>.16b, v<mask>.16b
    ext v<bprev>.16b, v<borig0>.16b, v<borig1>.16b, #12
    ushl v<blo>.4s, v<borig1>.4s, v30.4s
    ushl v<bhi>.4s, v<bprev>.4s, v31.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b1>.16b, v<blo>.16b, v<mask>.16b
    ushr v<bhi>.4s, v<borig1>.4s, #16
    ext v<b2>.16b, v<bhi>.16b, v<zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<c4>.2d, v<a0>.2s, v<b2>.s[0]
    umull2 v<c5>.2d, v<a0>.4s, v<b2>.s[0]
    umull v<c6>.2d, v<a1>.2s, v<b2>.s[0]
    umull2 v<c7>.2d, v<a1>.4s, v<b2>.s[0]
    umull v<c8>.2d, v<a2>.2s, v<b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<c3>.2d, v<s0>.2s, v<b1>.s[3]
    umlal2 v<c4>.2d, v<s0>.4s, v<b1>.s[3]
    umlal v<c5>.2d, v<s1>.2s, v<b1>.s[3]
    umlal2 v<c6>.2d, v<s1>.4s, v<b1>.s[3]
    umlal v<c7>.2d, v<s2>.2s, v<b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<c3>.2d, v<a0>.2s, v<b1>.s[2]
    umlal2 v<c4>.2d, v<a0>.4s, v<b1>.s[2]
    umlal v<c5>.2d, v<a1>.2s, v<b1>.s[2]
    umlal2 v<c6>.2d, v<a1>.4s, v<b1>.s[2]
    umlal v<c7>.2d, v<a2>.2s, v<b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<c2>.2d, v<s0>.2s, v<b1>.s[1]
    umlal2 v<c3>.2d, v<s0>.4s, v<b1>.s[1]
    umlal v<c4>.2d, v<s1>.2s, v<b1>.s[1]
    umlal2 v<c5>.2d, v<s1>.4s, v<b1>.s[1]
    umlal v<c6>.2d, v<s2>.2s, v<b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<c2>.2d, v<a0>.2s, v<b1>.s[0]
    umlal2 v<c3>.2d, v<a0>.4s, v<b1>.s[0]
    umlal v<c4>.2d, v<a1>.2s, v<b1>.s[0]
    umlal2 v<c5>.2d, v<a1>.4s, v<b1>.s[0]
    umlal v<c6>.2d, v<a2>.2s, v<b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<c1>.2d, v<s0>.2s, v<b0>.s[3]
    umlal2 v<c2>.2d, v<s0>.4s, v<b0>.s[3]
    umlal v<c3>.2d, v<s1>.2s, v<b0>.s[3]
    umlal2 v<c4>.2d, v<s1>.4s, v<b0>.s[3]
    umlal v<c5>.2d, v<s2>.2s, v<b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<c1>.2d, v<a0>.2s, v<b0>.s[2]
    umlal2 v<c2>.2d, v<a0>.4s, v<b0>.s[2]
    umlal v<c3>.2d, v<a1>.2s, v<b0>.s[2]
    umlal2 v<c4>.2d, v<a1>.4s, v<b0>.s[2]
    umlal v<c5>.2d, v<a2>.2s, v<b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<c0>.2d, v<s0>.2s, v<b0>.s[1]
    umlal2 v<c1>.2d, v<s0>.4s, v<b0>.s[1]
    umlal v<c2>.2d, v<s1>.2s, v<b0>.s[1]
    umlal2 v<c3>.2d, v<s1>.4s, v<b0>.s[1]
    umlal v<c4>.2d, v<s2>.2s, v<b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<c0>.2d, v<a0>.2s, v<b0>.s[0]
    umlal2 v<c1>.2d, v<a0>.4s, v<b0>.s[0]
    umlal v<c2>.2d, v<a1>.2s, v<b0>.s[0]
    umlal2 v<c3>.2d, v<a1>.4s, v<b0>.s[0]
    umlal v<c4>.2d, v<a2>.2s, v<b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #32]
    adds x<old>, x<old>, x<packed0>
    str x<old>, [x0, #32]
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #40]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #40]
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #48]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #48]
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #56]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #56]
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #64]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #64]
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #72]
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #80]
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #88]
    // The carry word is at most the number of tiles in this diagonal.
    ldr x<old>, [x0, #96]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #96]
slothy_zone2_end:

// Output column 2: tile A[1] * B[1].
slothy_zone3_begin:
    // Nine radix-2^30 digits represent each input; the top digit has 16 bits.
    // A coefficient contains at most nine 30x30 products, so it fits in 64 bits.
    
    movi v<zero>.16b, #0
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #2
    
    // Unpack a: a0 contains digits 0..3; a1 holds 4..7; a2 holds 8,0,0,0.
    ldp q<aorig0>, q<aorig1>, [x1, #32]
    ext v<aprev>.16b, v<zero>.16b, v<aorig0>.16b, #12
    ushl v<alo>.4s, v<aorig0>.4s, v28.4s
    ushl v<ahi>.4s, v<aprev>.4s, v29.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a0>.16b, v<alo>.16b, v<mask>.16b
    ext v<aprev>.16b, v<aorig0>.16b, v<aorig1>.16b, #12
    ushl v<alo>.4s, v<aorig1>.4s, v30.4s
    ushl v<ahi>.4s, v<aprev>.4s, v31.4s
    orr v<alo>.16b, v<alo>.16b, v<ahi>.16b
    and v<a1>.16b, v<alo>.16b, v<mask>.16b
    ushr v<ahi>.4s, v<aorig1>.4s, #16
    ext v<a2>.16b, v<ahi>.16b, v<zero>.16b, #12
    
    // Unpack b: b0 contains digits 0..3; b1 holds 4..7; b2 holds 8,0,0,0.
    ldp q<borig0>, q<borig1>, [x2, #32]
    ext v<bprev>.16b, v<zero>.16b, v<borig0>.16b, #12
    ushl v<blo>.4s, v<borig0>.4s, v28.4s
    ushl v<bhi>.4s, v<bprev>.4s, v29.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b0>.16b, v<blo>.16b, v<mask>.16b
    ext v<bprev>.16b, v<borig0>.16b, v<borig1>.16b, #12
    ushl v<blo>.4s, v<borig1>.4s, v30.4s
    ushl v<bhi>.4s, v<bprev>.4s, v31.4s
    orr v<blo>.16b, v<blo>.16b, v<bhi>.16b
    and v<b1>.16b, v<blo>.16b, v<mask>.16b
    ushr v<bhi>.4s, v<borig1>.4s, #16
    ext v<b2>.16b, v<bhi>.16b, v<zero>.16b, #12
    
    // Odd multiplier digits need an A stream shifted by one 32-bit lane.
    // s0=[0,a0,a1,a2], s1=[a3,a4,a5,a6], s2=[a7,a8,0,0].
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    
    // Convolution: vector cK holds coefficients c[2K] and c[2K+1].
    
    // Accumulate the contribution of multiplier digit b[8].
    umull v<c4>.2d, v<a0>.2s, v<b2>.s[0]
    umull2 v<c5>.2d, v<a0>.4s, v<b2>.s[0]
    umull v<c6>.2d, v<a1>.2s, v<b2>.s[0]
    umull2 v<c7>.2d, v<a1>.4s, v<b2>.s[0]
    umull v<c8>.2d, v<a2>.2s, v<b2>.s[0]
    
    // Accumulate the contribution of multiplier digit b[7].
    umull v<c3>.2d, v<s0>.2s, v<b1>.s[3]
    umlal2 v<c4>.2d, v<s0>.4s, v<b1>.s[3]
    umlal v<c5>.2d, v<s1>.2s, v<b1>.s[3]
    umlal2 v<c6>.2d, v<s1>.4s, v<b1>.s[3]
    umlal v<c7>.2d, v<s2>.2s, v<b1>.s[3]
    
    // Accumulate the contribution of multiplier digit b[6].
    umlal v<c3>.2d, v<a0>.2s, v<b1>.s[2]
    umlal2 v<c4>.2d, v<a0>.4s, v<b1>.s[2]
    umlal v<c5>.2d, v<a1>.2s, v<b1>.s[2]
    umlal2 v<c6>.2d, v<a1>.4s, v<b1>.s[2]
    umlal v<c7>.2d, v<a2>.2s, v<b1>.s[2]
    
    // Accumulate the contribution of multiplier digit b[5].
    umull v<c2>.2d, v<s0>.2s, v<b1>.s[1]
    umlal2 v<c3>.2d, v<s0>.4s, v<b1>.s[1]
    umlal v<c4>.2d, v<s1>.2s, v<b1>.s[1]
    umlal2 v<c5>.2d, v<s1>.4s, v<b1>.s[1]
    umlal v<c6>.2d, v<s2>.2s, v<b1>.s[1]
    
    // Accumulate the contribution of multiplier digit b[4].
    umlal v<c2>.2d, v<a0>.2s, v<b1>.s[0]
    umlal2 v<c3>.2d, v<a0>.4s, v<b1>.s[0]
    umlal v<c4>.2d, v<a1>.2s, v<b1>.s[0]
    umlal2 v<c5>.2d, v<a1>.4s, v<b1>.s[0]
    umlal v<c6>.2d, v<a2>.2s, v<b1>.s[0]
    
    // Accumulate the contribution of multiplier digit b[3].
    umull v<c1>.2d, v<s0>.2s, v<b0>.s[3]
    umlal2 v<c2>.2d, v<s0>.4s, v<b0>.s[3]
    umlal v<c3>.2d, v<s1>.2s, v<b0>.s[3]
    umlal2 v<c4>.2d, v<s1>.4s, v<b0>.s[3]
    umlal v<c5>.2d, v<s2>.2s, v<b0>.s[3]
    
    // Accumulate the contribution of multiplier digit b[2].
    umlal v<c1>.2d, v<a0>.2s, v<b0>.s[2]
    umlal2 v<c2>.2d, v<a0>.4s, v<b0>.s[2]
    umlal v<c3>.2d, v<a1>.2s, v<b0>.s[2]
    umlal2 v<c4>.2d, v<a1>.4s, v<b0>.s[2]
    umlal v<c5>.2d, v<a2>.2s, v<b0>.s[2]
    
    // Accumulate the contribution of multiplier digit b[1].
    umull v<c0>.2d, v<s0>.2s, v<b0>.s[1]
    umlal2 v<c1>.2d, v<s0>.4s, v<b0>.s[1]
    umlal v<c2>.2d, v<s1>.2s, v<b0>.s[1]
    umlal2 v<c3>.2d, v<s1>.4s, v<b0>.s[1]
    umlal v<c4>.2d, v<s2>.2s, v<b0>.s[1]
    
    // Accumulate the contribution of multiplier digit b[0].
    umlal v<c0>.2d, v<a0>.2s, v<b0>.s[0]
    umlal2 v<c1>.2d, v<a0>.4s, v<b0>.s[0]
    umlal v<c2>.2d, v<a1>.2s, v<b0>.s[0]
    umlal2 v<c3>.2d, v<a1>.4s, v<b0>.s[0]
    umlal v<c4>.2d, v<a2>.2s, v<b0>.s[0]
    
    // Normalize coefficients from low to high: carry = previous_raw >> 30.
    // Pack the normalized digits into eight ordinary 64-bit result limbs.
    // c[16] keeps all 32 bits, including the product's two highest bits.
    umov x<raw0>, v<c0>.d[0]
    and x<digit>, x<raw0>, #0x3fffffff
    mov x<packed0>, x<digit>
    umov x<raw1>, v<c0>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #30
    umov x<raw0>, v<c1>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #60
    // Result limb 0 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #64]
    adds x<old>, x<old>, x<packed0>
    str x<old>, [x0, #64]
    lsr x<packed1>, x<digit>, #4
    umov x<raw1>, v<c1>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #26
    umov x<raw0>, v<c2>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #56
    // Result limb 1 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #72]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #72]
    lsr x<packed0>, x<digit>, #8
    umov x<raw1>, v<c2>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #22
    umov x<raw0>, v<c3>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #52
    // Result limb 2 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #80]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #80]
    lsr x<packed1>, x<digit>, #12
    umov x<raw1>, v<c3>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #18
    umov x<raw0>, v<c4>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #48
    // Result limb 3 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #88]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #88]
    lsr x<packed0>, x<digit>, #16
    umov x<raw1>, v<c4>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #14
    umov x<raw0>, v<c5>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #44
    // Result limb 4 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #96]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #96]
    lsr x<packed1>, x<digit>, #20
    umov x<raw1>, v<c5>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #10
    umov x<raw0>, v<c6>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #40
    // Result limb 5 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #104]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #104]
    lsr x<packed0>, x<digit>, #24
    umov x<raw1>, v<c6>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #6
    umov x<raw0>, v<c7>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    and x<digit>, x<raw0>, #0x3fffffff
    orr x<packed0>, x<packed0>, x<digit>, lsl #36
    // Result limb 6 is complete; keep the crossing digit's upper bits.
    ldr x<old>, [x0, #112]
    adcs x<old>, x<old>, x<packed0>
    str x<old>, [x0, #112]
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    ldr x<old>, [x0, #120]
    adcs x<old>, x<old>, x<packed1>
    str x<old>, [x0, #120]
slothy_zone3_end:
    ret
.size mul512, .-mul512
.section .rodata
.p2align 4
mul512_shifts__9:
    .word 0, 2, 4, 6
    .word -32, -30, -28, -26
    .word 8, 10, 12, 14
    .word -24, -22, -20, -18
.section .note.GNU-stack,"",%progbits
