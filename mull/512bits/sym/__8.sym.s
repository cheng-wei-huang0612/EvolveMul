// @id: mull_512bits__8
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization, cached-inputs, fmov-pack
// @parent: mull_512bits__0
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately. Share cached scalar input words.

// ABI: x0 = out[16], x1 = a[8], x2 = b[8].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 18 digits per input: every coefficient is below 18*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PAIR_512_0 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_1 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_2 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_3 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_4 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_5 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_6 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_7 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_8 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_512_9 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b0.s[1]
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

.macro N29PAIR_512_10 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b0.s[3]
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
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #4
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #33
.endm

.macro N29PAIR_512_11 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b1.s[1]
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

.macro N29PAIR_512_12 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b1.s[3]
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

.macro N29PAIR_512_13 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b2.s[1]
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

.macro N29PAIR_512_14 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a4.2s, \b3.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a3.4s, \b3.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a3.2s, \b4.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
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

.macro N29PAIR_512_15 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a4.2s, \b3.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a3.4s, \b4.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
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

.macro N29PAIR_512_16 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a4.2s, \b4.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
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

.macro N29PAIR_512_17 out, a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a4.16b, \zero.16b, #4
    umull \acc.2d, \shift.2s, \b4.s[1]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    mov \digit, \carry
    orr \pack1, \pack1, \digit, lsl #26
    str \pack1, [\out, #120]
.endm

.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
slothy_zone0_begin:
    ldp x<cache0>, x<cache1>, [x1, #0]
    ldp x<cache2>, x<cache3>, [x1, #16]
    ldp x<cache4>, x<cache5>, [x1, #32]
    ldp x<cache6>, x<cache7>, [x1, #48]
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
    movi v<a4>.16b, #0
    lsr x<digit>, x<cache7>, #16
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache7>, #45
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<a4>.d[0], x<word>
    ldp x<cache0>, x<cache1>, [x2, #0]
    ldp x<cache2>, x<cache3>, [x2, #16]
    ldp x<cache4>, x<cache5>, [x2, #32]
    ldp x<cache6>, x<cache7>, [x2, #48]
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
    movi v<b4>.16b, #0
    lsr x<digit>, x<cache7>, #16
    and x<digit>, x<digit>, #0x1fffffff
    mov x<word>, x<digit>
    lsr x<digit>, x<cache7>, #45
    and x<digit>, x<digit>, #0x1fffffff
    orr x<word>, x<word>, x<digit>, lsl #32
    ins v<b4>.d[0], x<word>
    movi v<zero>.16b, #0
    mov x<carry>, #0
    mov x<pack0>, #0
    mov x<pack1>, #0
    N29PAIR_512_0 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_1 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_2 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_3 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_4 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_5 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_6 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_7 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_8 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_9 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_10 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_11 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_12 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_13 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_14 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_15 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_16 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_512_17 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
slothy_zone0_end:
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
