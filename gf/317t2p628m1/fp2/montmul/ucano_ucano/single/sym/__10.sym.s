// @id: gf_sat64_317t2p628m1_fp2_montmul__10
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp2_montmul__9
// @parent-recipe: neon-odd-stream-seeded-shared-tail-gauss-digits29-direct-views-first-terms-fuse-gauss-preparation-both-direct-windows-compact-tail3-block4
// @transform: tables0-0-0
// @transform: T3719/dup/578.586.594.602.666.674.682.690.783.791.799.1108.1116.1124.1132.1196.1204.1212.1220.1313.1321.1329
// @transform: reuse/0.1.2
// @transform: T4164/positions/24.3.2.2.2
// @note: Transfer 6 paired multiply-adds to the integer pipe with scalar sign or zero extension, preserving each unshifted sum modulo 2^64. Eliminate 9 shared subexpressions. Forward 22 complete fold values directly from producer to consumer without intermediate stack traffic. Read bounded Q windows and use immutable byte selectors and phase shifts to unpack four consecutive digits. Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-memory: bytes
// @sat64-frame: 944
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 20 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_xp2a1_montmul
.type fe317t2p628m1_xp2a1_montmul, %function
fe317t2p628m1_xp2a1_montmul:
    sub sp, sp, #944
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Prepare live operands and compute uncarried coefficients of a1 times b0 minus b1.
slothy_zone0_begin:
    mvni v<hold_view0>.4s, #224, lsl #24
    ldr q<prepared_a0_look0>, .Lpick0
    ldr q<prepared_a0_chunk0>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk0>.16b}, v<prepared_a0_look0>.16b
    ldr q<hold_view1>, .Lpick1
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a00>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a0_chunk1>, [x1, #14] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk1>.16b}, v<prepared_a0_look0>.16b
    ldr q<hold_view2>, .Lpick2
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a01>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a0_chunk2>, [x1, #29] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk2>.16b}, v<prepared_a0_look0>.16b
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a02>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a0_chunk3>, [x1, #43] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk3>.16b}, v<prepared_a0_look0>.16b
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a03>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a0_chunk4>, [x1, #58] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk4>.16b}, v<prepared_a0_look0>.16b
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a04>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a0_look3>, .Lpick3
    ldr q<prepared_a0_chunk5>, [x1, #64] // @slothy:reads=[field_buffers]
    tbl v<prepared_a0_gather>.16b, {v<prepared_a0_chunk5>.16b}, v<prepared_a0_look3>.16b
    ushl v<prepared_a0_gather>.2d, v<prepared_a0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a0_odd>.2d, v<prepared_a0_gather>.2d, #29
    trn1 v<prepared_a0_gather>.4s, v<prepared_a0_gather>.4s, v<prepared_a0_odd>.4s
    and v<prepared_a05>.16b, v<prepared_a0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_look0>, .Lpick0
    ldr q<prepared_a1_chunk0>, [x1, #80] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk0>.16b}, v<prepared_a1_look0>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a10>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_chunk1>, [x1, #94] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk1>.16b}, v<prepared_a1_look0>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a11>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_chunk2>, [x1, #109] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk2>.16b}, v<prepared_a1_look0>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a12>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_chunk3>, [x1, #123] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk3>.16b}, v<prepared_a1_look0>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a13>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_chunk4>, [x1, #138] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk4>.16b}, v<prepared_a1_look0>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a14>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_a1_look3>, .Lpick3
    ldr q<prepared_a1_chunk5>, [x1, #144] // @slothy:reads=[field_buffers]
    tbl v<prepared_a1_gather>.16b, {v<prepared_a1_chunk5>.16b}, v<prepared_a1_look3>.16b
    ushl v<prepared_a1_gather>.2d, v<prepared_a1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_a1_odd>.2d, v<prepared_a1_gather>.2d, #29
    trn1 v<prepared_a1_gather>.4s, v<prepared_a1_gather>.4s, v<prepared_a1_odd>.4s
    and v<prepared_a15>.16b, v<prepared_a1_gather>.16b, v<hold_view0>.16b
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    sub v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    add v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    ldr q<prepared_b0_look0>, .Lpick0
    ldr q<prepared_b0_chunk0>, [x2, #0] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk0>.16b}, v<prepared_b0_look0>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b00>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b0_chunk1>, [x2, #14] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk1>.16b}, v<prepared_b0_look0>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b01>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b0_chunk2>, [x2, #29] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk2>.16b}, v<prepared_b0_look0>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b02>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b0_chunk3>, [x2, #43] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk3>.16b}, v<prepared_b0_look0>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b03>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b0_chunk4>, [x2, #58] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk4>.16b}, v<prepared_b0_look0>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b04>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b0_look3>, .Lpick3
    ldr q<prepared_b0_chunk5>, [x2, #64] // @slothy:reads=[field_buffers]
    tbl v<prepared_b0_gather>.16b, {v<prepared_b0_chunk5>.16b}, v<prepared_b0_look3>.16b
    ushl v<prepared_b0_gather>.2d, v<prepared_b0_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b0_odd>.2d, v<prepared_b0_gather>.2d, #29
    trn1 v<prepared_b0_gather>.4s, v<prepared_b0_gather>.4s, v<prepared_b0_odd>.4s
    and v<prepared_b05>.16b, v<prepared_b0_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_look0>, .Lpick0
    ldr q<prepared_b1_chunk0>, [x2, #80] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk0>.16b}, v<prepared_b1_look0>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b10>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_chunk1>, [x2, #94] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk1>.16b}, v<prepared_b1_look0>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b11>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_chunk2>, [x2, #109] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk2>.16b}, v<prepared_b1_look0>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b12>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_chunk3>, [x2, #123] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk3>.16b}, v<prepared_b1_look0>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b13>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_chunk4>, [x2, #138] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk4>.16b}, v<prepared_b1_look0>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view1>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b14>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    ldr q<prepared_b1_look3>, .Lpick3
    ldr q<prepared_b1_chunk5>, [x2, #144] // @slothy:reads=[field_buffers]
    tbl v<prepared_b1_gather>.16b, {v<prepared_b1_chunk5>.16b}, v<prepared_b1_look3>.16b
    ushl v<prepared_b1_gather>.2d, v<prepared_b1_gather>.2d, v<hold_view2>.2d
    ushr v<prepared_b1_odd>.2d, v<prepared_b1_gather>.2d, #29
    trn1 v<prepared_b1_gather>.4s, v<prepared_b1_gather>.4s, v<prepared_b1_odd>.4s
    and v<prepared_b15>.16b, v<prepared_b1_gather>.16b, v<hold_view0>.16b
    str q<prepared_b00>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    str q<prepared_b10>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    sub v<prepared_delta0>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_b01>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    str q<prepared_b11>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    sub v<prepared_delta1>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_b02>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    str q<prepared_b12>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    sub v<prepared_delta2>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_b03>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    str q<prepared_b13>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
    sub v<prepared_delta3>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_b04>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    str q<prepared_b14>, [sp, #912] // @slothy:writes=[scratch_word114,scratch_word115]
    sub v<prepared_delta4>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    str q<prepared_b05>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    str q<prepared_b15>, [sp, #928] // @slothy:writes=[scratch_word116,scratch_word117]
    sub v<prepared_delta5>.4s, v<prepared_b05>.4s, v<prepared_b15>.4s
    movi v<poly_zero>.16b, #0
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<prepared_a10>.16b, #12
    ext v<gauss_shift0>.16b, v<prepared_a10>.16b, v<prepared_a11>.16b, #4
    ext v<gauss_shift1>.16b, v<prepared_a11>.16b, v<prepared_a12>.16b, #4
    ext v<gauss_shift2>.16b, v<prepared_a12>.16b, v<prepared_a13>.16b, #4
    ext v<gauss_shift3>.16b, v<prepared_a13>.16b, v<prepared_a14>.16b, #4
    ext v<gauss_shift4>.16b, v<prepared_a14>.16b, v<prepared_a15>.16b, #4
    ext v<gauss_shift5>.16b, v<prepared_a15>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[1]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta0>.s[3]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[1]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta1>.s[3]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta2>.s[1]
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    smull2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta2>.s[3]
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta3>.s[1]
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta3>.s[3]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta4>.s[1]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta4>.s[3]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta0>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta4>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a10>.2s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta0>.s[1]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta0>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta4>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a10>.4s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta0>.s[3]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta1>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta4>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a11>.2s, v<prepared_delta5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta1>.s[1]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta1>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta4>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a11>.4s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta1>.s[3]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta2>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta4>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a12>.2s, v<prepared_delta5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta2>.s[1]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta2>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta4>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a12>.4s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta2>.s[3]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta3>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta4>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a13>.2s, v<prepared_delta5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta3>.s[1]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta3>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta4>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a13>.4s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta3>.s[3]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta4>.s[1]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a14>.2s, v<prepared_delta5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta4>.s[1]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta4>.s[3]
    smlal2 v<gauss>.2d, v<prepared_a14>.4s, v<prepared_delta5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta4>.s[3]
    smlal v<gauss>.2d, v<prepared_a15>.2s, v<prepared_delta5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<prepared_delta5>.s[1]
    str q<gauss>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
slothy_zone0_end:

// Carry and reduce the signed real product within one region.
slothy_zone1_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<ga1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<ga2>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<ga3>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<ga4>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<ga5>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<gb0>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb1>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<gb2>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<gb3>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<gb4>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<gb5>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<ga5>.16b, #4
    ext v<gauss_shift5>.16b, v<ga5>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<blocked_coeff2>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff3>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff3>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_578>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_586>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_594>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_602>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    ldr q<blocked_coeff2>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<blocked_coeff3>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff3>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_666>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_674>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_682>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_690>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    ldr q<blocked_coeff2>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb5>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga0>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift0>.2s, v<gb5>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_783>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_791>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umlal v<blocked_coeff2>.2d, v<kept_digits_578>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_799>.2d, x<fold_delayed>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    lsl x<fold_remainder>, x<fold_odd>, #33
    asr x<fold_carry>, x<fold_odd>, #29
    umlal v<blocked_coeff3>.2d, v<kept_digits_586>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, #0x2
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_remainder>, x<fold_chunk>, #62, #2
    lsr x<fold_word0>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff2>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff2>.2d, v<gauss_shift5>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_594>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #56, #8
    lsr x<fold_word1>, x<fold_chunk>, #8
    umlal v<blocked_coeff1>.2d, v<kept_digits_602>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #50, #14
    lsr x<fold_word2>, x<fold_chunk>, #14
    umlal v<blocked_coeff2>.2d, v<kept_digits_666>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #44, #20
    lsr x<fold_word3>, x<fold_chunk>, #20
    umlal v<blocked_coeff3>.2d, v<kept_digits_674>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #38, #26
    lsr x<fold_word4>, x<fold_chunk>, #26
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff2>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    smlal v<blocked_coeff2>.2d, v<gauss_shift5>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_682>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umlal v<blocked_coeff1>.2d, v<kept_digits_690>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #26, #38
    lsr x<fold_word6>, x<fold_chunk>, #38
    umlal v<blocked_coeff2>.2d, v<kept_digits_783>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #20, #44
    lsr x<fold_word7>, x<fold_chunk>, #44
    umlal v<blocked_coeff3>.2d, v<kept_digits_791>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #14, #50
    lsr x<fold_word8>, x<fold_chunk>, #50
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_799>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word8>, x<fold_chunk>, #8, #56
    lsr x<fold_word9>, x<fold_chunk>, #56
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word9>, x<fold_even>, #2, #62
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #33
    movz x<quotient_factor>, #317
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word9>, x<fold_word9>, x<correction_lo>, lsl #21
    movz x4, #60464, lsl #48
    and x4, x4, x<fold_word9>, asr #63
    lsr x3, x<fold_word9>, #63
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
    sbcs x<fold_word8>, x<fold_word8>, xzr
    sbc x<fold_word9>, x<fold_word9>, x4
    stp x<fold_word8>, x<fold_word9>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone1_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<ga1>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<ga2>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<ga3>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<ga4>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<ga5>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<gb0>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ldr q<gb1>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ldr q<gb2>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    ldr q<gb3>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    ldr q<gb4>, [sp, #912] // @slothy:reads=[scratch_word114,scratch_word115]
    ldr q<gb5>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<ga5>.16b, #4
    ext v<gauss_shift5>.16b, v<ga5>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<blocked_coeff2>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff3>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff3>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1108>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1116>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1124>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1132>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    ldr q<blocked_coeff2>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    umov w<tap115_0>, v<ga0>.s[2]
    umov w<tap115_1>, v<gb2>.s[2]
    umov w<tap115_2>, v<ga0>.s[3]
    umov w<tap116_3>, v<gauss_shift0>.s[0]
    umov w<tap116_4>, v<gb2>.s[3]
    umov w<tap116_5>, v<gauss_shift0>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<blocked_coeff3>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    umov w<tap132_6>, v<gb3>.s[0]
    umov w<tap133_7>, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff3>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1196>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1204>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    smaddl x<fold_even>, w<tap115_0>, w<tap115_1>, x<fold_even>
    smaddl x<fold_even>, w<tap116_3>, w<tap116_4>, x<fold_even>
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    smaddl x<fold_odd>, w<tap115_2>, w<tap115_1>, x<fold_odd>
    smaddl x<fold_odd>, w<tap116_5>, w<tap116_4>, x<fold_odd>
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1212>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    smaddl x<fold_even>, w<tap115_0>, w<tap132_6>, x<fold_even>
    smaddl x<fold_even>, w<tap116_3>, w<tap133_7>, x<fold_even>
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    smaddl x<fold_odd>, w<tap115_2>, w<tap132_6>, x<fold_odd>
    smaddl x<fold_odd>, w<tap116_5>, w<tap133_7>, x<fold_odd>
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1220>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    umov w<tap183_8>, v<gb3>.s[2]
    umov w<tap184_9>, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    ldr q<blocked_coeff2>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb5>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga0>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift0>.2s, v<gb5>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    smaddl x<fold_even>, w<tap115_0>, w<tap183_8>, x<fold_even>
    smaddl x<fold_even>, w<tap116_3>, w<tap184_9>, x<fold_even>
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    smaddl x<fold_odd>, w<tap115_2>, w<tap183_8>, x<fold_odd>
    smaddl x<fold_odd>, w<tap116_5>, w<tap184_9>, x<fold_odd>
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1313>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1321>.2d, x<fold_delayed>
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umlal v<blocked_coeff2>.2d, v<kept_digits_1108>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    dup v<kept_digits_1329>.2d, x<fold_delayed>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsl x<fold_remainder>, x<fold_odd>, #33
    lsr x<fold_carry>, x<fold_odd>, #29
    umlal v<blocked_coeff3>.2d, v<kept_digits_1116>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, #0x2
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_remainder>, x<fold_chunk>, #62, #2
    lsr x<fold_word0>, x<fold_chunk>, #2
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff2>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff2>.2d, v<gauss_shift5>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga2>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift2>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_1124>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #56, #8
    lsr x<fold_word1>, x<fold_chunk>, #8
    umlal v<blocked_coeff1>.2d, v<kept_digits_1132>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #50, #14
    lsr x<fold_word2>, x<fold_chunk>, #14
    umlal v<blocked_coeff2>.2d, v<kept_digits_1196>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #44, #20
    lsr x<fold_word3>, x<fold_chunk>, #20
    umlal v<blocked_coeff3>.2d, v<kept_digits_1204>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #38, #26
    lsr x<fold_word4>, x<fold_chunk>, #26
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff2>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    smlal v<blocked_coeff2>.2d, v<gauss_shift5>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga5>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga4>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift3>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff3>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    smlal v<blocked_coeff3>.2d, v<gauss_shift5>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff3>.2d, v<ga5>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff3>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff3>.2d, v<ga4>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff3>.2d, v<gauss_shift4>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_1212>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umlal v<blocked_coeff1>.2d, v<kept_digits_1220>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #26, #38
    lsr x<fold_word6>, x<fold_chunk>, #38
    umlal v<blocked_coeff2>.2d, v<kept_digits_1313>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #20, #44
    lsr x<fold_word7>, x<fold_chunk>, #44
    umlal v<blocked_coeff3>.2d, v<kept_digits_1321>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #14, #50
    lsr x<fold_word8>, x<fold_chunk>, #50
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb5>.s[1]
    umlal v<blocked_coeff0>.2d, v<kept_digits_1329>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word8>, x<fold_chunk>, #8, #56
    lsr x<fold_word9>, x<fold_chunk>, #56
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word9>, x<fold_even>, #2, #62
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #33
    movz x<quotient_factor>, #317
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word9>, x<fold_word9>, x<correction_lo>, lsl #21
    movz x4, #60464, lsl #48
    and x4, x4, x<fold_word9>, asr #63
    lsr x3, x<fold_word9>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #80] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #96] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #112] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbcs x<fold_word7>, x<fold_word7>, xzr
    stp x<fold_word6>, x<fold_word7>, [x0, #128] // @slothy:writes=[field_buffers]
    sbcs x<fold_word8>, x<fold_word8>, xzr
    sbc x<fold_word9>, x<fold_word9>, x4
    stp x<fold_word8>, x<fold_word9>, [x0, #144] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #944
    ret
.size fe317t2p628m1_xp2a1_montmul, .-fe317t2p628m1_xp2a1_montmul
.section .rodata
.p2align 4
.Lpick0:
.word 50462976, 117835012, 168364039, 235736075
.Lpick1:
.word 0, 0, 4294967294, 4294967295
.Lpick2:
.word 4294967292, 4294967295, 4294967290, 4294967295
.Lpick3:
.word 185207048, 252579084, 303108111, 370480147

.section .note.GNU-stack,"",%progbits
