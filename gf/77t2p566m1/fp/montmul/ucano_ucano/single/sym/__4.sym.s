// @id: gf_sat64_77t2p566m1_fp_montmul__4
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp_montmul__3
// @parent-recipe: neon-odd-packed-stream-folded-prime-product-digits29-rotation4-factor-shifts-madd-quotient-pair-windows-tail-pair-windows-block3
// @transform: tables0-0-0
// @transform: T3160/dup/129.137.145.183.191.199.255.263.271.335
// @transform: reuse/0.1.2
// @transform: T3599/combined/0.1.2.3.4.5.6.7.8.9.10.11.12.13.14.15.16.17.18
// @transform: T4766/measured/cut2.2/8.9
// @note: Join 2 independent partial products modulo 2^64 per lane immediately before observing the sums. Absorb 0 arithmetic and 19 logical shifts into the next carry addition. Remove 0 initial zero carry pairs. Eliminate 3 shared subexpressions. Forward 10 complete fold values directly from producer to consumer without intermediate stack traffic. Read bounded Q windows and use immutable byte selectors and phase shifts to unpack four consecutive digits. Keep the folded product and the quotient in registers.
// @sat64-memory: bytes
// @sat64-frame: 112
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_montmul
.type fe77t2p566m1_montmul, %function
fe77t2p566m1_montmul:
    sub sp, sp, #112
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<hold_view0>.4s, #224, lsl #24
    ldr q<neon_left_look0>, .Lpick0
    ldr q<neon_left_chunk0>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<neon_left_gather>.16b, {v<neon_left_chunk0>.16b}, v<neon_left_look0>.16b
    ldr q<hold_view1>, .Lpick1
    ushl v<neon_left_gather>.2d, v<neon_left_gather>.2d, v<hold_view1>.2d
    ushr v<neon_left_odd>.2d, v<neon_left_gather>.2d, #29
    trn1 v<neon_left_gather>.4s, v<neon_left_gather>.4s, v<neon_left_odd>.4s
    and v<neon_left0>.16b, v<neon_left_gather>.16b, v<hold_view0>.16b
    ldr q<neon_left_chunk1>, [x1, #14] // @slothy:reads=[field_buffers]
    tbl v<neon_left_gather>.16b, {v<neon_left_chunk1>.16b}, v<neon_left_look0>.16b
    ldr q<hold_view2>, .Lpick2
    ushl v<neon_left_gather>.2d, v<neon_left_gather>.2d, v<hold_view2>.2d
    ushr v<neon_left_odd>.2d, v<neon_left_gather>.2d, #29
    trn1 v<neon_left_gather>.4s, v<neon_left_gather>.4s, v<neon_left_odd>.4s
    and v<neon_left1>.16b, v<neon_left_gather>.16b, v<hold_view0>.16b
    ldr q<neon_left_chunk2>, [x1, #29] // @slothy:reads=[field_buffers]
    tbl v<neon_left_gather>.16b, {v<neon_left_chunk2>.16b}, v<neon_left_look0>.16b
    ushl v<neon_left_gather>.2d, v<neon_left_gather>.2d, v<hold_view1>.2d
    ushr v<neon_left_odd>.2d, v<neon_left_gather>.2d, #29
    trn1 v<neon_left_gather>.4s, v<neon_left_gather>.4s, v<neon_left_odd>.4s
    and v<neon_left2>.16b, v<neon_left_gather>.16b, v<hold_view0>.16b
    ldr q<neon_left_chunk3>, [x1, #43] // @slothy:reads=[field_buffers]
    tbl v<neon_left_gather>.16b, {v<neon_left_chunk3>.16b}, v<neon_left_look0>.16b
    ushl v<neon_left_gather>.2d, v<neon_left_gather>.2d, v<hold_view2>.2d
    ushr v<neon_left_odd>.2d, v<neon_left_gather>.2d, #29
    trn1 v<neon_left_gather>.4s, v<neon_left_gather>.4s, v<neon_left_odd>.4s
    and v<neon_left3>.16b, v<neon_left_gather>.16b, v<hold_view0>.16b
    ldr q<neon_left_look3>, .Lpick3
    ldr q<neon_left_chunk4>, [x1, #56] // @slothy:reads=[field_buffers]
    tbl v<neon_left_gather>.16b, {v<neon_left_chunk4>.16b}, v<neon_left_look3>.16b
    ushl v<neon_left_gather>.2d, v<neon_left_gather>.2d, v<hold_view1>.2d
    ushr v<neon_left_odd>.2d, v<neon_left_gather>.2d, #29
    trn1 v<neon_left_gather>.4s, v<neon_left_gather>.4s, v<neon_left_odd>.4s
    and v<neon_left4>.16b, v<neon_left_gather>.16b, v<hold_view0>.16b
    ldr q<neon_right_look0>, .Lpick0
    ldr q<neon_right_chunk0>, [x2, #0] // @slothy:reads=[field_buffers]
    tbl v<neon_right_gather>.16b, {v<neon_right_chunk0>.16b}, v<neon_right_look0>.16b
    ushl v<neon_right_gather>.2d, v<neon_right_gather>.2d, v<hold_view1>.2d
    ushr v<neon_right_odd>.2d, v<neon_right_gather>.2d, #29
    trn1 v<neon_right_gather>.4s, v<neon_right_gather>.4s, v<neon_right_odd>.4s
    and v<neon_right0>.16b, v<neon_right_gather>.16b, v<hold_view0>.16b
    ldr q<neon_right_chunk1>, [x2, #14] // @slothy:reads=[field_buffers]
    tbl v<neon_right_gather>.16b, {v<neon_right_chunk1>.16b}, v<neon_right_look0>.16b
    ushl v<neon_right_gather>.2d, v<neon_right_gather>.2d, v<hold_view2>.2d
    ushr v<neon_right_odd>.2d, v<neon_right_gather>.2d, #29
    trn1 v<neon_right_gather>.4s, v<neon_right_gather>.4s, v<neon_right_odd>.4s
    and v<neon_right1>.16b, v<neon_right_gather>.16b, v<hold_view0>.16b
    ldr q<neon_right_chunk2>, [x2, #29] // @slothy:reads=[field_buffers]
    tbl v<neon_right_gather>.16b, {v<neon_right_chunk2>.16b}, v<neon_right_look0>.16b
    ushl v<neon_right_gather>.2d, v<neon_right_gather>.2d, v<hold_view1>.2d
    ushr v<neon_right_odd>.2d, v<neon_right_gather>.2d, #29
    trn1 v<neon_right_gather>.4s, v<neon_right_gather>.4s, v<neon_right_odd>.4s
    and v<neon_right2>.16b, v<neon_right_gather>.16b, v<hold_view0>.16b
    ldr q<neon_right_chunk3>, [x2, #43] // @slothy:reads=[field_buffers]
    tbl v<neon_right_gather>.16b, {v<neon_right_chunk3>.16b}, v<neon_right_look0>.16b
    ushl v<neon_right_gather>.2d, v<neon_right_gather>.2d, v<hold_view2>.2d
    ushr v<neon_right_odd>.2d, v<neon_right_gather>.2d, #29
    trn1 v<neon_right_gather>.4s, v<neon_right_gather>.4s, v<neon_right_odd>.4s
    and v<neon_right3>.16b, v<neon_right_gather>.16b, v<hold_view0>.16b
    ldr q<neon_right_look3>, .Lpick3
    ldr q<neon_right_chunk4>, [x2, #56] // @slothy:reads=[field_buffers]
    tbl v<neon_right_gather>.16b, {v<neon_right_chunk4>.16b}, v<neon_right_look3>.16b
    ushl v<neon_right_gather>.2d, v<neon_right_gather>.2d, v<hold_view1>.2d
    ushr v<neon_right_odd>.2d, v<neon_right_gather>.2d, #29
    trn1 v<neon_right_gather>.4s, v<neon_right_gather>.4s, v<neon_right_odd>.4s
    and v<neon_right4>.16b, v<neon_right_gather>.16b, v<hold_view0>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    movz x<fold_scalar_factor>, #32768
    movk x<fold_scalar_factor>, #38, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_delayed>, #0
    umull v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_129>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_137>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_145>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_183>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_191>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_199>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_255>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_263>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_271>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umull v<part1_1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<part1_1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<part1_1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<part1_1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<part1_1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<part1_1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<part1_1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<part1_1>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<part1_1>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<part1_1>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umull v<part2_1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<part2_1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<part2_1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<part2_1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<part2_1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<part2_1>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<part2_1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<part2_1>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<part2_1>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<kept_digits_129>.2s, v<fold_factor>.2s
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<part1_1>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_335>.2d, x<fold_delayed>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    movz x<fold_rounding_bit>, #256, lsl #16
    add x<fold_odd>, x<fold_odd>, x<fold_rounding_bit>
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsl x<fold_remainder>, x<fold_odd>, #39
    lsr x<fold_word0>, x<fold_odd>, #25
    umlal v<part2_1>.2d, v<kept_digits_137>.2s, v<fold_factor>.2s
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<part2_1>.2d
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word0>, x<fold_chunk>, #4, #58
    umlal v<blocked_coeff2>.2d, v<kept_digits_145>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word0>, x<fold_chunk>, #62, #2
    lsr x<fold_word1>, x<fold_chunk>, #2
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<kept_digits_183>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word1>, x<fold_chunk>, #56, #8
    lsr x<fold_word2>, x<fold_chunk>, #8
    umlal v<blocked_coeff1>.2d, v<kept_digits_191>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word2>, x<fold_chunk>, #50, #14
    lsr x<fold_word3>, x<fold_chunk>, #14
    umlal v<blocked_coeff2>.2d, v<kept_digits_199>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word3>, x<fold_chunk>, #44, #20
    lsr x<fold_word4>, x<fold_chunk>, #20
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<kept_digits_255>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word4>, x<fold_chunk>, #38, #26
    lsr x<fold_word5>, x<fold_chunk>, #26
    umlal v<blocked_coeff1>.2d, v<kept_digits_263>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word5>, x<fold_chunk>, #32, #32
    lsr x<fold_word6>, x<fold_chunk>, #32
    umlal v<blocked_coeff2>.2d, v<kept_digits_271>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word6>, x<fold_chunk>, #26, #38
    lsr x<fold_word7>, x<fold_chunk>, #38
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<kept_digits_335>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_word7>, x<fold_chunk>, #20, #44
    lsr x<fold_word8>, x<fold_chunk>, #44
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_odd>, lsr #29
    bfi x<fold_word8>, x<fold_even>, #14, #50
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #39
    movz x<quotient_factor>, #40960, lsl #16
    movk x<quotient_factor>, #9, lsl #32
    madd x<fold_word8>, x<last_multiplier>, x<quotient_factor>, x<fold_word8>
    movz x4, #60608, lsl #48
    and x4, x4, x<fold_word8>, asr #63
    lsr x3, x<fold_word8>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbcs x<fold_word7>, x<fold_word7>, xzr
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
    sbc x<fold_word8>, x<fold_word8>, x4
    str x<fold_word8>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #112
    ret
.size fe77t2p566m1_montmul, .-fe77t2p566m1_montmul
.section .rodata
.p2align 4
.Lpick0:
.word 50462976, 117835012, 168364039, 235736075
.Lpick1:
.word 0, 0, 4294967294, 4294967295
.Lpick2:
.word 4294967292, 4294967295, 4294967290, 4294967295
.Lpick3:
.word 84148994, 151521030, 202050057, 269422093

.section .note.GNU-stack,"",%progbits
