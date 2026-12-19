// @id: mull_256bits__15
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization, cached-inputs, fmov-pack
// @parent: mull_256bits__5
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately. Share cached scalar input words.

// ABI: x0 = out[8], x1 = a[4], x2 = b[4].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 9 digits per input: every coefficient is below 9*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PAIR_256_0 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a0.2s, \b0.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #0
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #29
.endm

.macro N29PAIR_256_1 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a0.4s, \b0.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a0.2s, \b0.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #58
    str \pack0, [\out, #0]
    lsr \pack1, \digit, #6
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #23
.endm

.macro N29PAIR_256_2 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a1.2s, \b0.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a0.4s, \b0.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a0.2s, \b1.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #52
    str \pack1, [\out, #8]
    lsr \pack0, \digit, #12
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #17
.endm

.macro N29PAIR_256_3 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a1.4s, \b0.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a1.2s, \b0.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a0.4s, \b1.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a0.2s, \b1.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #46
    str \pack0, [\out, #16]
    lsr \pack1, \digit, #18
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #11
.endm

.macro N29PAIR_256_4 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a2.2s, \b0.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a1.4s, \b0.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a1.2s, \b1.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a0.4s, \b1.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a0.2s, \b2.s[0]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #40
    str \pack1, [\out, #24]
    lsr \pack0, \digit, #24
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #5
.endm

.macro N29PAIR_256_5 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a2.2s, \b0.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a1.4s, \b1.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a1.2s, \b1.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a0.4s, \b2.s[0]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #34
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #63
    str \pack0, [\out, #32]
    lsr \pack1, \digit, #1
.endm

.macro N29PAIR_256_6 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a2.2s, \b1.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a1.4s, \b1.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a1.2s, \b2.s[0]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #28
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #57
    str \pack1, [\out, #40]
    lsr \pack0, \digit, #7
.endm

.macro N29PAIR_256_7 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a2.2s, \b1.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a1.4s, \b2.s[0]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #22
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #51
    str \pack0, [\out, #48]
    lsr \pack1, \digit, #13
.endm

.macro N29PAIR_256_8 out, a0, a1, a2, b0, b1, b2, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a2.2s, \b2.s[0]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    mov \digit, \carry
    orr \pack1, \pack1, \digit, lsl #16
    str \pack1, [\out, #56]
.endm

.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
    ldp x<cache0>, x<cache1>, [x1, #0]
    ldp x<cache2>, x<cache3>, [x1, #16]
    and x<digit>, x<cache0>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache0>, #29
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a0>, x<word>
    lsr x<digit>, x<cache0>, #58
    orr x<digit>, x<digit>, x<cache1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache1>, #23
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a0>.d[1], x<word>
    lsr x<digit>, x<cache1>, #52
    orr x<digit>, x<digit>, x<cache2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache2>, #17
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a1>, x<word>
    lsr x<digit>, x<cache2>, #46
    orr x<digit>, x<digit>, x<cache3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache3>, #11
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a1>.d[1], x<word>
    movi v<a2>.16b, #0
    lsr x<digit>, x<cache3>, #40
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    ins v<a2>.d[0], x<word>
    ldp x<cache0>, x<cache1>, [x2, #0]
    ldp x<cache2>, x<cache3>, [x2, #16]
    and x<digit>, x<cache0>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache0>, #29
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b0>, x<word>
    lsr x<digit>, x<cache0>, #58
    orr x<digit>, x<digit>, x<cache1>, lsl #6
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache1>, #23
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b0>.d[1], x<word>
    lsr x<digit>, x<cache1>, #52
    orr x<digit>, x<digit>, x<cache2>, lsl #12
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache2>, #17
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b1>, x<word>
    lsr x<digit>, x<cache2>, #46
    orr x<digit>, x<digit>, x<cache3>, lsl #18
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache3>, #11
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b1>.d[1], x<word>
    movi v<b2>.16b, #0
    lsr x<digit>, x<cache3>, #40
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    ins v<b2>.d[0], x<word>
    movi v<zero>.16b, #0
    mov x<carry>, #0
    mov x<pack0>, #0
    mov x<pack1>, #0
    N29PAIR_256_0 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_1 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_2 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_3 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_4 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_5 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_6 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_7 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_256_8 x0, v<a0>, v<a1>, v<a2>, v<b0>, v<b1>, v<b2>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
