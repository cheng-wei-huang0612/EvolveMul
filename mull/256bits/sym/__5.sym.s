// @id: mull_256bits__5
// @tags: schoolbook, neon, radix30, reversed-products
// @parent: mull_256bits__4
// @note: Radix-2^30 NEON convolution, descending multiplier limbs.

// ABI: x0 = uint64_t out[8], x1 = const uint64_t a[4], x2 = const uint64_t b[4].
// Buffers must not overlap. Little-endian 64-bit limbs; no data-dependent control flow.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    adr x3, mul256_shifts
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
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
    str x<packed0>, [x0, #0]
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
    str x<packed1>, [x0, #8]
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
    str x<packed0>, [x0, #16]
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
    str x<packed1>, [x0, #24]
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
    str x<packed0>, [x0, #32]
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
    str x<packed1>, [x0, #40]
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
    str x<packed0>, [x0, #48]
    lsr x<packed1>, x<digit>, #28
    umov x<raw1>, v<c7>.d[1]
    add x<raw1>, x<raw1>, x<raw0>, lsr #30
    and x<digit>, x<raw1>, #0x3fffffff
    orr x<packed1>, x<packed1>, x<digit>, lsl #2
    umov x<raw0>, v<c8>.d[0]
    add x<raw0>, x<raw0>, x<raw1>, lsr #30
    mov x<digit>, x<raw0>
    orr x<packed1>, x<packed1>, x<digit>, lsl #32
    str x<packed1>, [x0, #56]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .rodata
.p2align 4
mul256_shifts:
    .word 0, 2, 4, 6
    .word -32, -30, -28, -26
    .word 8, 10, 12, 14
    .word -24, -22, -20, -18
.section .note.GNU-stack,"",%progbits
