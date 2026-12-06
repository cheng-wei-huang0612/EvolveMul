// @id: mull_512bits__14
// @tags: schoolbook, hybrid-convolution, fmov-pack
// @parent: mull_512bits__13
// @note: Signed radix-30 direct convolution, 2 coefficient pairs per tile, scalar B indices none.

// Full unsigned product of disjoint eight-byte-aligned input buffers.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
slothy_zone0_begin:
    movi v<zero>.16b, #0
    movi v<word_width>.4s, #32
    mov x<shlo>, #250
    movk x<shlo>, #252, lsl #32
    fmov d<right0>, x<shlo>
    mov x<shhi>, #254
    movk x<shhi>, #0, lsl #32
    ins v<right0>.d[1], x<shhi>
    add v<left0>.4s, v<right0>.4s, v<word_width>.4s
    // Stage input vector group 0.
    ldr q<head>, [x1, #0]
    ext v<arglow>.16b, v<zero>.16b, v<head>.16b, #15
    ldr q<arghigh>, [x1, #3]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<ad0>.4s, v<windows>.4s, #2
    ldr q<head>, [x2, #0]
    ext v<arglow>.16b, v<zero>.16b, v<head>.16b, #15
    ldr q<arghigh>, [x2, #3]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<bd0>.4s, v<windows>.4s, #2
    ext v<a_before>.16b, v<zero>.16b, v<ad0>.16b, #12
    // Stage input vector group 1.
    ldr q<arglow>, [x1, #14]
    ldr q<arghigh>, [x1, #18]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<ad1>.4s, v<windows>.4s, #2
    ldr q<arglow>, [x2, #14]
    ldr q<arghigh>, [x2, #18]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<bd1>.4s, v<windows>.4s, #2
    ext v<a_shift0>.16b, v<ad0>.16b, v<ad1>.16b, #4
    // Stage input vector group 2.
    ldr q<arglow>, [x1, #29]
    ldr q<arghigh>, [x1, #33]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<ad2>.4s, v<windows>.4s, #2
    ldr q<arglow>, [x2, #29]
    ldr q<arghigh>, [x2, #33]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<bd2>.4s, v<windows>.4s, #2
    ext v<a_shift1>.16b, v<ad1>.16b, v<ad2>.16b, #4
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec0_0>.2d, v<ad0>.2s, v<bd0>.s[0]
    smull2 v<vec1_0>.2d, v<ad0>.4s, v<bd0>.s[0]
    smlal v<vec0_0>.2d, v<a_before>.2s, v<bd0>.s[1]
    smlal v<vec1_0>.2d, v<a_shift0>.2s, v<bd0>.s[1]
    smlal v<vec1_0>.2d, v<ad0>.2s, v<bd0>.s[2]
    smlal v<vec1_0>.2d, v<a_before>.2s, v<bd0>.s[3]
    umov x<coefficient>, v<vec0_0>.d[0]
    mov x<carry>, x<coefficient>
    mov x<pack0>, x<carry>
    umov x<coefficient>, v<vec0_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #30, #30
    umov x<coefficient>, v<vec1_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #60, #4
    str x<pack0>, [x0, #0]
    ubfx x<pack1>, x<carry>, #4, #26
    umov x<coefficient>, v<vec1_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #26, #30
    // Stage input vector group 3.
    ldr q<arglow>, [x1, #44]
    ldr q<arghigh>, [x1, #48]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<ad3>.4s, v<windows>.4s, #2
    ldr q<arglow>, [x2, #44]
    ldr q<arghigh>, [x2, #48]
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<bd3>.4s, v<windows>.4s, #2
    ext v<a_shift2>.16b, v<ad2>.16b, v<ad3>.16b, #4
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec2_0>.2d, v<ad1>.2s, v<bd0>.s[0]
    smull2 v<vec3_0>.2d, v<ad1>.4s, v<bd0>.s[0]
    smlal2 v<vec2_0>.2d, v<a_shift0>.4s, v<bd0>.s[1]
    smlal v<vec3_0>.2d, v<a_shift1>.2s, v<bd0>.s[1]
    smlal2 v<vec2_0>.2d, v<ad0>.4s, v<bd0>.s[2]
    smlal v<vec3_0>.2d, v<ad1>.2s, v<bd0>.s[2]
    smlal v<vec2_0>.2d, v<a_shift0>.2s, v<bd0>.s[3]
    smlal2 v<vec3_0>.2d, v<a_shift0>.4s, v<bd0>.s[3]
    smlal v<vec2_0>.2d, v<ad0>.2s, v<bd1>.s[0]
    smlal2 v<vec3_0>.2d, v<ad0>.4s, v<bd1>.s[0]
    smlal v<vec2_0>.2d, v<a_before>.2s, v<bd1>.s[1]
    smlal v<vec3_0>.2d, v<a_shift0>.2s, v<bd1>.s[1]
    smlal v<vec3_0>.2d, v<ad0>.2s, v<bd1>.s[2]
    smlal v<vec3_0>.2d, v<a_before>.2s, v<bd1>.s[3]
    umov x<coefficient>, v<vec2_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #56, #8
    str x<pack1>, [x0, #8]
    ubfx x<pack0>, x<carry>, #8, #22
    umov x<coefficient>, v<vec2_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #22, #30
    umov x<coefficient>, v<vec3_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #52, #12
    str x<pack0>, [x0, #16]
    ubfx x<pack1>, x<carry>, #12, #18
    umov x<coefficient>, v<vec3_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #18, #30
    // Stage input vector group 4.
    ldr q<tail>, [x1, #48]
    ext v<arglow>.16b, v<tail>.16b, v<zero>.16b, #11
    ext v<arghigh>.16b, v<tail>.16b, v<zero>.16b, #15
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<ad4>.4s, v<windows>.4s, #2
    ldr q<tail>, [x2, #48]
    ext v<arglow>.16b, v<tail>.16b, v<zero>.16b, #11
    ext v<arghigh>.16b, v<tail>.16b, v<zero>.16b, #15
    ushl v<low_windows>.4s, v<arglow>.4s, v<right0>.4s
    ushl v<high_windows>.4s, v<arghigh>.4s, v<left0>.4s
    orr v<windows>.16b, v<low_windows>.16b, v<high_windows>.16b
    srshr v<bd4>.4s, v<windows>.4s, #2
    ext v<a_shift3>.16b, v<ad3>.16b, v<ad4>.16b, #4
    ext v<a_shift4>.16b, v<ad4>.16b, v<zero>.16b, #4
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec4_0>.2d, v<ad2>.2s, v<bd0>.s[0]
    smull2 v<vec5_0>.2d, v<ad2>.4s, v<bd0>.s[0]
    smlal2 v<vec4_0>.2d, v<a_shift1>.4s, v<bd0>.s[1]
    smlal v<vec5_0>.2d, v<a_shift2>.2s, v<bd0>.s[1]
    smlal2 v<vec4_0>.2d, v<ad1>.4s, v<bd0>.s[2]
    smlal v<vec5_0>.2d, v<ad2>.2s, v<bd0>.s[2]
    smlal v<vec4_0>.2d, v<a_shift1>.2s, v<bd0>.s[3]
    smlal2 v<vec5_0>.2d, v<a_shift1>.4s, v<bd0>.s[3]
    smlal v<vec4_0>.2d, v<ad1>.2s, v<bd1>.s[0]
    smlal2 v<vec5_0>.2d, v<ad1>.4s, v<bd1>.s[0]
    smlal2 v<vec4_0>.2d, v<a_shift0>.4s, v<bd1>.s[1]
    smlal v<vec5_0>.2d, v<a_shift1>.2s, v<bd1>.s[1]
    smlal2 v<vec4_0>.2d, v<ad0>.4s, v<bd1>.s[2]
    smlal v<vec5_0>.2d, v<ad1>.2s, v<bd1>.s[2]
    smlal v<vec4_0>.2d, v<a_shift0>.2s, v<bd1>.s[3]
    smlal2 v<vec5_0>.2d, v<a_shift0>.4s, v<bd1>.s[3]
    smlal v<vec4_0>.2d, v<ad0>.2s, v<bd2>.s[0]
    smlal2 v<vec5_0>.2d, v<ad0>.4s, v<bd2>.s[0]
    smlal v<vec4_0>.2d, v<a_before>.2s, v<bd2>.s[1]
    smlal v<vec5_0>.2d, v<a_shift0>.2s, v<bd2>.s[1]
    smlal v<vec5_0>.2d, v<ad0>.2s, v<bd2>.s[2]
    smlal v<vec5_0>.2d, v<a_before>.2s, v<bd2>.s[3]
    umov x<coefficient>, v<vec4_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #48, #16
    str x<pack1>, [x0, #24]
    ubfx x<pack0>, x<carry>, #16, #14
    umov x<coefficient>, v<vec4_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #14, #30
    umov x<coefficient>, v<vec5_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #44, #20
    str x<pack0>, [x0, #32]
    ubfx x<pack1>, x<carry>, #20, #10
    umov x<coefficient>, v<vec5_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #10, #30
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec6_0>.2d, v<ad3>.2s, v<bd0>.s[0]
    smull2 v<vec7_0>.2d, v<ad3>.4s, v<bd0>.s[0]
    smlal2 v<vec6_0>.2d, v<a_shift2>.4s, v<bd0>.s[1]
    smlal v<vec7_0>.2d, v<a_shift3>.2s, v<bd0>.s[1]
    smlal2 v<vec6_0>.2d, v<ad2>.4s, v<bd0>.s[2]
    smlal v<vec7_0>.2d, v<ad3>.2s, v<bd0>.s[2]
    smlal v<vec6_0>.2d, v<a_shift2>.2s, v<bd0>.s[3]
    smlal2 v<vec7_0>.2d, v<a_shift2>.4s, v<bd0>.s[3]
    smlal v<vec6_0>.2d, v<ad2>.2s, v<bd1>.s[0]
    smlal2 v<vec7_0>.2d, v<ad2>.4s, v<bd1>.s[0]
    smlal2 v<vec6_0>.2d, v<a_shift1>.4s, v<bd1>.s[1]
    smlal v<vec7_0>.2d, v<a_shift2>.2s, v<bd1>.s[1]
    smlal2 v<vec6_0>.2d, v<ad1>.4s, v<bd1>.s[2]
    smlal v<vec7_0>.2d, v<ad2>.2s, v<bd1>.s[2]
    smlal v<vec6_0>.2d, v<a_shift1>.2s, v<bd1>.s[3]
    smlal2 v<vec7_0>.2d, v<a_shift1>.4s, v<bd1>.s[3]
    smlal v<vec6_0>.2d, v<ad1>.2s, v<bd2>.s[0]
    smlal2 v<vec7_0>.2d, v<ad1>.4s, v<bd2>.s[0]
    smlal2 v<vec6_0>.2d, v<a_shift0>.4s, v<bd2>.s[1]
    smlal v<vec7_0>.2d, v<a_shift1>.2s, v<bd2>.s[1]
    smlal2 v<vec6_0>.2d, v<ad0>.4s, v<bd2>.s[2]
    smlal v<vec7_0>.2d, v<ad1>.2s, v<bd2>.s[2]
    smlal v<vec6_0>.2d, v<a_shift0>.2s, v<bd2>.s[3]
    smlal2 v<vec7_0>.2d, v<a_shift0>.4s, v<bd2>.s[3]
    smlal v<vec6_0>.2d, v<ad0>.2s, v<bd3>.s[0]
    smlal2 v<vec7_0>.2d, v<ad0>.4s, v<bd3>.s[0]
    smlal v<vec6_0>.2d, v<a_before>.2s, v<bd3>.s[1]
    smlal v<vec7_0>.2d, v<a_shift0>.2s, v<bd3>.s[1]
    smlal v<vec7_0>.2d, v<ad0>.2s, v<bd3>.s[2]
    smlal v<vec7_0>.2d, v<a_before>.2s, v<bd3>.s[3]
    umov x<coefficient>, v<vec6_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #40, #24
    str x<pack1>, [x0, #40]
    ubfx x<pack0>, x<carry>, #24, #6
    umov x<coefficient>, v<vec6_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #6, #30
    umov x<coefficient>, v<vec7_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #36, #28
    str x<pack0>, [x0, #48]
    ubfx x<pack1>, x<carry>, #28, #2
    umov x<coefficient>, v<vec7_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #2, #30
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec8_0>.2d, v<ad4>.2s, v<bd0>.s[0]
    smlal2 v<vec8_0>.2d, v<a_shift3>.4s, v<bd0>.s[1]
    smull v<vec9_0>.2d, v<a_shift4>.2s, v<bd0>.s[1]
    smlal2 v<vec8_0>.2d, v<ad3>.4s, v<bd0>.s[2]
    smlal v<vec9_0>.2d, v<ad4>.2s, v<bd0>.s[2]
    smlal v<vec8_0>.2d, v<a_shift3>.2s, v<bd0>.s[3]
    smlal2 v<vec9_0>.2d, v<a_shift3>.4s, v<bd0>.s[3]
    smlal v<vec8_0>.2d, v<ad3>.2s, v<bd1>.s[0]
    smlal2 v<vec9_0>.2d, v<ad3>.4s, v<bd1>.s[0]
    smlal2 v<vec8_0>.2d, v<a_shift2>.4s, v<bd1>.s[1]
    smlal v<vec9_0>.2d, v<a_shift3>.2s, v<bd1>.s[1]
    smlal2 v<vec8_0>.2d, v<ad2>.4s, v<bd1>.s[2]
    smlal v<vec9_0>.2d, v<ad3>.2s, v<bd1>.s[2]
    smlal v<vec8_0>.2d, v<a_shift2>.2s, v<bd1>.s[3]
    smlal2 v<vec9_0>.2d, v<a_shift2>.4s, v<bd1>.s[3]
    smlal v<vec8_0>.2d, v<ad2>.2s, v<bd2>.s[0]
    smlal2 v<vec9_0>.2d, v<ad2>.4s, v<bd2>.s[0]
    smlal2 v<vec8_0>.2d, v<a_shift1>.4s, v<bd2>.s[1]
    smlal v<vec9_0>.2d, v<a_shift2>.2s, v<bd2>.s[1]
    smlal2 v<vec8_0>.2d, v<ad1>.4s, v<bd2>.s[2]
    smlal v<vec9_0>.2d, v<ad2>.2s, v<bd2>.s[2]
    smlal v<vec8_0>.2d, v<a_shift1>.2s, v<bd2>.s[3]
    smlal2 v<vec9_0>.2d, v<a_shift1>.4s, v<bd2>.s[3]
    smlal v<vec8_0>.2d, v<ad1>.2s, v<bd3>.s[0]
    smlal2 v<vec9_0>.2d, v<ad1>.4s, v<bd3>.s[0]
    smlal2 v<vec8_0>.2d, v<a_shift0>.4s, v<bd3>.s[1]
    smlal v<vec9_0>.2d, v<a_shift1>.2s, v<bd3>.s[1]
    smlal2 v<vec8_0>.2d, v<ad0>.4s, v<bd3>.s[2]
    smlal v<vec9_0>.2d, v<ad1>.2s, v<bd3>.s[2]
    smlal v<vec8_0>.2d, v<a_shift0>.2s, v<bd3>.s[3]
    smlal2 v<vec9_0>.2d, v<a_shift0>.4s, v<bd3>.s[3]
    smlal v<vec8_0>.2d, v<ad0>.2s, v<bd4>.s[0]
    smlal2 v<vec9_0>.2d, v<ad0>.4s, v<bd4>.s[0]
    smlal v<vec8_0>.2d, v<a_before>.2s, v<bd4>.s[1]
    smlal v<vec9_0>.2d, v<a_shift0>.2s, v<bd4>.s[1]
    umov x<coefficient>, v<vec8_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #32, #30
    umov x<coefficient>, v<vec8_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #62, #2
    str x<pack1>, [x0, #56]
    ubfx x<pack0>, x<carry>, #2, #28
    umov x<coefficient>, v<vec9_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #28, #30
    umov x<coefficient>, v<vec9_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #58, #6
    str x<pack0>, [x0, #64]
    ubfx x<pack1>, x<carry>, #6, #24
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec10_0>.2d, v<a_shift4>.2s, v<bd0>.s[3]
    smlal v<vec10_0>.2d, v<ad4>.2s, v<bd1>.s[0]
    smlal2 v<vec10_0>.2d, v<a_shift3>.4s, v<bd1>.s[1]
    smull v<vec11_0>.2d, v<a_shift4>.2s, v<bd1>.s[1]
    smlal2 v<vec10_0>.2d, v<ad3>.4s, v<bd1>.s[2]
    smlal v<vec11_0>.2d, v<ad4>.2s, v<bd1>.s[2]
    smlal v<vec10_0>.2d, v<a_shift3>.2s, v<bd1>.s[3]
    smlal2 v<vec11_0>.2d, v<a_shift3>.4s, v<bd1>.s[3]
    smlal v<vec10_0>.2d, v<ad3>.2s, v<bd2>.s[0]
    smlal2 v<vec11_0>.2d, v<ad3>.4s, v<bd2>.s[0]
    smlal2 v<vec10_0>.2d, v<a_shift2>.4s, v<bd2>.s[1]
    smlal v<vec11_0>.2d, v<a_shift3>.2s, v<bd2>.s[1]
    smlal2 v<vec10_0>.2d, v<ad2>.4s, v<bd2>.s[2]
    smlal v<vec11_0>.2d, v<ad3>.2s, v<bd2>.s[2]
    smlal v<vec10_0>.2d, v<a_shift2>.2s, v<bd2>.s[3]
    smlal2 v<vec11_0>.2d, v<a_shift2>.4s, v<bd2>.s[3]
    smlal v<vec10_0>.2d, v<ad2>.2s, v<bd3>.s[0]
    smlal2 v<vec11_0>.2d, v<ad2>.4s, v<bd3>.s[0]
    smlal2 v<vec10_0>.2d, v<a_shift1>.4s, v<bd3>.s[1]
    smlal v<vec11_0>.2d, v<a_shift2>.2s, v<bd3>.s[1]
    smlal2 v<vec10_0>.2d, v<ad1>.4s, v<bd3>.s[2]
    smlal v<vec11_0>.2d, v<ad2>.2s, v<bd3>.s[2]
    smlal v<vec10_0>.2d, v<a_shift1>.2s, v<bd3>.s[3]
    smlal2 v<vec11_0>.2d, v<a_shift1>.4s, v<bd3>.s[3]
    smlal v<vec10_0>.2d, v<ad1>.2s, v<bd4>.s[0]
    smlal2 v<vec11_0>.2d, v<ad1>.4s, v<bd4>.s[0]
    smlal2 v<vec10_0>.2d, v<a_shift0>.4s, v<bd4>.s[1]
    smlal v<vec11_0>.2d, v<a_shift1>.2s, v<bd4>.s[1]
    umov x<coefficient>, v<vec10_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #24, #30
    umov x<coefficient>, v<vec10_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #54, #10
    str x<pack1>, [x0, #72]
    ubfx x<pack0>, x<carry>, #10, #20
    umov x<coefficient>, v<vec11_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #20, #30
    umov x<coefficient>, v<vec11_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #50, #14
    str x<pack0>, [x0, #80]
    ubfx x<pack1>, x<carry>, #14, #16
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec12_0>.2d, v<a_shift4>.2s, v<bd1>.s[3]
    smlal v<vec12_0>.2d, v<ad4>.2s, v<bd2>.s[0]
    smlal2 v<vec12_0>.2d, v<a_shift3>.4s, v<bd2>.s[1]
    smull v<vec13_0>.2d, v<a_shift4>.2s, v<bd2>.s[1]
    smlal2 v<vec12_0>.2d, v<ad3>.4s, v<bd2>.s[2]
    smlal v<vec13_0>.2d, v<ad4>.2s, v<bd2>.s[2]
    smlal v<vec12_0>.2d, v<a_shift3>.2s, v<bd2>.s[3]
    smlal2 v<vec13_0>.2d, v<a_shift3>.4s, v<bd2>.s[3]
    smlal v<vec12_0>.2d, v<ad3>.2s, v<bd3>.s[0]
    smlal2 v<vec13_0>.2d, v<ad3>.4s, v<bd3>.s[0]
    smlal2 v<vec12_0>.2d, v<a_shift2>.4s, v<bd3>.s[1]
    smlal v<vec13_0>.2d, v<a_shift3>.2s, v<bd3>.s[1]
    smlal2 v<vec12_0>.2d, v<ad2>.4s, v<bd3>.s[2]
    smlal v<vec13_0>.2d, v<ad3>.2s, v<bd3>.s[2]
    smlal v<vec12_0>.2d, v<a_shift2>.2s, v<bd3>.s[3]
    smlal2 v<vec13_0>.2d, v<a_shift2>.4s, v<bd3>.s[3]
    smlal v<vec12_0>.2d, v<ad2>.2s, v<bd4>.s[0]
    smlal2 v<vec13_0>.2d, v<ad2>.4s, v<bd4>.s[0]
    smlal2 v<vec12_0>.2d, v<a_shift1>.4s, v<bd4>.s[1]
    smlal v<vec13_0>.2d, v<a_shift2>.2s, v<bd4>.s[1]
    umov x<coefficient>, v<vec12_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #16, #30
    umov x<coefficient>, v<vec12_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #46, #18
    str x<pack1>, [x0, #88]
    ubfx x<pack0>, x<carry>, #18, #12
    umov x<coefficient>, v<vec13_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #12, #30
    umov x<coefficient>, v<vec13_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #42, #22
    str x<pack0>, [x0, #96]
    ubfx x<pack1>, x<carry>, #22, #8
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec14_0>.2d, v<a_shift4>.2s, v<bd2>.s[3]
    smlal v<vec14_0>.2d, v<ad4>.2s, v<bd3>.s[0]
    smlal2 v<vec14_0>.2d, v<a_shift3>.4s, v<bd3>.s[1]
    smull v<vec15_0>.2d, v<a_shift4>.2s, v<bd3>.s[1]
    smlal2 v<vec14_0>.2d, v<ad3>.4s, v<bd3>.s[2]
    smlal v<vec15_0>.2d, v<ad4>.2s, v<bd3>.s[2]
    smlal v<vec14_0>.2d, v<a_shift3>.2s, v<bd3>.s[3]
    smlal2 v<vec15_0>.2d, v<a_shift3>.4s, v<bd3>.s[3]
    smlal v<vec14_0>.2d, v<ad3>.2s, v<bd4>.s[0]
    smlal2 v<vec15_0>.2d, v<ad3>.4s, v<bd4>.s[0]
    smlal2 v<vec14_0>.2d, v<a_shift2>.4s, v<bd4>.s[1]
    smlal v<vec15_0>.2d, v<a_shift3>.2s, v<bd4>.s[1]
    umov x<coefficient>, v<vec14_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #8, #30
    umov x<coefficient>, v<vec14_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #38, #26
    str x<pack1>, [x0, #104]
    ubfx x<pack0>, x<carry>, #26, #4
    umov x<coefficient>, v<vec15_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #4, #30
    umov x<coefficient>, v<vec15_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack0>, x<carry>, #34, #30
    str x<pack0>, [x0, #112]
    // Compute 2 neighboring pairs before their carry steps.
    smull v<vec16_0>.2d, v<a_shift4>.2s, v<bd3>.s[3]
    smlal v<vec16_0>.2d, v<ad4>.2s, v<bd4>.s[0]
    smlal2 v<vec16_0>.2d, v<a_shift3>.4s, v<bd4>.s[1]
    smull v<vec17_0>.2d, v<a_shift4>.2s, v<bd4>.s[1]
    umov x<coefficient>, v<vec16_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    mov x<pack1>, x<carry>
    umov x<coefficient>, v<vec16_0>.d[1]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #30, #30
    umov x<coefficient>, v<vec17_0>.d[0]
    add x<carry>, x<coefficient>, x<carry>, asr #30
    bfi x<pack1>, x<carry>, #60, #4
    str x<pack1>, [x0, #120]
slothy_zone0_end:
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
