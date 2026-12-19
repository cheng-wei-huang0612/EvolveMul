// @id: mull_768bits__9
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization, cached-inputs, fmov-pack
// @parent: mull_768bits__0
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately. Share cached scalar input words.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 27 digits per input: every coefficient is below 27*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PAIR_768_0 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_768_1 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_768_2 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_768_3 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_768_4 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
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

.macro N29PAIR_768_5 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a2.4s, \b0.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a2.2s, \b0.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a1.4s, \b1.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a1.2s, \b1.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a0.4s, \b2.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a0.2s, \b2.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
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

.macro N29PAIR_768_6 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a3.2s, \b0.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a2.4s, \b0.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a2.2s, \b1.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a1.4s, \b1.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a1.2s, \b2.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a0.4s, \b2.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a0.2s, \b3.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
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

.macro N29PAIR_768_7 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a3.4s, \b0.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a3.2s, \b0.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a2.4s, \b1.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a2.2s, \b1.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a1.4s, \b2.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a1.2s, \b2.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a0.4s, \b3.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a0.2s, \b3.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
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

.macro N29PAIR_768_8 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a4.2s, \b0.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a3.4s, \b0.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a3.2s, \b1.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a2.4s, \b1.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a2.2s, \b2.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a1.4s, \b2.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a1.2s, \b3.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a0.4s, \b3.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a0.2s, \b4.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #16
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #45
    str \pack1, [\out, #56]
    lsr \pack0, \digit, #19
.endm

.macro N29PAIR_768_9 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a4.4s, \b0.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a4.2s, \b0.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a3.4s, \b1.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a3.2s, \b1.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a2.4s, \b2.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a2.2s, \b2.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a1.4s, \b3.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a1.2s, \b3.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a0.4s, \b4.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a0.2s, \b4.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #10
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #39
    str \pack0, [\out, #64]
    lsr \pack1, \digit, #25
.endm

.macro N29PAIR_768_10 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a5.2s, \b0.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a4.4s, \b0.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a4.2s, \b1.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a3.4s, \b1.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a3.2s, \b2.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a2.4s, \b2.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a2.2s, \b3.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a1.4s, \b3.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a1.2s, \b4.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a0.4s, \b4.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a0.2s, \b5.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #4
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #33
.endm

.macro N29PAIR_768_11 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a5.4s, \b0.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a5.2s, \b0.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a4.4s, \b1.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a4.2s, \b1.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a3.4s, \b2.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a3.2s, \b2.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a2.4s, \b3.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a2.2s, \b3.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a1.4s, \b4.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a1.2s, \b4.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a0.4s, \b5.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a0.2s, \b5.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #62
    str \pack1, [\out, #72]
    lsr \pack0, \digit, #2
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #27
.endm

.macro N29PAIR_768_12 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a6.2s, \b0.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a5.4s, \b0.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a5.2s, \b1.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a4.4s, \b1.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a4.2s, \b2.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a3.4s, \b2.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a3.2s, \b3.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a2.4s, \b3.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a2.2s, \b4.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a1.4s, \b4.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a1.2s, \b5.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a0.4s, \b5.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a0.2s, \b6.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #56
    str \pack0, [\out, #80]
    lsr \pack1, \digit, #8
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #21
.endm

.macro N29PAIR_768_13 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b0.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a6.2s, \b0.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a5.4s, \b1.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a5.2s, \b1.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a4.4s, \b2.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a4.2s, \b2.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a3.4s, \b3.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a3.2s, \b3.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a2.4s, \b4.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a2.2s, \b4.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a1.4s, \b5.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a1.2s, \b5.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a0.4s, \b6.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a0.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #50
    str \pack1, [\out, #88]
    lsr \pack0, \digit, #14
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #15
.endm

.macro N29PAIR_768_14 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b0.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a6.2s, \b1.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a5.4s, \b1.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a5.2s, \b2.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a4.4s, \b2.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a4.2s, \b3.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a3.4s, \b3.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a3.2s, \b4.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a2.4s, \b4.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a2.2s, \b5.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a1.4s, \b5.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a1.2s, \b6.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a0.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #44
    str \pack0, [\out, #96]
    lsr \pack1, \digit, #20
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #9
.endm

.macro N29PAIR_768_15 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b1.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a6.2s, \b1.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a5.4s, \b2.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a5.2s, \b2.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a4.4s, \b3.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a4.2s, \b3.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a3.4s, \b4.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a3.2s, \b4.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a2.4s, \b5.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a2.2s, \b5.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a1.4s, \b6.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a1.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #38
    str \pack1, [\out, #104]
    lsr \pack0, \digit, #26
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #3
.endm

.macro N29PAIR_768_16 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b1.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a6.2s, \b2.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a5.4s, \b2.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a5.2s, \b3.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a4.4s, \b3.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a4.2s, \b4.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a3.4s, \b4.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a3.2s, \b5.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a2.4s, \b5.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a2.2s, \b6.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a1.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #32
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #61
    str \pack0, [\out, #112]
    lsr \pack1, \digit, #3
.endm

.macro N29PAIR_768_17 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b2.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a6.2s, \b2.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a5.4s, \b3.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a5.2s, \b3.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a4.4s, \b4.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a4.2s, \b4.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a3.4s, \b5.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a3.2s, \b5.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a2.4s, \b6.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a2.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #26
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #55
    str \pack1, [\out, #120]
    lsr \pack0, \digit, #9
.endm

.macro N29PAIR_768_18 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b2.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a6.2s, \b3.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a5.4s, \b3.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a5.2s, \b4.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a4.4s, \b4.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a4.2s, \b5.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a3.4s, \b5.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a3.2s, \b6.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a2.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #20
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #49
    str \pack0, [\out, #128]
    lsr \pack1, \digit, #15
.endm

.macro N29PAIR_768_19 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b3.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a6.2s, \b3.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a5.4s, \b4.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a5.2s, \b4.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a4.4s, \b5.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a4.2s, \b5.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a3.4s, \b6.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a3.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #14
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #43
    str \pack1, [\out, #136]
    lsr \pack0, \digit, #21
.endm

.macro N29PAIR_768_20 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b3.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a6.2s, \b4.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a5.4s, \b4.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a5.2s, \b5.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a4.4s, \b5.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a4.2s, \b6.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a3.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #8
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #37
    str \pack0, [\out, #144]
    lsr \pack1, \digit, #27
.endm

.macro N29PAIR_768_21 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b4.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a6.2s, \b4.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a5.4s, \b5.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a5.2s, \b5.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a4.4s, \b6.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a4.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #2
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #31
.endm

.macro N29PAIR_768_22 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b4.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a6.2s, \b5.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a5.4s, \b5.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a5.2s, \b6.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a4.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #60
    str \pack1, [\out, #152]
    lsr \pack0, \digit, #4
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #25
.endm

.macro N29PAIR_768_23 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b5.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a6.2s, \b5.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a5.4s, \b6.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a5.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #54
    str \pack0, [\out, #160]
    lsr \pack1, \digit, #10
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #19
.endm

.macro N29PAIR_768_24 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b5.s[2]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a6.2s, \b6.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a5.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #48
    str \pack1, [\out, #168]
    lsr \pack0, \digit, #16
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #13
.endm

.macro N29PAIR_768_25 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b6.s[0]
    ext \shift.16b, \a6.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a6.2s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #42
    str \pack0, [\out, #176]
    lsr \pack1, \digit, #22
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #7
.endm

.macro N29PAIR_768_26 out, a0, a1, a2, a3, a4, a5, a6, b0, b1, b2, b3, b4, b5, b6, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b6.s[2]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    mov \digit, \carry
    orr \pack1, \pack1, \digit, lsl #36
    str \pack1, [\out, #184]
.endm

.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
slothy_zone0_begin:
    ldp x<cache0>, x<cache1>, [x1, #0]
    ldp x<cache2>, x<cache3>, [x1, #16]
    ldp x<cache4>, x<cache5>, [x1, #32]
    ldp x<cache6>, x<cache7>, [x1, #48]
    ldp x<cache8>, x<cache9>, [x1, #64]
    ldp x<cache10>, x<cache11>, [x1, #80]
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
    lsr x<digit>, x<cache3>, #40
    orr x<digit>, x<digit>, x<cache4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache4>, #5
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a2>, x<word>
    lsr x<digit>, x<cache4>, #34
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache4>, #63
    orr x<digit>, x<digit>, x<cache5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a2>.d[1], x<word>
    lsr x<digit>, x<cache5>, #28
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache5>, #57
    orr x<digit>, x<digit>, x<cache6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a3>, x<word>
    lsr x<digit>, x<cache6>, #22
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache6>, #51
    orr x<digit>, x<digit>, x<cache7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a3>.d[1], x<word>
    lsr x<digit>, x<cache7>, #16
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache7>, #45
    orr x<digit>, x<digit>, x<cache8>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a4>, x<word>
    lsr x<digit>, x<cache8>, #10
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache8>, #39
    orr x<digit>, x<digit>, x<cache9>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a4>.d[1], x<word>
    lsr x<digit>, x<cache9>, #4
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache9>, #33
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a5>, x<word>
    lsr x<digit>, x<cache9>, #62
    orr x<digit>, x<digit>, x<cache10>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache10>, #27
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a5>.d[1], x<word>
    lsr x<digit>, x<cache10>, #56
    orr x<digit>, x<digit>, x<cache11>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache11>, #21
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<a6>, x<word>
    lsr x<digit>, x<cache11>, #50
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    ins v<a6>.d[1], x<word>
    ldp x<cache0>, x<cache1>, [x2, #0]
    ldp x<cache2>, x<cache3>, [x2, #16]
    ldp x<cache4>, x<cache5>, [x2, #32]
    ldp x<cache6>, x<cache7>, [x2, #48]
    ldp x<cache8>, x<cache9>, [x2, #64]
    ldp x<cache10>, x<cache11>, [x2, #80]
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
    lsr x<digit>, x<cache3>, #40
    orr x<digit>, x<digit>, x<cache4>, lsl #24
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache4>, #5
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b2>, x<word>
    lsr x<digit>, x<cache4>, #34
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache4>, #63
    orr x<digit>, x<digit>, x<cache5>, lsl #1
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b2>.d[1], x<word>
    lsr x<digit>, x<cache5>, #28
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache5>, #57
    orr x<digit>, x<digit>, x<cache6>, lsl #7
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b3>, x<word>
    lsr x<digit>, x<cache6>, #22
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache6>, #51
    orr x<digit>, x<digit>, x<cache7>, lsl #13
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b3>.d[1], x<word>
    lsr x<digit>, x<cache7>, #16
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache7>, #45
    orr x<digit>, x<digit>, x<cache8>, lsl #19
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b4>, x<word>
    lsr x<digit>, x<cache8>, #10
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache8>, #39
    orr x<digit>, x<digit>, x<cache9>, lsl #25
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b4>.d[1], x<word>
    lsr x<digit>, x<cache9>, #4
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache9>, #33
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b5>, x<word>
    lsr x<digit>, x<cache9>, #62
    orr x<digit>, x<digit>, x<cache10>, lsl #2
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache10>, #27
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b5>.d[1], x<word>
    lsr x<digit>, x<cache10>, #56
    orr x<digit>, x<digit>, x<cache11>, lsl #8
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache11>, #21
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    fmov d<b6>, x<word>
    lsr x<digit>, x<cache11>, #50
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    ins v<b6>.d[1], x<word>
    movi v<zero>.16b, #0
    mov x<carry>, #0
    mov x<pack0>, #0
    mov x<pack1>, #0
    N29PAIR_768_0 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_1 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_2 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_3 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_4 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_5 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_6 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_7 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_8 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_9 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_10 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_11 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_12 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_13 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_14 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_15 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_16 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_17 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_18 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_19 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_20 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_21 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_22 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_23 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_24 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_25 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_768_26 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
slothy_zone0_end:
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
