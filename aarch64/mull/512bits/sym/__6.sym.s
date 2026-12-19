// @id: mull_512bits__6
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization
// @parent: mull_512bits__0
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately.

// ABI: x0 = out[16], x1 = a[8], x2 = b[8].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 18 digits per input: every coefficient is below 18*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PACK_512_0 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #0]
    and \digit, \raw, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #0]
    lsr \digit, \raw, #29
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #0]
    lsr \digit, \raw, #58
    ldr \hi, [\p, #8]
    orr \digit, \digit, \hi, lsl #6
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #8]
    lsr \digit, \raw, #23
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_512_1 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #8]
    lsr \digit, \raw, #52
    ldr \hi, [\p, #16]
    orr \digit, \digit, \hi, lsl #12
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #16]
    lsr \digit, \raw, #17
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #16]
    lsr \digit, \raw, #46
    ldr \hi, [\p, #24]
    orr \digit, \digit, \hi, lsl #18
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #24]
    lsr \digit, \raw, #11
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_512_2 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #24]
    lsr \digit, \raw, #40
    ldr \hi, [\p, #32]
    orr \digit, \digit, \hi, lsl #24
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #32]
    lsr \digit, \raw, #5
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #32]
    lsr \digit, \raw, #34
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #32]
    lsr \digit, \raw, #63
    ldr \hi, [\p, #40]
    orr \digit, \digit, \hi, lsl #1
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_512_3 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #40]
    lsr \digit, \raw, #28
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #40]
    lsr \digit, \raw, #57
    ldr \hi, [\p, #48]
    orr \digit, \digit, \hi, lsl #7
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #48]
    lsr \digit, \raw, #22
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #48]
    lsr \digit, \raw, #51
    ldr \hi, [\p, #56]
    orr \digit, \digit, \hi, lsl #13
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_512_4 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #56]
    lsr \digit, \raw, #16
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #56]
    lsr \digit, \raw, #45
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
.endm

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
    N29PACK_512_0 v<a0>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_512_1 v<a1>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_512_2 v<a2>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_512_3 v<a3>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_512_4 v<a4>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_512_0 v<b0>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_512_1 v<b1>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_512_2 v<b2>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_512_3 v<b3>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_512_4 v<b4>, x<raw>, x<hi>, x<digit>, x<word>, x2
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
