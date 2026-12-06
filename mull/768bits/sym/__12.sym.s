// @id: mull_768bits__12
// @tags: schoolbook, neon, signed-radix30, fmov-pack, prealigned
// @parent: mull_768bits__11
// @note: Round overlapping windows to 26 signed digits and overlap 2 coefficient pairs.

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
    lsl x<input_low>, x<input_word0>, #2
    lsr x<input_high>, x<input_word0>, #28
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a0>, x<input_low>
    extr x<input_low>, x<input_word1>, x<input_word0>, #58
    lsr x<input_high>, x<input_word1>, #24
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a0>.d[1], x<input_low>
    srshr v<a0>.4s, v<a0>.4s, #2
    extr x<input_low>, x<input_word2>, x<input_word1>, #54
    lsr x<input_high>, x<input_word2>, #20
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a1>, x<input_low>
    extr x<input_low>, x<input_word3>, x<input_word2>, #50
    lsr x<input_high>, x<input_word3>, #16
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a1>.d[1], x<input_low>
    srshr v<a1>.4s, v<a1>.4s, #2
    extr x<input_low>, x<input_word4>, x<input_word3>, #46
    lsr x<input_high>, x<input_word4>, #12
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a2>, x<input_low>
    extr x<input_low>, x<input_word5>, x<input_word4>, #42
    lsr x<input_high>, x<input_word5>, #8
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a2>.d[1], x<input_low>
    srshr v<a2>.4s, v<a2>.4s, #2
    extr x<input_low>, x<input_word6>, x<input_word5>, #38
    lsr x<input_high>, x<input_word6>, #4
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a3>, x<input_low>
    extr x<input_low>, x<input_word7>, x<input_word6>, #34
    mov x<input_high>, x<input_word7>
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a3>.d[1], x<input_low>
    srshr v<a3>.4s, v<a3>.4s, #2
    lsr x<input_low>, x<input_word7>, #30
    extr x<input_high>, x<input_word8>, x<input_word7>, #60
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a4>, x<input_low>
    lsr x<input_low>, x<input_word8>, #26
    extr x<input_high>, x<input_word9>, x<input_word8>, #56
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a4>.d[1], x<input_low>
    srshr v<a4>.4s, v<a4>.4s, #2
    lsr x<input_low>, x<input_word9>, #22
    extr x<input_high>, x<input_word10>, x<input_word9>, #52
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a5>, x<input_low>
    lsr x<input_low>, x<input_word10>, #18
    extr x<input_high>, x<input_word11>, x<input_word10>, #48
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<a5>.d[1], x<input_low>
    srshr v<a5>.4s, v<a5>.4s, #2
    lsr x<input_low>, x<input_word11>, #14
    lsr x<input_high>, x<input_word11>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<a6>, x<input_low>
    srshr v<a6>.4s, v<a6>.4s, #2
    ldp x<input_word0>, x<input_word1>, [x2, #0]
    ldp x<input_word2>, x<input_word3>, [x2, #16]
    ldp x<input_word4>, x<input_word5>, [x2, #32]
    ldp x<input_word6>, x<input_word7>, [x2, #48]
    ldp x<input_word8>, x<input_word9>, [x2, #64]
    ldp x<input_word10>, x<input_word11>, [x2, #80]
    lsl x<input_low>, x<input_word0>, #2
    lsr x<input_high>, x<input_word0>, #28
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b0>, x<input_low>
    extr x<input_low>, x<input_word1>, x<input_word0>, #58
    lsr x<input_high>, x<input_word1>, #24
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b0>.d[1], x<input_low>
    srshr v<b0>.4s, v<b0>.4s, #2
    extr x<input_low>, x<input_word2>, x<input_word1>, #54
    lsr x<input_high>, x<input_word2>, #20
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b1>, x<input_low>
    extr x<input_low>, x<input_word3>, x<input_word2>, #50
    lsr x<input_high>, x<input_word3>, #16
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b1>.d[1], x<input_low>
    srshr v<b1>.4s, v<b1>.4s, #2
    extr x<input_low>, x<input_word4>, x<input_word3>, #46
    lsr x<input_high>, x<input_word4>, #12
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b2>, x<input_low>
    extr x<input_low>, x<input_word5>, x<input_word4>, #42
    lsr x<input_high>, x<input_word5>, #8
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b2>.d[1], x<input_low>
    srshr v<b2>.4s, v<b2>.4s, #2
    extr x<input_low>, x<input_word6>, x<input_word5>, #38
    lsr x<input_high>, x<input_word6>, #4
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b3>, x<input_low>
    extr x<input_low>, x<input_word7>, x<input_word6>, #34
    mov x<input_high>, x<input_word7>
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b3>.d[1], x<input_low>
    srshr v<b3>.4s, v<b3>.4s, #2
    lsr x<input_low>, x<input_word7>, #30
    extr x<input_high>, x<input_word8>, x<input_word7>, #60
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b4>, x<input_low>
    lsr x<input_low>, x<input_word8>, #26
    extr x<input_high>, x<input_word9>, x<input_word8>, #56
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b4>.d[1], x<input_low>
    srshr v<b4>.4s, v<b4>.4s, #2
    lsr x<input_low>, x<input_word9>, #22
    extr x<input_high>, x<input_word10>, x<input_word9>, #52
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b5>, x<input_low>
    lsr x<input_low>, x<input_word10>, #18
    extr x<input_high>, x<input_word11>, x<input_word10>, #48
    bfi x<input_low>, x<input_high>, #32, #32
    ins v<b5>.d[1], x<input_low>
    srshr v<b5>.4s, v<b5>.4s, #2
    lsr x<input_low>, x<input_word11>, #14
    lsr x<input_high>, x<input_word11>, #44
    bfi x<input_low>, x<input_high>, #32, #32
    fmov d<b6>, x<input_low>
    srshr v<b6>.4s, v<b6>.4s, #2
    movi v<zero>.16b, #0
    ext v<s0>.16b, v<zero>.16b, v<a0>.16b, #12
    ext v<s1>.16b, v<a0>.16b, v<a1>.16b, #12
    ext v<s2>.16b, v<a1>.16b, v<a2>.16b, #12
    ext v<s3>.16b, v<a2>.16b, v<a3>.16b, #12
    ext v<s4>.16b, v<a3>.16b, v<a4>.16b, #12
    ext v<s5>.16b, v<a4>.16b, v<a5>.16b, #12
    ext v<s6>.16b, v<a5>.16b, v<a6>.16b, #12
    smull v<coefficient_pair0>.2d, v<a0>.2s, v<b0>.s[0]
    smlal v<coefficient_pair0>.2d, v<s0>.2s, v<b0>.s[1]
    smull2 v<coefficient_pair1>.2d, v<a0>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair1>.2d, v<s0>.4s, v<b0>.s[1]
    smlal v<coefficient_pair1>.2d, v<a0>.2s, v<b0>.s[2]
    smlal v<coefficient_pair1>.2d, v<s0>.2s, v<b0>.s[3]
    umov x<carry>, v<coefficient_pair0>.d[0]
    mov x<pack0>, x<carry>
    umov x<raw>, v<coefficient_pair0>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #30, #30
    umov x<raw>, v<coefficient_pair1>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #60, #4
    str x<pack0>, [x0, #0]
    ubfx x<pack1>, x<carry>, #4, #26
    umov x<raw>, v<coefficient_pair1>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #26, #30
    smull v<coefficient_pair2>.2d, v<a1>.2s, v<b0>.s[0]
    smlal v<coefficient_pair2>.2d, v<s1>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair2>.2d, v<a0>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair2>.2d, v<s0>.4s, v<b0>.s[3]
    smlal v<coefficient_pair2>.2d, v<a0>.2s, v<b1>.s[0]
    smlal v<coefficient_pair2>.2d, v<s0>.2s, v<b1>.s[1]
    smull2 v<coefficient_pair3>.2d, v<a1>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair3>.2d, v<s1>.4s, v<b0>.s[1]
    smlal v<coefficient_pair3>.2d, v<a1>.2s, v<b0>.s[2]
    smlal v<coefficient_pair3>.2d, v<s1>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair3>.2d, v<a0>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair3>.2d, v<s0>.4s, v<b1>.s[1]
    smlal v<coefficient_pair3>.2d, v<a0>.2s, v<b1>.s[2]
    smlal v<coefficient_pair3>.2d, v<s0>.2s, v<b1>.s[3]
    umov x<raw>, v<coefficient_pair2>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #56, #8
    str x<pack1>, [x0, #8]
    ubfx x<pack0>, x<carry>, #8, #22
    umov x<raw>, v<coefficient_pair2>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #22, #30
    umov x<raw>, v<coefficient_pair3>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #52, #12
    str x<pack0>, [x0, #16]
    ubfx x<pack1>, x<carry>, #12, #18
    umov x<raw>, v<coefficient_pair3>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #18, #30
    smull v<coefficient_pair4>.2d, v<a2>.2s, v<b0>.s[0]
    smlal v<coefficient_pair4>.2d, v<s2>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair4>.2d, v<a1>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair4>.2d, v<s1>.4s, v<b0>.s[3]
    smlal v<coefficient_pair4>.2d, v<a1>.2s, v<b1>.s[0]
    smlal v<coefficient_pair4>.2d, v<s1>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair4>.2d, v<a0>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair4>.2d, v<s0>.4s, v<b1>.s[3]
    smlal v<coefficient_pair4>.2d, v<a0>.2s, v<b2>.s[0]
    smlal v<coefficient_pair4>.2d, v<s0>.2s, v<b2>.s[1]
    smull2 v<coefficient_pair5>.2d, v<a2>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair5>.2d, v<s2>.4s, v<b0>.s[1]
    smlal v<coefficient_pair5>.2d, v<a2>.2s, v<b0>.s[2]
    smlal v<coefficient_pair5>.2d, v<s2>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair5>.2d, v<a1>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair5>.2d, v<s1>.4s, v<b1>.s[1]
    smlal v<coefficient_pair5>.2d, v<a1>.2s, v<b1>.s[2]
    smlal v<coefficient_pair5>.2d, v<s1>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair5>.2d, v<a0>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair5>.2d, v<s0>.4s, v<b2>.s[1]
    smlal v<coefficient_pair5>.2d, v<a0>.2s, v<b2>.s[2]
    smlal v<coefficient_pair5>.2d, v<s0>.2s, v<b2>.s[3]
    umov x<raw>, v<coefficient_pair4>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #48, #16
    str x<pack1>, [x0, #24]
    ubfx x<pack0>, x<carry>, #16, #14
    umov x<raw>, v<coefficient_pair4>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #14, #30
    umov x<raw>, v<coefficient_pair5>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #44, #20
    str x<pack0>, [x0, #32]
    ubfx x<pack1>, x<carry>, #20, #10
    umov x<raw>, v<coefficient_pair5>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #10, #30
    smull v<coefficient_pair6>.2d, v<a3>.2s, v<b0>.s[0]
    smlal v<coefficient_pair6>.2d, v<s3>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair6>.2d, v<a2>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair6>.2d, v<s2>.4s, v<b0>.s[3]
    smlal v<coefficient_pair6>.2d, v<a2>.2s, v<b1>.s[0]
    smlal v<coefficient_pair6>.2d, v<s2>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair6>.2d, v<a1>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair6>.2d, v<s1>.4s, v<b1>.s[3]
    smlal v<coefficient_pair6>.2d, v<a1>.2s, v<b2>.s[0]
    smlal v<coefficient_pair6>.2d, v<s1>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair6>.2d, v<a0>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair6>.2d, v<s0>.4s, v<b2>.s[3]
    smlal v<coefficient_pair6>.2d, v<a0>.2s, v<b3>.s[0]
    smlal v<coefficient_pair6>.2d, v<s0>.2s, v<b3>.s[1]
    smull2 v<coefficient_pair7>.2d, v<a3>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair7>.2d, v<s3>.4s, v<b0>.s[1]
    smlal v<coefficient_pair7>.2d, v<a3>.2s, v<b0>.s[2]
    smlal v<coefficient_pair7>.2d, v<s3>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair7>.2d, v<a2>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair7>.2d, v<s2>.4s, v<b1>.s[1]
    smlal v<coefficient_pair7>.2d, v<a2>.2s, v<b1>.s[2]
    smlal v<coefficient_pair7>.2d, v<s2>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair7>.2d, v<a1>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair7>.2d, v<s1>.4s, v<b2>.s[1]
    smlal v<coefficient_pair7>.2d, v<a1>.2s, v<b2>.s[2]
    smlal v<coefficient_pair7>.2d, v<s1>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair7>.2d, v<a0>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair7>.2d, v<s0>.4s, v<b3>.s[1]
    smlal v<coefficient_pair7>.2d, v<a0>.2s, v<b3>.s[2]
    smlal v<coefficient_pair7>.2d, v<s0>.2s, v<b3>.s[3]
    umov x<raw>, v<coefficient_pair6>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #40, #24
    str x<pack1>, [x0, #40]
    ubfx x<pack0>, x<carry>, #24, #6
    umov x<raw>, v<coefficient_pair6>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #6, #30
    umov x<raw>, v<coefficient_pair7>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #36, #28
    str x<pack0>, [x0, #48]
    ubfx x<pack1>, x<carry>, #28, #2
    umov x<raw>, v<coefficient_pair7>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #2, #30
    smull v<coefficient_pair8>.2d, v<a4>.2s, v<b0>.s[0]
    smlal v<coefficient_pair8>.2d, v<s4>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair8>.2d, v<a3>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair8>.2d, v<s3>.4s, v<b0>.s[3]
    smlal v<coefficient_pair8>.2d, v<a3>.2s, v<b1>.s[0]
    smlal v<coefficient_pair8>.2d, v<s3>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair8>.2d, v<a2>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair8>.2d, v<s2>.4s, v<b1>.s[3]
    smlal v<coefficient_pair8>.2d, v<a2>.2s, v<b2>.s[0]
    smlal v<coefficient_pair8>.2d, v<s2>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair8>.2d, v<a1>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair8>.2d, v<s1>.4s, v<b2>.s[3]
    smlal v<coefficient_pair8>.2d, v<a1>.2s, v<b3>.s[0]
    smlal v<coefficient_pair8>.2d, v<s1>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair8>.2d, v<a0>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair8>.2d, v<s0>.4s, v<b3>.s[3]
    smlal v<coefficient_pair8>.2d, v<a0>.2s, v<b4>.s[0]
    smlal v<coefficient_pair8>.2d, v<s0>.2s, v<b4>.s[1]
    smull2 v<coefficient_pair9>.2d, v<a4>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair9>.2d, v<s4>.4s, v<b0>.s[1]
    smlal v<coefficient_pair9>.2d, v<a4>.2s, v<b0>.s[2]
    smlal v<coefficient_pair9>.2d, v<s4>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair9>.2d, v<a3>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair9>.2d, v<s3>.4s, v<b1>.s[1]
    smlal v<coefficient_pair9>.2d, v<a3>.2s, v<b1>.s[2]
    smlal v<coefficient_pair9>.2d, v<s3>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair9>.2d, v<a2>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair9>.2d, v<s2>.4s, v<b2>.s[1]
    smlal v<coefficient_pair9>.2d, v<a2>.2s, v<b2>.s[2]
    smlal v<coefficient_pair9>.2d, v<s2>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair9>.2d, v<a1>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair9>.2d, v<s1>.4s, v<b3>.s[1]
    smlal v<coefficient_pair9>.2d, v<a1>.2s, v<b3>.s[2]
    smlal v<coefficient_pair9>.2d, v<s1>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair9>.2d, v<a0>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair9>.2d, v<s0>.4s, v<b4>.s[1]
    smlal v<coefficient_pair9>.2d, v<a0>.2s, v<b4>.s[2]
    smlal v<coefficient_pair9>.2d, v<s0>.2s, v<b4>.s[3]
    umov x<raw>, v<coefficient_pair8>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #32, #30
    umov x<raw>, v<coefficient_pair8>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #62, #2
    str x<pack1>, [x0, #56]
    ubfx x<pack0>, x<carry>, #2, #28
    umov x<raw>, v<coefficient_pair9>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #28, #30
    umov x<raw>, v<coefficient_pair9>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #58, #6
    str x<pack0>, [x0, #64]
    ubfx x<pack1>, x<carry>, #6, #24
    smull v<coefficient_pair10>.2d, v<a5>.2s, v<b0>.s[0]
    smlal v<coefficient_pair10>.2d, v<s5>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair10>.2d, v<a4>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair10>.2d, v<s4>.4s, v<b0>.s[3]
    smlal v<coefficient_pair10>.2d, v<a4>.2s, v<b1>.s[0]
    smlal v<coefficient_pair10>.2d, v<s4>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair10>.2d, v<a3>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair10>.2d, v<s3>.4s, v<b1>.s[3]
    smlal v<coefficient_pair10>.2d, v<a3>.2s, v<b2>.s[0]
    smlal v<coefficient_pair10>.2d, v<s3>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair10>.2d, v<a2>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair10>.2d, v<s2>.4s, v<b2>.s[3]
    smlal v<coefficient_pair10>.2d, v<a2>.2s, v<b3>.s[0]
    smlal v<coefficient_pair10>.2d, v<s2>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair10>.2d, v<a1>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair10>.2d, v<s1>.4s, v<b3>.s[3]
    smlal v<coefficient_pair10>.2d, v<a1>.2s, v<b4>.s[0]
    smlal v<coefficient_pair10>.2d, v<s1>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair10>.2d, v<a0>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair10>.2d, v<s0>.4s, v<b4>.s[3]
    smlal v<coefficient_pair10>.2d, v<a0>.2s, v<b5>.s[0]
    smlal v<coefficient_pair10>.2d, v<s0>.2s, v<b5>.s[1]
    smull2 v<coefficient_pair11>.2d, v<a5>.4s, v<b0>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s5>.4s, v<b0>.s[1]
    smlal v<coefficient_pair11>.2d, v<a5>.2s, v<b0>.s[2]
    smlal v<coefficient_pair11>.2d, v<s5>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair11>.2d, v<a4>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s4>.4s, v<b1>.s[1]
    smlal v<coefficient_pair11>.2d, v<a4>.2s, v<b1>.s[2]
    smlal v<coefficient_pair11>.2d, v<s4>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair11>.2d, v<a3>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s3>.4s, v<b2>.s[1]
    smlal v<coefficient_pair11>.2d, v<a3>.2s, v<b2>.s[2]
    smlal v<coefficient_pair11>.2d, v<s3>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair11>.2d, v<a2>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s2>.4s, v<b3>.s[1]
    smlal v<coefficient_pair11>.2d, v<a2>.2s, v<b3>.s[2]
    smlal v<coefficient_pair11>.2d, v<s2>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair11>.2d, v<a1>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s1>.4s, v<b4>.s[1]
    smlal v<coefficient_pair11>.2d, v<a1>.2s, v<b4>.s[2]
    smlal v<coefficient_pair11>.2d, v<s1>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair11>.2d, v<a0>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair11>.2d, v<s0>.4s, v<b5>.s[1]
    smlal v<coefficient_pair11>.2d, v<a0>.2s, v<b5>.s[2]
    smlal v<coefficient_pair11>.2d, v<s0>.2s, v<b5>.s[3]
    umov x<raw>, v<coefficient_pair10>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #24, #30
    umov x<raw>, v<coefficient_pair10>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #54, #10
    str x<pack1>, [x0, #72]
    ubfx x<pack0>, x<carry>, #10, #20
    umov x<raw>, v<coefficient_pair11>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #20, #30
    umov x<raw>, v<coefficient_pair11>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #50, #14
    str x<pack0>, [x0, #80]
    ubfx x<pack1>, x<carry>, #14, #16
    smull v<coefficient_pair12>.2d, v<a6>.2s, v<b0>.s[0]
    smlal v<coefficient_pair12>.2d, v<s6>.2s, v<b0>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a5>.4s, v<b0>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s5>.4s, v<b0>.s[3]
    smlal v<coefficient_pair12>.2d, v<a5>.2s, v<b1>.s[0]
    smlal v<coefficient_pair12>.2d, v<s5>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a4>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s4>.4s, v<b1>.s[3]
    smlal v<coefficient_pair12>.2d, v<a4>.2s, v<b2>.s[0]
    smlal v<coefficient_pair12>.2d, v<s4>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a3>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s3>.4s, v<b2>.s[3]
    smlal v<coefficient_pair12>.2d, v<a3>.2s, v<b3>.s[0]
    smlal v<coefficient_pair12>.2d, v<s3>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a2>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s2>.4s, v<b3>.s[3]
    smlal v<coefficient_pair12>.2d, v<a2>.2s, v<b4>.s[0]
    smlal v<coefficient_pair12>.2d, v<s2>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a1>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s1>.4s, v<b4>.s[3]
    smlal v<coefficient_pair12>.2d, v<a1>.2s, v<b5>.s[0]
    smlal v<coefficient_pair12>.2d, v<s1>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair12>.2d, v<a0>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair12>.2d, v<s0>.4s, v<b5>.s[3]
    smlal v<coefficient_pair12>.2d, v<a0>.2s, v<b6>.s[0]
    smlal v<coefficient_pair12>.2d, v<s0>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair13>.2d, v<s6>.4s, v<b0>.s[1]
    smlal v<coefficient_pair13>.2d, v<a6>.2s, v<b0>.s[2]
    smlal v<coefficient_pair13>.2d, v<s6>.2s, v<b0>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a5>.4s, v<b1>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s5>.4s, v<b1>.s[1]
    smlal v<coefficient_pair13>.2d, v<a5>.2s, v<b1>.s[2]
    smlal v<coefficient_pair13>.2d, v<s5>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a4>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s4>.4s, v<b2>.s[1]
    smlal v<coefficient_pair13>.2d, v<a4>.2s, v<b2>.s[2]
    smlal v<coefficient_pair13>.2d, v<s4>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a3>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s3>.4s, v<b3>.s[1]
    smlal v<coefficient_pair13>.2d, v<a3>.2s, v<b3>.s[2]
    smlal v<coefficient_pair13>.2d, v<s3>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a2>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s2>.4s, v<b4>.s[1]
    smlal v<coefficient_pair13>.2d, v<a2>.2s, v<b4>.s[2]
    smlal v<coefficient_pair13>.2d, v<s2>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a1>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s1>.4s, v<b5>.s[1]
    smlal v<coefficient_pair13>.2d, v<a1>.2s, v<b5>.s[2]
    smlal v<coefficient_pair13>.2d, v<s1>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair13>.2d, v<a0>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair13>.2d, v<s0>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair12>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #16, #30
    umov x<raw>, v<coefficient_pair12>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #46, #18
    str x<pack1>, [x0, #88]
    ubfx x<pack0>, x<carry>, #18, #12
    umov x<raw>, v<coefficient_pair13>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #12, #30
    umov x<raw>, v<coefficient_pair13>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #42, #22
    str x<pack0>, [x0, #96]
    ubfx x<pack1>, x<carry>, #22, #8
    smull2 v<coefficient_pair14>.2d, v<s6>.4s, v<b0>.s[3]
    smlal v<coefficient_pair14>.2d, v<a6>.2s, v<b1>.s[0]
    smlal v<coefficient_pair14>.2d, v<s6>.2s, v<b1>.s[1]
    smlal2 v<coefficient_pair14>.2d, v<a5>.4s, v<b1>.s[2]
    smlal2 v<coefficient_pair14>.2d, v<s5>.4s, v<b1>.s[3]
    smlal v<coefficient_pair14>.2d, v<a5>.2s, v<b2>.s[0]
    smlal v<coefficient_pair14>.2d, v<s5>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair14>.2d, v<a4>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair14>.2d, v<s4>.4s, v<b2>.s[3]
    smlal v<coefficient_pair14>.2d, v<a4>.2s, v<b3>.s[0]
    smlal v<coefficient_pair14>.2d, v<s4>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair14>.2d, v<a3>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair14>.2d, v<s3>.4s, v<b3>.s[3]
    smlal v<coefficient_pair14>.2d, v<a3>.2s, v<b4>.s[0]
    smlal v<coefficient_pair14>.2d, v<s3>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair14>.2d, v<a2>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair14>.2d, v<s2>.4s, v<b4>.s[3]
    smlal v<coefficient_pair14>.2d, v<a2>.2s, v<b5>.s[0]
    smlal v<coefficient_pair14>.2d, v<s2>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair14>.2d, v<a1>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair14>.2d, v<s1>.4s, v<b5>.s[3]
    smlal v<coefficient_pair14>.2d, v<a1>.2s, v<b6>.s[0]
    smlal v<coefficient_pair14>.2d, v<s1>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair15>.2d, v<s6>.4s, v<b1>.s[1]
    smlal v<coefficient_pair15>.2d, v<a6>.2s, v<b1>.s[2]
    smlal v<coefficient_pair15>.2d, v<s6>.2s, v<b1>.s[3]
    smlal2 v<coefficient_pair15>.2d, v<a5>.4s, v<b2>.s[0]
    smlal2 v<coefficient_pair15>.2d, v<s5>.4s, v<b2>.s[1]
    smlal v<coefficient_pair15>.2d, v<a5>.2s, v<b2>.s[2]
    smlal v<coefficient_pair15>.2d, v<s5>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair15>.2d, v<a4>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair15>.2d, v<s4>.4s, v<b3>.s[1]
    smlal v<coefficient_pair15>.2d, v<a4>.2s, v<b3>.s[2]
    smlal v<coefficient_pair15>.2d, v<s4>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair15>.2d, v<a3>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair15>.2d, v<s3>.4s, v<b4>.s[1]
    smlal v<coefficient_pair15>.2d, v<a3>.2s, v<b4>.s[2]
    smlal v<coefficient_pair15>.2d, v<s3>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair15>.2d, v<a2>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair15>.2d, v<s2>.4s, v<b5>.s[1]
    smlal v<coefficient_pair15>.2d, v<a2>.2s, v<b5>.s[2]
    smlal v<coefficient_pair15>.2d, v<s2>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair15>.2d, v<a1>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair15>.2d, v<s1>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair14>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #8, #30
    umov x<raw>, v<coefficient_pair14>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #38, #26
    str x<pack1>, [x0, #104]
    ubfx x<pack0>, x<carry>, #26, #4
    umov x<raw>, v<coefficient_pair15>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #4, #30
    umov x<raw>, v<coefficient_pair15>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #34, #30
    str x<pack0>, [x0, #112]
    smull2 v<coefficient_pair16>.2d, v<s6>.4s, v<b1>.s[3]
    smlal v<coefficient_pair16>.2d, v<a6>.2s, v<b2>.s[0]
    smlal v<coefficient_pair16>.2d, v<s6>.2s, v<b2>.s[1]
    smlal2 v<coefficient_pair16>.2d, v<a5>.4s, v<b2>.s[2]
    smlal2 v<coefficient_pair16>.2d, v<s5>.4s, v<b2>.s[3]
    smlal v<coefficient_pair16>.2d, v<a5>.2s, v<b3>.s[0]
    smlal v<coefficient_pair16>.2d, v<s5>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair16>.2d, v<a4>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair16>.2d, v<s4>.4s, v<b3>.s[3]
    smlal v<coefficient_pair16>.2d, v<a4>.2s, v<b4>.s[0]
    smlal v<coefficient_pair16>.2d, v<s4>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair16>.2d, v<a3>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair16>.2d, v<s3>.4s, v<b4>.s[3]
    smlal v<coefficient_pair16>.2d, v<a3>.2s, v<b5>.s[0]
    smlal v<coefficient_pair16>.2d, v<s3>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair16>.2d, v<a2>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair16>.2d, v<s2>.4s, v<b5>.s[3]
    smlal v<coefficient_pair16>.2d, v<a2>.2s, v<b6>.s[0]
    smlal v<coefficient_pair16>.2d, v<s2>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair17>.2d, v<s6>.4s, v<b2>.s[1]
    smlal v<coefficient_pair17>.2d, v<a6>.2s, v<b2>.s[2]
    smlal v<coefficient_pair17>.2d, v<s6>.2s, v<b2>.s[3]
    smlal2 v<coefficient_pair17>.2d, v<a5>.4s, v<b3>.s[0]
    smlal2 v<coefficient_pair17>.2d, v<s5>.4s, v<b3>.s[1]
    smlal v<coefficient_pair17>.2d, v<a5>.2s, v<b3>.s[2]
    smlal v<coefficient_pair17>.2d, v<s5>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair17>.2d, v<a4>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair17>.2d, v<s4>.4s, v<b4>.s[1]
    smlal v<coefficient_pair17>.2d, v<a4>.2s, v<b4>.s[2]
    smlal v<coefficient_pair17>.2d, v<s4>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair17>.2d, v<a3>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair17>.2d, v<s3>.4s, v<b5>.s[1]
    smlal v<coefficient_pair17>.2d, v<a3>.2s, v<b5>.s[2]
    smlal v<coefficient_pair17>.2d, v<s3>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair17>.2d, v<a2>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair17>.2d, v<s2>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair16>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    mov x<pack1>, x<carry>
    umov x<raw>, v<coefficient_pair16>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #30, #30
    umov x<raw>, v<coefficient_pair17>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #60, #4
    str x<pack1>, [x0, #120]
    ubfx x<pack0>, x<carry>, #4, #26
    umov x<raw>, v<coefficient_pair17>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #26, #30
    smull2 v<coefficient_pair18>.2d, v<s6>.4s, v<b2>.s[3]
    smlal v<coefficient_pair18>.2d, v<a6>.2s, v<b3>.s[0]
    smlal v<coefficient_pair18>.2d, v<s6>.2s, v<b3>.s[1]
    smlal2 v<coefficient_pair18>.2d, v<a5>.4s, v<b3>.s[2]
    smlal2 v<coefficient_pair18>.2d, v<s5>.4s, v<b3>.s[3]
    smlal v<coefficient_pair18>.2d, v<a5>.2s, v<b4>.s[0]
    smlal v<coefficient_pair18>.2d, v<s5>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair18>.2d, v<a4>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair18>.2d, v<s4>.4s, v<b4>.s[3]
    smlal v<coefficient_pair18>.2d, v<a4>.2s, v<b5>.s[0]
    smlal v<coefficient_pair18>.2d, v<s4>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair18>.2d, v<a3>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair18>.2d, v<s3>.4s, v<b5>.s[3]
    smlal v<coefficient_pair18>.2d, v<a3>.2s, v<b6>.s[0]
    smlal v<coefficient_pair18>.2d, v<s3>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair19>.2d, v<s6>.4s, v<b3>.s[1]
    smlal v<coefficient_pair19>.2d, v<a6>.2s, v<b3>.s[2]
    smlal v<coefficient_pair19>.2d, v<s6>.2s, v<b3>.s[3]
    smlal2 v<coefficient_pair19>.2d, v<a5>.4s, v<b4>.s[0]
    smlal2 v<coefficient_pair19>.2d, v<s5>.4s, v<b4>.s[1]
    smlal v<coefficient_pair19>.2d, v<a5>.2s, v<b4>.s[2]
    smlal v<coefficient_pair19>.2d, v<s5>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair19>.2d, v<a4>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair19>.2d, v<s4>.4s, v<b5>.s[1]
    smlal v<coefficient_pair19>.2d, v<a4>.2s, v<b5>.s[2]
    smlal v<coefficient_pair19>.2d, v<s4>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair19>.2d, v<a3>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair19>.2d, v<s3>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair18>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #56, #8
    str x<pack0>, [x0, #128]
    ubfx x<pack1>, x<carry>, #8, #22
    umov x<raw>, v<coefficient_pair18>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #22, #30
    umov x<raw>, v<coefficient_pair19>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #52, #12
    str x<pack1>, [x0, #136]
    ubfx x<pack0>, x<carry>, #12, #18
    umov x<raw>, v<coefficient_pair19>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #18, #30
    smull2 v<coefficient_pair20>.2d, v<s6>.4s, v<b3>.s[3]
    smlal v<coefficient_pair20>.2d, v<a6>.2s, v<b4>.s[0]
    smlal v<coefficient_pair20>.2d, v<s6>.2s, v<b4>.s[1]
    smlal2 v<coefficient_pair20>.2d, v<a5>.4s, v<b4>.s[2]
    smlal2 v<coefficient_pair20>.2d, v<s5>.4s, v<b4>.s[3]
    smlal v<coefficient_pair20>.2d, v<a5>.2s, v<b5>.s[0]
    smlal v<coefficient_pair20>.2d, v<s5>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair20>.2d, v<a4>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair20>.2d, v<s4>.4s, v<b5>.s[3]
    smlal v<coefficient_pair20>.2d, v<a4>.2s, v<b6>.s[0]
    smlal v<coefficient_pair20>.2d, v<s4>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair21>.2d, v<s6>.4s, v<b4>.s[1]
    smlal v<coefficient_pair21>.2d, v<a6>.2s, v<b4>.s[2]
    smlal v<coefficient_pair21>.2d, v<s6>.2s, v<b4>.s[3]
    smlal2 v<coefficient_pair21>.2d, v<a5>.4s, v<b5>.s[0]
    smlal2 v<coefficient_pair21>.2d, v<s5>.4s, v<b5>.s[1]
    smlal v<coefficient_pair21>.2d, v<a5>.2s, v<b5>.s[2]
    smlal v<coefficient_pair21>.2d, v<s5>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair21>.2d, v<a4>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair21>.2d, v<s4>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair20>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #48, #16
    str x<pack0>, [x0, #144]
    ubfx x<pack1>, x<carry>, #16, #14
    umov x<raw>, v<coefficient_pair20>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #14, #30
    umov x<raw>, v<coefficient_pair21>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #44, #20
    str x<pack1>, [x0, #152]
    ubfx x<pack0>, x<carry>, #20, #10
    umov x<raw>, v<coefficient_pair21>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #10, #30
    smull2 v<coefficient_pair22>.2d, v<s6>.4s, v<b4>.s[3]
    smlal v<coefficient_pair22>.2d, v<a6>.2s, v<b5>.s[0]
    smlal v<coefficient_pair22>.2d, v<s6>.2s, v<b5>.s[1]
    smlal2 v<coefficient_pair22>.2d, v<a5>.4s, v<b5>.s[2]
    smlal2 v<coefficient_pair22>.2d, v<s5>.4s, v<b5>.s[3]
    smlal v<coefficient_pair22>.2d, v<a5>.2s, v<b6>.s[0]
    smlal v<coefficient_pair22>.2d, v<s5>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair23>.2d, v<s6>.4s, v<b5>.s[1]
    smlal v<coefficient_pair23>.2d, v<a6>.2s, v<b5>.s[2]
    smlal v<coefficient_pair23>.2d, v<s6>.2s, v<b5>.s[3]
    smlal2 v<coefficient_pair23>.2d, v<a5>.4s, v<b6>.s[0]
    smlal2 v<coefficient_pair23>.2d, v<s5>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair22>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #40, #24
    str x<pack0>, [x0, #160]
    ubfx x<pack1>, x<carry>, #24, #6
    umov x<raw>, v<coefficient_pair22>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #6, #30
    umov x<raw>, v<coefficient_pair23>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #36, #28
    str x<pack1>, [x0, #168]
    ubfx x<pack0>, x<carry>, #28, #2
    umov x<raw>, v<coefficient_pair23>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #2, #30
    smull2 v<coefficient_pair24>.2d, v<s6>.4s, v<b5>.s[3]
    smlal v<coefficient_pair24>.2d, v<a6>.2s, v<b6>.s[0]
    smlal v<coefficient_pair24>.2d, v<s6>.2s, v<b6>.s[1]
    smull2 v<coefficient_pair25>.2d, v<s6>.4s, v<b6>.s[1]
    umov x<raw>, v<coefficient_pair24>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #32, #30
    umov x<raw>, v<coefficient_pair24>.d[1]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #62, #2
    str x<pack0>, [x0, #176]
    ubfx x<pack1>, x<carry>, #2, #28
    umov x<raw>, v<coefficient_pair25>.d[0]
    add x<carry>, x<raw>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #28, #36
    str x<pack1>, [x0, #184]
slothy_zone0_end:
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
