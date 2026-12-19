// @id: mull_1024bits__5
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization
// @parent: mull_1024bits__0
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately.

// ABI: x0 = out[32], x1 = a[16], x2 = b[16].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 36 digits per input: every coefficient is below 36*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PACK_1024_0 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_1024_1 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_1024_2 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_1024_3 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_1024_4 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #56]
    lsr \digit, \raw, #16
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #56]
    lsr \digit, \raw, #45
    ldr \hi, [\p, #64]
    orr \digit, \digit, \hi, lsl #19
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #64]
    lsr \digit, \raw, #10
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #64]
    lsr \digit, \raw, #39
    ldr \hi, [\p, #72]
    orr \digit, \digit, \hi, lsl #25
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_1024_5 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #72]
    lsr \digit, \raw, #4
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #72]
    lsr \digit, \raw, #33
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #72]
    lsr \digit, \raw, #62
    ldr \hi, [\p, #80]
    orr \digit, \digit, \hi, lsl #2
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #80]
    lsr \digit, \raw, #27
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_1024_6 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #80]
    lsr \digit, \raw, #56
    ldr \hi, [\p, #88]
    orr \digit, \digit, \hi, lsl #8
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #88]
    lsr \digit, \raw, #21
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #88]
    lsr \digit, \raw, #50
    ldr \hi, [\p, #96]
    orr \digit, \digit, \hi, lsl #14
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #96]
    lsr \digit, \raw, #15
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_1024_7 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #96]
    lsr \digit, \raw, #44
    ldr \hi, [\p, #104]
    orr \digit, \digit, \hi, lsl #20
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #104]
    lsr \digit, \raw, #9
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #104]
    lsr \digit, \raw, #38
    ldr \hi, [\p, #112]
    orr \digit, \digit, \hi, lsl #26
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #112]
    lsr \digit, \raw, #3
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PACK_1024_8 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #112]
    lsr \digit, \raw, #32
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #112]
    lsr \digit, \raw, #61
    ldr \hi, [\p, #120]
    orr \digit, \digit, \hi, lsl #3
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[0], \word
    ldr \raw, [\p, #120]
    lsr \digit, \raw, #26
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ldr \raw, [\p, #120]
    lsr \digit, \raw, #55
    and \digit, \digit, #0x1fffffff
    orr \word, \word, \digit, lsl #32
    ins \packed.d[1], \word
.endm

.macro N29PAIR_1024_0 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_1 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_2 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_3 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_4 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_5 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_6 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_7 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_8 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_9 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_10 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_11 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_12 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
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

.macro N29PAIR_1024_13 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a6.4s, \b0.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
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

.macro N29PAIR_1024_14 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a7.2s, \b0.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a6.4s, \b0.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a0.2s, \b7.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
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

.macro N29PAIR_1024_15 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a7.4s, \b0.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a7.2s, \b0.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a6.4s, \b1.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a0.4s, \b7.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a0.2s, \b7.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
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

.macro N29PAIR_1024_16 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull \acc.2d, \a8.2s, \b0.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a7.4s, \b0.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a7.2s, \b1.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a6.4s, \b1.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a1.2s, \b7.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a0.4s, \b7.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a0.2s, \b8.s[0]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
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

.macro N29PAIR_1024_17 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    umull2 \acc.2d, \a8.4s, \b0.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[1]
    umlal \acc.2d, \a8.2s, \b0.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a7.4s, \b1.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a7.2s, \b1.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a6.4s, \b2.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a1.4s, \b7.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a1.2s, \b7.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a0.4s, \b8.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a0.2s, \b8.s[2]
    ext \shift.16b, \zero.16b, \a0.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_18 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b0.s[1]
    umlal2 \acc.2d, \a8.4s, \b0.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b0.s[3]
    umlal \acc.2d, \a8.2s, \b1.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a7.4s, \b1.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a7.2s, \b2.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a6.4s, \b2.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a2.2s, \b7.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a1.4s, \b7.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a1.2s, \b8.s[0]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a0.4s, \b8.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_19 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b0.s[3]
    umlal2 \acc.2d, \a8.4s, \b1.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[1]
    umlal \acc.2d, \a8.2s, \b1.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a7.4s, \b2.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a7.2s, \b2.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a6.4s, \b3.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a2.4s, \b7.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a2.2s, \b7.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a1.4s, \b8.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a1.2s, \b8.s[2]
    ext \shift.16b, \a0.16b, \a1.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_20 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b1.s[1]
    umlal2 \acc.2d, \a8.4s, \b1.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b1.s[3]
    umlal \acc.2d, \a8.2s, \b2.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a7.4s, \b2.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a7.2s, \b3.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a6.4s, \b3.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a3.2s, \b7.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a2.4s, \b7.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a2.2s, \b8.s[0]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a1.4s, \b8.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_21 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b1.s[3]
    umlal2 \acc.2d, \a8.4s, \b2.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[1]
    umlal \acc.2d, \a8.2s, \b2.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a7.4s, \b3.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a7.2s, \b3.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a6.4s, \b4.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a3.4s, \b7.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a3.2s, \b7.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a2.4s, \b8.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a2.2s, \b8.s[2]
    ext \shift.16b, \a1.16b, \a2.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #2
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #31
.endm

.macro N29PAIR_1024_22 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b2.s[1]
    umlal2 \acc.2d, \a8.4s, \b2.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b2.s[3]
    umlal \acc.2d, \a8.2s, \b3.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a7.4s, \b3.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a7.2s, \b4.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a6.4s, \b4.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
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
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a4.2s, \b7.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a3.4s, \b7.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a3.2s, \b8.s[0]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a2.4s, \b8.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_23 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b2.s[3]
    umlal2 \acc.2d, \a8.4s, \b3.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[1]
    umlal \acc.2d, \a8.2s, \b3.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a7.4s, \b4.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a7.2s, \b4.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a6.4s, \b5.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a6.2s, \b5.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a5.4s, \b6.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a5.2s, \b6.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a4.4s, \b7.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a4.2s, \b7.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a3.4s, \b8.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a3.2s, \b8.s[2]
    ext \shift.16b, \a2.16b, \a3.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_24 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b3.s[1]
    umlal2 \acc.2d, \a8.4s, \b3.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b3.s[3]
    umlal \acc.2d, \a8.2s, \b4.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a7.4s, \b4.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a7.2s, \b5.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a6.4s, \b5.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a6.2s, \b6.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a5.4s, \b6.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a5.2s, \b7.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a4.4s, \b7.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a4.2s, \b8.s[0]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a3.4s, \b8.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_25 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b3.s[3]
    umlal2 \acc.2d, \a8.4s, \b4.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[1]
    umlal \acc.2d, \a8.2s, \b4.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a7.4s, \b5.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a7.2s, \b5.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a6.4s, \b6.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a6.2s, \b6.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a5.4s, \b7.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a5.2s, \b7.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a4.4s, \b8.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a4.2s, \b8.s[2]
    ext \shift.16b, \a3.16b, \a4.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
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

.macro N29PAIR_1024_26 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b4.s[1]
    umlal2 \acc.2d, \a8.4s, \b4.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b4.s[3]
    umlal \acc.2d, \a8.2s, \b5.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a7.4s, \b5.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a7.2s, \b6.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a6.4s, \b6.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a6.2s, \b7.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a5.4s, \b7.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a5.2s, \b8.s[0]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a4.4s, \b8.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #36
    str \pack1, [\out, #184]
    lsr \pack0, \digit, #28
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #1
.endm

.macro N29PAIR_1024_27 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b4.s[3]
    umlal2 \acc.2d, \a8.4s, \b5.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[1]
    umlal \acc.2d, \a8.2s, \b5.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a7.4s, \b6.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a7.2s, \b6.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a6.4s, \b7.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a6.2s, \b7.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a5.4s, \b8.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a5.2s, \b8.s[2]
    ext \shift.16b, \a4.16b, \a5.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #30
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #59
    str \pack0, [\out, #192]
    lsr \pack1, \digit, #5
.endm

.macro N29PAIR_1024_28 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b5.s[1]
    umlal2 \acc.2d, \a8.4s, \b5.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b5.s[3]
    umlal \acc.2d, \a8.2s, \b6.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a7.4s, \b6.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a7.2s, \b7.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a6.4s, \b7.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a6.2s, \b8.s[0]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a5.4s, \b8.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #24
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #53
    str \pack1, [\out, #200]
    lsr \pack0, \digit, #11
.endm

.macro N29PAIR_1024_29 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b5.s[3]
    umlal2 \acc.2d, \a8.4s, \b6.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[1]
    umlal \acc.2d, \a8.2s, \b6.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a7.4s, \b7.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a7.2s, \b7.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a6.4s, \b8.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a6.2s, \b8.s[2]
    ext \shift.16b, \a5.16b, \a6.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #18
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #47
    str \pack0, [\out, #208]
    lsr \pack1, \digit, #17
.endm

.macro N29PAIR_1024_30 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b6.s[1]
    umlal2 \acc.2d, \a8.4s, \b6.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b6.s[3]
    umlal \acc.2d, \a8.2s, \b7.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a7.4s, \b7.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a7.2s, \b8.s[0]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a6.4s, \b8.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #12
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #41
    str \pack1, [\out, #216]
    lsr \pack0, \digit, #23
.endm

.macro N29PAIR_1024_31 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b6.s[3]
    umlal2 \acc.2d, \a8.4s, \b7.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[1]
    umlal \acc.2d, \a8.2s, \b7.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a7.4s, \b8.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a7.2s, \b8.s[2]
    ext \shift.16b, \a6.16b, \a7.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #6
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #35
    str \pack0, [\out, #224]
    lsr \pack1, \digit, #29
.endm

.macro N29PAIR_1024_32 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b7.s[1]
    umlal2 \acc.2d, \a8.4s, \b7.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b7.s[3]
    umlal \acc.2d, \a8.2s, \b8.s[0]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a7.4s, \b8.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #0
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #29
.endm

.macro N29PAIR_1024_33 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b7.s[3]
    umlal2 \acc.2d, \a8.4s, \b8.s[0]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[1]
    umlal \acc.2d, \a8.2s, \b8.s[2]
    ext \shift.16b, \a7.16b, \a8.16b, #12
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #58
    str \pack1, [\out, #232]
    lsr \pack0, \digit, #6
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #23
.endm

.macro N29PAIR_1024_34 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b8.s[1]
    umlal2 \acc.2d, \a8.4s, \b8.s[2]
    ext \shift.16b, \a8.16b, \zero.16b, #4
    umlal \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack0, \pack0, \digit, lsl #52
    str \pack0, [\out, #240]
    lsr \pack1, \digit, #12
    umov \raw, \acc.d[1]
    add \carry, \raw, \carry, lsr #29
    and \digit, \carry, #0x1fffffff
    orr \pack1, \pack1, \digit, lsl #17
.endm

.macro N29PAIR_1024_35 out, a0, a1, a2, a3, a4, a5, a6, a7, a8, b0, b1, b2, b3, b4, b5, b6, b7, b8, zero, carry, pack0, pack1, raw, digit, acc, shift // @slothy:no-unfold
    ext \shift.16b, \a8.16b, \zero.16b, #12
    umull \acc.2d, \shift.2s, \b8.s[3]
    umov \raw, \acc.d[0]
    add \carry, \raw, \carry, lsr #29
    mov \digit, \carry
    orr \pack1, \pack1, \digit, lsl #46
    str \pack1, [\out, #248]
.endm

.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
slothy_zone0_begin:
    N29PACK_1024_0 v<a0>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_1 v<a1>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_2 v<a2>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_3 v<a3>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_4 v<a4>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_5 v<a5>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_6 v<a6>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_7 v<a7>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_8 v<a8>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_1024_0 v<b0>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_1 v<b1>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_2 v<b2>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_3 v<b3>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_4 v<b4>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_5 v<b5>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_6 v<b6>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_7 v<b7>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_1024_8 v<b8>, x<raw>, x<hi>, x<digit>, x<word>, x2
    movi v<zero>.16b, #0
    mov x<carry>, #0
    mov x<pack0>, #0
    mov x<pack1>, #0
    N29PAIR_1024_0 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_1 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_2 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_3 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_4 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_5 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_6 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_7 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_8 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_9 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_10 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_11 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_12 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_13 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_14 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_15 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_16 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_17 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_18 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_19 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_20 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_21 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_22 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_23 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_24 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_25 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_26 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_27 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_28 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_29 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_30 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_31 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_32 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_33 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_34 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
    N29PAIR_1024_35 x0, v<a0>, v<a1>, v<a2>, v<a3>, v<a4>, v<a5>, v<a6>, v<a7>, v<a8>, v<b0>, v<b1>, v<b2>, v<b3>, v<b4>, v<b5>, v<b6>, v<b7>, v<b8>, v<zero>, x<carry>, x<pack0>, x<pack1>, x<raw>, x<digit>, v<acc>, v<shift>
slothy_zone0_end:
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
