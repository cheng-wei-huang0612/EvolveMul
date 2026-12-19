// @id: mull_768bits__11
// @tags: schoolbook, neon, radix29, fmov-pack, prealigned
// @parent: mull_768bits__9
// @note: Reuse seven shifted input vectors, use UBFX, and overlap 2 coefficient pairs.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned product, disjoint eight-byte-aligned buffers.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
slothy_zone0_begin:
    ldp x<input_word0>, x<input_word1>, [x1, #0]
    ldp x<input_word2>, x<input_word3>, [x1, #16]
    ldp x<input_word4>, x<input_word5>, [x1, #32]
    ldp x<input_word6>, x<input_word7>, [x1, #48]
    ldp x<input_word8>, x<input_word9>, [x1, #64]
    ldp x<input_word10>, x<input_word11>, [x1, #80]
    and x<input_digit>, x<input_word0>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word0>, #29, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a0>, x<input_pair>
    lsr x<input_digit>, x<input_word0>, #58
    orr x<input_digit>, x<input_digit>, x<input_word1>, lsl #6
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word1>, #23, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a0>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word1>, #52
    orr x<input_digit>, x<input_digit>, x<input_word2>, lsl #12
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word2>, #17, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a1>, x<input_pair>
    lsr x<input_digit>, x<input_word2>, #46
    orr x<input_digit>, x<input_digit>, x<input_word3>, lsl #18
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word3>, #11, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a1>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word3>, #40
    orr x<input_digit>, x<input_digit>, x<input_word4>, lsl #24
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word4>, #5, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a2>, x<input_pair>
    ubfx x<input_digit>, x<input_word4>, #34, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word4>, #63
    orr x<input_digit>, x<input_digit>, x<input_word5>, lsl #1
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a2>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word5>, #28, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word5>, #57
    orr x<input_digit>, x<input_digit>, x<input_word6>, lsl #7
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a3>, x<input_pair>
    ubfx x<input_digit>, x<input_word6>, #22, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word6>, #51
    orr x<input_digit>, x<input_digit>, x<input_word7>, lsl #13
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a3>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word7>, #16, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word7>, #45
    orr x<input_digit>, x<input_digit>, x<input_word8>, lsl #19
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a4>, x<input_pair>
    ubfx x<input_digit>, x<input_word8>, #10, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word8>, #39
    orr x<input_digit>, x<input_digit>, x<input_word9>, lsl #25
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a4>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word9>, #4, #29
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word9>, #33, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a5>, x<input_pair>
    lsr x<input_digit>, x<input_word9>, #62
    orr x<input_digit>, x<input_digit>, x<input_word10>, lsl #2
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word10>, #27, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<a5>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word10>, #56
    orr x<input_digit>, x<input_digit>, x<input_word11>, lsl #8
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word11>, #21, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<a6>, x<input_pair>
    ubfx x<input_digit>, x<input_word11>, #50, #14
    mov x<input_pair>, x<input_digit>
    ins v<a6>.d[1], x<input_pair>
    ldp x<input_word0>, x<input_word1>, [x2, #0]
    ldp x<input_word2>, x<input_word3>, [x2, #16]
    ldp x<input_word4>, x<input_word5>, [x2, #32]
    ldp x<input_word6>, x<input_word7>, [x2, #48]
    ldp x<input_word8>, x<input_word9>, [x2, #64]
    ldp x<input_word10>, x<input_word11>, [x2, #80]
    and x<input_digit>, x<input_word0>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word0>, #29, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b0>, x<input_pair>
    lsr x<input_digit>, x<input_word0>, #58
    orr x<input_digit>, x<input_digit>, x<input_word1>, lsl #6
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word1>, #23, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b0>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word1>, #52
    orr x<input_digit>, x<input_digit>, x<input_word2>, lsl #12
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word2>, #17, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b1>, x<input_pair>
    lsr x<input_digit>, x<input_word2>, #46
    orr x<input_digit>, x<input_digit>, x<input_word3>, lsl #18
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word3>, #11, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b1>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word3>, #40
    orr x<input_digit>, x<input_digit>, x<input_word4>, lsl #24
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word4>, #5, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b2>, x<input_pair>
    ubfx x<input_digit>, x<input_word4>, #34, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word4>, #63
    orr x<input_digit>, x<input_digit>, x<input_word5>, lsl #1
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b2>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word5>, #28, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word5>, #57
    orr x<input_digit>, x<input_digit>, x<input_word6>, lsl #7
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b3>, x<input_pair>
    ubfx x<input_digit>, x<input_word6>, #22, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word6>, #51
    orr x<input_digit>, x<input_digit>, x<input_word7>, lsl #13
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b3>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word7>, #16, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word7>, #45
    orr x<input_digit>, x<input_digit>, x<input_word8>, lsl #19
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b4>, x<input_pair>
    ubfx x<input_digit>, x<input_word8>, #10, #29
    mov x<input_pair>, x<input_digit>
    lsr x<input_digit>, x<input_word8>, #39
    orr x<input_digit>, x<input_digit>, x<input_word9>, lsl #25
    and x<input_digit>, x<input_digit>, #0x1fffffff
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b4>.d[1], x<input_pair>
    ubfx x<input_digit>, x<input_word9>, #4, #29
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word9>, #33, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b5>, x<input_pair>
    lsr x<input_digit>, x<input_word9>, #62
    orr x<input_digit>, x<input_digit>, x<input_word10>, lsl #2
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word10>, #27, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    ins v<b5>.d[1], x<input_pair>
    lsr x<input_digit>, x<input_word10>, #56
    orr x<input_digit>, x<input_digit>, x<input_word11>, lsl #8
    and x<input_digit>, x<input_digit>, #0x1fffffff
    mov x<input_pair>, x<input_digit>
    ubfx x<input_digit>, x<input_word11>, #21, #29
    orr x<input_pair>, x<input_pair>, x<input_digit>, lsl #32
    fmov d<b6>, x<input_pair>
    ubfx x<input_digit>, x<input_word11>, #50, #14
    mov x<input_pair>, x<input_digit>
    ins v<b6>.d[1], x<input_pair>
    movi v<zero>.16b, #0
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    ext v<s3>.16b, v<a2>.16b, v<a3>.16b, #12
    ext v<s4>.16b, v<a3>.16b, v<a4>.16b, #12
    ext v<s5>.16b, v<a4>.16b, v<a5>.16b, #12
    ext v<s6>.16b, v<a5>.16b, v<a6>.16b, #12
    mov x<carry>, #0
    mov x<pack0>, #0
    mov x<pack1>, #0
    umull v<coefficient_pair0>.2d, v<a0>.2s, v<b0>.s[0]
    umlal v<coefficient_pair0>.2d, v<s0>.2s, v<b0>.s[1]
    umull2 v<coefficient_pair1>.2d, v<a0>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair1>.2d, v<s0>.4s, v<b0>.s[1]
    umlal v<coefficient_pair1>.2d, v<a0>.2s, v<b0>.s[2]
    umlal v<coefficient_pair1>.2d, v<s0>.2s, v<b0>.s[3]
    umov x<raw>, v<coefficient_pair0>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #0
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #29
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #58
    str x<pack0>, [x0, #0]
    lsr x<pack1>, x<digit>, #6
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #23
    umull v<coefficient_pair2>.2d, v<a1>.2s, v<b0>.s[0]
    umlal v<coefficient_pair2>.2d, v<s1>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair2>.2d, v<a0>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair2>.2d, v<s0>.4s, v<b0>.s[3]
    umlal v<coefficient_pair2>.2d, v<a0>.2s, v<b1>.s[0]
    umlal v<coefficient_pair2>.2d, v<s0>.2s, v<b1>.s[1]
    umull2 v<coefficient_pair3>.2d, v<a1>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair3>.2d, v<s1>.4s, v<b0>.s[1]
    umlal v<coefficient_pair3>.2d, v<a1>.2s, v<b0>.s[2]
    umlal v<coefficient_pair3>.2d, v<s1>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair3>.2d, v<a0>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair3>.2d, v<s0>.4s, v<b1>.s[1]
    umlal v<coefficient_pair3>.2d, v<a0>.2s, v<b1>.s[2]
    umlal v<coefficient_pair3>.2d, v<s0>.2s, v<b1>.s[3]
    umov x<raw>, v<coefficient_pair2>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #52
    str x<pack1>, [x0, #8]
    lsr x<pack0>, x<digit>, #12
    umov x<raw>, v<coefficient_pair2>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #17
    umov x<raw>, v<coefficient_pair3>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #46
    str x<pack0>, [x0, #16]
    lsr x<pack1>, x<digit>, #18
    umov x<raw>, v<coefficient_pair3>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #11
    umull v<coefficient_pair4>.2d, v<a2>.2s, v<b0>.s[0]
    umlal v<coefficient_pair4>.2d, v<s2>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair4>.2d, v<a1>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair4>.2d, v<s1>.4s, v<b0>.s[3]
    umlal v<coefficient_pair4>.2d, v<a1>.2s, v<b1>.s[0]
    umlal v<coefficient_pair4>.2d, v<s1>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair4>.2d, v<a0>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair4>.2d, v<s0>.4s, v<b1>.s[3]
    umlal v<coefficient_pair4>.2d, v<a0>.2s, v<b2>.s[0]
    umlal v<coefficient_pair4>.2d, v<s0>.2s, v<b2>.s[1]
    umull2 v<coefficient_pair5>.2d, v<a2>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair5>.2d, v<s2>.4s, v<b0>.s[1]
    umlal v<coefficient_pair5>.2d, v<a2>.2s, v<b0>.s[2]
    umlal v<coefficient_pair5>.2d, v<s2>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair5>.2d, v<a1>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair5>.2d, v<s1>.4s, v<b1>.s[1]
    umlal v<coefficient_pair5>.2d, v<a1>.2s, v<b1>.s[2]
    umlal v<coefficient_pair5>.2d, v<s1>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair5>.2d, v<a0>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair5>.2d, v<s0>.4s, v<b2>.s[1]
    umlal v<coefficient_pair5>.2d, v<a0>.2s, v<b2>.s[2]
    umlal v<coefficient_pair5>.2d, v<s0>.2s, v<b2>.s[3]
    umov x<raw>, v<coefficient_pair4>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #40
    str x<pack1>, [x0, #24]
    lsr x<pack0>, x<digit>, #24
    umov x<raw>, v<coefficient_pair4>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #5
    umov x<raw>, v<coefficient_pair5>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #34
    umov x<raw>, v<coefficient_pair5>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #63
    str x<pack0>, [x0, #32]
    lsr x<pack1>, x<digit>, #1
    umull v<coefficient_pair6>.2d, v<a3>.2s, v<b0>.s[0]
    umlal v<coefficient_pair6>.2d, v<s3>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair6>.2d, v<a2>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair6>.2d, v<s2>.4s, v<b0>.s[3]
    umlal v<coefficient_pair6>.2d, v<a2>.2s, v<b1>.s[0]
    umlal v<coefficient_pair6>.2d, v<s2>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair6>.2d, v<a1>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair6>.2d, v<s1>.4s, v<b1>.s[3]
    umlal v<coefficient_pair6>.2d, v<a1>.2s, v<b2>.s[0]
    umlal v<coefficient_pair6>.2d, v<s1>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair6>.2d, v<a0>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair6>.2d, v<s0>.4s, v<b2>.s[3]
    umlal v<coefficient_pair6>.2d, v<a0>.2s, v<b3>.s[0]
    umlal v<coefficient_pair6>.2d, v<s0>.2s, v<b3>.s[1]
    umull2 v<coefficient_pair7>.2d, v<a3>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair7>.2d, v<s3>.4s, v<b0>.s[1]
    umlal v<coefficient_pair7>.2d, v<a3>.2s, v<b0>.s[2]
    umlal v<coefficient_pair7>.2d, v<s3>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair7>.2d, v<a2>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair7>.2d, v<s2>.4s, v<b1>.s[1]
    umlal v<coefficient_pair7>.2d, v<a2>.2s, v<b1>.s[2]
    umlal v<coefficient_pair7>.2d, v<s2>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair7>.2d, v<a1>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair7>.2d, v<s1>.4s, v<b2>.s[1]
    umlal v<coefficient_pair7>.2d, v<a1>.2s, v<b2>.s[2]
    umlal v<coefficient_pair7>.2d, v<s1>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair7>.2d, v<a0>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair7>.2d, v<s0>.4s, v<b3>.s[1]
    umlal v<coefficient_pair7>.2d, v<a0>.2s, v<b3>.s[2]
    umlal v<coefficient_pair7>.2d, v<s0>.2s, v<b3>.s[3]
    umov x<raw>, v<coefficient_pair6>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #28
    umov x<raw>, v<coefficient_pair6>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #57
    str x<pack1>, [x0, #40]
    lsr x<pack0>, x<digit>, #7
    umov x<raw>, v<coefficient_pair7>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #22
    umov x<raw>, v<coefficient_pair7>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #51
    str x<pack0>, [x0, #48]
    lsr x<pack1>, x<digit>, #13
    umull v<coefficient_pair8>.2d, v<a4>.2s, v<b0>.s[0]
    umlal v<coefficient_pair8>.2d, v<s4>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair8>.2d, v<a3>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair8>.2d, v<s3>.4s, v<b0>.s[3]
    umlal v<coefficient_pair8>.2d, v<a3>.2s, v<b1>.s[0]
    umlal v<coefficient_pair8>.2d, v<s3>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair8>.2d, v<a2>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair8>.2d, v<s2>.4s, v<b1>.s[3]
    umlal v<coefficient_pair8>.2d, v<a2>.2s, v<b2>.s[0]
    umlal v<coefficient_pair8>.2d, v<s2>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair8>.2d, v<a1>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair8>.2d, v<s1>.4s, v<b2>.s[3]
    umlal v<coefficient_pair8>.2d, v<a1>.2s, v<b3>.s[0]
    umlal v<coefficient_pair8>.2d, v<s1>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair8>.2d, v<a0>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair8>.2d, v<s0>.4s, v<b3>.s[3]
    umlal v<coefficient_pair8>.2d, v<a0>.2s, v<b4>.s[0]
    umlal v<coefficient_pair8>.2d, v<s0>.2s, v<b4>.s[1]
    umull2 v<coefficient_pair9>.2d, v<a4>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair9>.2d, v<s4>.4s, v<b0>.s[1]
    umlal v<coefficient_pair9>.2d, v<a4>.2s, v<b0>.s[2]
    umlal v<coefficient_pair9>.2d, v<s4>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair9>.2d, v<a3>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair9>.2d, v<s3>.4s, v<b1>.s[1]
    umlal v<coefficient_pair9>.2d, v<a3>.2s, v<b1>.s[2]
    umlal v<coefficient_pair9>.2d, v<s3>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair9>.2d, v<a2>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair9>.2d, v<s2>.4s, v<b2>.s[1]
    umlal v<coefficient_pair9>.2d, v<a2>.2s, v<b2>.s[2]
    umlal v<coefficient_pair9>.2d, v<s2>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair9>.2d, v<a1>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair9>.2d, v<s1>.4s, v<b3>.s[1]
    umlal v<coefficient_pair9>.2d, v<a1>.2s, v<b3>.s[2]
    umlal v<coefficient_pair9>.2d, v<s1>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair9>.2d, v<a0>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair9>.2d, v<s0>.4s, v<b4>.s[1]
    umlal v<coefficient_pair9>.2d, v<a0>.2s, v<b4>.s[2]
    umlal v<coefficient_pair9>.2d, v<s0>.2s, v<b4>.s[3]
    umov x<raw>, v<coefficient_pair8>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #16
    umov x<raw>, v<coefficient_pair8>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #45
    str x<pack1>, [x0, #56]
    lsr x<pack0>, x<digit>, #19
    umov x<raw>, v<coefficient_pair9>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #10
    umov x<raw>, v<coefficient_pair9>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #39
    str x<pack0>, [x0, #64]
    lsr x<pack1>, x<digit>, #25
    umull v<coefficient_pair10>.2d, v<a5>.2s, v<b0>.s[0]
    umlal v<coefficient_pair10>.2d, v<s5>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair10>.2d, v<a4>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair10>.2d, v<s4>.4s, v<b0>.s[3]
    umlal v<coefficient_pair10>.2d, v<a4>.2s, v<b1>.s[0]
    umlal v<coefficient_pair10>.2d, v<s4>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair10>.2d, v<a3>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair10>.2d, v<s3>.4s, v<b1>.s[3]
    umlal v<coefficient_pair10>.2d, v<a3>.2s, v<b2>.s[0]
    umlal v<coefficient_pair10>.2d, v<s3>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair10>.2d, v<a2>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair10>.2d, v<s2>.4s, v<b2>.s[3]
    umlal v<coefficient_pair10>.2d, v<a2>.2s, v<b3>.s[0]
    umlal v<coefficient_pair10>.2d, v<s2>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair10>.2d, v<a1>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair10>.2d, v<s1>.4s, v<b3>.s[3]
    umlal v<coefficient_pair10>.2d, v<a1>.2s, v<b4>.s[0]
    umlal v<coefficient_pair10>.2d, v<s1>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair10>.2d, v<a0>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair10>.2d, v<s0>.4s, v<b4>.s[3]
    umlal v<coefficient_pair10>.2d, v<a0>.2s, v<b5>.s[0]
    umlal v<coefficient_pair10>.2d, v<s0>.2s, v<b5>.s[1]
    umull2 v<coefficient_pair11>.2d, v<a5>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s5>.4s, v<b0>.s[1]
    umlal v<coefficient_pair11>.2d, v<a5>.2s, v<b0>.s[2]
    umlal v<coefficient_pair11>.2d, v<s5>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair11>.2d, v<a4>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s4>.4s, v<b1>.s[1]
    umlal v<coefficient_pair11>.2d, v<a4>.2s, v<b1>.s[2]
    umlal v<coefficient_pair11>.2d, v<s4>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair11>.2d, v<a3>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s3>.4s, v<b2>.s[1]
    umlal v<coefficient_pair11>.2d, v<a3>.2s, v<b2>.s[2]
    umlal v<coefficient_pair11>.2d, v<s3>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair11>.2d, v<a2>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s2>.4s, v<b3>.s[1]
    umlal v<coefficient_pair11>.2d, v<a2>.2s, v<b3>.s[2]
    umlal v<coefficient_pair11>.2d, v<s2>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair11>.2d, v<a1>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s1>.4s, v<b4>.s[1]
    umlal v<coefficient_pair11>.2d, v<a1>.2s, v<b4>.s[2]
    umlal v<coefficient_pair11>.2d, v<s1>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair11>.2d, v<a0>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair11>.2d, v<s0>.4s, v<b5>.s[1]
    umlal v<coefficient_pair11>.2d, v<a0>.2s, v<b5>.s[2]
    umlal v<coefficient_pair11>.2d, v<s0>.2s, v<b5>.s[3]
    umov x<raw>, v<coefficient_pair10>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #4
    umov x<raw>, v<coefficient_pair10>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #33
    umov x<raw>, v<coefficient_pair11>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #62
    str x<pack1>, [x0, #72]
    lsr x<pack0>, x<digit>, #2
    umov x<raw>, v<coefficient_pair11>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #27
    umull v<coefficient_pair12>.2d, v<a6>.2s, v<b0>.s[0]
    umlal v<coefficient_pair12>.2d, v<s6>.2s, v<b0>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a5>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s5>.4s, v<b0>.s[3]
    umlal v<coefficient_pair12>.2d, v<a5>.2s, v<b1>.s[0]
    umlal v<coefficient_pair12>.2d, v<s5>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a4>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s4>.4s, v<b1>.s[3]
    umlal v<coefficient_pair12>.2d, v<a4>.2s, v<b2>.s[0]
    umlal v<coefficient_pair12>.2d, v<s4>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a3>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s3>.4s, v<b2>.s[3]
    umlal v<coefficient_pair12>.2d, v<a3>.2s, v<b3>.s[0]
    umlal v<coefficient_pair12>.2d, v<s3>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a2>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s2>.4s, v<b3>.s[3]
    umlal v<coefficient_pair12>.2d, v<a2>.2s, v<b4>.s[0]
    umlal v<coefficient_pair12>.2d, v<s2>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a1>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s1>.4s, v<b4>.s[3]
    umlal v<coefficient_pair12>.2d, v<a1>.2s, v<b5>.s[0]
    umlal v<coefficient_pair12>.2d, v<s1>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair12>.2d, v<a0>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair12>.2d, v<s0>.4s, v<b5>.s[3]
    umlal v<coefficient_pair12>.2d, v<a0>.2s, v<b6>.s[0]
    umlal v<coefficient_pair12>.2d, v<s0>.2s, v<b6>.s[1]
    umull2 v<coefficient_pair13>.2d, v<a6>.4s, v<b0>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s6>.4s, v<b0>.s[1]
    umlal v<coefficient_pair13>.2d, v<a6>.2s, v<b0>.s[2]
    umlal v<coefficient_pair13>.2d, v<s6>.2s, v<b0>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a5>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s5>.4s, v<b1>.s[1]
    umlal v<coefficient_pair13>.2d, v<a5>.2s, v<b1>.s[2]
    umlal v<coefficient_pair13>.2d, v<s5>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a4>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s4>.4s, v<b2>.s[1]
    umlal v<coefficient_pair13>.2d, v<a4>.2s, v<b2>.s[2]
    umlal v<coefficient_pair13>.2d, v<s4>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a3>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s3>.4s, v<b3>.s[1]
    umlal v<coefficient_pair13>.2d, v<a3>.2s, v<b3>.s[2]
    umlal v<coefficient_pair13>.2d, v<s3>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a2>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s2>.4s, v<b4>.s[1]
    umlal v<coefficient_pair13>.2d, v<a2>.2s, v<b4>.s[2]
    umlal v<coefficient_pair13>.2d, v<s2>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a1>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s1>.4s, v<b5>.s[1]
    umlal v<coefficient_pair13>.2d, v<a1>.2s, v<b5>.s[2]
    umlal v<coefficient_pair13>.2d, v<s1>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair13>.2d, v<a0>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair13>.2d, v<s0>.4s, v<b6>.s[1]
    umlal v<coefficient_pair13>.2d, v<a0>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair12>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #56
    str x<pack0>, [x0, #80]
    lsr x<pack1>, x<digit>, #8
    umov x<raw>, v<coefficient_pair12>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #21
    umov x<raw>, v<coefficient_pair13>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #50
    str x<pack1>, [x0, #88]
    lsr x<pack0>, x<digit>, #14
    umov x<raw>, v<coefficient_pair13>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #15
    umull2 v<coefficient_pair14>.2d, v<a6>.4s, v<b0>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s6>.4s, v<b0>.s[3]
    umlal v<coefficient_pair14>.2d, v<a6>.2s, v<b1>.s[0]
    umlal v<coefficient_pair14>.2d, v<s6>.2s, v<b1>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a5>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s5>.4s, v<b1>.s[3]
    umlal v<coefficient_pair14>.2d, v<a5>.2s, v<b2>.s[0]
    umlal v<coefficient_pair14>.2d, v<s5>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a4>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s4>.4s, v<b2>.s[3]
    umlal v<coefficient_pair14>.2d, v<a4>.2s, v<b3>.s[0]
    umlal v<coefficient_pair14>.2d, v<s4>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a3>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s3>.4s, v<b3>.s[3]
    umlal v<coefficient_pair14>.2d, v<a3>.2s, v<b4>.s[0]
    umlal v<coefficient_pair14>.2d, v<s3>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a2>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s2>.4s, v<b4>.s[3]
    umlal v<coefficient_pair14>.2d, v<a2>.2s, v<b5>.s[0]
    umlal v<coefficient_pair14>.2d, v<s2>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a1>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair14>.2d, v<s1>.4s, v<b5>.s[3]
    umlal v<coefficient_pair14>.2d, v<a1>.2s, v<b6>.s[0]
    umlal v<coefficient_pair14>.2d, v<s1>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair14>.2d, v<a0>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair15>.2d, v<a6>.4s, v<b1>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s6>.4s, v<b1>.s[1]
    umlal v<coefficient_pair15>.2d, v<a6>.2s, v<b1>.s[2]
    umlal v<coefficient_pair15>.2d, v<s6>.2s, v<b1>.s[3]
    umlal2 v<coefficient_pair15>.2d, v<a5>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s5>.4s, v<b2>.s[1]
    umlal v<coefficient_pair15>.2d, v<a5>.2s, v<b2>.s[2]
    umlal v<coefficient_pair15>.2d, v<s5>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair15>.2d, v<a4>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s4>.4s, v<b3>.s[1]
    umlal v<coefficient_pair15>.2d, v<a4>.2s, v<b3>.s[2]
    umlal v<coefficient_pair15>.2d, v<s4>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair15>.2d, v<a3>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s3>.4s, v<b4>.s[1]
    umlal v<coefficient_pair15>.2d, v<a3>.2s, v<b4>.s[2]
    umlal v<coefficient_pair15>.2d, v<s3>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair15>.2d, v<a2>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s2>.4s, v<b5>.s[1]
    umlal v<coefficient_pair15>.2d, v<a2>.2s, v<b5>.s[2]
    umlal v<coefficient_pair15>.2d, v<s2>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair15>.2d, v<a1>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair15>.2d, v<s1>.4s, v<b6>.s[1]
    umlal v<coefficient_pair15>.2d, v<a1>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair14>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #44
    str x<pack0>, [x0, #96]
    lsr x<pack1>, x<digit>, #20
    umov x<raw>, v<coefficient_pair14>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #9
    umov x<raw>, v<coefficient_pair15>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #38
    str x<pack1>, [x0, #104]
    lsr x<pack0>, x<digit>, #26
    umov x<raw>, v<coefficient_pair15>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #3
    umull2 v<coefficient_pair16>.2d, v<a6>.4s, v<b1>.s[2]
    umlal2 v<coefficient_pair16>.2d, v<s6>.4s, v<b1>.s[3]
    umlal v<coefficient_pair16>.2d, v<a6>.2s, v<b2>.s[0]
    umlal v<coefficient_pair16>.2d, v<s6>.2s, v<b2>.s[1]
    umlal2 v<coefficient_pair16>.2d, v<a5>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair16>.2d, v<s5>.4s, v<b2>.s[3]
    umlal v<coefficient_pair16>.2d, v<a5>.2s, v<b3>.s[0]
    umlal v<coefficient_pair16>.2d, v<s5>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair16>.2d, v<a4>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair16>.2d, v<s4>.4s, v<b3>.s[3]
    umlal v<coefficient_pair16>.2d, v<a4>.2s, v<b4>.s[0]
    umlal v<coefficient_pair16>.2d, v<s4>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair16>.2d, v<a3>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair16>.2d, v<s3>.4s, v<b4>.s[3]
    umlal v<coefficient_pair16>.2d, v<a3>.2s, v<b5>.s[0]
    umlal v<coefficient_pair16>.2d, v<s3>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair16>.2d, v<a2>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair16>.2d, v<s2>.4s, v<b5>.s[3]
    umlal v<coefficient_pair16>.2d, v<a2>.2s, v<b6>.s[0]
    umlal v<coefficient_pair16>.2d, v<s2>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair16>.2d, v<a1>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair17>.2d, v<a6>.4s, v<b2>.s[0]
    umlal2 v<coefficient_pair17>.2d, v<s6>.4s, v<b2>.s[1]
    umlal v<coefficient_pair17>.2d, v<a6>.2s, v<b2>.s[2]
    umlal v<coefficient_pair17>.2d, v<s6>.2s, v<b2>.s[3]
    umlal2 v<coefficient_pair17>.2d, v<a5>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair17>.2d, v<s5>.4s, v<b3>.s[1]
    umlal v<coefficient_pair17>.2d, v<a5>.2s, v<b3>.s[2]
    umlal v<coefficient_pair17>.2d, v<s5>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair17>.2d, v<a4>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair17>.2d, v<s4>.4s, v<b4>.s[1]
    umlal v<coefficient_pair17>.2d, v<a4>.2s, v<b4>.s[2]
    umlal v<coefficient_pair17>.2d, v<s4>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair17>.2d, v<a3>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair17>.2d, v<s3>.4s, v<b5>.s[1]
    umlal v<coefficient_pair17>.2d, v<a3>.2s, v<b5>.s[2]
    umlal v<coefficient_pair17>.2d, v<s3>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair17>.2d, v<a2>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair17>.2d, v<s2>.4s, v<b6>.s[1]
    umlal v<coefficient_pair17>.2d, v<a2>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair16>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #32
    umov x<raw>, v<coefficient_pair16>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #61
    str x<pack0>, [x0, #112]
    lsr x<pack1>, x<digit>, #3
    umov x<raw>, v<coefficient_pair17>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #26
    umov x<raw>, v<coefficient_pair17>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #55
    str x<pack1>, [x0, #120]
    lsr x<pack0>, x<digit>, #9
    umull2 v<coefficient_pair18>.2d, v<a6>.4s, v<b2>.s[2]
    umlal2 v<coefficient_pair18>.2d, v<s6>.4s, v<b2>.s[3]
    umlal v<coefficient_pair18>.2d, v<a6>.2s, v<b3>.s[0]
    umlal v<coefficient_pair18>.2d, v<s6>.2s, v<b3>.s[1]
    umlal2 v<coefficient_pair18>.2d, v<a5>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair18>.2d, v<s5>.4s, v<b3>.s[3]
    umlal v<coefficient_pair18>.2d, v<a5>.2s, v<b4>.s[0]
    umlal v<coefficient_pair18>.2d, v<s5>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair18>.2d, v<a4>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair18>.2d, v<s4>.4s, v<b4>.s[3]
    umlal v<coefficient_pair18>.2d, v<a4>.2s, v<b5>.s[0]
    umlal v<coefficient_pair18>.2d, v<s4>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair18>.2d, v<a3>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair18>.2d, v<s3>.4s, v<b5>.s[3]
    umlal v<coefficient_pair18>.2d, v<a3>.2s, v<b6>.s[0]
    umlal v<coefficient_pair18>.2d, v<s3>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair18>.2d, v<a2>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair19>.2d, v<a6>.4s, v<b3>.s[0]
    umlal2 v<coefficient_pair19>.2d, v<s6>.4s, v<b3>.s[1]
    umlal v<coefficient_pair19>.2d, v<a6>.2s, v<b3>.s[2]
    umlal v<coefficient_pair19>.2d, v<s6>.2s, v<b3>.s[3]
    umlal2 v<coefficient_pair19>.2d, v<a5>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair19>.2d, v<s5>.4s, v<b4>.s[1]
    umlal v<coefficient_pair19>.2d, v<a5>.2s, v<b4>.s[2]
    umlal v<coefficient_pair19>.2d, v<s5>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair19>.2d, v<a4>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair19>.2d, v<s4>.4s, v<b5>.s[1]
    umlal v<coefficient_pair19>.2d, v<a4>.2s, v<b5>.s[2]
    umlal v<coefficient_pair19>.2d, v<s4>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair19>.2d, v<a3>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair19>.2d, v<s3>.4s, v<b6>.s[1]
    umlal v<coefficient_pair19>.2d, v<a3>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair18>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #20
    umov x<raw>, v<coefficient_pair18>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #49
    str x<pack0>, [x0, #128]
    lsr x<pack1>, x<digit>, #15
    umov x<raw>, v<coefficient_pair19>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #14
    umov x<raw>, v<coefficient_pair19>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #43
    str x<pack1>, [x0, #136]
    lsr x<pack0>, x<digit>, #21
    umull2 v<coefficient_pair20>.2d, v<a6>.4s, v<b3>.s[2]
    umlal2 v<coefficient_pair20>.2d, v<s6>.4s, v<b3>.s[3]
    umlal v<coefficient_pair20>.2d, v<a6>.2s, v<b4>.s[0]
    umlal v<coefficient_pair20>.2d, v<s6>.2s, v<b4>.s[1]
    umlal2 v<coefficient_pair20>.2d, v<a5>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair20>.2d, v<s5>.4s, v<b4>.s[3]
    umlal v<coefficient_pair20>.2d, v<a5>.2s, v<b5>.s[0]
    umlal v<coefficient_pair20>.2d, v<s5>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair20>.2d, v<a4>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair20>.2d, v<s4>.4s, v<b5>.s[3]
    umlal v<coefficient_pair20>.2d, v<a4>.2s, v<b6>.s[0]
    umlal v<coefficient_pair20>.2d, v<s4>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair20>.2d, v<a3>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair21>.2d, v<a6>.4s, v<b4>.s[0]
    umlal2 v<coefficient_pair21>.2d, v<s6>.4s, v<b4>.s[1]
    umlal v<coefficient_pair21>.2d, v<a6>.2s, v<b4>.s[2]
    umlal v<coefficient_pair21>.2d, v<s6>.2s, v<b4>.s[3]
    umlal2 v<coefficient_pair21>.2d, v<a5>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair21>.2d, v<s5>.4s, v<b5>.s[1]
    umlal v<coefficient_pair21>.2d, v<a5>.2s, v<b5>.s[2]
    umlal v<coefficient_pair21>.2d, v<s5>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair21>.2d, v<a4>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair21>.2d, v<s4>.4s, v<b6>.s[1]
    umlal v<coefficient_pair21>.2d, v<a4>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair20>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #8
    umov x<raw>, v<coefficient_pair20>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #37
    str x<pack0>, [x0, #144]
    lsr x<pack1>, x<digit>, #27
    umov x<raw>, v<coefficient_pair21>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #2
    umov x<raw>, v<coefficient_pair21>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #31
    umull2 v<coefficient_pair22>.2d, v<a6>.4s, v<b4>.s[2]
    umlal2 v<coefficient_pair22>.2d, v<s6>.4s, v<b4>.s[3]
    umlal v<coefficient_pair22>.2d, v<a6>.2s, v<b5>.s[0]
    umlal v<coefficient_pair22>.2d, v<s6>.2s, v<b5>.s[1]
    umlal2 v<coefficient_pair22>.2d, v<a5>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair22>.2d, v<s5>.4s, v<b5>.s[3]
    umlal v<coefficient_pair22>.2d, v<a5>.2s, v<b6>.s[0]
    umlal v<coefficient_pair22>.2d, v<s5>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair22>.2d, v<a4>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair23>.2d, v<a6>.4s, v<b5>.s[0]
    umlal2 v<coefficient_pair23>.2d, v<s6>.4s, v<b5>.s[1]
    umlal v<coefficient_pair23>.2d, v<a6>.2s, v<b5>.s[2]
    umlal v<coefficient_pair23>.2d, v<s6>.2s, v<b5>.s[3]
    umlal2 v<coefficient_pair23>.2d, v<a5>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair23>.2d, v<s5>.4s, v<b6>.s[1]
    umlal v<coefficient_pair23>.2d, v<a5>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair22>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #60
    str x<pack1>, [x0, #152]
    lsr x<pack0>, x<digit>, #4
    umov x<raw>, v<coefficient_pair22>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #25
    umov x<raw>, v<coefficient_pair23>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #54
    str x<pack0>, [x0, #160]
    lsr x<pack1>, x<digit>, #10
    umov x<raw>, v<coefficient_pair23>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #19
    umull2 v<coefficient_pair24>.2d, v<a6>.4s, v<b5>.s[2]
    umlal2 v<coefficient_pair24>.2d, v<s6>.4s, v<b5>.s[3]
    umlal v<coefficient_pair24>.2d, v<a6>.2s, v<b6>.s[0]
    umlal v<coefficient_pair24>.2d, v<s6>.2s, v<b6>.s[1]
    umlal2 v<coefficient_pair24>.2d, v<a5>.4s, v<b6>.s[2]
    umull2 v<coefficient_pair25>.2d, v<a6>.4s, v<b6>.s[0]
    umlal2 v<coefficient_pair25>.2d, v<s6>.4s, v<b6>.s[1]
    umlal v<coefficient_pair25>.2d, v<a6>.2s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair24>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #48
    str x<pack1>, [x0, #168]
    lsr x<pack0>, x<digit>, #16
    umov x<raw>, v<coefficient_pair24>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #13
    umov x<raw>, v<coefficient_pair25>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack0>, x<pack0>, x<digit>, lsl #42
    str x<pack0>, [x0, #176]
    lsr x<pack1>, x<digit>, #22
    umov x<raw>, v<coefficient_pair25>.d[1]
    add x<carry>, x<raw>, x<carry>, lsr #29
    and x<digit>, x<carry>, #0x1fffffff
    orr x<pack1>, x<pack1>, x<digit>, lsl #7
    umull2 v<coefficient_pair26>.2d, v<a6>.4s, v<b6>.s[2]
    umov x<raw>, v<coefficient_pair26>.d[0]
    add x<carry>, x<raw>, x<carry>, lsr #29
    mov x<digit>, x<carry>
    orr x<pack1>, x<pack1>, x<digit>, lsl #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
