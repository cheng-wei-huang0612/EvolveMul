// @id: mull_256bits__12
// @tags: schoolbook, neon, radix29, full-convolution, streamed-normalization
// @parent: mull_256bits__5
// @note: Whole-width radix-2^29 NEON convolution; normalize coefficient pairs immediately.

// ABI: x0 = out[8], x1 = a[4], x2 = b[4].
// Full unsigned little-endian result, disjoint eight-byte-aligned buffers.
// 9 digits per input: every coefficient is below 9*2^58, safely below 2^64.
// The top coefficient retains all its bits; normalization does not mask it to 29 bits.
// Synthetic contracts allocate registers only; real instructions use the unchanged A76 model.

.macro N29PACK_256_0 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_256_1 packed, raw, hi, digit, word, p // @slothy:no-unfold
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

.macro N29PACK_256_2 packed, raw, hi, digit, word, p // @slothy:no-unfold
    movi \packed.16b, #0
    ldr \raw, [\p, #24]
    lsr \digit, \raw, #40
    and \digit, \digit, #0x1fffffff
    mov \word, \digit
    ins \packed.d[0], \word
.endm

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
    N29PACK_256_0 v<a0>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_256_1 v<a1>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_256_2 v<a2>, x<raw>, x<hi>, x<digit>, x<word>, x1
    N29PACK_256_0 v<b0>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_256_1 v<b1>, x<raw>, x<hi>, x<digit>, x<word>, x2
    N29PACK_256_2 v<b2>, x<raw>, x<hi>, x<digit>, x<word>, x2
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
