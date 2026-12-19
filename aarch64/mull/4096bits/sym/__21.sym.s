// @id: mull_4096bits__21
// @tags: karatsuba, short9, signed-digits, radix57, grouped-projection
// @parent: mull_4096bits__20
// @note: Use the unsigned low diagonal of the 8192-bit short9 product and a standalone carry pass.
// @wide-recipe: short9-low 6 0 0
// @region-live-gprs: x3, x4, x5, x6, x7
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// x0 receives 1024 bytes. Disjoint x1 and x2 each hold 512 bytes.
// The last two reads end at byte 511. Zero extension replaces the parent guard byte.
// Form 72 centered pairs of widths 29 and 28 in radix U=2^57.
// E and O denote the diagonal products and S multiplies the pair sums.
// T[i]=E[i]+2*O[i-1] and M[i]=S[i]-E[i]-O[i] recover signed coordinates.
// With |T|<=108*2^56 and |M|<=72*2^56, their 64-bit residues are unambiguous.
// Pack T[i]+2^29*(M[i] mod 2^28)+(M[i-1]>>28) plus the last signed carry.
// x3 and x4 save the last O and M. x5 carries the last complete signed chunk.
// x6 and x7 hold word fragments. No guard word follows the last output pair.
// The child pack, row products and joint projection are immutable source components.
.text
.global mul4096
.p2align 6
.type mul4096, %function
mul4096:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-48]!
    stp x26, x27, [sp, #16]
    stp x28, x29, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #2544
    mov x23, sp
    sub x25, x22, #1152
    mov x0, x22
    add x9, x23, #1152
    add x8, x22, #576
    add x3, x23, #1872
    str xzr, [x23, #5128]
    str xzr, [x23, #6824]
    str xzr, [x23, #8520]
    bl .Lsingle_wk_pack_pair
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
    add x0, x23, #2912
    add x2, x22, #576
    mov x1, x22
    mov x3, x25
    bl .Lsingle_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    bl .Lsingle_wk_fused_short9
    add x25, sp, #3, lsl #12
    add x25, x25, #1424
    add x0, x0, #1376
    add x1, sp, #2624
    sub x2, x25, #1152
    bl .Lsingle_wk_project_joint
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    mov x23, sp
    add x0, x19, #512
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    add x1, x23, #2848
    add x2, x1, #432
    // Fold projected coordinates 0 through 5, low to high.
slothy_zone0_begin:
    ldp x<sum0>, x<sum1>, [x2, #-128]
    ldp x<even0>, x<odd0>, [x1, #-256]
    sub x<diff0>, x<sum0>, x<even0>
    sub x<mix0>, x<diff0>, x<odd0>
    add x<main0>, x<even0>, x3, lsl #1
    and x<low0>, x<mix0>, #0xfffffff
    add x<prev0>, x<main0>, x4, asr #28
    add x<raw0>, x<prev0>, x<low0>, lsl #29
    add x5, x<raw0>, x5, asr #57
    and x6, x5, #0x1ffffffffffffff
    ldp x<even1>, x<odd1>, [x1, #-240]
    sub x<diff1>, x<sum1>, x<even1>
    sub x<mix1>, x<diff1>, x<odd1>
    add x<main1>, x<even1>, x<odd0>, lsl #1
    and x<low1>, x<mix1>, #0xfffffff
    add x<prev1>, x<main1>, x<mix0>, asr #28
    add x<raw1>, x<prev1>, x<low1>, lsl #29
    add x5, x<raw1>, x5, asr #57
    orr x7, x6, x5, lsl #57
    ubfx x6, x5, #7, #50
    ldp x<sum2>, x<sum3>, [x2, #-112]
    ldp x<even2>, x<odd2>, [x1, #-224]
    sub x<diff2>, x<sum2>, x<even2>
    sub x<mix2>, x<diff2>, x<odd2>
    add x<main2>, x<even2>, x<odd1>, lsl #1
    and x<low2>, x<mix2>, #0xfffffff
    add x<prev2>, x<main2>, x<mix1>, asr #28
    add x<raw2>, x<prev2>, x<low2>, lsl #29
    add x5, x<raw2>, x5, asr #57
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #-512]
    ubfx x6, x5, #14, #43
    ldp x<even3>, x<odd3>, [x1, #-208]
    sub x<diff3>, x<sum3>, x<even3>
    sub x<mix3>, x<diff3>, x<odd3>
    add x<main3>, x<even3>, x<odd2>, lsl #1
    and x<low3>, x<mix3>, #0xfffffff
    add x<prev3>, x<main3>, x<mix2>, asr #28
    add x<raw3>, x<prev3>, x<low3>, lsl #29
    add x5, x<raw3>, x5, asr #57
    orr x7, x6, x5, lsl #43
    ubfx x6, x5, #21, #36
    ldp x<sum4>, x<sum5>, [x2, #-96]
    ldp x<even4>, x<odd4>, [x1, #-192]
    sub x<diff4>, x<sum4>, x<even4>
    sub x<mix4>, x<diff4>, x<odd4>
    add x<main4>, x<even4>, x<odd3>, lsl #1
    and x<low4>, x<mix4>, #0xfffffff
    add x<prev4>, x<main4>, x<mix3>, asr #28
    add x<raw4>, x<prev4>, x<low4>, lsl #29
    add x5, x<raw4>, x5, asr #57
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #-496]
    ubfx x6, x5, #28, #29
    ldp x<even5>, x3, [x1, #-176]
    sub x<diff5>, x<sum5>, x<even5>
    sub x4, x<diff5>, x3
    add x<main5>, x<even5>, x<odd4>, lsl #1
    and x<low5>, x4, #0xfffffff
    add x<prev5>, x<main5>, x<mix4>, asr #28
    add x<raw5>, x<prev5>, x<low5>, lsl #29
    add x5, x<raw5>, x5, asr #57
    orr x7, x6, x5, lsl #29
    ubfx x6, x5, #35, #22
slothy_zone0_end:
    // Fold projected coordinates 6 through 11, low to high.
slothy_zone1_begin:
    ldp x<sum6>, x<sum7>, [x2, #-80]
    ldp x<even6>, x<odd6>, [x1, #-160]
    sub x<diff6>, x<sum6>, x<even6>
    sub x<mix6>, x<diff6>, x<odd6>
    add x<main6>, x<even6>, x3, lsl #1
    and x<low6>, x<mix6>, #0xfffffff
    add x<prev6>, x<main6>, x4, asr #28
    add x<raw6>, x<prev6>, x<low6>, lsl #29
    add x5, x<raw6>, x5, asr #57
    orr x6, x6, x5, lsl #22
    stp x7, x6, [x0, #-480]
    ubfx x6, x5, #42, #15
    ldp x<even7>, x<odd7>, [x1, #-144]
    sub x<diff7>, x<sum7>, x<even7>
    sub x<mix7>, x<diff7>, x<odd7>
    add x<main7>, x<even7>, x<odd6>, lsl #1
    and x<low7>, x<mix7>, #0xfffffff
    add x<prev7>, x<main7>, x<mix6>, asr #28
    add x<raw7>, x<prev7>, x<low7>, lsl #29
    add x5, x<raw7>, x5, asr #57
    orr x7, x6, x5, lsl #15
    ubfx x6, x5, #49, #8
    ldp x<sum8>, x<sum9>, [x2, #-64]
    ldp x<even8>, x<odd8>, [x1, #-128]
    sub x<diff8>, x<sum8>, x<even8>
    sub x<mix8>, x<diff8>, x<odd8>
    add x<main8>, x<even8>, x<odd7>, lsl #1
    and x<low8>, x<mix8>, #0xfffffff
    add x<prev8>, x<main8>, x<mix7>, asr #28
    add x<raw8>, x<prev8>, x<low8>, lsl #29
    add x5, x<raw8>, x5, asr #57
    orr x6, x6, x5, lsl #8
    stp x7, x6, [x0, #-464]
    ubfx x6, x5, #56, #1
    ldp x<even9>, x<odd9>, [x1, #-112]
    sub x<diff9>, x<sum9>, x<even9>
    sub x<mix9>, x<diff9>, x<odd9>
    add x<main9>, x<even9>, x<odd8>, lsl #1
    and x<low9>, x<mix9>, #0xfffffff
    add x<prev9>, x<main9>, x<mix8>, asr #28
    add x<raw9>, x<prev9>, x<low9>, lsl #29
    add x5, x<raw9>, x5, asr #57
    bfi x6, x5, #1, #57
    ldp x<sum10>, x<sum11>, [x2, #-48]
    ldp x<even10>, x<odd10>, [x1, #-96]
    sub x<diff10>, x<sum10>, x<even10>
    sub x<mix10>, x<diff10>, x<odd10>
    add x<main10>, x<even10>, x<odd9>, lsl #1
    and x<low10>, x<mix10>, #0xfffffff
    add x<prev10>, x<main10>, x<mix9>, asr #28
    add x<raw10>, x<prev10>, x<low10>, lsl #29
    add x5, x<raw10>, x5, asr #57
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #51
    ldp x<even11>, x3, [x1, #-80]
    sub x<diff11>, x<sum11>, x<even11>
    sub x4, x<diff11>, x3
    add x<main11>, x<even11>, x<odd10>, lsl #1
    and x<low11>, x4, #0xfffffff
    add x<prev11>, x<main11>, x<mix10>, asr #28
    add x<raw11>, x<prev11>, x<low11>, lsl #29
    add x5, x<raw11>, x5, asr #57
    orr x6, x6, x5, lsl #51
    stp x7, x6, [x0, #-448]
    ubfx x6, x5, #13, #44
slothy_zone1_end:
    // Fold projected coordinates 12 through 17, low to high.
slothy_zone2_begin:
    ldp x<sum12>, x<sum13>, [x2, #-32]
    ldp x<even12>, x<odd12>, [x1, #-64]
    sub x<diff12>, x<sum12>, x<even12>
    sub x<mix12>, x<diff12>, x<odd12>
    add x<main12>, x<even12>, x3, lsl #1
    and x<low12>, x<mix12>, #0xfffffff
    add x<prev12>, x<main12>, x4, asr #28
    add x<raw12>, x<prev12>, x<low12>, lsl #29
    add x5, x<raw12>, x5, asr #57
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #37
    ldp x<even13>, x<odd13>, [x1, #-48]
    sub x<diff13>, x<sum13>, x<even13>
    sub x<mix13>, x<diff13>, x<odd13>
    add x<main13>, x<even13>, x<odd12>, lsl #1
    and x<low13>, x<mix13>, #0xfffffff
    add x<prev13>, x<main13>, x<mix12>, asr #28
    add x<raw13>, x<prev13>, x<low13>, lsl #29
    add x5, x<raw13>, x5, asr #57
    orr x6, x6, x5, lsl #37
    stp x7, x6, [x0, #-432]
    ubfx x6, x5, #27, #30
    ldp x<sum14>, x<sum15>, [x2, #-16]
    ldp x<even14>, x<odd14>, [x1, #-32]
    sub x<diff14>, x<sum14>, x<even14>
    sub x<mix14>, x<diff14>, x<odd14>
    add x<main14>, x<even14>, x<odd13>, lsl #1
    and x<low14>, x<mix14>, #0xfffffff
    add x<prev14>, x<main14>, x<mix13>, asr #28
    add x<raw14>, x<prev14>, x<low14>, lsl #29
    add x5, x<raw14>, x5, asr #57
    orr x7, x6, x5, lsl #30
    ubfx x6, x5, #34, #23
    ldp x<even15>, x<odd15>, [x1, #-16]
    sub x<diff15>, x<sum15>, x<even15>
    sub x<mix15>, x<diff15>, x<odd15>
    add x<main15>, x<even15>, x<odd14>, lsl #1
    and x<low15>, x<mix15>, #0xfffffff
    add x<prev15>, x<main15>, x<mix14>, asr #28
    add x<raw15>, x<prev15>, x<low15>, lsl #29
    add x5, x<raw15>, x5, asr #57
    orr x6, x6, x5, lsl #23
    stp x7, x6, [x0, #-416]
    ubfx x6, x5, #41, #16
    ldp x<sum16>, x<sum17>, [x2, #0]
    ldp x<even16>, x<odd16>, [x1, #0]
    sub x<diff16>, x<sum16>, x<even16>
    sub x<mix16>, x<diff16>, x<odd16>
    add x<main16>, x<even16>, x<odd15>, lsl #1
    and x<low16>, x<mix16>, #0xfffffff
    add x<prev16>, x<main16>, x<mix15>, asr #28
    add x<raw16>, x<prev16>, x<low16>, lsl #29
    add x5, x<raw16>, x5, asr #57
    orr x7, x6, x5, lsl #16
    ubfx x6, x5, #48, #9
    ldp x<even17>, x3, [x1, #16]
    sub x<diff17>, x<sum17>, x<even17>
    sub x4, x<diff17>, x3
    add x<main17>, x<even17>, x<odd16>, lsl #1
    and x<low17>, x4, #0xfffffff
    add x<prev17>, x<main17>, x<mix16>, asr #28
    add x<raw17>, x<prev17>, x<low17>, lsl #29
    add x5, x<raw17>, x5, asr #57
    orr x6, x6, x5, lsl #9
    stp x7, x6, [x0, #-400]
    ubfx x6, x5, #55, #2
slothy_zone2_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #2576
    add x2, x1, #2032
    // Fold projected coordinates 18 through 23, low to high.
slothy_zone3_begin:
    ldp x<sum18>, x<sum19>, [x2, #-128]
    ldp x<even18>, x<odd18>, [x1, #-256]
    sub x<diff18>, x<sum18>, x<even18>
    sub x<mix18>, x<diff18>, x<odd18>
    add x<main18>, x<even18>, x3, lsl #1
    and x<low18>, x<mix18>, #0xfffffff
    add x<prev18>, x<main18>, x4, asr #28
    add x<raw18>, x<prev18>, x<low18>, lsl #29
    add x5, x<raw18>, x5, asr #57
    bfi x6, x5, #2, #57
    ldp x<even19>, x<odd19>, [x1, #-240]
    sub x<diff19>, x<sum19>, x<even19>
    sub x<mix19>, x<diff19>, x<odd19>
    add x<main19>, x<even19>, x<odd18>, lsl #1
    and x<low19>, x<mix19>, #0xfffffff
    add x<prev19>, x<main19>, x<mix18>, asr #28
    add x<raw19>, x<prev19>, x<low19>, lsl #29
    add x5, x<raw19>, x5, asr #57
    orr x7, x6, x5, lsl #59
    ubfx x6, x5, #5, #52
    ldp x<sum20>, x<sum21>, [x2, #-112]
    ldp x<even20>, x<odd20>, [x1, #-224]
    sub x<diff20>, x<sum20>, x<even20>
    sub x<mix20>, x<diff20>, x<odd20>
    add x<main20>, x<even20>, x<odd19>, lsl #1
    and x<low20>, x<mix20>, #0xfffffff
    add x<prev20>, x<main20>, x<mix19>, asr #28
    add x<raw20>, x<prev20>, x<low20>, lsl #29
    add x5, x<raw20>, x5, asr #57
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #-384]
    ubfx x6, x5, #12, #45
    ldp x<even21>, x<odd21>, [x1, #-208]
    sub x<diff21>, x<sum21>, x<even21>
    sub x<mix21>, x<diff21>, x<odd21>
    add x<main21>, x<even21>, x<odd20>, lsl #1
    and x<low21>, x<mix21>, #0xfffffff
    add x<prev21>, x<main21>, x<mix20>, asr #28
    add x<raw21>, x<prev21>, x<low21>, lsl #29
    add x5, x<raw21>, x5, asr #57
    orr x7, x6, x5, lsl #45
    ubfx x6, x5, #19, #38
    ldp x<sum22>, x<sum23>, [x2, #-96]
    ldp x<even22>, x<odd22>, [x1, #-192]
    sub x<diff22>, x<sum22>, x<even22>
    sub x<mix22>, x<diff22>, x<odd22>
    add x<main22>, x<even22>, x<odd21>, lsl #1
    and x<low22>, x<mix22>, #0xfffffff
    add x<prev22>, x<main22>, x<mix21>, asr #28
    add x<raw22>, x<prev22>, x<low22>, lsl #29
    add x5, x<raw22>, x5, asr #57
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #-368]
    ubfx x6, x5, #26, #31
    ldp x<even23>, x3, [x1, #-176]
    sub x<diff23>, x<sum23>, x<even23>
    sub x4, x<diff23>, x3
    add x<main23>, x<even23>, x<odd22>, lsl #1
    and x<low23>, x4, #0xfffffff
    add x<prev23>, x<main23>, x<mix22>, asr #28
    add x<raw23>, x<prev23>, x<low23>, lsl #29
    add x5, x<raw23>, x5, asr #57
    orr x7, x6, x5, lsl #31
    ubfx x6, x5, #33, #24
slothy_zone3_end:
    // Fold projected coordinates 24 through 29, low to high.
slothy_zone4_begin:
    ldp x<sum24>, x<sum25>, [x2, #-80]
    ldp x<even24>, x<odd24>, [x1, #-160]
    sub x<diff24>, x<sum24>, x<even24>
    sub x<mix24>, x<diff24>, x<odd24>
    add x<main24>, x<even24>, x3, lsl #1
    and x<low24>, x<mix24>, #0xfffffff
    add x<prev24>, x<main24>, x4, asr #28
    add x<raw24>, x<prev24>, x<low24>, lsl #29
    add x5, x<raw24>, x5, asr #57
    orr x6, x6, x5, lsl #24
    stp x7, x6, [x0, #-352]
    ubfx x6, x5, #40, #17
    ldp x<even25>, x<odd25>, [x1, #-144]
    sub x<diff25>, x<sum25>, x<even25>
    sub x<mix25>, x<diff25>, x<odd25>
    add x<main25>, x<even25>, x<odd24>, lsl #1
    and x<low25>, x<mix25>, #0xfffffff
    add x<prev25>, x<main25>, x<mix24>, asr #28
    add x<raw25>, x<prev25>, x<low25>, lsl #29
    add x5, x<raw25>, x5, asr #57
    orr x7, x6, x5, lsl #17
    ubfx x6, x5, #47, #10
    ldp x<sum26>, x<sum27>, [x2, #-64]
    ldp x<even26>, x<odd26>, [x1, #-128]
    sub x<diff26>, x<sum26>, x<even26>
    sub x<mix26>, x<diff26>, x<odd26>
    add x<main26>, x<even26>, x<odd25>, lsl #1
    and x<low26>, x<mix26>, #0xfffffff
    add x<prev26>, x<main26>, x<mix25>, asr #28
    add x<raw26>, x<prev26>, x<low26>, lsl #29
    add x5, x<raw26>, x5, asr #57
    orr x6, x6, x5, lsl #10
    stp x7, x6, [x0, #-336]
    ubfx x6, x5, #54, #3
    ldp x<even27>, x<odd27>, [x1, #-112]
    sub x<diff27>, x<sum27>, x<even27>
    sub x<mix27>, x<diff27>, x<odd27>
    add x<main27>, x<even27>, x<odd26>, lsl #1
    and x<low27>, x<mix27>, #0xfffffff
    add x<prev27>, x<main27>, x<mix26>, asr #28
    add x<raw27>, x<prev27>, x<low27>, lsl #29
    add x5, x<raw27>, x5, asr #57
    bfi x6, x5, #3, #57
    ldp x<sum28>, x<sum29>, [x2, #-48]
    ldp x<even28>, x<odd28>, [x1, #-96]
    sub x<diff28>, x<sum28>, x<even28>
    sub x<mix28>, x<diff28>, x<odd28>
    add x<main28>, x<even28>, x<odd27>, lsl #1
    and x<low28>, x<mix28>, #0xfffffff
    add x<prev28>, x<main28>, x<mix27>, asr #28
    add x<raw28>, x<prev28>, x<low28>, lsl #29
    add x5, x<raw28>, x5, asr #57
    orr x7, x6, x5, lsl #60
    ubfx x6, x5, #4, #53
    ldp x<even29>, x3, [x1, #-80]
    sub x<diff29>, x<sum29>, x<even29>
    sub x4, x<diff29>, x3
    add x<main29>, x<even29>, x<odd28>, lsl #1
    and x<low29>, x4, #0xfffffff
    add x<prev29>, x<main29>, x<mix28>, asr #28
    add x<raw29>, x<prev29>, x<low29>, lsl #29
    add x5, x<raw29>, x5, asr #57
    orr x6, x6, x5, lsl #53
    stp x7, x6, [x0, #-320]
    ubfx x6, x5, #11, #46
slothy_zone4_end:
    // Fold projected coordinates 30 through 35, low to high.
slothy_zone5_begin:
    ldp x<sum30>, x<sum31>, [x2, #-32]
    ldp x<even30>, x<odd30>, [x1, #-64]
    sub x<diff30>, x<sum30>, x<even30>
    sub x<mix30>, x<diff30>, x<odd30>
    add x<main30>, x<even30>, x3, lsl #1
    and x<low30>, x<mix30>, #0xfffffff
    add x<prev30>, x<main30>, x4, asr #28
    add x<raw30>, x<prev30>, x<low30>, lsl #29
    add x5, x<raw30>, x5, asr #57
    orr x7, x6, x5, lsl #46
    ubfx x6, x5, #18, #39
    ldp x<even31>, x<odd31>, [x1, #-48]
    sub x<diff31>, x<sum31>, x<even31>
    sub x<mix31>, x<diff31>, x<odd31>
    add x<main31>, x<even31>, x<odd30>, lsl #1
    and x<low31>, x<mix31>, #0xfffffff
    add x<prev31>, x<main31>, x<mix30>, asr #28
    add x<raw31>, x<prev31>, x<low31>, lsl #29
    add x5, x<raw31>, x5, asr #57
    orr x6, x6, x5, lsl #39
    stp x7, x6, [x0, #-304]
    ubfx x6, x5, #25, #32
    ldp x<sum32>, x<sum33>, [x2, #-16]
    ldp x<even32>, x<odd32>, [x1, #-32]
    sub x<diff32>, x<sum32>, x<even32>
    sub x<mix32>, x<diff32>, x<odd32>
    add x<main32>, x<even32>, x<odd31>, lsl #1
    and x<low32>, x<mix32>, #0xfffffff
    add x<prev32>, x<main32>, x<mix31>, asr #28
    add x<raw32>, x<prev32>, x<low32>, lsl #29
    add x5, x<raw32>, x5, asr #57
    orr x7, x6, x5, lsl #32
    ubfx x6, x5, #32, #25
    ldp x<even33>, x<odd33>, [x1, #-16]
    sub x<diff33>, x<sum33>, x<even33>
    sub x<mix33>, x<diff33>, x<odd33>
    add x<main33>, x<even33>, x<odd32>, lsl #1
    and x<low33>, x<mix33>, #0xfffffff
    add x<prev33>, x<main33>, x<mix32>, asr #28
    add x<raw33>, x<prev33>, x<low33>, lsl #29
    add x5, x<raw33>, x5, asr #57
    orr x6, x6, x5, lsl #25
    stp x7, x6, [x0, #-288]
    ubfx x6, x5, #39, #18
    ldp x<sum34>, x<sum35>, [x2, #0]
    ldp x<even34>, x<odd34>, [x1, #0]
    sub x<diff34>, x<sum34>, x<even34>
    sub x<mix34>, x<diff34>, x<odd34>
    add x<main34>, x<even34>, x<odd33>, lsl #1
    and x<low34>, x<mix34>, #0xfffffff
    add x<prev34>, x<main34>, x<mix33>, asr #28
    add x<raw34>, x<prev34>, x<low34>, lsl #29
    add x5, x<raw34>, x5, asr #57
    orr x7, x6, x5, lsl #18
    ubfx x6, x5, #46, #11
    ldp x<even35>, x3, [x1, #16]
    sub x<diff35>, x<sum35>, x<even35>
    sub x4, x<diff35>, x3
    add x<main35>, x<even35>, x<odd34>, lsl #1
    and x<low35>, x4, #0xfffffff
    add x<prev35>, x<main35>, x<mix34>, asr #28
    add x<raw35>, x<prev35>, x<low35>, lsl #29
    add x5, x<raw35>, x5, asr #57
    orr x6, x6, x5, lsl #11
    stp x7, x6, [x0, #-272]
    ubfx x6, x5, #53, #4
slothy_zone5_end:
    // Fold projected coordinates 36 through 41, low to high.
slothy_zone6_begin:
    ldp x<sum36>, x<sum37>, [x2, #16]
    ldp x<even36>, x<odd36>, [x1, #32]
    sub x<diff36>, x<sum36>, x<even36>
    sub x<mix36>, x<diff36>, x<odd36>
    add x<main36>, x<even36>, x3, lsl #1
    and x<low36>, x<mix36>, #0xfffffff
    add x<prev36>, x<main36>, x4, asr #28
    add x<raw36>, x<prev36>, x<low36>, lsl #29
    add x5, x<raw36>, x5, asr #57
    bfi x6, x5, #4, #57
    ldp x<even37>, x<odd37>, [x1, #48]
    sub x<diff37>, x<sum37>, x<even37>
    sub x<mix37>, x<diff37>, x<odd37>
    add x<main37>, x<even37>, x<odd36>, lsl #1
    and x<low37>, x<mix37>, #0xfffffff
    add x<prev37>, x<main37>, x<mix36>, asr #28
    add x<raw37>, x<prev37>, x<low37>, lsl #29
    add x5, x<raw37>, x5, asr #57
    orr x7, x6, x5, lsl #61
    ubfx x6, x5, #3, #54
    ldp x<sum38>, x<sum39>, [x2, #32]
    ldp x<even38>, x<odd38>, [x1, #64]
    sub x<diff38>, x<sum38>, x<even38>
    sub x<mix38>, x<diff38>, x<odd38>
    add x<main38>, x<even38>, x<odd37>, lsl #1
    and x<low38>, x<mix38>, #0xfffffff
    add x<prev38>, x<main38>, x<mix37>, asr #28
    add x<raw38>, x<prev38>, x<low38>, lsl #29
    add x5, x<raw38>, x5, asr #57
    orr x6, x6, x5, lsl #54
    stp x7, x6, [x0, #-256]
    ubfx x6, x5, #10, #47
    ldp x<even39>, x<odd39>, [x1, #80]
    sub x<diff39>, x<sum39>, x<even39>
    sub x<mix39>, x<diff39>, x<odd39>
    add x<main39>, x<even39>, x<odd38>, lsl #1
    and x<low39>, x<mix39>, #0xfffffff
    add x<prev39>, x<main39>, x<mix38>, asr #28
    add x<raw39>, x<prev39>, x<low39>, lsl #29
    add x5, x<raw39>, x5, asr #57
    orr x7, x6, x5, lsl #47
    ubfx x6, x5, #17, #40
    ldp x<sum40>, x<sum41>, [x2, #48]
    ldp x<even40>, x<odd40>, [x1, #96]
    sub x<diff40>, x<sum40>, x<even40>
    sub x<mix40>, x<diff40>, x<odd40>
    add x<main40>, x<even40>, x<odd39>, lsl #1
    and x<low40>, x<mix40>, #0xfffffff
    add x<prev40>, x<main40>, x<mix39>, asr #28
    add x<raw40>, x<prev40>, x<low40>, lsl #29
    add x5, x<raw40>, x5, asr #57
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #-240]
    ubfx x6, x5, #24, #33
    ldp x<even41>, x3, [x1, #112]
    sub x<diff41>, x<sum41>, x<even41>
    sub x4, x<diff41>, x3
    add x<main41>, x<even41>, x<odd40>, lsl #1
    and x<low41>, x4, #0xfffffff
    add x<prev41>, x<main41>, x<mix40>, asr #28
    add x<raw41>, x<prev41>, x<low41>, lsl #29
    add x5, x<raw41>, x5, asr #57
    orr x7, x6, x5, lsl #33
    ubfx x6, x5, #31, #26
slothy_zone6_end:
    // Fold projected coordinates 42 through 47, low to high.
slothy_zone7_begin:
    ldp x<sum42>, x<sum43>, [x2, #64]
    ldp x<even42>, x<odd42>, [x1, #128]
    sub x<diff42>, x<sum42>, x<even42>
    sub x<mix42>, x<diff42>, x<odd42>
    add x<main42>, x<even42>, x3, lsl #1
    and x<low42>, x<mix42>, #0xfffffff
    add x<prev42>, x<main42>, x4, asr #28
    add x<raw42>, x<prev42>, x<low42>, lsl #29
    add x5, x<raw42>, x5, asr #57
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #-224]
    ubfx x6, x5, #38, #19
    ldp x<even43>, x<odd43>, [x1, #144]
    sub x<diff43>, x<sum43>, x<even43>
    sub x<mix43>, x<diff43>, x<odd43>
    add x<main43>, x<even43>, x<odd42>, lsl #1
    and x<low43>, x<mix43>, #0xfffffff
    add x<prev43>, x<main43>, x<mix42>, asr #28
    add x<raw43>, x<prev43>, x<low43>, lsl #29
    add x5, x<raw43>, x5, asr #57
    orr x7, x6, x5, lsl #19
    ubfx x6, x5, #45, #12
    ldp x<sum44>, x<sum45>, [x2, #80]
    ldp x<even44>, x<odd44>, [x1, #160]
    sub x<diff44>, x<sum44>, x<even44>
    sub x<mix44>, x<diff44>, x<odd44>
    add x<main44>, x<even44>, x<odd43>, lsl #1
    and x<low44>, x<mix44>, #0xfffffff
    add x<prev44>, x<main44>, x<mix43>, asr #28
    add x<raw44>, x<prev44>, x<low44>, lsl #29
    add x5, x<raw44>, x5, asr #57
    orr x6, x6, x5, lsl #12
    stp x7, x6, [x0, #-208]
    ubfx x6, x5, #52, #5
    ldp x<even45>, x<odd45>, [x1, #176]
    sub x<diff45>, x<sum45>, x<even45>
    sub x<mix45>, x<diff45>, x<odd45>
    add x<main45>, x<even45>, x<odd44>, lsl #1
    and x<low45>, x<mix45>, #0xfffffff
    add x<prev45>, x<main45>, x<mix44>, asr #28
    add x<raw45>, x<prev45>, x<low45>, lsl #29
    add x5, x<raw45>, x5, asr #57
    bfi x6, x5, #5, #57
    ldp x<sum46>, x<sum47>, [x2, #96]
    ldp x<even46>, x<odd46>, [x1, #192]
    sub x<diff46>, x<sum46>, x<even46>
    sub x<mix46>, x<diff46>, x<odd46>
    add x<main46>, x<even46>, x<odd45>, lsl #1
    and x<low46>, x<mix46>, #0xfffffff
    add x<prev46>, x<main46>, x<mix45>, asr #28
    add x<raw46>, x<prev46>, x<low46>, lsl #29
    add x5, x<raw46>, x5, asr #57
    orr x7, x6, x5, lsl #62
    ubfx x6, x5, #2, #55
    ldp x<even47>, x3, [x1, #208]
    sub x<diff47>, x<sum47>, x<even47>
    sub x4, x<diff47>, x3
    add x<main47>, x<even47>, x<odd46>, lsl #1
    and x<low47>, x4, #0xfffffff
    add x<prev47>, x<main47>, x<mix46>, asr #28
    add x<raw47>, x<prev47>, x<low47>, lsl #29
    add x5, x<raw47>, x5, asr #57
    orr x6, x6, x5, lsl #55
    stp x7, x6, [x0, #-192]
    ubfx x6, x5, #9, #48
slothy_zone7_end:
    // Fold projected coordinates 48 through 53, low to high.
slothy_zone8_begin:
    ldp x<sum48>, x<sum49>, [x2, #112]
    ldp x<even48>, x<odd48>, [x1, #224]
    sub x<diff48>, x<sum48>, x<even48>
    sub x<mix48>, x<diff48>, x<odd48>
    add x<main48>, x<even48>, x3, lsl #1
    and x<low48>, x<mix48>, #0xfffffff
    add x<prev48>, x<main48>, x4, asr #28
    add x<raw48>, x<prev48>, x<low48>, lsl #29
    add x5, x<raw48>, x5, asr #57
    orr x7, x6, x5, lsl #48
    ubfx x6, x5, #16, #41
    ldp x<even49>, x<odd49>, [x1, #240]
    sub x<diff49>, x<sum49>, x<even49>
    sub x<mix49>, x<diff49>, x<odd49>
    add x<main49>, x<even49>, x<odd48>, lsl #1
    and x<low49>, x<mix49>, #0xfffffff
    add x<prev49>, x<main49>, x<mix48>, asr #28
    add x<raw49>, x<prev49>, x<low49>, lsl #29
    add x5, x<raw49>, x5, asr #57
    orr x6, x6, x5, lsl #41
    stp x7, x6, [x0, #-176]
    ubfx x6, x5, #23, #34
    ldp x<sum50>, x<sum51>, [x2, #128]
    ldp x<even50>, x<odd50>, [x1, #256]
    sub x<diff50>, x<sum50>, x<even50>
    sub x<mix50>, x<diff50>, x<odd50>
    add x<main50>, x<even50>, x<odd49>, lsl #1
    and x<low50>, x<mix50>, #0xfffffff
    add x<prev50>, x<main50>, x<mix49>, asr #28
    add x<raw50>, x<prev50>, x<low50>, lsl #29
    add x5, x<raw50>, x5, asr #57
    orr x7, x6, x5, lsl #34
    ubfx x6, x5, #30, #27
    ldp x<even51>, x<odd51>, [x1, #272]
    sub x<diff51>, x<sum51>, x<even51>
    sub x<mix51>, x<diff51>, x<odd51>
    add x<main51>, x<even51>, x<odd50>, lsl #1
    and x<low51>, x<mix51>, #0xfffffff
    add x<prev51>, x<main51>, x<mix50>, asr #28
    add x<raw51>, x<prev51>, x<low51>, lsl #29
    add x5, x<raw51>, x5, asr #57
    orr x6, x6, x5, lsl #27
    stp x7, x6, [x0, #-160]
    ubfx x6, x5, #37, #20
    ldp x<sum52>, x<sum53>, [x2, #144]
    ldp x<even52>, x<odd52>, [x1, #288]
    sub x<diff52>, x<sum52>, x<even52>
    sub x<mix52>, x<diff52>, x<odd52>
    add x<main52>, x<even52>, x<odd51>, lsl #1
    and x<low52>, x<mix52>, #0xfffffff
    add x<prev52>, x<main52>, x<mix51>, asr #28
    add x<raw52>, x<prev52>, x<low52>, lsl #29
    add x5, x<raw52>, x5, asr #57
    orr x7, x6, x5, lsl #20
    ubfx x6, x5, #44, #13
    ldp x<even53>, x3, [x1, #304]
    sub x<diff53>, x<sum53>, x<even53>
    sub x4, x<diff53>, x3
    add x<main53>, x<even53>, x<odd52>, lsl #1
    and x<low53>, x4, #0xfffffff
    add x<prev53>, x<main53>, x<mix52>, asr #28
    add x<raw53>, x<prev53>, x<low53>, lsl #29
    add x5, x<raw53>, x5, asr #57
    orr x6, x6, x5, lsl #13
    stp x7, x6, [x0, #-144]
    ubfx x6, x5, #51, #6
slothy_zone8_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3152
    add x2, x1, #1744
    // Fold projected coordinates 54 through 59, low to high.
slothy_zone9_begin:
    ldp x<sum54>, x<sum55>, [x2, #-128]
    ldp x<even54>, x<odd54>, [x1, #-256]
    sub x<diff54>, x<sum54>, x<even54>
    sub x<mix54>, x<diff54>, x<odd54>
    add x<main54>, x<even54>, x3, lsl #1
    and x<low54>, x<mix54>, #0xfffffff
    add x<prev54>, x<main54>, x4, asr #28
    add x<raw54>, x<prev54>, x<low54>, lsl #29
    add x5, x<raw54>, x5, asr #57
    bfi x6, x5, #6, #57
    ldp x<even55>, x<odd55>, [x1, #-240]
    sub x<diff55>, x<sum55>, x<even55>
    sub x<mix55>, x<diff55>, x<odd55>
    add x<main55>, x<even55>, x<odd54>, lsl #1
    and x<low55>, x<mix55>, #0xfffffff
    add x<prev55>, x<main55>, x<mix54>, asr #28
    add x<raw55>, x<prev55>, x<low55>, lsl #29
    add x5, x<raw55>, x5, asr #57
    orr x7, x6, x5, lsl #63
    ubfx x6, x5, #1, #56
    ldp x<sum56>, x<sum57>, [x2, #-112]
    ldp x<even56>, x<odd56>, [x1, #-224]
    sub x<diff56>, x<sum56>, x<even56>
    sub x<mix56>, x<diff56>, x<odd56>
    add x<main56>, x<even56>, x<odd55>, lsl #1
    and x<low56>, x<mix56>, #0xfffffff
    add x<prev56>, x<main56>, x<mix55>, asr #28
    add x<raw56>, x<prev56>, x<low56>, lsl #29
    add x5, x<raw56>, x5, asr #57
    orr x6, x6, x5, lsl #56
    stp x7, x6, [x0, #-128]
    ubfx x6, x5, #8, #49
    ldp x<even57>, x<odd57>, [x1, #-208]
    sub x<diff57>, x<sum57>, x<even57>
    sub x<mix57>, x<diff57>, x<odd57>
    add x<main57>, x<even57>, x<odd56>, lsl #1
    and x<low57>, x<mix57>, #0xfffffff
    add x<prev57>, x<main57>, x<mix56>, asr #28
    add x<raw57>, x<prev57>, x<low57>, lsl #29
    add x5, x<raw57>, x5, asr #57
    orr x7, x6, x5, lsl #49
    ubfx x6, x5, #15, #42
    ldp x<sum58>, x<sum59>, [x2, #-96]
    ldp x<even58>, x<odd58>, [x1, #-192]
    sub x<diff58>, x<sum58>, x<even58>
    sub x<mix58>, x<diff58>, x<odd58>
    add x<main58>, x<even58>, x<odd57>, lsl #1
    and x<low58>, x<mix58>, #0xfffffff
    add x<prev58>, x<main58>, x<mix57>, asr #28
    add x<raw58>, x<prev58>, x<low58>, lsl #29
    add x5, x<raw58>, x5, asr #57
    orr x6, x6, x5, lsl #42
    stp x7, x6, [x0, #-112]
    ubfx x6, x5, #22, #35
    ldp x<even59>, x3, [x1, #-176]
    sub x<diff59>, x<sum59>, x<even59>
    sub x4, x<diff59>, x3
    add x<main59>, x<even59>, x<odd58>, lsl #1
    and x<low59>, x4, #0xfffffff
    add x<prev59>, x<main59>, x<mix58>, asr #28
    add x<raw59>, x<prev59>, x<low59>, lsl #29
    add x5, x<raw59>, x5, asr #57
    orr x7, x6, x5, lsl #35
    ubfx x6, x5, #29, #28
slothy_zone9_end:
    // Fold projected coordinates 60 through 65, low to high.
slothy_zone10_begin:
    ldp x<sum60>, x<sum61>, [x2, #-80]
    ldp x<even60>, x<odd60>, [x1, #-160]
    sub x<diff60>, x<sum60>, x<even60>
    sub x<mix60>, x<diff60>, x<odd60>
    add x<main60>, x<even60>, x3, lsl #1
    and x<low60>, x<mix60>, #0xfffffff
    add x<prev60>, x<main60>, x4, asr #28
    add x<raw60>, x<prev60>, x<low60>, lsl #29
    add x5, x<raw60>, x5, asr #57
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #-96]
    ubfx x6, x5, #36, #21
    ldp x<even61>, x<odd61>, [x1, #-144]
    sub x<diff61>, x<sum61>, x<even61>
    sub x<mix61>, x<diff61>, x<odd61>
    add x<main61>, x<even61>, x<odd60>, lsl #1
    and x<low61>, x<mix61>, #0xfffffff
    add x<prev61>, x<main61>, x<mix60>, asr #28
    add x<raw61>, x<prev61>, x<low61>, lsl #29
    add x5, x<raw61>, x5, asr #57
    orr x7, x6, x5, lsl #21
    ubfx x6, x5, #43, #14
    ldp x<sum62>, x<sum63>, [x2, #-64]
    ldp x<even62>, x<odd62>, [x1, #-128]
    sub x<diff62>, x<sum62>, x<even62>
    sub x<mix62>, x<diff62>, x<odd62>
    add x<main62>, x<even62>, x<odd61>, lsl #1
    and x<low62>, x<mix62>, #0xfffffff
    add x<prev62>, x<main62>, x<mix61>, asr #28
    add x<raw62>, x<prev62>, x<low62>, lsl #29
    add x5, x<raw62>, x5, asr #57
    orr x6, x6, x5, lsl #14
    stp x7, x6, [x0, #-80]
    ubfx x6, x5, #50, #7
    ldp x<even63>, x<odd63>, [x1, #-112]
    sub x<diff63>, x<sum63>, x<even63>
    sub x<mix63>, x<diff63>, x<odd63>
    add x<main63>, x<even63>, x<odd62>, lsl #1
    and x<low63>, x<mix63>, #0xfffffff
    add x<prev63>, x<main63>, x<mix62>, asr #28
    add x<raw63>, x<prev63>, x<low63>, lsl #29
    add x5, x<raw63>, x5, asr #57
    orr x7, x6, x5, lsl #7
    ldp x<sum64>, x<sum65>, [x2, #-48]
    ldp x<even64>, x<odd64>, [x1, #-96]
    sub x<diff64>, x<sum64>, x<even64>
    sub x<mix64>, x<diff64>, x<odd64>
    add x<main64>, x<even64>, x<odd63>, lsl #1
    and x<low64>, x<mix64>, #0xfffffff
    add x<prev64>, x<main64>, x<mix63>, asr #28
    add x<raw64>, x<prev64>, x<low64>, lsl #29
    add x5, x<raw64>, x5, asr #57
    and x6, x5, #0x1ffffffffffffff
    ldp x<even65>, x3, [x1, #-80]
    sub x<diff65>, x<sum65>, x<even65>
    sub x4, x<diff65>, x3
    add x<main65>, x<even65>, x<odd64>, lsl #1
    and x<low65>, x4, #0xfffffff
    add x<prev65>, x<main65>, x<mix64>, asr #28
    add x<raw65>, x<prev65>, x<low65>, lsl #29
    add x5, x<raw65>, x5, asr #57
    orr x6, x6, x5, lsl #57
    stp x7, x6, [x0, #-64]
    ubfx x6, x5, #7, #50
slothy_zone10_end:
    // Fold projected coordinates 66 through 71, low to high.
slothy_zone11_begin:
    ldp x<sum66>, x<sum67>, [x2, #-32]
    ldp x<even66>, x<odd66>, [x1, #-64]
    sub x<diff66>, x<sum66>, x<even66>
    sub x<mix66>, x<diff66>, x<odd66>
    add x<main66>, x<even66>, x3, lsl #1
    and x<low66>, x<mix66>, #0xfffffff
    add x<prev66>, x<main66>, x4, asr #28
    add x<raw66>, x<prev66>, x<low66>, lsl #29
    add x5, x<raw66>, x5, asr #57
    orr x7, x6, x5, lsl #50
    ubfx x6, x5, #14, #43
    ldp x<even67>, x<odd67>, [x1, #-48]
    sub x<diff67>, x<sum67>, x<even67>
    sub x<mix67>, x<diff67>, x<odd67>
    add x<main67>, x<even67>, x<odd66>, lsl #1
    and x<low67>, x<mix67>, #0xfffffff
    add x<prev67>, x<main67>, x<mix66>, asr #28
    add x<raw67>, x<prev67>, x<low67>, lsl #29
    add x5, x<raw67>, x5, asr #57
    orr x6, x6, x5, lsl #43
    stp x7, x6, [x0, #-48]
    ubfx x6, x5, #21, #36
    ldp x<sum68>, x<sum69>, [x2, #-16]
    ldp x<even68>, x<odd68>, [x1, #-32]
    sub x<diff68>, x<sum68>, x<even68>
    sub x<mix68>, x<diff68>, x<odd68>
    add x<main68>, x<even68>, x<odd67>, lsl #1
    and x<low68>, x<mix68>, #0xfffffff
    add x<prev68>, x<main68>, x<mix67>, asr #28
    add x<raw68>, x<prev68>, x<low68>, lsl #29
    add x5, x<raw68>, x5, asr #57
    orr x7, x6, x5, lsl #36
    ubfx x6, x5, #28, #29
    ldp x<even69>, x<odd69>, [x1, #-16]
    sub x<diff69>, x<sum69>, x<even69>
    sub x<mix69>, x<diff69>, x<odd69>
    add x<main69>, x<even69>, x<odd68>, lsl #1
    and x<low69>, x<mix69>, #0xfffffff
    add x<prev69>, x<main69>, x<mix68>, asr #28
    add x<raw69>, x<prev69>, x<low69>, lsl #29
    add x5, x<raw69>, x5, asr #57
    orr x6, x6, x5, lsl #29
    stp x7, x6, [x0, #-32]
    ubfx x6, x5, #35, #22
    ldp x<sum70>, x<sum71>, [x2, #0]
    ldp x<even70>, x<odd70>, [x1, #0]
    sub x<diff70>, x<sum70>, x<even70>
    sub x<mix70>, x<diff70>, x<odd70>
    add x<main70>, x<even70>, x<odd69>, lsl #1
    and x<low70>, x<mix70>, #0xfffffff
    add x<prev70>, x<main70>, x<mix69>, asr #28
    add x<raw70>, x<prev70>, x<low70>, lsl #29
    add x5, x<raw70>, x5, asr #57
    orr x7, x6, x5, lsl #22
    ubfx x6, x5, #42, #15
    ldp x<even71>, x3, [x1, #16]
    sub x<diff71>, x<sum71>, x<even71>
    sub x4, x<diff71>, x3
    add x<main71>, x<even71>, x<odd70>, lsl #1
    and x<low71>, x4, #0xfffffff
    add x<prev71>, x<main71>, x<mix70>, asr #28
    add x<raw71>, x<prev71>, x<low71>, lsl #29
    add x5, x<raw71>, x5, asr #57
    orr x6, x6, x5, lsl #15
    stp x7, x6, [x0, #-16]
    ubfx x6, x5, #49, #8
slothy_zone11_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3440
    add x2, x1, #1600
    // Fold projected coordinates 72 through 77, low to high.
slothy_zone12_begin:
    ldp x<sum72>, x<sum73>, [x2, #-128]
    ldp x<even72>, x<odd72>, [x1, #-256]
    sub x<diff72>, x<sum72>, x<even72>
    sub x<mix72>, x<diff72>, x<odd72>
    add x<main72>, x<even72>, x3, lsl #1
    and x<low72>, x<mix72>, #0xfffffff
    add x<prev72>, x<main72>, x4, asr #28
    add x<raw72>, x<prev72>, x<low72>, lsl #29
    add x5, x<raw72>, x5, asr #57
    orr x7, x6, x5, lsl #8
    ubfx x6, x5, #56, #1
    ldp x<even73>, x<odd73>, [x1, #-240]
    sub x<diff73>, x<sum73>, x<even73>
    sub x<mix73>, x<diff73>, x<odd73>
    add x<main73>, x<even73>, x<odd72>, lsl #1
    and x<low73>, x<mix73>, #0xfffffff
    add x<prev73>, x<main73>, x<mix72>, asr #28
    add x<raw73>, x<prev73>, x<low73>, lsl #29
    add x5, x<raw73>, x5, asr #57
    bfi x6, x5, #1, #57
    ldp x<sum74>, x<sum75>, [x2, #-112]
    ldp x<even74>, x<odd74>, [x1, #-224]
    sub x<diff74>, x<sum74>, x<even74>
    sub x<mix74>, x<diff74>, x<odd74>
    add x<main74>, x<even74>, x<odd73>, lsl #1
    and x<low74>, x<mix74>, #0xfffffff
    add x<prev74>, x<main74>, x<mix73>, asr #28
    add x<raw74>, x<prev74>, x<low74>, lsl #29
    add x5, x<raw74>, x5, asr #57
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #0]
    ubfx x6, x5, #6, #51
    ldp x<even75>, x<odd75>, [x1, #-208]
    sub x<diff75>, x<sum75>, x<even75>
    sub x<mix75>, x<diff75>, x<odd75>
    add x<main75>, x<even75>, x<odd74>, lsl #1
    and x<low75>, x<mix75>, #0xfffffff
    add x<prev75>, x<main75>, x<mix74>, asr #28
    add x<raw75>, x<prev75>, x<low75>, lsl #29
    add x5, x<raw75>, x5, asr #57
    orr x7, x6, x5, lsl #51
    ubfx x6, x5, #13, #44
    ldp x<sum76>, x<sum77>, [x2, #-96]
    ldp x<even76>, x<odd76>, [x1, #-192]
    sub x<diff76>, x<sum76>, x<even76>
    sub x<mix76>, x<diff76>, x<odd76>
    add x<main76>, x<even76>, x<odd75>, lsl #1
    and x<low76>, x<mix76>, #0xfffffff
    add x<prev76>, x<main76>, x<mix75>, asr #28
    add x<raw76>, x<prev76>, x<low76>, lsl #29
    add x5, x<raw76>, x5, asr #57
    orr x6, x6, x5, lsl #44
    stp x7, x6, [x0, #16]
    ubfx x6, x5, #20, #37
    ldp x<even77>, x3, [x1, #-176]
    sub x<diff77>, x<sum77>, x<even77>
    sub x4, x<diff77>, x3
    add x<main77>, x<even77>, x<odd76>, lsl #1
    and x<low77>, x4, #0xfffffff
    add x<prev77>, x<main77>, x<mix76>, asr #28
    add x<raw77>, x<prev77>, x<low77>, lsl #29
    add x5, x<raw77>, x5, asr #57
    orr x7, x6, x5, lsl #37
    ubfx x6, x5, #27, #30
slothy_zone12_end:
    // Fold projected coordinates 78 through 83, low to high.
slothy_zone13_begin:
    ldp x<sum78>, x<sum79>, [x2, #-80]
    ldp x<even78>, x<odd78>, [x1, #-160]
    sub x<diff78>, x<sum78>, x<even78>
    sub x<mix78>, x<diff78>, x<odd78>
    add x<main78>, x<even78>, x3, lsl #1
    and x<low78>, x<mix78>, #0xfffffff
    add x<prev78>, x<main78>, x4, asr #28
    add x<raw78>, x<prev78>, x<low78>, lsl #29
    add x5, x<raw78>, x5, asr #57
    orr x6, x6, x5, lsl #30
    stp x7, x6, [x0, #32]
    ubfx x6, x5, #34, #23
    ldp x<even79>, x<odd79>, [x1, #-144]
    sub x<diff79>, x<sum79>, x<even79>
    sub x<mix79>, x<diff79>, x<odd79>
    add x<main79>, x<even79>, x<odd78>, lsl #1
    and x<low79>, x<mix79>, #0xfffffff
    add x<prev79>, x<main79>, x<mix78>, asr #28
    add x<raw79>, x<prev79>, x<low79>, lsl #29
    add x5, x<raw79>, x5, asr #57
    orr x7, x6, x5, lsl #23
    ubfx x6, x5, #41, #16
    ldp x<sum80>, x<sum81>, [x2, #-64]
    ldp x<even80>, x<odd80>, [x1, #-128]
    sub x<diff80>, x<sum80>, x<even80>
    sub x<mix80>, x<diff80>, x<odd80>
    add x<main80>, x<even80>, x<odd79>, lsl #1
    and x<low80>, x<mix80>, #0xfffffff
    add x<prev80>, x<main80>, x<mix79>, asr #28
    add x<raw80>, x<prev80>, x<low80>, lsl #29
    add x5, x<raw80>, x5, asr #57
    orr x6, x6, x5, lsl #16
    stp x7, x6, [x0, #48]
    ubfx x6, x5, #48, #9
    ldp x<even81>, x<odd81>, [x1, #-112]
    sub x<diff81>, x<sum81>, x<even81>
    sub x<mix81>, x<diff81>, x<odd81>
    add x<main81>, x<even81>, x<odd80>, lsl #1
    and x<low81>, x<mix81>, #0xfffffff
    add x<prev81>, x<main81>, x<mix80>, asr #28
    add x<raw81>, x<prev81>, x<low81>, lsl #29
    add x5, x<raw81>, x5, asr #57
    orr x7, x6, x5, lsl #9
    ubfx x6, x5, #55, #2
    ldp x<sum82>, x<sum83>, [x2, #-48]
    ldp x<even82>, x<odd82>, [x1, #-96]
    sub x<diff82>, x<sum82>, x<even82>
    sub x<mix82>, x<diff82>, x<odd82>
    add x<main82>, x<even82>, x<odd81>, lsl #1
    and x<low82>, x<mix82>, #0xfffffff
    add x<prev82>, x<main82>, x<mix81>, asr #28
    add x<raw82>, x<prev82>, x<low82>, lsl #29
    add x5, x<raw82>, x5, asr #57
    bfi x6, x5, #2, #57
    ldp x<even83>, x3, [x1, #-80]
    sub x<diff83>, x<sum83>, x<even83>
    sub x4, x<diff83>, x3
    add x<main83>, x<even83>, x<odd82>, lsl #1
    and x<low83>, x4, #0xfffffff
    add x<prev83>, x<main83>, x<mix82>, asr #28
    add x<raw83>, x<prev83>, x<low83>, lsl #29
    add x5, x<raw83>, x5, asr #57
    orr x6, x6, x5, lsl #59
    stp x7, x6, [x0, #64]
    ubfx x6, x5, #5, #52
slothy_zone13_end:
    // Fold projected coordinates 84 through 89, low to high.
slothy_zone14_begin:
    ldp x<sum84>, x<sum85>, [x2, #-32]
    ldp x<even84>, x<odd84>, [x1, #-64]
    sub x<diff84>, x<sum84>, x<even84>
    sub x<mix84>, x<diff84>, x<odd84>
    add x<main84>, x<even84>, x3, lsl #1
    and x<low84>, x<mix84>, #0xfffffff
    add x<prev84>, x<main84>, x4, asr #28
    add x<raw84>, x<prev84>, x<low84>, lsl #29
    add x5, x<raw84>, x5, asr #57
    orr x7, x6, x5, lsl #52
    ubfx x6, x5, #12, #45
    ldp x<even85>, x<odd85>, [x1, #-48]
    sub x<diff85>, x<sum85>, x<even85>
    sub x<mix85>, x<diff85>, x<odd85>
    add x<main85>, x<even85>, x<odd84>, lsl #1
    and x<low85>, x<mix85>, #0xfffffff
    add x<prev85>, x<main85>, x<mix84>, asr #28
    add x<raw85>, x<prev85>, x<low85>, lsl #29
    add x5, x<raw85>, x5, asr #57
    orr x6, x6, x5, lsl #45
    stp x7, x6, [x0, #80]
    ubfx x6, x5, #19, #38
    ldp x<sum86>, x<sum87>, [x2, #-16]
    ldp x<even86>, x<odd86>, [x1, #-32]
    sub x<diff86>, x<sum86>, x<even86>
    sub x<mix86>, x<diff86>, x<odd86>
    add x<main86>, x<even86>, x<odd85>, lsl #1
    and x<low86>, x<mix86>, #0xfffffff
    add x<prev86>, x<main86>, x<mix85>, asr #28
    add x<raw86>, x<prev86>, x<low86>, lsl #29
    add x5, x<raw86>, x5, asr #57
    orr x7, x6, x5, lsl #38
    ubfx x6, x5, #26, #31
    ldp x<even87>, x<odd87>, [x1, #-16]
    sub x<diff87>, x<sum87>, x<even87>
    sub x<mix87>, x<diff87>, x<odd87>
    add x<main87>, x<even87>, x<odd86>, lsl #1
    and x<low87>, x<mix87>, #0xfffffff
    add x<prev87>, x<main87>, x<mix86>, asr #28
    add x<raw87>, x<prev87>, x<low87>, lsl #29
    add x5, x<raw87>, x5, asr #57
    orr x6, x6, x5, lsl #31
    stp x7, x6, [x0, #96]
    ubfx x6, x5, #33, #24
    ldp x<sum88>, x<sum89>, [x2, #0]
    ldp x<even88>, x<odd88>, [x1, #0]
    sub x<diff88>, x<sum88>, x<even88>
    sub x<mix88>, x<diff88>, x<odd88>
    add x<main88>, x<even88>, x<odd87>, lsl #1
    and x<low88>, x<mix88>, #0xfffffff
    add x<prev88>, x<main88>, x<mix87>, asr #28
    add x<raw88>, x<prev88>, x<low88>, lsl #29
    add x5, x<raw88>, x5, asr #57
    orr x7, x6, x5, lsl #24
    ubfx x6, x5, #40, #17
    ldp x<even89>, x3, [x1, #16]
    sub x<diff89>, x<sum89>, x<even89>
    sub x4, x<diff89>, x3
    add x<main89>, x<even89>, x<odd88>, lsl #1
    and x<low89>, x4, #0xfffffff
    add x<prev89>, x<main89>, x<mix88>, asr #28
    add x<raw89>, x<prev89>, x<low89>, lsl #29
    add x5, x<raw89>, x5, asr #57
    orr x6, x6, x5, lsl #17
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #47, #10
slothy_zone14_end:
    // Fold projected coordinates 90 through 95, low to high.
slothy_zone15_begin:
    ldp x<sum90>, x<sum91>, [x2, #16]
    ldp x<even90>, x<odd90>, [x1, #32]
    sub x<diff90>, x<sum90>, x<even90>
    sub x<mix90>, x<diff90>, x<odd90>
    add x<main90>, x<even90>, x3, lsl #1
    and x<low90>, x<mix90>, #0xfffffff
    add x<prev90>, x<main90>, x4, asr #28
    add x<raw90>, x<prev90>, x<low90>, lsl #29
    add x5, x<raw90>, x5, asr #57
    orr x7, x6, x5, lsl #10
    ubfx x6, x5, #54, #3
    ldp x<even91>, x<odd91>, [x1, #48]
    sub x<diff91>, x<sum91>, x<even91>
    sub x<mix91>, x<diff91>, x<odd91>
    add x<main91>, x<even91>, x<odd90>, lsl #1
    and x<low91>, x<mix91>, #0xfffffff
    add x<prev91>, x<main91>, x<mix90>, asr #28
    add x<raw91>, x<prev91>, x<low91>, lsl #29
    add x5, x<raw91>, x5, asr #57
    bfi x6, x5, #3, #57
    ldp x<sum92>, x<sum93>, [x2, #32]
    ldp x<even92>, x<odd92>, [x1, #64]
    sub x<diff92>, x<sum92>, x<even92>
    sub x<mix92>, x<diff92>, x<odd92>
    add x<main92>, x<even92>, x<odd91>, lsl #1
    and x<low92>, x<mix92>, #0xfffffff
    add x<prev92>, x<main92>, x<mix91>, asr #28
    add x<raw92>, x<prev92>, x<low92>, lsl #29
    add x5, x<raw92>, x5, asr #57
    orr x6, x6, x5, lsl #60
    stp x7, x6, [x0, #128]
    ubfx x6, x5, #4, #53
    ldp x<even93>, x<odd93>, [x1, #80]
    sub x<diff93>, x<sum93>, x<even93>
    sub x<mix93>, x<diff93>, x<odd93>
    add x<main93>, x<even93>, x<odd92>, lsl #1
    and x<low93>, x<mix93>, #0xfffffff
    add x<prev93>, x<main93>, x<mix92>, asr #28
    add x<raw93>, x<prev93>, x<low93>, lsl #29
    add x5, x<raw93>, x5, asr #57
    orr x7, x6, x5, lsl #53
    ubfx x6, x5, #11, #46
    ldp x<sum94>, x<sum95>, [x2, #48]
    ldp x<even94>, x<odd94>, [x1, #96]
    sub x<diff94>, x<sum94>, x<even94>
    sub x<mix94>, x<diff94>, x<odd94>
    add x<main94>, x<even94>, x<odd93>, lsl #1
    and x<low94>, x<mix94>, #0xfffffff
    add x<prev94>, x<main94>, x<mix93>, asr #28
    add x<raw94>, x<prev94>, x<low94>, lsl #29
    add x5, x<raw94>, x5, asr #57
    orr x6, x6, x5, lsl #46
    stp x7, x6, [x0, #144]
    ubfx x6, x5, #18, #39
    ldp x<even95>, x3, [x1, #112]
    sub x<diff95>, x<sum95>, x<even95>
    sub x4, x<diff95>, x3
    add x<main95>, x<even95>, x<odd94>, lsl #1
    and x<low95>, x4, #0xfffffff
    add x<prev95>, x<main95>, x<mix94>, asr #28
    add x<raw95>, x<prev95>, x<low95>, lsl #29
    add x5, x<raw95>, x5, asr #57
    orr x7, x6, x5, lsl #39
    ubfx x6, x5, #25, #32
slothy_zone15_end:
    // Fold projected coordinates 96 through 101, low to high.
slothy_zone16_begin:
    ldp x<sum96>, x<sum97>, [x2, #64]
    ldp x<even96>, x<odd96>, [x1, #128]
    sub x<diff96>, x<sum96>, x<even96>
    sub x<mix96>, x<diff96>, x<odd96>
    add x<main96>, x<even96>, x3, lsl #1
    and x<low96>, x<mix96>, #0xfffffff
    add x<prev96>, x<main96>, x4, asr #28
    add x<raw96>, x<prev96>, x<low96>, lsl #29
    add x5, x<raw96>, x5, asr #57
    orr x6, x6, x5, lsl #32
    stp x7, x6, [x0, #160]
    ubfx x6, x5, #32, #25
    ldp x<even97>, x<odd97>, [x1, #144]
    sub x<diff97>, x<sum97>, x<even97>
    sub x<mix97>, x<diff97>, x<odd97>
    add x<main97>, x<even97>, x<odd96>, lsl #1
    and x<low97>, x<mix97>, #0xfffffff
    add x<prev97>, x<main97>, x<mix96>, asr #28
    add x<raw97>, x<prev97>, x<low97>, lsl #29
    add x5, x<raw97>, x5, asr #57
    orr x7, x6, x5, lsl #25
    ubfx x6, x5, #39, #18
    ldp x<sum98>, x<sum99>, [x2, #80]
    ldp x<even98>, x<odd98>, [x1, #160]
    sub x<diff98>, x<sum98>, x<even98>
    sub x<mix98>, x<diff98>, x<odd98>
    add x<main98>, x<even98>, x<odd97>, lsl #1
    and x<low98>, x<mix98>, #0xfffffff
    add x<prev98>, x<main98>, x<mix97>, asr #28
    add x<raw98>, x<prev98>, x<low98>, lsl #29
    add x5, x<raw98>, x5, asr #57
    orr x6, x6, x5, lsl #18
    stp x7, x6, [x0, #176]
    ubfx x6, x5, #46, #11
    ldp x<even99>, x<odd99>, [x1, #176]
    sub x<diff99>, x<sum99>, x<even99>
    sub x<mix99>, x<diff99>, x<odd99>
    add x<main99>, x<even99>, x<odd98>, lsl #1
    and x<low99>, x<mix99>, #0xfffffff
    add x<prev99>, x<main99>, x<mix98>, asr #28
    add x<raw99>, x<prev99>, x<low99>, lsl #29
    add x5, x<raw99>, x5, asr #57
    orr x7, x6, x5, lsl #11
    ubfx x6, x5, #53, #4
    ldp x<sum100>, x<sum101>, [x2, #96]
    ldp x<even100>, x<odd100>, [x1, #192]
    sub x<diff100>, x<sum100>, x<even100>
    sub x<mix100>, x<diff100>, x<odd100>
    add x<main100>, x<even100>, x<odd99>, lsl #1
    and x<low100>, x<mix100>, #0xfffffff
    add x<prev100>, x<main100>, x<mix99>, asr #28
    add x<raw100>, x<prev100>, x<low100>, lsl #29
    add x5, x<raw100>, x5, asr #57
    bfi x6, x5, #4, #57
    ldp x<even101>, x3, [x1, #208]
    sub x<diff101>, x<sum101>, x<even101>
    sub x4, x<diff101>, x3
    add x<main101>, x<even101>, x<odd100>, lsl #1
    and x<low101>, x4, #0xfffffff
    add x<prev101>, x<main101>, x<mix100>, asr #28
    add x<raw101>, x<prev101>, x<low101>, lsl #29
    add x5, x<raw101>, x5, asr #57
    orr x6, x6, x5, lsl #61
    stp x7, x6, [x0, #192]
    ubfx x6, x5, #3, #54
slothy_zone16_end:
    // Fold projected coordinates 102 through 107, low to high.
slothy_zone17_begin:
    ldp x<sum102>, x<sum103>, [x2, #112]
    ldp x<even102>, x<odd102>, [x1, #224]
    sub x<diff102>, x<sum102>, x<even102>
    sub x<mix102>, x<diff102>, x<odd102>
    add x<main102>, x<even102>, x3, lsl #1
    and x<low102>, x<mix102>, #0xfffffff
    add x<prev102>, x<main102>, x4, asr #28
    add x<raw102>, x<prev102>, x<low102>, lsl #29
    add x5, x<raw102>, x5, asr #57
    orr x7, x6, x5, lsl #54
    ubfx x6, x5, #10, #47
    ldp x<even103>, x<odd103>, [x1, #240]
    sub x<diff103>, x<sum103>, x<even103>
    sub x<mix103>, x<diff103>, x<odd103>
    add x<main103>, x<even103>, x<odd102>, lsl #1
    and x<low103>, x<mix103>, #0xfffffff
    add x<prev103>, x<main103>, x<mix102>, asr #28
    add x<raw103>, x<prev103>, x<low103>, lsl #29
    add x5, x<raw103>, x5, asr #57
    orr x6, x6, x5, lsl #47
    stp x7, x6, [x0, #208]
    ubfx x6, x5, #17, #40
    ldp x<sum104>, x<sum105>, [x2, #128]
    ldp x<even104>, x<odd104>, [x1, #256]
    sub x<diff104>, x<sum104>, x<even104>
    sub x<mix104>, x<diff104>, x<odd104>
    add x<main104>, x<even104>, x<odd103>, lsl #1
    and x<low104>, x<mix104>, #0xfffffff
    add x<prev104>, x<main104>, x<mix103>, asr #28
    add x<raw104>, x<prev104>, x<low104>, lsl #29
    add x5, x<raw104>, x5, asr #57
    orr x7, x6, x5, lsl #40
    ubfx x6, x5, #24, #33
    ldp x<even105>, x<odd105>, [x1, #272]
    sub x<diff105>, x<sum105>, x<even105>
    sub x<mix105>, x<diff105>, x<odd105>
    add x<main105>, x<even105>, x<odd104>, lsl #1
    and x<low105>, x<mix105>, #0xfffffff
    add x<prev105>, x<main105>, x<mix104>, asr #28
    add x<raw105>, x<prev105>, x<low105>, lsl #29
    add x5, x<raw105>, x5, asr #57
    orr x6, x6, x5, lsl #33
    stp x7, x6, [x0, #224]
    ubfx x6, x5, #31, #26
    ldp x<sum106>, x<sum107>, [x2, #144]
    ldp x<even106>, x<odd106>, [x1, #288]
    sub x<diff106>, x<sum106>, x<even106>
    sub x<mix106>, x<diff106>, x<odd106>
    add x<main106>, x<even106>, x<odd105>, lsl #1
    and x<low106>, x<mix106>, #0xfffffff
    add x<prev106>, x<main106>, x<mix105>, asr #28
    add x<raw106>, x<prev106>, x<low106>, lsl #29
    add x5, x<raw106>, x5, asr #57
    orr x7, x6, x5, lsl #26
    ubfx x6, x5, #38, #19
    ldp x<even107>, x3, [x1, #304]
    sub x<diff107>, x<sum107>, x<even107>
    sub x4, x<diff107>, x3
    add x<main107>, x<even107>, x<odd106>, lsl #1
    and x<low107>, x4, #0xfffffff
    add x<prev107>, x<main107>, x<mix106>, asr #28
    add x<raw107>, x<prev107>, x<low107>, lsl #29
    add x5, x<raw107>, x5, asr #57
    orr x6, x6, x5, lsl #19
    stp x7, x6, [x0, #240]
    ubfx x6, x5, #45, #12
slothy_zone17_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #4016
    add x2, x1, #1312
    // Fold projected coordinates 108 through 113, low to high.
slothy_zone18_begin:
    ldp x<sum108>, x<sum109>, [x2, #-128]
    ldp x<even108>, x<odd108>, [x1, #-256]
    sub x<diff108>, x<sum108>, x<even108>
    sub x<mix108>, x<diff108>, x<odd108>
    add x<main108>, x<even108>, x3, lsl #1
    and x<low108>, x<mix108>, #0xfffffff
    add x<prev108>, x<main108>, x4, asr #28
    add x<raw108>, x<prev108>, x<low108>, lsl #29
    add x5, x<raw108>, x5, asr #57
    orr x7, x6, x5, lsl #12
    ubfx x6, x5, #52, #5
    ldp x<even109>, x<odd109>, [x1, #-240]
    sub x<diff109>, x<sum109>, x<even109>
    sub x<mix109>, x<diff109>, x<odd109>
    add x<main109>, x<even109>, x<odd108>, lsl #1
    and x<low109>, x<mix109>, #0xfffffff
    add x<prev109>, x<main109>, x<mix108>, asr #28
    add x<raw109>, x<prev109>, x<low109>, lsl #29
    add x5, x<raw109>, x5, asr #57
    bfi x6, x5, #5, #57
    ldp x<sum110>, x<sum111>, [x2, #-112]
    ldp x<even110>, x<odd110>, [x1, #-224]
    sub x<diff110>, x<sum110>, x<even110>
    sub x<mix110>, x<diff110>, x<odd110>
    add x<main110>, x<even110>, x<odd109>, lsl #1
    and x<low110>, x<mix110>, #0xfffffff
    add x<prev110>, x<main110>, x<mix109>, asr #28
    add x<raw110>, x<prev110>, x<low110>, lsl #29
    add x5, x<raw110>, x5, asr #57
    orr x6, x6, x5, lsl #62
    stp x7, x6, [x0, #256]
    ubfx x6, x5, #2, #55
    ldp x<even111>, x<odd111>, [x1, #-208]
    sub x<diff111>, x<sum111>, x<even111>
    sub x<mix111>, x<diff111>, x<odd111>
    add x<main111>, x<even111>, x<odd110>, lsl #1
    and x<low111>, x<mix111>, #0xfffffff
    add x<prev111>, x<main111>, x<mix110>, asr #28
    add x<raw111>, x<prev111>, x<low111>, lsl #29
    add x5, x<raw111>, x5, asr #57
    orr x7, x6, x5, lsl #55
    ubfx x6, x5, #9, #48
    ldp x<sum112>, x<sum113>, [x2, #-96]
    ldp x<even112>, x<odd112>, [x1, #-192]
    sub x<diff112>, x<sum112>, x<even112>
    sub x<mix112>, x<diff112>, x<odd112>
    add x<main112>, x<even112>, x<odd111>, lsl #1
    and x<low112>, x<mix112>, #0xfffffff
    add x<prev112>, x<main112>, x<mix111>, asr #28
    add x<raw112>, x<prev112>, x<low112>, lsl #29
    add x5, x<raw112>, x5, asr #57
    orr x6, x6, x5, lsl #48
    stp x7, x6, [x0, #272]
    ubfx x6, x5, #16, #41
    ldp x<even113>, x3, [x1, #-176]
    sub x<diff113>, x<sum113>, x<even113>
    sub x4, x<diff113>, x3
    add x<main113>, x<even113>, x<odd112>, lsl #1
    and x<low113>, x4, #0xfffffff
    add x<prev113>, x<main113>, x<mix112>, asr #28
    add x<raw113>, x<prev113>, x<low113>, lsl #29
    add x5, x<raw113>, x5, asr #57
    orr x7, x6, x5, lsl #41
    ubfx x6, x5, #23, #34
slothy_zone18_end:
    // Fold projected coordinates 114 through 119, low to high.
slothy_zone19_begin:
    ldp x<sum114>, x<sum115>, [x2, #-80]
    ldp x<even114>, x<odd114>, [x1, #-160]
    sub x<diff114>, x<sum114>, x<even114>
    sub x<mix114>, x<diff114>, x<odd114>
    add x<main114>, x<even114>, x3, lsl #1
    and x<low114>, x<mix114>, #0xfffffff
    add x<prev114>, x<main114>, x4, asr #28
    add x<raw114>, x<prev114>, x<low114>, lsl #29
    add x5, x<raw114>, x5, asr #57
    orr x6, x6, x5, lsl #34
    stp x7, x6, [x0, #288]
    ubfx x6, x5, #30, #27
    ldp x<even115>, x<odd115>, [x1, #-144]
    sub x<diff115>, x<sum115>, x<even115>
    sub x<mix115>, x<diff115>, x<odd115>
    add x<main115>, x<even115>, x<odd114>, lsl #1
    and x<low115>, x<mix115>, #0xfffffff
    add x<prev115>, x<main115>, x<mix114>, asr #28
    add x<raw115>, x<prev115>, x<low115>, lsl #29
    add x5, x<raw115>, x5, asr #57
    orr x7, x6, x5, lsl #27
    ubfx x6, x5, #37, #20
    ldp x<sum116>, x<sum117>, [x2, #-64]
    ldp x<even116>, x<odd116>, [x1, #-128]
    sub x<diff116>, x<sum116>, x<even116>
    sub x<mix116>, x<diff116>, x<odd116>
    add x<main116>, x<even116>, x<odd115>, lsl #1
    and x<low116>, x<mix116>, #0xfffffff
    add x<prev116>, x<main116>, x<mix115>, asr #28
    add x<raw116>, x<prev116>, x<low116>, lsl #29
    add x5, x<raw116>, x5, asr #57
    orr x6, x6, x5, lsl #20
    stp x7, x6, [x0, #304]
    ubfx x6, x5, #44, #13
    ldp x<even117>, x<odd117>, [x1, #-112]
    sub x<diff117>, x<sum117>, x<even117>
    sub x<mix117>, x<diff117>, x<odd117>
    add x<main117>, x<even117>, x<odd116>, lsl #1
    and x<low117>, x<mix117>, #0xfffffff
    add x<prev117>, x<main117>, x<mix116>, asr #28
    add x<raw117>, x<prev117>, x<low117>, lsl #29
    add x5, x<raw117>, x5, asr #57
    orr x7, x6, x5, lsl #13
    ubfx x6, x5, #51, #6
    ldp x<sum118>, x<sum119>, [x2, #-48]
    ldp x<even118>, x<odd118>, [x1, #-96]
    sub x<diff118>, x<sum118>, x<even118>
    sub x<mix118>, x<diff118>, x<odd118>
    add x<main118>, x<even118>, x<odd117>, lsl #1
    and x<low118>, x<mix118>, #0xfffffff
    add x<prev118>, x<main118>, x<mix117>, asr #28
    add x<raw118>, x<prev118>, x<low118>, lsl #29
    add x5, x<raw118>, x5, asr #57
    bfi x6, x5, #6, #57
    ldp x<even119>, x3, [x1, #-80]
    sub x<diff119>, x<sum119>, x<even119>
    sub x4, x<diff119>, x3
    add x<main119>, x<even119>, x<odd118>, lsl #1
    and x<low119>, x4, #0xfffffff
    add x<prev119>, x<main119>, x<mix118>, asr #28
    add x<raw119>, x<prev119>, x<low119>, lsl #29
    add x5, x<raw119>, x5, asr #57
    orr x6, x6, x5, lsl #63
    stp x7, x6, [x0, #320]
    ubfx x6, x5, #1, #56
slothy_zone19_end:
    // Fold projected coordinates 120 through 125, low to high.
slothy_zone20_begin:
    ldp x<sum120>, x<sum121>, [x2, #-32]
    ldp x<even120>, x<odd120>, [x1, #-64]
    sub x<diff120>, x<sum120>, x<even120>
    sub x<mix120>, x<diff120>, x<odd120>
    add x<main120>, x<even120>, x3, lsl #1
    and x<low120>, x<mix120>, #0xfffffff
    add x<prev120>, x<main120>, x4, asr #28
    add x<raw120>, x<prev120>, x<low120>, lsl #29
    add x5, x<raw120>, x5, asr #57
    orr x7, x6, x5, lsl #56
    ubfx x6, x5, #8, #49
    ldp x<even121>, x<odd121>, [x1, #-48]
    sub x<diff121>, x<sum121>, x<even121>
    sub x<mix121>, x<diff121>, x<odd121>
    add x<main121>, x<even121>, x<odd120>, lsl #1
    and x<low121>, x<mix121>, #0xfffffff
    add x<prev121>, x<main121>, x<mix120>, asr #28
    add x<raw121>, x<prev121>, x<low121>, lsl #29
    add x5, x<raw121>, x5, asr #57
    orr x6, x6, x5, lsl #49
    stp x7, x6, [x0, #336]
    ubfx x6, x5, #15, #42
    ldp x<sum122>, x<sum123>, [x2, #-16]
    ldp x<even122>, x<odd122>, [x1, #-32]
    sub x<diff122>, x<sum122>, x<even122>
    sub x<mix122>, x<diff122>, x<odd122>
    add x<main122>, x<even122>, x<odd121>, lsl #1
    and x<low122>, x<mix122>, #0xfffffff
    add x<prev122>, x<main122>, x<mix121>, asr #28
    add x<raw122>, x<prev122>, x<low122>, lsl #29
    add x5, x<raw122>, x5, asr #57
    orr x7, x6, x5, lsl #42
    ubfx x6, x5, #22, #35
    ldp x<even123>, x<odd123>, [x1, #-16]
    sub x<diff123>, x<sum123>, x<even123>
    sub x<mix123>, x<diff123>, x<odd123>
    add x<main123>, x<even123>, x<odd122>, lsl #1
    and x<low123>, x<mix123>, #0xfffffff
    add x<prev123>, x<main123>, x<mix122>, asr #28
    add x<raw123>, x<prev123>, x<low123>, lsl #29
    add x5, x<raw123>, x5, asr #57
    orr x6, x6, x5, lsl #35
    stp x7, x6, [x0, #352]
    ubfx x6, x5, #29, #28
    ldp x<sum124>, x<sum125>, [x2, #0]
    ldp x<even124>, x<odd124>, [x1, #0]
    sub x<diff124>, x<sum124>, x<even124>
    sub x<mix124>, x<diff124>, x<odd124>
    add x<main124>, x<even124>, x<odd123>, lsl #1
    and x<low124>, x<mix124>, #0xfffffff
    add x<prev124>, x<main124>, x<mix123>, asr #28
    add x<raw124>, x<prev124>, x<low124>, lsl #29
    add x5, x<raw124>, x5, asr #57
    orr x7, x6, x5, lsl #28
    ubfx x6, x5, #36, #21
    ldp x<even125>, x3, [x1, #16]
    sub x<diff125>, x<sum125>, x<even125>
    sub x4, x<diff125>, x3
    add x<main125>, x<even125>, x<odd124>, lsl #1
    and x<low125>, x4, #0xfffffff
    add x<prev125>, x<main125>, x<mix124>, asr #28
    add x<raw125>, x<prev125>, x<low125>, lsl #29
    add x5, x<raw125>, x5, asr #57
    orr x6, x6, x5, lsl #21
    stp x7, x6, [x0, #368]
    ubfx x6, x5, #43, #14
slothy_zone20_end:
    add x1, x23, #1, lsl #12
    add x1, x1, #2432
    add x2, x1, #288
    // Fold projected coordinates 126 through 131, low to high.
slothy_zone21_begin:
    ldp x<sum126>, x<sum127>, [x2, #-128]
    ldp x<even126>, x<odd126>, [x1, #-256]
    sub x<diff126>, x<sum126>, x<even126>
    sub x<mix126>, x<diff126>, x<odd126>
    add x<main126>, x<even126>, x3, lsl #1
    and x<low126>, x<mix126>, #0xfffffff
    add x<prev126>, x<main126>, x4, asr #28
    add x<raw126>, x<prev126>, x<low126>, lsl #29
    add x5, x<raw126>, x5, asr #57
    orr x7, x6, x5, lsl #14
    ubfx x6, x5, #50, #7
    ldp x<even127>, x<odd127>, [x1, #-240]
    sub x<diff127>, x<sum127>, x<even127>
    sub x<mix127>, x<diff127>, x<odd127>
    add x<main127>, x<even127>, x<odd126>, lsl #1
    and x<low127>, x<mix127>, #0xfffffff
    add x<prev127>, x<main127>, x<mix126>, asr #28
    add x<raw127>, x<prev127>, x<low127>, lsl #29
    add x5, x<raw127>, x5, asr #57
    orr x6, x6, x5, lsl #7
    stp x7, x6, [x0, #384]
    ldp x<sum128>, x<sum129>, [x2, #-112]
    ldp x<even128>, x<odd128>, [x1, #-224]
    sub x<diff128>, x<sum128>, x<even128>
    sub x<mix128>, x<diff128>, x<odd128>
    add x<main128>, x<even128>, x<odd127>, lsl #1
    and x<low128>, x<mix128>, #0xfffffff
    add x<prev128>, x<main128>, x<mix127>, asr #28
    add x<raw128>, x<prev128>, x<low128>, lsl #29
    add x5, x<raw128>, x5, asr #57
    and x6, x5, #0x1ffffffffffffff
    ldp x<even129>, x<odd129>, [x1, #-208]
    sub x<diff129>, x<sum129>, x<even129>
    sub x<mix129>, x<diff129>, x<odd129>
    add x<main129>, x<even129>, x<odd128>, lsl #1
    and x<low129>, x<mix129>, #0xfffffff
    add x<prev129>, x<main129>, x<mix128>, asr #28
    add x<raw129>, x<prev129>, x<low129>, lsl #29
    add x5, x<raw129>, x5, asr #57
    orr x7, x6, x5, lsl #57
    ubfx x6, x5, #7, #50
    ldp x<sum130>, x<sum131>, [x2, #-96]
    ldp x<even130>, x<odd130>, [x1, #-192]
    sub x<diff130>, x<sum130>, x<even130>
    sub x<mix130>, x<diff130>, x<odd130>
    add x<main130>, x<even130>, x<odd129>, lsl #1
    and x<low130>, x<mix130>, #0xfffffff
    add x<prev130>, x<main130>, x<mix129>, asr #28
    add x<raw130>, x<prev130>, x<low130>, lsl #29
    add x5, x<raw130>, x5, asr #57
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #400]
    ubfx x6, x5, #14, #43
    ldp x<even131>, x3, [x1, #-176]
    sub x<diff131>, x<sum131>, x<even131>
    sub x4, x<diff131>, x3
    add x<main131>, x<even131>, x<odd130>, lsl #1
    and x<low131>, x4, #0xfffffff
    add x<prev131>, x<main131>, x<mix130>, asr #28
    add x<raw131>, x<prev131>, x<low131>, lsl #29
    add x5, x<raw131>, x5, asr #57
    orr x7, x6, x5, lsl #43
    ubfx x6, x5, #21, #36
slothy_zone21_end:
    // Fold projected coordinates 132 through 137, low to high.
slothy_zone22_begin:
    ldp x<sum132>, x<sum133>, [x2, #-80]
    ldp x<even132>, x<odd132>, [x1, #-160]
    sub x<diff132>, x<sum132>, x<even132>
    sub x<mix132>, x<diff132>, x<odd132>
    add x<main132>, x<even132>, x3, lsl #1
    and x<low132>, x<mix132>, #0xfffffff
    add x<prev132>, x<main132>, x4, asr #28
    add x<raw132>, x<prev132>, x<low132>, lsl #29
    add x5, x<raw132>, x5, asr #57
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #416]
    ubfx x6, x5, #28, #29
    ldp x<even133>, x<odd133>, [x1, #-144]
    sub x<diff133>, x<sum133>, x<even133>
    sub x<mix133>, x<diff133>, x<odd133>
    add x<main133>, x<even133>, x<odd132>, lsl #1
    and x<low133>, x<mix133>, #0xfffffff
    add x<prev133>, x<main133>, x<mix132>, asr #28
    add x<raw133>, x<prev133>, x<low133>, lsl #29
    add x5, x<raw133>, x5, asr #57
    orr x7, x6, x5, lsl #29
    ubfx x6, x5, #35, #22
    ldp x<sum134>, x<sum135>, [x2, #-64]
    ldp x<even134>, x<odd134>, [x1, #-128]
    sub x<diff134>, x<sum134>, x<even134>
    sub x<mix134>, x<diff134>, x<odd134>
    add x<main134>, x<even134>, x<odd133>, lsl #1
    and x<low134>, x<mix134>, #0xfffffff
    add x<prev134>, x<main134>, x<mix133>, asr #28
    add x<raw134>, x<prev134>, x<low134>, lsl #29
    add x5, x<raw134>, x5, asr #57
    orr x6, x6, x5, lsl #22
    stp x7, x6, [x0, #432]
    ubfx x6, x5, #42, #15
    ldp x<even135>, x<odd135>, [x1, #-112]
    sub x<diff135>, x<sum135>, x<even135>
    sub x<mix135>, x<diff135>, x<odd135>
    add x<main135>, x<even135>, x<odd134>, lsl #1
    and x<low135>, x<mix135>, #0xfffffff
    add x<prev135>, x<main135>, x<mix134>, asr #28
    add x<raw135>, x<prev135>, x<low135>, lsl #29
    add x5, x<raw135>, x5, asr #57
    orr x7, x6, x5, lsl #15
    ubfx x6, x5, #49, #8
    ldp x<sum136>, x<sum137>, [x2, #-48]
    ldp x<even136>, x<odd136>, [x1, #-96]
    sub x<diff136>, x<sum136>, x<even136>
    sub x<mix136>, x<diff136>, x<odd136>
    add x<main136>, x<even136>, x<odd135>, lsl #1
    and x<low136>, x<mix136>, #0xfffffff
    add x<prev136>, x<main136>, x<mix135>, asr #28
    add x<raw136>, x<prev136>, x<low136>, lsl #29
    add x5, x<raw136>, x5, asr #57
    orr x6, x6, x5, lsl #8
    stp x7, x6, [x0, #448]
    ubfx x6, x5, #56, #1
    ldp x<even137>, x3, [x1, #-80]
    sub x<diff137>, x<sum137>, x<even137>
    sub x4, x<diff137>, x3
    add x<main137>, x<even137>, x<odd136>, lsl #1
    and x<low137>, x4, #0xfffffff
    add x<prev137>, x<main137>, x<mix136>, asr #28
    add x<raw137>, x<prev137>, x<low137>, lsl #29
    add x5, x<raw137>, x5, asr #57
    bfi x6, x5, #1, #57
slothy_zone22_end:
    // Fold projected coordinates 138 through 143, low to high.
slothy_zone23_begin:
    ldp x<sum138>, x<sum139>, [x2, #-32]
    ldp x<even138>, x<odd138>, [x1, #-64]
    sub x<diff138>, x<sum138>, x<even138>
    sub x<mix138>, x<diff138>, x<odd138>
    add x<main138>, x<even138>, x3, lsl #1
    and x<low138>, x<mix138>, #0xfffffff
    add x<prev138>, x<main138>, x4, asr #28
    add x<raw138>, x<prev138>, x<low138>, lsl #29
    add x5, x<raw138>, x5, asr #57
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #51
    ldp x<even139>, x<odd139>, [x1, #-48]
    sub x<diff139>, x<sum139>, x<even139>
    sub x<mix139>, x<diff139>, x<odd139>
    add x<main139>, x<even139>, x<odd138>, lsl #1
    and x<low139>, x<mix139>, #0xfffffff
    add x<prev139>, x<main139>, x<mix138>, asr #28
    add x<raw139>, x<prev139>, x<low139>, lsl #29
    add x5, x<raw139>, x5, asr #57
    orr x6, x6, x5, lsl #51
    stp x7, x6, [x0, #464]
    ubfx x6, x5, #13, #44
    ldp x<sum140>, x<sum141>, [x2, #-16]
    ldp x<even140>, x<odd140>, [x1, #-32]
    sub x<diff140>, x<sum140>, x<even140>
    sub x<mix140>, x<diff140>, x<odd140>
    add x<main140>, x<even140>, x<odd139>, lsl #1
    and x<low140>, x<mix140>, #0xfffffff
    add x<prev140>, x<main140>, x<mix139>, asr #28
    add x<raw140>, x<prev140>, x<low140>, lsl #29
    add x5, x<raw140>, x5, asr #57
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #37
    ldp x<even141>, x<odd141>, [x1, #-16]
    sub x<diff141>, x<sum141>, x<even141>
    sub x<mix141>, x<diff141>, x<odd141>
    add x<main141>, x<even141>, x<odd140>, lsl #1
    and x<low141>, x<mix141>, #0xfffffff
    add x<prev141>, x<main141>, x<mix140>, asr #28
    add x<raw141>, x<prev141>, x<low141>, lsl #29
    add x5, x<raw141>, x5, asr #57
    orr x6, x6, x5, lsl #37
    stp x7, x6, [x0, #480]
    ubfx x6, x5, #27, #30
    ldp x<sum142>, x<unused>, [x2, #0]
    ldp x<even142>, x<odd142>, [x1, #0]
    sub x<diff142>, x<sum142>, x<even142>
    sub x<mix142>, x<diff142>, x<odd142>
    add x<main142>, x<even142>, x<odd141>, lsl #1
    and x<low142>, x<mix142>, #0xfffffff
    add x<prev142>, x<main142>, x<mix141>, asr #28
    add x<raw142>, x<prev142>, x<low142>, lsl #29
    add x5, x<raw142>, x5, asr #57
    orr x7, x6, x5, lsl #30
    ubfx x6, x5, #34, #23
    lsl x<main143>, x<odd142>, #1
    add x<raw143>, x<main143>, x<mix142>, asr #28
    add x5, x<raw143>, x5, asr #57
    orr x6, x6, x5, lsl #23
    stp x7, x6, [x0, #496]
slothy_zone23_end:
    add sp, sp, #4, lsl #12
    add sp, sp, #496
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x28, x29, [sp, #32]
    ldp x26, x27, [sp, #16]
    ldp x24, x25, [sp], #48
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul4096, .-mul4096
.p2align 5
.Lsingle_wk_pack_pair:
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lsingle_wk_round_shifts
    ldr q31, [x12]
    ldur x6, [x1, #0]
    ldur x7, [x1, #7]
    ldur x13, [x2, #0]
    ldur x14, [x2, #7]
    ldur x15, [x10, #0]
    ldur x16, [x10, #7]
    ldur x17, [x11, #0]
    ldur x24, [x11, #7]
    lsl x26, x6, #7
    lsl x27, x7, #6
    ldur x28, [x1, #128]
    ldur x29, [x1, #135]
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    lsl x6, x13, #7
    fmov d0, x26
    fmov d1, x27
    ldur x7, [x2, #128]
    bfxil x6, x6, #4, #32
    lsl x13, x14, #6
    zip1 v2.2d, v0.2d, v1.2d
    ldur x26, [x2, #135]
    bfxil x13, x13, #4, #32
    lsl x27, x15, #3
    fmov d3, x6
    lsl x14, x16, #2
    ldur x15, [x10, #128]
    bfxil x27, x27, #4, #32
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #135]
    mov v3.d[1], x13
    lsl x16, x17, #3
    fmov d4, x27
    ldur x13, [x11, #128]
    fmov d5, x14
    bfxil x16, x16, #4, #32
    lsl x17, x24, #2
    zip1 v6.2d, v4.2d, v5.2d
    ldur x27, [x11, #135]
    bfxil x17, x17, #4, #32
    lsl x14, x28, #5
    srshl v7.4s, v2.4s, v31.4s
    str q7, [x0, #0]
    fmov d8, x16
    lsl x24, x29, #4
    bfxil x14, x14, #4, #32
    bfxil x24, x24, #4, #32
    mov v8.d[1], x17
    srshl v9.4s, v3.4s, v31.4s
    addp v10.4s, v7.4s, v9.4s
    str q10, [x25, #0]
    lsl x28, x7, #5
    fmov d11, x14
    fmov d12, x24
    bfxil x28, x28, #4, #32
    lsl x16, x26, #4
    zip1 v13.2d, v11.2d, v12.2d
    bfxil x16, x16, #4, #32
    lsl x29, x15, #1
    srshl v14.4s, v6.4s, v31.4s
    str q14, [x0, #288]
    fmov d15, x28
    ldur x17, [x1, #14]
    ldur x7, [x1, #21]
    bfxil x29, x29, #4, #32
    bfxil x6, x6, #4, #32
    mov v15.d[1], x16
    lsl x14, x13, #1
    srshl v16.4s, v8.4s, v31.4s
    addp v17.4s, v14.4s, v16.4s
    str q17, [x25, #288]
    fmov d18, x29
    ldur x24, [x2, #14]
    fmov d19, x6
    bfxil x14, x14, #4, #32
    ldur x26, [x2, #21]
    zip1 v20.2d, v18.2d, v19.2d
    bfxil x27, x27, #4, #32
    fmov d21, x14
    ldur x15, [x10, #14]
    srshl v22.4s, v13.4s, v31.4s
    str q22, [x0, #144]
    ldur x28, [x10, #21]
    mov v21.d[1], x27
    ldur x16, [x11, #14]
    srshl v23.4s, v15.4s, v31.4s
    addp v24.4s, v22.4s, v23.4s
    str q24, [x25, #144]
    ldur x13, [x11, #21]
    ldur x29, [x1, #142]
    ldur x6, [x1, #149]
    lsl x14, x17, #5
    srshl v25.4s, v20.4s, v31.4s
    str q25, [x0, #432]
    lsl x27, x7, #4
    bfxil x14, x14, #4, #32
    bfxil x27, x27, #4, #32
    ldur x17, [x2, #142]
    srshl v26.4s, v21.4s, v31.4s
    addp v27.4s, v25.4s, v26.4s
    str q27, [x25, #432]
    lsl x7, x24, #5
    sub v28.4s, v22.4s, v7.4s
    sub v29.4s, v25.4s, v14.4s
    str q28, [x9, #0]
    fmov d30, x14
    str q29, [x9, #144]
    fmov d0, x27
    bfxil x7, x7, #4, #32
    ldur x24, [x2, #149]
    sub v1.4s, v14.4s, v7.4s
    str q1, [x9, #288]
    lsl x14, x26, #4
    sub v4.4s, v25.4s, v22.4s
    str q4, [x9, #432]
    sub v5.4s, v29.4s, v28.4s
    str q5, [x9, #576]
    ldur x27, [x10, #142]
    zip1 v2.2d, v30.2d, v0.2d
    ldur x26, [x10, #150]
    sub v3.4s, v23.4s, v9.4s
    bfxil x14, x14, #4, #32
    lsl x15, x15, #1
    sub v11.4s, v26.4s, v16.4s
    fmov d12, x7
    bfxil x15, x15, #4, #32
    bfxil x28, x28, #4, #32
    sub v6.4s, v16.4s, v9.4s
    sub v8.4s, v26.4s, v23.4s
    sub v18.4s, v11.4s, v3.4s
    mov v12.d[1], x14
    ldur x7, [x11, #142]
    sub v19.4s, v24.4s, v10.4s
    str q19, [x25, #576]
    lsl x14, x16, #1
    ldur x16, [x11, #150]
    sub v13.4s, v27.4s, v17.4s
    str q13, [x25, #720]
    sub v15.4s, v17.4s, v10.4s
    str q15, [x25, #864]
    fmov d20, x15
    sub v21.4s, v27.4s, v24.4s
    str q21, [x25, #1008]
    fmov d14, x28
    bfxil x14, x14, #4, #32
    zip1 v7.2d, v20.2d, v14.2d
    bfxil x13, x13, #4, #32
    lsl x15, x29, #3
    fmov d1, x14
    lsl x28, x6, #2
    bfxil x15, x15, #4, #32
    srshl v25.4s, v2.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v1.d[1], x13
    lsl x29, x17, #3
    fmov d22, x15
    fmov d4, x28
    srshl v29.4s, v12.4s, v31.4s
    stp q9, q29, [x8, #0]
    addp v28.4s, v25.4s, v29.4s
    bfxil x29, x29, #4, #32
    lsl x14, x24, #2
    zip1 v5.2d, v22.2d, v4.2d
    bfxil x14, x14, #4, #32
    extr x6, x26, x27, #1
    fmov d30, x29
    lsl x13, x26, #6
    srshl v0.4s, v7.4s, v31.4s
    bfxil x6, x6, #4, #32
    ldur x17, [x1, #28]
    bfxil x13, x13, #4, #32
    ldur x15, [x1, #35]
    mov v30.d[1], x14
    extr x28, x16, x7, #1
    srshl v19.4s, v1.4s, v31.4s
    stp q16, q19, [x8, #288]
    addp v13.4s, v0.4s, v19.4s
    fmov d17, x6
    fmov d10, x13
    bfxil x28, x28, #4, #32
    ldur x24, [x2, #28]
    lsl x27, x16, #6
    zip1 v15.2d, v17.2d, v10.2d
    bfxil x27, x27, #4, #32
    fmov d27, x28
    ldur x29, [x2, #35]
    srshl v24.4s, v5.4s, v31.4s
    ldur x26, [x10, #28]
    ldur x14, [x10, #36]
    mov v27.d[1], x27
    srshl v21.4s, v30.4s, v31.4s
    stp q23, q21, [x8, #144]
    addp v20.4s, v24.4s, v21.4s
    ldur x7, [x11, #28]
    ldur x6, [x11, #36]
    srshl v14.4s, v15.4s, v31.4s
    lsl x13, x17, #3
    lsl x16, x15, #2
    ldur x28, [x1, #156]
    bfxil x13, x13, #4, #32
    bfxil x16, x16, #4, #32
    ldur x27, [x1, #163]
    srshl v2.4s, v27.4s, v31.4s
    stp q26, q2, [x8, #432]
    addp v12.4s, v14.4s, v2.4s
    sub v9.4s, v24.4s, v25.4s
    sub v22.4s, v14.4s, v0.4s
    str q9, [x9, #16]
    str q22, [x9, #160]
    lsl x17, x24, #3
    fmov d4, x13
    ldur x15, [x2, #156]
    fmov d7, x16
    sub v1.4s, v0.4s, v25.4s
    str q1, [x9, #304]
    bfxil x17, x17, #4, #32
    sub v16.4s, v14.4s, v24.4s
    str q16, [x9, #448]
    sub v17.4s, v22.4s, v9.4s
    str q17, [x9, #592]
    lsl x24, x29, #2
    sub v10.4s, v21.4s, v29.4s
    sub v5.4s, v2.4s, v19.4s
    stp q3, q10, [x3, #0]
    zip1 v30.2d, v4.2d, v7.2d
    stp q11, q5, [x3, #144]
    ldur x13, [x2, #163]
    bfxil x24, x24, #4, #32
    extr x16, x14, x26, #1
    ldur x29, [x10, #157]
    fmov d23, x17
    lsl x26, x14, #6
    ldur x17, [x10, #164]
    sub v15.4s, v19.4s, v29.4s
    stp q6, q15, [x3, #288]
    sub v27.4s, v2.4s, v21.4s
    stp q8, q27, [x3, #432]
    bfxil x16, x16, #4, #32
    sub v26.4s, v5.4s, v10.4s
    stp q18, q26, [x3, #576]
    bfxil x26, x26, #4, #32
    mov v23.d[1], x24
    sub v1.4s, v20.4s, v28.4s
    extr x14, x6, x7, #1
    ldur x24, [x11, #157]
    sub v16.4s, v12.4s, v13.4s
    fmov d22, x16
    sub v9.4s, v13.4s, v28.4s
    fmov d17, x26
    sub v3.4s, v12.4s, v20.4s
    str q3, [x25, #1024]
    bfxil x14, x14, #4, #32
    lsl x7, x6, #6
    ldur x16, [x11, #164]
    zip1 v4.2d, v22.2d, v17.2d
    bfxil x7, x7, #4, #32
    lsl x26, x28, #1
    srshl v7.4s, v30.4s, v31.4s
    stp q25, q7, [x0, #16]
    fmov d11, x14
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    mov v11.d[1], x7
    lsl x6, x15, #1
    srshl v19.4s, v23.4s, v31.4s
    addp v29.4s, v7.4s, v19.4s
    stp q28, q29, [x25, #16]
    fmov d6, x26
    fmov d15, x27
    bfxil x6, x6, #4, #32
    zip1 v2.2d, v6.2d, v15.2d
    bfxil x13, x13, #4, #32
    lsl x28, x29, #5
    fmov d21, x6
    lsl x14, x17, #4
    srshl v8.4s, v4.4s, v31.4s
    stp q0, q8, [x0, #304]
    ldur x7, [x1, #42]
    bfxil x28, x28, #4, #32
    bfxil x14, x14, #4, #32
    ldur x15, [x1, #49]
    mov v21.d[1], x13
    lsl x26, x24, #5
    fmov d27, x28
    ldur x27, [x2, #42]
    srshl v5.4s, v11.4s, v31.4s
    addp v10.4s, v8.4s, v5.4s
    stp q13, q10, [x25, #304]
    fmov d18, x14
    bfxil x26, x26, #4, #32
    lsl x29, x16, #4
    zip1 v26.2d, v27.2d, v18.2d
    ldur x6, [x2, #49]
    bfxil x29, x29, #4, #32
    ldur x17, [x10, #43]
    fmov d3, x26
    ldur x13, [x10, #50]
    srshl v22.4s, v2.4s, v31.4s
    stp q24, q22, [x0, #160]
    mov v3.d[1], x29
    ldur x24, [x11, #43]
    srshl v17.4s, v21.4s, v31.4s
    addp v30.4s, v22.4s, v17.4s
    stp q20, q30, [x25, #160]
    ldur x28, [x11, #50]
    ldur x14, [x1, #170]
    ldur x16, [x1, #178]
    srshl v25.4s, v26.4s, v31.4s
    stp q14, q25, [x0, #448]
    lsl x26, x7, #1
    bfxil x26, x26, #4, #32
    bfxil x15, x15, #4, #32
    ldur x29, [x2, #170]
    lsl x7, x27, #1
    ldur x27, [x2, #178]
    srshl v23.4s, v3.4s, v31.4s
    addp v28.4s, v25.4s, v23.4s
    stp q12, q28, [x25, #448]
    sub v6.4s, v22.4s, v7.4s
    fmov d15, x26
    sub v4.4s, v25.4s, v8.4s
    str q6, [x9, #32]
    fmov d0, x15
    bfxil x7, x7, #4, #32
    str q4, [x9, #176]
    sub v11.4s, v8.4s, v7.4s
    str q11, [x9, #320]
    sub v13.4s, v25.4s, v22.4s
    str q13, [x9, #464]
    sub v27.4s, v4.4s, v6.4s
    str q27, [x9, #608]
    zip1 v18.2d, v15.2d, v0.2d
    bfxil x6, x6, #4, #32
    lsl x26, x17, #5
    ldur x15, [x10, #171]
    fmov d2, x7
    lsl x17, x13, #4
    ldur x7, [x10, #178]
    sub v24.4s, v17.4s, v19.4s
    sub v21.4s, v23.4s, v5.4s
    bfxil x26, x26, #4, #32
    bfxil x17, x17, #4, #32
    sub v20.4s, v5.4s, v19.4s
    mov v2.d[1], x6
    sub v26.4s, v23.4s, v17.4s
    sub v14.4s, v21.4s, v24.4s
    lsl x13, x24, #5
    ldur x6, [x11, #171]
    sub v3.4s, v30.4s, v29.4s
    stp q1, q3, [x25, #592]
    sub v12.4s, v28.4s, v10.4s
    stp q16, q12, [x25, #736]
    fmov d8, x26
    sub v7.4s, v10.4s, v29.4s
    stp q9, q7, [x25, #880]
    fmov d11, x17
    sub v25.4s, v28.4s, v30.4s
    str q25, [x25, #1040]
    bfxil x13, x13, #4, #32
    lsl x24, x28, #4
    ldur x26, [x11, #178]
    zip1 v22.2d, v8.2d, v11.2d
    bfxil x24, x24, #4, #32
    extr x17, x16, x14, #1
    fmov d13, x13
    lsl x28, x16, #6
    srshl v4.4s, v18.4s, v31.4s
    bfxil x17, x17, #4, #32
    bfxil x28, x28, #4, #32
    mov v13.d[1], x24
    extr x14, x27, x29, #1
    srshl v6.4s, v2.4s, v31.4s
    stp q19, q6, [x8, #32]
    addp v27.4s, v4.4s, v6.4s
    fmov d15, x17
    fmov d0, x28
    bfxil x14, x14, #4, #32
    lsl x13, x27, #6
    zip1 v1.2d, v15.2d, v0.2d
    bfxil x13, x13, #4, #32
    lsl x16, x15, #3
    fmov d3, x14
    lsl x24, x7, #2
    srshl v16.4s, v22.4s, v31.4s
    bfxil x16, x16, #4, #32
    ldur x29, [x1, #56]
    bfxil x24, x24, #4, #32
    ldur x17, [x1, #64]
    mov v3.d[1], x13
    lsl x28, x6, #3
    srshl v12.4s, v13.4s, v31.4s
    stp q5, q12, [x8, #320]
    addp v10.4s, v16.4s, v12.4s
    fmov d29, x16
    fmov d9, x24
    bfxil x28, x28, #4, #32
    ldur x27, [x2, #56]
    ldur x15, [x2, #64]
    lsl x14, x26, #2
    zip1 v7.2d, v29.2d, v9.2d
    bfxil x14, x14, #4, #32
    fmov d28, x28
    srshl v30.4s, v1.4s, v31.4s
    ldur x7, [x10, #57]
    ldur x13, [x10, #64]
    mov v28.d[1], x14
    srshl v25.4s, v3.4s, v31.4s
    stp q17, q25, [x8, #176]
    addp v8.4s, v30.4s, v25.4s
    ldur x6, [x11, #57]
    ldur x16, [x11, #64]
    srshl v11.4s, v7.4s, v31.4s
    extr x24, x17, x29, #1
    lsl x26, x17, #6
    ldur x28, [x1, #185]
    ldur x14, [x1, #192]
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    srshl v18.4s, v28.4s, v31.4s
    stp q23, q18, [x8, #464]
    addp v2.4s, v11.4s, v18.4s
    sub v19.4s, v30.4s, v4.4s
    sub v15.4s, v11.4s, v16.4s
    str q19, [x9, #48]
    str q15, [x9, #192]
    extr x29, x15, x27, #1
    fmov d0, x24
    fmov d22, x26
    ldur x17, [x2, #185]
    sub v13.4s, v16.4s, v4.4s
    str q13, [x9, #336]
    bfxil x29, x29, #4, #32
    sub v5.4s, v11.4s, v30.4s
    str q5, [x9, #480]
    sub v29.4s, v15.4s, v19.4s
    str q29, [x9, #624]
    lsl x27, x15, #6
    sub v9.4s, v25.4s, v6.4s
    sub v1.4s, v18.4s, v12.4s
    stp q24, q9, [x3, #32]
    zip1 v3.2d, v0.2d, v22.2d
    ldur x24, [x2, #192]
    stp q21, q1, [x3, #176]
    bfxil x27, x27, #4, #32
    lsl x26, x7, #3
    fmov d17, x29
    lsl x15, x13, #2
    ldur x7, [x10, #185]
    sub v7.4s, v12.4s, v6.4s
    stp q20, q7, [x3, #320]
    sub v28.4s, v18.4s, v25.4s
    stp q26, q28, [x3, #464]
    bfxil x26, x26, #4, #32
    sub v23.4s, v1.4s, v9.4s
    stp q14, q23, [x3, #608]
    bfxil x15, x15, #4, #32
    ldur x29, [x10, #192]
    mov v17.d[1], x27
    sub v13.4s, v8.4s, v27.4s
    lsl x13, x6, #3
    sub v5.4s, v2.4s, v10.4s
    fmov d15, x26
    ldur x27, [x11, #185]
    sub v19.4s, v10.4s, v27.4s
    fmov d29, x15
    sub v24.4s, v2.4s, v8.4s
    str q24, [x25, #1056]
    bfxil x13, x13, #4, #32
    lsl x6, x16, #2
    zip1 v0.2d, v15.2d, v29.2d
    ldur x26, [x11, #192]
    bfxil x6, x6, #4, #32
    lsl x15, x28, #5
    srshl v22.4s, v3.4s, v31.4s
    stp q4, q22, [x0, #48]
    fmov d21, x13
    lsl x16, x14, #4
    bfxil x15, x15, #4, #32
    bfxil x16, x16, #4, #32
    mov v21.d[1], x6
    srshl v12.4s, v17.4s, v31.4s
    addp v6.4s, v22.4s, v12.4s
    stp q27, q6, [x25, #48]
    lsl x28, x17, #5
    fmov d20, x15
    fmov d7, x16
    bfxil x28, x28, #4, #32
    lsl x13, x24, #4
    zip1 v18.2d, v20.2d, v7.2d
    bfxil x13, x13, #4, #32
    lsl x14, x7, #1
    srshl v25.4s, v0.4s, v31.4s
    stp q16, q25, [x0, #336]
    fmov d26, x28
    ldur x6, [x1, #71]
    ldur x17, [x1, #78]
    bfxil x14, x14, #4, #32
    bfxil x29, x29, #4, #32
    mov v26.d[1], x13
    lsl x15, x27, #1
    srshl v28.4s, v21.4s, v31.4s
    addp v1.4s, v25.4s, v28.4s
    stp q10, q1, [x25, #336]
    fmov d9, x14
    ldur x16, [x2, #71]
    fmov d14, x29
    bfxil x15, x15, #4, #32
    ldur x24, [x2, #78]
    zip1 v23.2d, v9.2d, v14.2d
    bfxil x26, x26, #4, #32
    fmov d24, x15
    ldur x7, [x10, #71]
    srshl v15.4s, v18.4s, v31.4s
    stp q30, q15, [x0, #192]
    ldur x28, [x10, #78]
    mov v24.d[1], x26
    ldur x13, [x11, #71]
    srshl v29.4s, v26.4s, v31.4s
    addp v3.4s, v15.4s, v29.4s
    stp q8, q3, [x25, #192]
    ldur x27, [x11, #78]
    ldur x14, [x1, #199]
    ldur x29, [x1, #206]
    lsl x15, x6, #5
    srshl v4.4s, v23.4s, v31.4s
    stp q11, q4, [x0, #480]
    lsl x26, x17, #4
    bfxil x15, x15, #4, #32
    bfxil x26, x26, #4, #32
    ldur x6, [x2, #199]
    srshl v17.4s, v24.4s, v31.4s
    addp v27.4s, v4.4s, v17.4s
    stp q2, q27, [x25, #480]
    lsl x17, x16, #5
    sub v20.4s, v15.4s, v22.4s
    sub v7.4s, v4.4s, v25.4s
    str q20, [x9, #64]
    fmov d0, x15
    str q7, [x9, #208]
    fmov d16, x26
    bfxil x17, x17, #4, #32
    ldur x16, [x2, #206]
    sub v21.4s, v25.4s, v22.4s
    str q21, [x9, #352]
    lsl x15, x24, #4
    sub v10.4s, v4.4s, v15.4s
    str q10, [x9, #496]
    sub v9.4s, v7.4s, v20.4s
    str q9, [x9, #640]
    ldur x26, [x10, #199]
    zip1 v14.2d, v0.2d, v16.2d
    ldur x24, [x10, #207]
    sub v18.4s, v29.4s, v12.4s
    bfxil x15, x15, #4, #32
    lsl x7, x7, #1
    sub v30.4s, v17.4s, v28.4s
    fmov d26, x17
    bfxil x7, x7, #4, #32
    bfxil x28, x28, #4, #32
    sub v8.4s, v28.4s, v12.4s
    sub v23.4s, v17.4s, v29.4s
    sub v11.4s, v30.4s, v18.4s
    mov v26.d[1], x15
    ldur x17, [x11, #199]
    sub v24.4s, v3.4s, v6.4s
    stp q13, q24, [x25, #624]
    lsl x15, x13, #1
    ldur x13, [x11, #207]
    sub v2.4s, v27.4s, v1.4s
    stp q5, q2, [x25, #768]
    sub v25.4s, v1.4s, v6.4s
    stp q19, q25, [x25, #912]
    fmov d22, x7
    sub v21.4s, v27.4s, v3.4s
    str q21, [x25, #1072]
    fmov d4, x28
    bfxil x15, x15, #4, #32
    zip1 v15.2d, v22.2d, v4.2d
    bfxil x27, x27, #4, #32
    lsl x7, x14, #3
    fmov d10, x15
    lsl x28, x29, #2
    bfxil x7, x7, #4, #32
    srshl v7.4s, v14.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v10.d[1], x27
    lsl x14, x6, #3
    fmov d20, x7
    fmov d9, x28
    srshl v0.4s, v26.4s, v31.4s
    stp q12, q0, [x8, #64]
    addp v16.4s, v7.4s, v0.4s
    bfxil x14, x14, #4, #32
    lsl x15, x16, #2
    zip1 v13.2d, v20.2d, v9.2d
    bfxil x15, x15, #4, #32
    extr x29, x24, x26, #1
    fmov d24, x14
    lsl x27, x24, #6
    srshl v5.4s, v15.4s, v31.4s
    bfxil x29, x29, #4, #32
    ldur x6, [x1, #85]
    bfxil x27, x27, #4, #32
    ldur x7, [x1, #92]
    mov v24.d[1], x15
    extr x28, x13, x17, #1
    srshl v2.4s, v10.4s, v31.4s
    stp q28, q2, [x8, #352]
    addp v1.4s, v5.4s, v2.4s
    fmov d6, x29
    fmov d19, x27
    bfxil x28, x28, #4, #32
    ldur x16, [x2, #85]
    lsl x26, x13, #6
    zip1 v25.2d, v6.2d, v19.2d
    bfxil x26, x26, #4, #32
    fmov d27, x28
    ldur x14, [x2, #92]
    srshl v3.4s, v13.4s, v31.4s
    ldur x24, [x10, #85]
    ldur x15, [x10, #93]
    mov v27.d[1], x26
    srshl v21.4s, v24.4s, v31.4s
    stp q29, q21, [x8, #208]
    addp v22.4s, v3.4s, v21.4s
    ldur x17, [x11, #85]
    ldur x29, [x11, #93]
    srshl v4.4s, v25.4s, v31.4s
    lsl x27, x6, #3
    lsl x13, x7, #2
    ldur x28, [x1, #213]
    bfxil x27, x27, #4, #32
    bfxil x13, x13, #4, #32
    ldur x26, [x1, #220]
    srshl v14.4s, v27.4s, v31.4s
    stp q17, q14, [x8, #496]
    addp v26.4s, v4.4s, v14.4s
    sub v12.4s, v3.4s, v7.4s
    sub v20.4s, v4.4s, v5.4s
    str q12, [x9, #80]
    str q20, [x9, #224]
    lsl x6, x16, #3
    fmov d9, x27
    ldur x7, [x2, #213]
    fmov d15, x13
    sub v10.4s, v5.4s, v7.4s
    str q10, [x9, #368]
    bfxil x6, x6, #4, #32
    sub v28.4s, v4.4s, v3.4s
    str q28, [x9, #512]
    sub v6.4s, v20.4s, v12.4s
    str q6, [x9, #656]
    lsl x16, x14, #2
    sub v19.4s, v21.4s, v0.4s
    sub v13.4s, v14.4s, v2.4s
    stp q18, q19, [x3, #64]
    zip1 v24.2d, v9.2d, v15.2d
    stp q30, q13, [x3, #208]
    ldur x27, [x2, #220]
    bfxil x16, x16, #4, #32
    extr x13, x15, x24, #1
    ldur x14, [x10, #214]
    fmov d29, x6
    lsl x24, x15, #6
    ldur x6, [x10, #221]
    sub v25.4s, v2.4s, v0.4s
    stp q8, q25, [x3, #352]
    sub v27.4s, v14.4s, v21.4s
    stp q23, q27, [x3, #496]
    bfxil x13, x13, #4, #32
    sub v17.4s, v13.4s, v19.4s
    stp q11, q17, [x3, #640]
    bfxil x24, x24, #4, #32
    mov v29.d[1], x16
    sub v10.4s, v22.4s, v16.4s
    extr x15, x29, x17, #1
    ldur x16, [x11, #214]
    sub v28.4s, v26.4s, v1.4s
    fmov d20, x13
    sub v12.4s, v1.4s, v16.4s
    fmov d6, x24
    sub v18.4s, v26.4s, v22.4s
    str q18, [x25, #1088]
    bfxil x15, x15, #4, #32
    lsl x17, x29, #6
    ldur x13, [x11, #221]
    zip1 v9.2d, v20.2d, v6.2d
    bfxil x17, x17, #4, #32
    lsl x24, x28, #1
    srshl v15.4s, v24.4s, v31.4s
    stp q7, q15, [x0, #80]
    fmov d30, x15
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    mov v30.d[1], x17
    lsl x29, x7, #1
    srshl v2.4s, v29.4s, v31.4s
    addp v0.4s, v15.4s, v2.4s
    stp q16, q0, [x25, #80]
    fmov d8, x24
    fmov d25, x26
    bfxil x29, x29, #4, #32
    zip1 v14.2d, v8.2d, v25.2d
    bfxil x27, x27, #4, #32
    lsl x28, x14, #5
    fmov d21, x29
    lsl x15, x6, #4
    srshl v23.4s, v9.4s, v31.4s
    stp q5, q23, [x0, #368]
    ldur x17, [x1, #99]
    bfxil x28, x28, #4, #32
    bfxil x15, x15, #4, #32
    ldur x7, [x1, #106]
    mov v21.d[1], x27
    lsl x24, x16, #5
    fmov d27, x28
    ldur x26, [x2, #99]
    srshl v13.4s, v30.4s, v31.4s
    addp v19.4s, v23.4s, v13.4s
    stp q1, q19, [x25, #368]
    fmov d11, x15
    bfxil x24, x24, #4, #32
    lsl x14, x13, #4
    zip1 v17.2d, v27.2d, v11.2d
    ldur x29, [x2, #106]
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #100]
    fmov d18, x24
    ldur x27, [x10, #107]
    srshl v20.4s, v14.4s, v31.4s
    stp q3, q20, [x0, #224]
    mov v18.d[1], x14
    ldur x16, [x11, #100]
    srshl v6.4s, v21.4s, v31.4s
    addp v24.4s, v20.4s, v6.4s
    stp q22, q24, [x25, #224]
    ldur x28, [x11, #107]
    ldur x15, [x1, #227]
    ldur x13, [x1, #235]
    srshl v7.4s, v17.4s, v31.4s
    stp q4, q7, [x0, #512]
    lsl x24, x17, #1
    bfxil x24, x24, #4, #32
    bfxil x7, x7, #4, #32
    ldur x14, [x2, #227]
    lsl x17, x26, #1
    ldur x26, [x2, #235]
    srshl v29.4s, v18.4s, v31.4s
    addp v16.4s, v7.4s, v29.4s
    stp q26, q16, [x25, #512]
    sub v8.4s, v20.4s, v15.4s
    fmov d25, x24
    sub v9.4s, v7.4s, v23.4s
    str q8, [x9, #96]
    fmov d5, x7
    bfxil x17, x17, #4, #32
    str q9, [x9, #240]
    sub v30.4s, v23.4s, v15.4s
    str q30, [x9, #384]
    sub v1.4s, v7.4s, v20.4s
    str q1, [x9, #528]
    sub v27.4s, v9.4s, v8.4s
    str q27, [x9, #672]
    zip1 v11.2d, v25.2d, v5.2d
    bfxil x29, x29, #4, #32
    lsl x24, x6, #5
    ldur x7, [x10, #228]
    fmov d14, x17
    lsl x6, x27, #4
    ldur x17, [x10, #235]
    sub v3.4s, v6.4s, v2.4s
    sub v21.4s, v29.4s, v13.4s
    bfxil x24, x24, #4, #32
    bfxil x6, x6, #4, #32
    sub v22.4s, v13.4s, v2.4s
    mov v14.d[1], x29
    sub v17.4s, v29.4s, v6.4s
    sub v4.4s, v21.4s, v3.4s
    lsl x27, x16, #5
    ldur x29, [x11, #228]
    sub v18.4s, v24.4s, v0.4s
    stp q10, q18, [x25, #656]
    sub v26.4s, v16.4s, v19.4s
    stp q28, q26, [x25, #800]
    fmov d23, x24
    sub v15.4s, v19.4s, v0.4s
    stp q12, q15, [x25, #944]
    fmov d30, x6
    sub v7.4s, v16.4s, v24.4s
    str q7, [x25, #1104]
    bfxil x27, x27, #4, #32
    lsl x16, x28, #4
    ldur x24, [x11, #235]
    zip1 v20.2d, v23.2d, v30.2d
    bfxil x16, x16, #4, #32
    extr x6, x13, x15, #1
    fmov d1, x27
    lsl x28, x13, #6
    srshl v9.4s, v11.4s, v31.4s
    bfxil x6, x6, #4, #32
    bfxil x28, x28, #4, #32
    mov v1.d[1], x16
    extr x15, x26, x14, #1
    srshl v8.4s, v14.4s, v31.4s
    stp q2, q8, [x8, #96]
    addp v27.4s, v9.4s, v8.4s
    fmov d25, x6
    fmov d5, x28
    bfxil x15, x15, #4, #32
    lsl x27, x26, #6
    zip1 v10.2d, v25.2d, v5.2d
    bfxil x27, x27, #4, #32
    lsl x13, x7, #3
    fmov d18, x15
    lsl x16, x17, #2
    srshl v28.4s, v20.4s, v31.4s
    bfxil x13, x13, #4, #32
    ldur x14, [x1, #113]
    bfxil x16, x16, #4, #32
    ldur x6, [x1, #121]
    mov v18.d[1], x27
    lsl x28, x29, #3
    srshl v26.4s, v1.4s, v31.4s
    stp q13, q26, [x8, #384]
    addp v19.4s, v28.4s, v26.4s
    fmov d0, x13
    fmov d12, x16
    bfxil x28, x28, #4, #32
    ldur x26, [x2, #113]
    ldur x7, [x2, #121]
    lsl x15, x24, #2
    zip1 v15.2d, v0.2d, v12.2d
    bfxil x15, x15, #4, #32
    fmov d16, x28
    srshl v24.4s, v10.4s, v31.4s
    ldur x17, [x10, #114]
    ldur x27, [x10, #121]
    mov v16.d[1], x15
    srshl v7.4s, v18.4s, v31.4s
    stp q6, q7, [x8, #240]
    addp v23.4s, v24.4s, v7.4s
    ldur x29, [x11, #114]
    srshl v30.4s, v15.4s, v31.4s
    ldur x13, [x11, #121]
    extr x16, x6, x14, #1
    lsl x24, x6, #6
    bfxil x16, x16, #4, #32
    ldur x28, [x1, #242]
    bfxil x24, x24, #4, #32
    ldur x15, [x1, #249]
    srshl v11.4s, v16.4s, v31.4s
    stp q29, q11, [x8, #528]
    addp v14.4s, v30.4s, v11.4s
    sub v2.4s, v24.4s, v9.4s
    sub v25.4s, v30.4s, v28.4s
    str q2, [x9, #112]
    str q25, [x9, #256]
    extr x14, x7, x26, #1
    fmov d5, x16
    fmov d20, x24
    sub v1.4s, v28.4s, v9.4s
    str q1, [x9, #400]
    bfxil x14, x14, #4, #32
    ldur x6, [x2, #242]
    sub v13.4s, v30.4s, v24.4s
    str q13, [x9, #544]
    sub v0.4s, v25.4s, v2.4s
    str q0, [x9, #688]
    lsl x26, x7, #6
    sub v12.4s, v7.4s, v8.4s
    sub v10.4s, v11.4s, v26.4s
    stp q3, q12, [x3, #96]
    zip1 v18.2d, v5.2d, v20.2d
    stp q21, q10, [x3, #240]
    bfxil x26, x26, #4, #32
    ldur x16, [x2, #249]
    fmov d6, x14
    lsl x24, x17, #3
    lsl x7, x27, #2
    sub v15.4s, v26.4s, v8.4s
    stp q22, q15, [x3, #384]
    sub v16.4s, v11.4s, v7.4s
    stp q17, q16, [x3, #528]
    sub v29.4s, v10.4s, v12.4s
    stp q4, q29, [x3, #672]
    bfxil x24, x24, #4, #32
    ldur x14, [x10, #242]
    bfxil x7, x7, #4, #32
    mov v6.d[1], x26
    ldr x17, [x10, #248]
    lsr x17, x17, #8
    sub v1.4s, v23.4s, v27.4s
    sub v13.4s, v14.4s, v19.4s
    lsl x27, x29, #3
    sub v25.4s, v19.4s, v27.4s
    fmov d2, x24
    sub v0.4s, v14.4s, v23.4s
    str q0, [x25, #1120]
    fmov d3, x7
    ldur x26, [x11, #242]
    bfxil x27, x27, #4, #32
    lsl x29, x13, #2
    zip1 v5.2d, v2.2d, v3.2d
    srshl v20.4s, v18.4s, v31.4s
    stp q9, q20, [x0, #112]
    bfxil x29, x29, #4, #32
    fmov d21, x27
    lsl x24, x28, #5
    ldr x7, [x11, #248]
    lsr x7, x7, #8
    lsl x13, x15, #4
    bfxil x24, x24, #4, #32
    bfxil x13, x13, #4, #32
    mov v21.d[1], x29
    srshl v26.4s, v6.4s, v31.4s
    str q26, [x8, #128]
    addp v8.4s, v20.4s, v26.4s
    stp q27, q8, [x25, #112]
    lsl x27, x6, #5
    fmov d22, x24
    fmov d15, x13
    bfxil x27, x27, #4, #32
    lsl x28, x16, #4
    zip1 v11.2d, v22.2d, v15.2d
    srshl v7.4s, v5.4s, v31.4s
    stp q28, q7, [x0, #400]
    bfxil x28, x28, #4, #32
    fmov d17, x27
    lsl x15, x14, #1
    bfxil x15, x15, #4, #32
    bfxil x17, x17, #4, #32
    mov v17.d[1], x28
    srshl v16.4s, v21.4s, v31.4s
    str q16, [x8, #416]
    addp v10.4s, v7.4s, v16.4s
    stp q19, q10, [x25, #400]
    lsl x29, x26, #1
    fmov d12, x15
    fmov d4, x17
    bfxil x29, x29, #4, #32
    zip1 v29.2d, v12.2d, v4.2d
    bfxil x7, x7, #4, #32
    fmov d0, x29
    srshl v2.4s, v11.4s, v31.4s
    stp q24, q2, [x0, #256]
    mov v0.d[1], x7
    srshl v3.4s, v17.4s, v31.4s
    str q3, [x8, #272]
    addp v18.4s, v2.4s, v3.4s
    stp q23, q18, [x25, #256]
    srshl v9.4s, v29.4s, v31.4s
    stp q30, q9, [x0, #544]
    srshl v6.4s, v0.4s, v31.4s
    str q6, [x8, #560]
    addp v27.4s, v9.4s, v6.4s
    stp q14, q27, [x25, #544]
    sub v22.4s, v2.4s, v20.4s
    sub v15.4s, v9.4s, v7.4s
    str q22, [x9, #128]
    str q15, [x9, #272]
    sub v5.4s, v7.4s, v20.4s
    str q5, [x9, #416]
    sub v28.4s, v9.4s, v2.4s
    str q28, [x9, #560]
    sub v21.4s, v15.4s, v22.4s
    str q21, [x9, #704]
    sub v19.4s, v3.4s, v26.4s
    sub v12.4s, v6.4s, v16.4s
    str q19, [x3, #128]
    str q12, [x3, #272]
    sub v4.4s, v16.4s, v26.4s
    str q4, [x3, #416]
    sub v11.4s, v6.4s, v3.4s
    str q11, [x3, #560]
    sub v24.4s, v12.4s, v19.4s
    str q24, [x3, #704]
    sub v17.4s, v18.4s, v8.4s
    stp q1, q17, [x25, #688]
    sub v23.4s, v27.4s, v10.4s
    stp q13, q23, [x25, #832]
    sub v29.4s, v10.4s, v8.4s
    stp q25, q29, [x25, #976]
    sub v30.4s, v27.4s, v18.4s
    str q30, [x25, #1136]
    ret
.p2align 5
.Lsingle_wk_project_joint:
    sub x3, x1, #864
    ldp q0, q1, [x1, #-864]
    ldp q9, q10, [x1, #-144]
    ldp q2, q3, [x1, #-832]
    ldp q11, q12, [x1, #-112]
    ldp q4, q5, [x1, #-800]
    ldp q13, q14, [x1, #-80]
    ldp q6, q7, [x1, #-768]
    ldp q15, q16, [x1, #-48]
    ldr q8, [x3, #128]
    ldur q17, [x1, #-16]
    addp v18.4s, v0.4s, v9.4s
    addp v19.4s, v1.4s, v10.4s
    sub x2, x1, #544
    stp q18, q19, [x2, #0]
    addp v20.4s, v2.4s, v11.4s
    addp v21.4s, v3.4s, v12.4s
    stp q20, q21, [x2, #32]
    addp v22.4s, v4.4s, v13.4s
    addp v23.4s, v5.4s, v14.4s
    stp q22, q23, [x2, #64]
    addp v24.4s, v6.4s, v15.4s
    addp v25.4s, v7.4s, v16.4s
    stp q24, q25, [x2, #96]
    addp v26.4s, v8.4s, v17.4s
    str q26, [x2, #128]
    sub x3, x0, #1488
    sub x1, x1, #400
    ldr q18, [x1, #400]
    ldr q19, [x1, #688]
    ldr q20, [x1, #1248]
    ldr q21, [x1, #1536]
    ldr q23, [x1, #2096]
    ldr q24, [x1, #2384]
    ldr q28, [x1, #2944]
    ldr q29, [x1, #3232]
    ldr q22, [x1, #3792]
    ldr q25, [x1, #4080]
    ldr q26, [x1, #4640]
    ldr q27, [x1, #4928]
    ldr q30, [x1, #5488]
    ldr q31, [x1, #5776]
    add v19.2d, v19.2d, v20.2d
    sub v20.2d, v19.2d, v23.2d
    ldr q23, [x1, #6336]
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #6624]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    ldp w4, w5, [x1, #-144]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    ldp w6, w7, [x1, #-128]
    sub v26.2d, v29.2d, v27.2d
    ldp x26, x27, [x3, #352]
    add v29.2d, v26.2d, v25.2d
    ldr q25, [x1, #720]
    ldr q27, [x1, #1280]
    ldp w8, w9, [x1, #-112]
    ldp x28, x29, [x3, #-352]
    sub v30.2d, v18.2d, v30.2d
    add x26, x26, x28
    ldr q18, [x1, #1568]
    ldp w10, w11, [x1, #-96]
    add x27, x27, x29
    add v31.2d, v31.2d, v23.2d
    add v23.2d, v19.2d, v30.2d
    str q28, [x0, #288]
    ldr q28, [x1, #2128]
    ldp w23, w24, [x1, #-136]
    sub v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #2416]
    ldp w12, w13, [x1, #-80]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    smsubl x28, w4, w23, x26
    ldp w14, w15, [x1, #-64]
    add v26.2d, v26.2d, v22.2d
    ldr q22, [x1, #432]
    add v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #2976]
    ldp w16, w17, [x1, #-48]
    add v26.2d, v26.2d, v19.2d
    ldr q19, [x1, #3264]
    sub v20.2d, v20.2d, v31.2d
    str q29, [x0, #1728]
    ldr q29, [x1, #3824]
    smsubl x29, w5, w23, x27
    ldp w19, w20, [x1, #-32]
    sub v26.2d, v26.2d, v31.2d
    ldr q31, [x1, #4112]
    add v25.2d, v25.2d, v27.2d
    ldr q27, [x1, #4672]
    ldp w21, w22, [x1, #-16]
    str q23, [x0, #576]
    smsubl x26, w22, w24, x26
    ldr q23, [x1, #4960]
    smsubl x29, w4, w24, x29
    sub v28.2d, v25.2d, v28.2d
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v25.2d, v24.2d
    smsubl x26, w21, w23, x26
    smlal v20.2d, v0.2s, v9.2s
    add v24.2d, v28.2d, v22.2d
    smsubl x27, w22, w23, x27
    add v18.2d, v18.2d, v21.2d
    ldr q21, [x1, #5520]
    str q30, [x0, #1440]
    ldr q30, [x1, #5808]
    smsubl x26, w20, w24, x26
    smlal2 v26.2d, v0.4s, v17.4s
    add v22.2d, v22.2d, v18.2d
    smsubl x27, w21, w24, x27
    smlal v26.2d, v1.2s, v17.2s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6368]
    smlal2 v26.2d, v1.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    add v18.2d, v31.2d, v18.2d
    smlal v26.2d, v2.2s, v16.2s
    smsubl x26, w19, w23, x26
    sub v27.2d, v19.2d, v27.2d
    smlal2 v26.2d, v2.4s, v15.4s
    smsubl x27, w20, w23, x27
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #6656]
    add v31.2d, v19.2d, v31.2d
    smlal v26.2d, v3.2s, v15.2s
    smsubl x26, w17, w24, x26
    smlal2 v26.2d, v3.4s, v14.4s
    sub v22.2d, v22.2d, v21.2d
    str q24, [x0, #320]
    smsubl x27, w19, w24, x27
    ldr q24, [x1, #960]
    ldp w23, w24, [x1, #-88]
    add v21.2d, v25.2d, v22.2d
    smlal v26.2d, v4.2s, v14.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #1104]
    smlal2 v26.2d, v4.4s, v13.4s
    smsubl x27, w17, w23, x27
    smlal v26.2d, v5.2s, v13.2s
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #1808]
    smlal2 v26.2d, v5.4s, v12.4s
    smsubl x26, w15, w24, x26
    smlal v26.2d, v6.2s, v12.2s
    add v28.2d, v28.2d, v22.2d
    ldr q22, [x1, #1952]
    smsubl x27, w16, w24, x27
    smlal2 v26.2d, v6.4s, v11.4s
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v27.2d, v18.2d
    str q31, [x0, #1760]
    ldr q31, [x1, #2656]
    ldp w23, w24, [x1, #-72]
    add v28.2d, v28.2d, v27.2d
    ldr q27, [x1, #2800]
    smlal v26.2d, v7.2s, v11.2s
    add v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #3504]
    smlal2 v26.2d, v7.4s, v10.4s
    smsubl x26, w14, w23, x26
    sub v28.2d, v28.2d, v30.2d
    str q21, [x0, #608]
    ldr q21, [x1, #3648]
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4352]
    smsubl x27, w15, w23, x27
    smlal v26.2d, v8.2s, v10.2s
    add v29.2d, v29.2d, v23.2d
    ldr q23, [x1, #4496]
    smsubl x26, w13, w24, x26
    smsubl x27, w14, w24, x27
    smlal2 v26.2d, v8.4s, v9.4s
    sub v31.2d, v29.2d, v31.2d
    ldp w23, w24, [x1, #-56]
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5200]
    str q18, [x0, #1472]
    ldr q18, [x1, #5344]
    smsubl x26, w12, w23, x26
    smlal v28.2d, v0.2s, v10.2s
    smsubl x27, w13, w23, x27
    add v22.2d, v22.2d, v25.2d
    add v25.2d, v31.2d, v24.2d
    str q20, [x0, #864]
    ldr q20, [x1, #6048]
    smsubl x26, w11, w24, x26
    smlal2 v28.2d, v0.4s, v9.4s
    add v24.2d, v24.2d, v22.2d
    str q26, [x0, #1152]
    ldr q26, [x1, #7040]
    smlal v28.2d, v1.2s, v9.2s
    add v21.2d, v21.2d, v30.2d
    smsubl x27, w12, w24, x27
    smlal2 v19.2d, v1.4s, v17.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v23.2d, v22.2d
    smlal v19.2d, v2.2s, v17.2s
    smsubl x26, w10, w23, x26
    sub v30.2d, v21.2d, v27.2d
    sub v27.2d, v21.2d, v18.2d
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v2.4s, v16.4s
    add v21.2d, v27.2d, v23.2d
    smsubl x26, w9, w24, x26
    smlal v19.2d, v3.2s, v16.2s
    sub v18.2d, v24.2d, v20.2d
    str q25, [x0, #2448]
    smlal2 v19.2d, v3.4s, v15.4s
    add v23.2d, v29.2d, v18.2d
    smsubl x27, w10, w24, x27
    ldr q20, [x1, #1600]
    ldp w23, w24, [x1, #-24]
    smlal v19.2d, v4.2s, v15.2s
    sub v25.2d, v22.2d, v26.2d
    ldr q24, [x1, #1312]
    smlal2 v19.2d, v4.4s, v14.4s
    smsubl x26, w8, w23, x26
    add v22.2d, v30.2d, v25.2d
    smlal v19.2d, v5.2s, v14.2s
    smsubl x27, w9, w23, x27
    add v26.2d, v31.2d, v18.2d
    smlal2 v19.2d, v5.4s, v13.4s
    smsubl x26, w7, w24, x26
    add v31.2d, v27.2d, v25.2d
    add v18.2d, v26.2d, v30.2d
    smlal v19.2d, v6.2s, v13.2s
    ldr q27, [x1, #2160]
    smsubl x27, w8, w24, x27
    add v25.2d, v31.2d, v29.2d
    ldr q26, [x1, #2448]
    smlal2 v19.2d, v6.4s, v12.4s
    str q21, [x0, #3168]
    ldp w23, w24, [x1, #-8]
    smlal v19.2d, v7.2s, v12.2s
    ldr q30, [x1, #752]
    ldr q31, [x1, #3296]
    ldr q29, [x1, #3856]
    ldr q21, [x1, #4144]
    str q23, [x0, #2592]
    smsubl x26, w6, w23, x26
    ldr q23, [x1, #464]
    smlal2 v19.2d, v7.4s, v11.4s
    smsubl x27, w7, w23, x27
    smsubl x26, w5, w24, x26
    smlal v19.2d, v8.2s, v11.2s
    smlal2 v19.2d, v8.4s, v10.4s
    add v30.2d, v30.2d, v24.2d
    ldr q24, [x1, #3008]
    smsubl x27, w6, w24, x27
    sub v27.2d, v30.2d, v27.2d
    sub v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #4704]
    str q22, [x0, #3024]
    ldr q22, [x1, #4992]
    add v20.2d, v20.2d, v24.2d
    fmov d24, x28
    mov v24.d[1], x29
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5552]
    str q28, [x0, #896]
    ldr q28, [x1, #5840]
    add v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #6400]
    str q19, [x0, #1184]
    ldr q19, [x1, #6688]
    sub v26.2d, v31.2d, v26.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v25.2d, v25.2d, v22.2d
    add v22.2d, v27.2d, v23.2d
    add v23.2d, v23.2d, v20.2d
    add v20.2d, v21.2d, v20.2d
    str q18, [x0, #2736]
    ldr q18, [x1, #784]
    ldp x28, x29, [x3, #-336]
    add v21.2d, v31.2d, v21.2d
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #1344]
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    add v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #1632]
    str q25, [x0, #2880]
    add v25.2d, v30.2d, v23.2d
    add x27, x27, x29
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #2192]
    str q22, [x0, #352]
    ldr q22, [x1, #2480]
    smsubl x28, w8, w23, x26
    add v27.2d, v27.2d, v23.2d
    add v23.2d, v26.2d, v20.2d
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #496]
    smsubl x29, w9, w23, x27
    add v27.2d, v27.2d, v26.2d
    ldr q26, [x1, #3040]
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #3328]
    sub v27.2d, v27.2d, v28.2d
    smsubl x28, w7, w24, x28
    str q21, [x0, #1792]
    ldr q21, [x1, #3888]
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4176]
    add v24.2d, v18.2d, v24.2d
    ldr q18, [x1, #4736]
    str q25, [x0, #640]
    ldr q25, [x1, #5024]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v24.2d, v19.2d
    smsubl x28, w10, w23, x28
    sub v22.2d, v24.2d, v22.2d
    smlal v27.2d, v0.2s, v11.2s
    smsubl x29, w11, w23, x29
    add v24.2d, v19.2d, v20.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #5584]
    str q23, [x0, #1504]
    smsubl x28, w9, w24, x28
    ldr q23, [x1, #5872]
    smsubl x29, w10, w24, x29
    smlal2 v27.2d, v0.4s, v10.4s
    add v20.2d, v20.2d, v29.2d
    smlal v27.2d, v1.2s, v10.2s
    add v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #6432]
    ldp w23, w24, [x1, #-40]
    smlal2 v27.2d, v1.4s, v9.4s
    smsubl x28, w12, w23, x28
    add v29.2d, v28.2d, v29.2d
    smlal v27.2d, v2.2s, v9.2s
    smsubl x29, w13, w23, x29
    sub v18.2d, v30.2d, v18.2d
    smlal2 v31.2d, v2.4s, v17.4s
    smsubl x28, w11, w24, x28
    sub v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #6720]
    add v28.2d, v30.2d, v28.2d
    smsubl x29, w12, w24, x29
    smlal v31.2d, v3.2s, v17.2s
    str q24, [x0, #384]
    smlal2 v31.2d, v3.4s, v16.4s
    sub v24.2d, v20.2d, v26.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w14, w23, x28
    add v20.2d, v22.2d, v24.2d
    ldr q26, [x1, #976]
    smlal v31.2d, v4.2s, v16.2s
    smsubl x29, w15, w23, x29
    add v23.2d, v23.2d, v21.2d
    ldr q21, [x1, #1120]
    smlal2 v31.2d, v4.4s, v15.4s
    smlal v31.2d, v5.2s, v15.2s
    smsubl x28, w13, w24, x28
    smlal2 v31.2d, v5.4s, v14.4s
    sub v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #1824]
    smsubl x29, w14, w24, x29
    smlal v31.2d, v6.2s, v14.2s
    add v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #1968]
    smlal2 v31.2d, v6.4s, v13.4s
    ldp w23, w24, [x1, #-72]
    add v30.2d, v30.2d, v29.2d
    add v29.2d, v18.2d, v29.2d
    str q28, [x0, #1824]
    ldr q28, [x1, #2672]
    add v19.2d, v19.2d, v18.2d
    ldr q18, [x1, #2816]
    smlal v31.2d, v7.2s, v13.2s
    smsubl x28, w16, w23, x28
    smlal2 v31.2d, v7.4s, v12.4s
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3520]
    sub v19.2d, v19.2d, v23.2d
    str q20, [x0, #672]
    ldr q20, [x1, #3664]
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4368]
    smsubl x29, w17, w23, x29
    smlal v31.2d, v8.2s, v12.2s
    smsubl x28, w15, w24, x28
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #4512]
    smsubl x29, w16, w24, x29
    smlal2 v31.2d, v8.4s, v11.4s
    sub v28.2d, v21.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w19, w23, x28
    sub v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #5216]
    str q29, [x0, #1536]
    ldr q29, [x1, #5360]
    smsubl x29, w20, w23, x29
    smlal v19.2d, v0.2s, v12.2s
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    smsubl x28, w17, w24, x28
    str q27, [x0, #928]
    ldr q27, [x1, #6064]
    add v26.2d, v26.2d, v24.2d
    smlal2 v19.2d, v0.4s, v11.4s
    smsubl x29, w19, w24, x29
    str q31, [x0, #1216]
    ldr q31, [x1, #7056]
    smlal v19.2d, v1.2s, v11.2s
    add v20.2d, v20.2d, v23.2d
    smlal2 v19.2d, v1.4s, v10.4s
    ldp w23, w24, [x1, #-104]
    add v23.2d, v25.2d, v24.2d
    smsubl x28, w21, w23, x28
    smlal v19.2d, v2.2s, v10.2s
    sub v24.2d, v20.2d, v18.2d
    smlal2 v19.2d, v2.4s, v9.4s
    smsubl x29, w22, w23, x29
    sub v18.2d, v20.2d, v29.2d
    smsubl x28, w20, w24, x28
    add v20.2d, v18.2d, v25.2d
    smlal v19.2d, v3.2s, v9.2s
    sub v29.2d, v26.2d, v27.2d
    smlal2 v30.2d, v3.4s, v17.4s
    smsubl x29, w21, w24, x29
    add v25.2d, v21.2d, v29.2d
    ldr q26, [x1, #1664]
    str q22, [x0, #2464]
    smlal v30.2d, v4.2s, v17.2s
    ldp w23, w24, [x1, #-120]
    sub v27.2d, v23.2d, v31.2d
    ldr q22, [x1, #1376]
    smlal2 v30.2d, v4.4s, v16.4s
    smsubl x26, w4, w23, x26
    add v23.2d, v24.2d, v27.2d
    smlal v30.2d, v5.2s, v16.2s
    smsubl x27, w5, w23, x27
    add v29.2d, v28.2d, v29.2d
    smlal2 v30.2d, v5.4s, v15.4s
    ldr q31, [x1, #816]
    smsubl x28, w22, w24, x28
    add v28.2d, v18.2d, v27.2d
    smlal v30.2d, v6.2s, v15.2s
    add v18.2d, v29.2d, v24.2d
    ldr q29, [x1, #3360]
    smsubl x27, w4, w24, x27
    add v27.2d, v28.2d, v21.2d
    smlal2 v30.2d, v6.4s, v14.4s
    ldr q24, [x1, #2224]
    ldr q28, [x1, #2512]
    str q20, [x0, #3184]
    smlal v30.2d, v7.2s, v14.2s
    ldp w23, w24, [x1, #-136]
    ldr q21, [x1, #3920]
    ldr q20, [x1, #4208]
    smsubl x26, w6, w23, x26
    str q25, [x0, #2608]
    ldr q25, [x1, #528]
    smlal2 v30.2d, v7.4s, v13.4s
    smlal v30.2d, v8.2s, v13.2s
    add v31.2d, v31.2d, v22.2d
    ldr q22, [x1, #3072]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v12.4s
    smsubl x26, w5, w24, x26
    sub v24.2d, v31.2d, v24.2d
    smsubl x27, w6, w24, x27
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4768]
    str q23, [x0, #3040]
    ldr q23, [x1, #5056]
    add v26.2d, v26.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    sub v27.2d, v27.2d, v22.2d
    ldr q22, [x1, #5616]
    str q19, [x0, #960]
    ldr q19, [x1, #5904]
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #6464]
    str q30, [x0, #1248]
    ldr q30, [x1, #6752]
    sub v28.2d, v29.2d, v28.2d
    sub v29.2d, v29.2d, v23.2d
    fmov d23, x26
    mov v23.d[1], x27
    str q27, [x0, #2896]
    add v27.2d, v24.2d, v25.2d
    add v25.2d, v25.2d, v26.2d
    add v26.2d, v20.2d, v26.2d
    add v20.2d, v29.2d, v20.2d
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #848]
    ldp x28, x29, [x3, #-320]
    sub v22.2d, v25.2d, v22.2d
    ldr q25, [x1, #1408]
    str q27, [x0, #416]
    ldr q27, [x1, #1696]
    ldp x26, x27, [x3, #384]
    add v19.2d, v19.2d, v21.2d
    add v21.2d, v31.2d, v22.2d
    add x26, x26, x28
    add x27, x27, x29
    sub v26.2d, v26.2d, v30.2d
    ldr q30, [x1, #2256]
    str q18, [x0, #2752]
    ldr q18, [x1, #2544]
    smsubl x28, w8, w23, x26
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #560]
    smsubl x29, w9, w23, x27
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #3104]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #3392]
    sub v24.2d, v24.2d, v19.2d
    smsubl x28, w7, w24, x28
    str q20, [x0, #1856]
    ldr q20, [x1, #3952]
    sub v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #4240]
    add v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #4800]
    str q21, [x0, #704]
    ldr q21, [x1, #5088]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x1, #-120]
    sub v30.2d, v23.2d, v30.2d
    smsubl x28, w6, w23, x28
    sub v23.2d, v23.2d, v18.2d
    smlal v24.2d, v0.2s, v13.2s
    smsubl x29, w7, w23, x29
    add v18.2d, v30.2d, v26.2d
    add v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #5648]
    str q22, [x0, #1568]
    smsubl x28, w5, w24, x28
    ldr q22, [x1, #5936]
    smsubl x29, w6, w24, x29
    smlal2 v24.2d, v0.4s, v12.4s
    add v26.2d, v26.2d, v27.2d
    smlal v24.2d, v1.2s, v12.2s
    add v20.2d, v31.2d, v20.2d
    ldr q31, [x1, #6496]
    ldp w23, w24, [x1, #-104]
    smlal2 v24.2d, v1.4s, v11.4s
    smsubl x28, w4, w23, x28
    add v27.2d, v19.2d, v27.2d
    smlal v24.2d, v2.2s, v11.2s
    smsubl x29, w5, w23, x29
    sub v25.2d, v20.2d, v25.2d
    smlal2 v24.2d, v2.4s, v10.4s
    smsubl x26, w22, w24, x26
    sub v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #6784]
    add v19.2d, v20.2d, v19.2d
    smsubl x29, w4, w24, x29
    smlal v24.2d, v3.2s, v10.2s
    str q18, [x0, #448]
    smlal2 v24.2d, v3.4s, v9.4s
    sub v18.2d, v26.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w21, w23, x26
    add v26.2d, v23.2d, v18.2d
    ldr q28, [x1, #992]
    smlal v24.2d, v4.2s, v9.2s
    smsubl x27, w22, w23, x27
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #1136]
    smlal2 v29.2d, v4.4s, v17.4s
    smlal v29.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    smlal2 v29.2d, v5.4s, v16.4s
    sub v27.2d, v27.2d, v21.2d
    ldr q21, [x1, #1840]
    smsubl x27, w21, w24, x27
    smlal v29.2d, v6.2s, v16.2s
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1984]
    smlal2 v29.2d, v6.4s, v15.4s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v27.2d
    add v27.2d, v25.2d, v27.2d
    str q19, [x0, #1888]
    ldr q19, [x1, #2688]
    add v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #2832]
    smlal v29.2d, v7.2s, v15.2s
    smsubl x26, w19, w23, x26
    smlal2 v29.2d, v7.4s, v14.4s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3536]
    sub v30.2d, v30.2d, v22.2d
    str q26, [x0, #736]
    ldr q26, [x1, #3680]
    sub v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #4384]
    smsubl x27, w20, w23, x27
    smlal v29.2d, v8.2s, v14.2s
    smsubl x26, w17, w24, x26
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #4528]
    smsubl x27, w19, w24, x27
    smlal2 v29.2d, v8.4s, v13.4s
    sub v19.2d, v31.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w16, w23, x26
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #5232]
    str q27, [x0, #1600]
    ldr q27, [x1, #5376]
    smsubl x27, w17, w23, x27
    smlal v30.2d, v0.2s, v14.2s
    add v18.2d, v18.2d, v23.2d
    add v23.2d, v19.2d, v28.2d
    smsubl x26, w15, w24, x26
    str q24, [x0, #992]
    ldr q24, [x1, #6080]
    add v28.2d, v28.2d, v18.2d
    smlal2 v30.2d, v0.4s, v13.4s
    smsubl x27, w16, w24, x27
    str q29, [x0, #1280]
    ldr q29, [x1, #7072]
    smlal v30.2d, v1.2s, v13.2s
    add v26.2d, v26.2d, v22.2d
    smlal2 v30.2d, v1.4s, v12.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v21.2d, v18.2d
    smsubl x26, w14, w23, x26
    smlal v30.2d, v2.2s, v12.2s
    sub v18.2d, v26.2d, v25.2d
    smlal2 v30.2d, v2.4s, v11.4s
    smsubl x27, w15, w23, x27
    sub v25.2d, v26.2d, v27.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v25.2d, v21.2d
    smlal v30.2d, v3.2s, v11.2s
    sub v27.2d, v28.2d, v24.2d
    smlal2 v30.2d, v3.4s, v10.4s
    smsubl x27, w14, w24, x27
    add v21.2d, v31.2d, v27.2d
    ldr q28, [x1, #1728]
    str q23, [x0, #2480]
    smlal v30.2d, v4.2s, v10.2s
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v22.2d, v29.2d
    ldr q23, [x1, #1440]
    smlal2 v30.2d, v4.4s, v9.4s
    smsubl x26, w12, w23, x26
    add v22.2d, v18.2d, v24.2d
    smlal v30.2d, v5.2s, v9.2s
    smsubl x27, w13, w23, x27
    add v29.2d, v19.2d, v27.2d
    smlal2 v20.2d, v5.4s, v17.4s
    smsubl x26, w11, w24, x26
    add v19.2d, v25.2d, v24.2d
    add v27.2d, v29.2d, v18.2d
    smlal v20.2d, v6.2s, v17.2s
    ldr q25, [x1, #2288]
    smsubl x27, w12, w24, x27
    add v29.2d, v19.2d, v31.2d
    ldr q24, [x1, #2576]
    smlal2 v20.2d, v6.4s, v16.4s
    str q26, [x0, #3200]
    ldp w23, w24, [x1, #-8]
    smlal v20.2d, v7.2s, v16.2s
    ldr q19, [x1, #880]
    ldr q31, [x1, #3424]
    ldr q18, [x1, #3984]
    ldr q26, [x1, #4272]
    str q21, [x0, #2624]
    smsubl x26, w10, w23, x26
    ldr q21, [x1, #592]
    smlal2 v20.2d, v7.4s, v15.4s
    smsubl x27, w11, w23, x27
    smsubl x26, w9, w24, x26
    smlal v20.2d, v8.2s, v15.2s
    smlal2 v20.2d, v8.4s, v14.4s
    add v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #3136]
    smsubl x27, w10, w24, x27
    sub v25.2d, v19.2d, v25.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #4832]
    str q22, [x0, #3056]
    ldr q22, [x1, #5120]
    add v28.2d, v28.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    sub v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #5680]
    str q30, [x0, #1024]
    ldr q30, [x1, #5968]
    add v31.2d, v31.2d, v18.2d
    ldr q18, [x1, #6528]
    str q20, [x0, #1312]
    ldr q20, [x1, #6816]
    sub v24.2d, v31.2d, v24.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v26.2d, v28.2d
    str q27, [x0, #2768]
    ldr q27, [x1, #912]
    ldp x28, x29, [x3, #-304]
    add v26.2d, v31.2d, v26.2d
    sub v21.2d, v21.2d, v23.2d
    ldr q23, [x1, #1472]
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1760]
    str q29, [x0, #2912]
    add v29.2d, v19.2d, v21.2d
    add x27, x27, x29
    sub v28.2d, v28.2d, v20.2d
    ldr q20, [x1, #2320]
    str q22, [x0, #480]
    ldr q22, [x1, #2608]
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v21.2d
    add v21.2d, v24.2d, v28.2d
    add v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #624]
    smsubl x29, w13, w23, x27
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #3168]
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #3456]
    sub v25.2d, v25.2d, v30.2d
    smsubl x28, w11, w24, x28
    str q26, [x0, #1920]
    ldr q26, [x1, #4016]
    sub v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #4304]
    add v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #4864]
    str q29, [x0, #768]
    ldr q29, [x1, #5152]
    smsubl x29, w12, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v20.2d, v27.2d, v20.2d
    smsubl x28, w14, w23, x28
    sub v27.2d, v27.2d, v22.2d
    smlal v25.2d, v0.2s, v15.2s
    smsubl x29, w15, w23, x29
    add v22.2d, v20.2d, v28.2d
    add v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5712]
    str q21, [x0, #1632]
    smsubl x28, w13, w24, x28
    ldr q21, [x1, #6000]
    smsubl x29, w14, w24, x29
    smlal2 v25.2d, v0.4s, v14.4s
    add v28.2d, v28.2d, v18.2d
    smlal v25.2d, v1.2s, v14.2s
    add v19.2d, v19.2d, v26.2d
    ldr q26, [x1, #6560]
    ldp w23, w24, [x1, #-40]
    smlal2 v25.2d, v1.4s, v13.4s
    smsubl x28, w16, w23, x28
    add v18.2d, v30.2d, v18.2d
    smlal v25.2d, v2.2s, v13.2s
    smsubl x29, w17, w23, x29
    sub v23.2d, v19.2d, v23.2d
    smlal2 v25.2d, v2.4s, v12.4s
    smsubl x28, w15, w24, x28
    sub v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6848]
    add v30.2d, v19.2d, v30.2d
    smsubl x29, w16, w24, x29
    smlal v25.2d, v3.2s, v12.2s
    str q22, [x0, #512]
    smlal2 v25.2d, v3.4s, v11.4s
    sub v22.2d, v28.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w19, w23, x28
    add v28.2d, v27.2d, v22.2d
    ldr q24, [x1, #1008]
    smlal v25.2d, v4.2s, v11.2s
    smsubl x29, w20, w23, x29
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #1152]
    smlal2 v25.2d, v4.4s, v10.4s
    smlal v25.2d, v5.2s, v10.2s
    smsubl x28, w17, w24, x28
    smlal2 v25.2d, v5.4s, v9.4s
    sub v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1856]
    smsubl x29, w19, w24, x29
    smlal v25.2d, v6.2s, v9.2s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #2000]
    smlal2 v31.2d, v6.4s, v17.4s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q30, [x0, #1952]
    ldr q30, [x1, #2704]
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #2848]
    smlal v31.2d, v7.2s, v17.2s
    smsubl x28, w21, w23, x28
    smlal2 v31.2d, v7.4s, v16.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3552]
    sub v20.2d, v20.2d, v21.2d
    str q28, [x0, #800]
    ldr q28, [x1, #3696]
    sub v19.2d, v19.2d, v21.2d
    ldr q21, [x1, #4400]
    smsubl x29, w22, w23, x29
    smlal v31.2d, v8.2s, v16.2s
    smsubl x28, w20, w24, x28
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #4544]
    smsubl x29, w21, w24, x29
    smlal2 v31.2d, v8.4s, v15.4s
    sub v30.2d, v26.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w4, w23, x26
    sub v26.2d, v26.2d, v23.2d
    ldr q23, [x1, #5248]
    str q18, [x0, #1664]
    ldr q18, [x1, #5392]
    smsubl x27, w5, w23, x27
    smlal v20.2d, v0.2s, v16.2s
    add v22.2d, v22.2d, v27.2d
    add v27.2d, v30.2d, v24.2d
    smsubl x28, w22, w24, x28
    str q25, [x0, #1056]
    ldr q25, [x1, #6096]
    add v24.2d, v24.2d, v22.2d
    smlal2 v20.2d, v0.4s, v15.4s
    smsubl x27, w4, w24, x27
    str q31, [x0, #1344]
    ldr q31, [x1, #7088]
    smlal v20.2d, v1.2s, v15.2s
    add v28.2d, v28.2d, v21.2d
    smlal2 v20.2d, v1.4s, v14.4s
    ldp w23, w24, [x1, #-104]
    add v21.2d, v29.2d, v22.2d
    smsubl x26, w6, w23, x26
    smlal v20.2d, v2.2s, v14.2s
    sub v22.2d, v28.2d, v23.2d
    smlal2 v20.2d, v2.4s, v13.4s
    smsubl x27, w7, w23, x27
    sub v28.2d, v28.2d, v18.2d
    smsubl x26, w5, w24, x26
    add v29.2d, v28.2d, v29.2d
    smlal v20.2d, v3.2s, v13.2s
    sub v23.2d, v24.2d, v25.2d
    smlal2 v20.2d, v3.4s, v12.4s
    smsubl x27, w6, w24, x27
    add v18.2d, v26.2d, v23.2d
    ldr q24, [x1, #1792]
    str q27, [x0, #2496]
    smlal v20.2d, v4.2s, v12.2s
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v21.2d, v31.2d
    ldr q27, [x1, #1504]
    smlal2 v20.2d, v4.4s, v11.4s
    smsubl x26, w8, w23, x26
    add v21.2d, v22.2d, v25.2d
    smlal v20.2d, v5.2s, v11.2s
    smsubl x27, w9, w23, x27
    add v31.2d, v30.2d, v23.2d
    smlal2 v20.2d, v5.4s, v10.4s
    ldr q30, [x1, #944]
    smsubl x26, w7, w24, x26
    add v23.2d, v28.2d, v25.2d
    smlal v20.2d, v6.2s, v10.2s
    add v28.2d, v31.2d, v22.2d
    ldr q25, [x1, #3488]
    smsubl x27, w8, w24, x27
    add v31.2d, v23.2d, v26.2d
    smlal2 v20.2d, v6.4s, v9.4s
    ldr q22, [x1, #2352]
    ldr q23, [x1, #2640]
    str q29, [x0, #3216]
    smlal v20.2d, v7.2s, v9.2s
    ldp w23, w24, [x1, #-136]
    ldr q26, [x1, #4048]
    ldr q29, [x1, #4336]
    smsubl x26, w10, w23, x26
    str q18, [x0, #2640]
    ldr q18, [x1, #656]
    smlal2 v19.2d, v7.4s, v17.4s
    smlal v19.2d, v8.2s, v17.2s
    add v30.2d, v30.2d, v27.2d
    ldr q27, [x1, #3200]
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v8.4s, v16.4s
    smsubl x26, w9, w24, x26
    sub v22.2d, v30.2d, v22.2d
    smsubl x27, w10, w24, x27
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4896]
    str q21, [x0, #3072]
    ldr q21, [x1, #5184]
    add v24.2d, v24.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5744]
    str q20, [x0, #1088]
    ldr q20, [x1, #6032]
    add v25.2d, v25.2d, v26.2d
    ldr q26, [x1, #6592]
    str q19, [x0, #1376]
    ldr q19, [x1, #6880]
    sub v23.2d, v25.2d, v23.2d
    sub v25.2d, v25.2d, v21.2d
    fmov d21, x26
    mov v21.d[1], x27
    str q31, [x0, #2928]
    add v31.2d, v22.2d, v18.2d
    add v18.2d, v18.2d, v24.2d
    add v24.2d, v29.2d, v24.2d
    add v29.2d, v25.2d, v29.2d
    sub v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #704]
    ldp x28, x29, [x3, #-288]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1264]
    str q31, [x0, #544]
    ldr q31, [x1, #1552]
    ldp x26, x27, [x3, #416]
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v30.2d, v18.2d
    add x26, x26, x28
    sub v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #2112]
    add x27, x27, x29
    str q28, [x0, #2784]
    ldr q28, [x1, #2400]
    add v22.2d, v22.2d, v18.2d
    add v18.2d, v23.2d, v24.2d
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #416]
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #2960]
    smsubl x29, w13, w23, x27
    add v25.2d, v25.2d, v30.2d
    ldr q30, [x1, #3248]
    sub v22.2d, v22.2d, v20.2d
    str q29, [x0, #1984]
    ldr q29, [x1, #3808]
    sub v25.2d, v25.2d, v20.2d
    ldr q20, [x1, #4096]
    smsubl x28, w11, w24, x28
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #4656]
    str q26, [x0, #832]
    smsubl x29, w12, w24, x29
    sub v19.2d, v21.2d, v19.2d
    ldp w23, w24, [x1, #-120]
    sub v26.2d, v21.2d, v28.2d
    ldr q21, [x1, #4944]
    smsubl x28, w10, w23, x28
    smsubl x29, w11, w23, x29
    smlal v22.2d, v0.2s, v17.2s
    add v28.2d, v19.2d, v24.2d
    str q18, [x0, #1696]
    ldr q18, [x1, #5504]
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    add v31.2d, v31.2d, v23.2d
    smlal2 v22.2d, v0.4s, v16.4s
    ext v0.16b, v0.16b, v0.16b, #8
    add v23.2d, v24.2d, v31.2d
    ldr q24, [x1, #5792]
    smlal v22.2d, v1.2s, v16.2s
    ldp w23, w24, [x1, #-104]
    smlal2 v22.2d, v1.4s, v15.4s
    ext v1.16b, v1.16b, v1.16b, #8
    smsubl x28, w8, w23, x28
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6352]
    add v31.2d, v20.2d, v31.2d
    smlal v22.2d, v2.2s, v15.2s
    smsubl x29, w9, w23, x29
    smlal2 v22.2d, v2.4s, v14.4s
    ext v2.16b, v2.16b, v2.16b, #8
    smsubl x28, w7, w24, x28
    sub v27.2d, v30.2d, v27.2d
    str q28, [x0, #304]
    ldr q28, [x1, #6640]
    sub v30.2d, v30.2d, v21.2d
    add v21.2d, v30.2d, v20.2d
    smsubl x29, w8, w24, x29
    smlal v22.2d, v3.2s, v14.2s
    smlal2 v22.2d, v3.4s, v13.4s
    ext v3.16b, v3.16b, v3.16b, #8
    sub v20.2d, v23.2d, v18.2d
    ldp w23, w24, [x1, #-88]
    smlal v22.2d, v4.2s, v13.2s
    add v23.2d, v26.2d, v20.2d
    smsubl x28, w6, w23, x28
    ldr q18, [x1, #1024]
    smlal2 v22.2d, v4.4s, v12.4s
    ext v4.16b, v4.16b, v4.16b, #8
    smsubl x29, w7, w23, x29
    smlal v22.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v24.2d, v24.2d, v29.2d
    ldr q29, [x1, #1168]
    smsubl x29, w6, w24, x29
    smlal2 v22.2d, v5.4s, v11.4s
    ext v5.16b, v5.16b, v5.16b, #8
    sub v28.2d, v31.2d, v28.2d
    ldr q31, [x1, #1872]
    smlal v22.2d, v6.2s, v11.2s
    ldp w23, w24, [x1, #-72]
    smlal2 v22.2d, v6.4s, v10.4s
    ext v6.16b, v6.16b, v6.16b, #8
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #2016]
    str q21, [x0, #1744]
    add v21.2d, v27.2d, v28.2d
    smsubl x28, w4, w23, x28
    add v30.2d, v30.2d, v28.2d
    ldr q28, [x1, #2720]
    smlal v22.2d, v7.2s, v10.2s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #2864]
    smsubl x29, w5, w23, x29
    smlal2 v22.2d, v7.4s, v9.4s
    ext v7.16b, v7.16b, v7.16b, #8
    add v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #3568]
    str q23, [x0, #592]
    ldr q23, [x1, #3712]
    smsubl x26, w22, w24, x26
    sub v19.2d, v19.2d, v24.2d
    sub v24.2d, v30.2d, v24.2d
    ldr q30, [x1, #4416]
    smlal v22.2d, v8.2s, v9.2s
    smsubl x29, w4, w24, x29
    ldp w23, w24, [x1, #-56]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #4560]
    smlal2 v25.2d, v8.4s, v17.4s
    ext v8.16b, v8.16b, v8.16b, #8
    sub v28.2d, v29.2d, v28.2d
    smsubl x26, w21, w23, x26
    str q21, [x0, #1456]
    ldr q21, [x1, #5264]
    smsubl x27, w22, w23, x27
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5408]
    smsubl x26, w20, w24, x26
    smlal2 v19.2d, v0.4s, v9.4s
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v28.2d, v18.2d
    smsubl x27, w21, w24, x27
    str q22, [x0, #1120]
    ldr q22, [x1, #6112]
    smlal v19.2d, v0.2s, v9.2s
    add v18.2d, v18.2d, v20.2d
    ldp w23, w24, [x1, #-40]
    str q25, [x0, #1408]
    ldr q25, [x1, #7104]
    smlal2 v24.2d, v1.4s, v17.4s
    add v23.2d, v23.2d, v30.2d
    smlal v24.2d, v1.2s, v17.2s
    smsubl x26, w19, w23, x26
    add v30.2d, v31.2d, v20.2d
    smlal2 v24.2d, v2.4s, v16.4s
    smsubl x27, w20, w23, x27
    sub v21.2d, v23.2d, v21.2d
    sub v20.2d, v23.2d, v27.2d
    smsubl x26, w17, w24, x26
    smlal v24.2d, v2.2s, v16.2s
    add v23.2d, v20.2d, v31.2d
    smlal2 v24.2d, v3.4s, v15.4s
    smsubl x27, w19, w24, x27
    sub v27.2d, v18.2d, v22.2d
    smlal v24.2d, v3.2s, v15.2s
    add v31.2d, v29.2d, v27.2d
    str q26, [x0, #2512]
    ldp w23, w24, [x1, #-24]
    ldr q18, [x1, #1584]
    smsubl x26, w16, w23, x26
    ldr q22, [x1, #1296]
    smlal2 v24.2d, v4.4s, v14.4s
    smlal v24.2d, v4.2s, v14.2s
    sub v26.2d, v30.2d, v25.2d
    smsubl x27, w17, w23, x27
    smlal2 v24.2d, v5.4s, v13.4s
    add v25.2d, v21.2d, v26.2d
    smsubl x26, w15, w24, x26
    add v30.2d, v28.2d, v27.2d
    add v28.2d, v20.2d, v26.2d
    smlal v24.2d, v5.2s, v13.2s
    add v27.2d, v30.2d, v21.2d
    smlal2 v24.2d, v6.4s, v12.4s
    smsubl x27, w16, w24, x27
    add v28.2d, v28.2d, v29.2d
    ldr q20, [x1, #2144]
    smlal v24.2d, v6.2s, v12.2s
    ldr q26, [x1, #736]
    ldr q30, [x1, #3280]
    str q23, [x0, #3232]
    ldp w23, w24, [x1, #-8]
    smlal2 v24.2d, v7.4s, v11.4s
    ldr q21, [x1, #2432]
    ldr q29, [x1, #3840]
    smsubl x26, w14, w23, x26
    ldr q23, [x1, #4128]
    str q31, [x0, #2656]
    ldr q31, [x1, #448]
    smlal v24.2d, v7.2s, v11.2s
    smsubl x27, w15, w23, x27
    smlal2 v24.2d, v8.4s, v10.4s
    smsubl x26, w13, w24, x26
    add v22.2d, v26.2d, v22.2d
    ldr q26, [x1, #2992]
    smlal v24.2d, v8.2s, v10.2s
    smsubl x27, w14, w24, x27
    sub v20.2d, v22.2d, v20.2d
    sub v22.2d, v22.2d, v21.2d
    ldr q21, [x1, #4688]
    add v18.2d, v18.2d, v26.2d
    ldr q26, [x1, #4976]
    str q25, [x0, #3088]
    fmov d25, x28
    mov v25.d[1], x29
    sub v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #5536]
    str q19, [x0, #880]
    ldr q19, [x1, #5824]
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6384]
    str q24, [x0, #1168]
    ldr q24, [x1, #6672]
    sub v21.2d, v30.2d, v21.2d
    sub v30.2d, v30.2d, v26.2d
    fmov d26, x26
    mov v26.d[1], x27
    sub v28.2d, v28.2d, v26.2d
    add v26.2d, v20.2d, v31.2d
    add v31.2d, v31.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q27, [x0, #2800]
    ldr q27, [x1, #768]
    ldp x28, x29, [x3, #-272]
    add v23.2d, v30.2d, v23.2d
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1328]
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #1616]
    str q28, [x0, #2944]
    add v28.2d, v22.2d, v31.2d
    add x27, x27, x29
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #2176]
    str q26, [x0, #336]
    ldr q26, [x1, #2464]
    smsubl x28, w16, w23, x26
    add v31.2d, v20.2d, v31.2d
    add v20.2d, v21.2d, v18.2d
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #480]
    smsubl x29, w17, w23, x27
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #3024]
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3312]
    sub v31.2d, v31.2d, v19.2d
    smsubl x28, w15, w24, x28
    str q23, [x0, #1776]
    ldr q23, [x1, #3872]
    sub v30.2d, v30.2d, v19.2d
    ldr q19, [x1, #4160]
    add v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #4720]
    str q28, [x0, #624]
    ldr q28, [x1, #5008]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v27.2d, v24.2d
    smsubl x28, w19, w23, x28
    sub v27.2d, v27.2d, v26.2d
    smlal2 v31.2d, v0.4s, v10.4s
    smsubl x29, w20, w23, x29
    add v26.2d, v24.2d, v18.2d
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #5568]
    str q20, [x0, #1488]
    smsubl x28, w17, w24, x28
    ldr q20, [x1, #5856]
    smsubl x29, w19, w24, x29
    smlal v31.2d, v0.2s, v10.2s
    add v18.2d, v18.2d, v29.2d
    smlal2 v31.2d, v1.4s, v9.4s
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #6416]
    ldp w23, w24, [x1, #-40]
    smlal v31.2d, v1.2s, v9.2s
    smsubl x28, w21, w23, x28
    add v29.2d, v19.2d, v29.2d
    smlal2 v30.2d, v2.4s, v17.4s
    smsubl x29, w22, w23, x29
    sub v25.2d, v22.2d, v25.2d
    smlal v30.2d, v2.2s, v17.2s
    smsubl x28, w20, w24, x28
    sub v22.2d, v22.2d, v28.2d
    ldr q28, [x1, #6704]
    add v19.2d, v22.2d, v19.2d
    smsubl x29, w21, w24, x29
    smlal2 v30.2d, v3.4s, v16.4s
    str q26, [x0, #368]
    smlal v30.2d, v3.2s, v16.2s
    sub v26.2d, v18.2d, v21.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w4, w23, x26
    add v18.2d, v27.2d, v26.2d
    ldr q21, [x1, #1040]
    smlal2 v30.2d, v4.4s, v15.4s
    smsubl x27, w5, w23, x27
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #1184]
    smlal v30.2d, v4.2s, v15.2s
    smlal2 v30.2d, v5.4s, v14.4s
    smsubl x28, w22, w24, x28
    smlal v30.2d, v5.2s, v14.2s
    sub v29.2d, v29.2d, v28.2d
    ldr q28, [x1, #1888]
    smsubl x27, w4, w24, x27
    smlal2 v30.2d, v6.4s, v13.4s
    add v24.2d, v24.2d, v26.2d
    ldr q26, [x1, #2032]
    smlal v30.2d, v6.2s, v13.2s
    ldp w23, w24, [x1, #-72]
    add v22.2d, v22.2d, v29.2d
    add v29.2d, v25.2d, v29.2d
    str q19, [x0, #1808]
    ldr q19, [x1, #2736]
    add v24.2d, v24.2d, v25.2d
    ldr q25, [x1, #2880]
    smlal2 v30.2d, v7.4s, v12.4s
    smsubl x26, w6, w23, x26
    smlal v30.2d, v7.2s, v12.2s
    add v22.2d, v22.2d, v27.2d
    ldr q27, [x1, #3584]
    sub v24.2d, v24.2d, v20.2d
    str q18, [x0, #656]
    ldr q18, [x1, #3728]
    sub v22.2d, v22.2d, v20.2d
    ldr q20, [x1, #4432]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v11.4s
    smsubl x26, w5, w24, x26
    add v23.2d, v23.2d, v28.2d
    ldr q28, [x1, #4576]
    smsubl x27, w6, w24, x27
    smlal v30.2d, v8.2s, v11.2s
    sub v19.2d, v23.2d, v19.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w8, w23, x26
    sub v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #5280]
    str q29, [x0, #1520]
    ldr q29, [x1, #5424]
    smsubl x27, w9, w23, x27
    smlal2 v24.2d, v0.4s, v11.4s
    add v26.2d, v26.2d, v27.2d
    add v27.2d, v19.2d, v21.2d
    smsubl x26, w7, w24, x26
    str q31, [x0, #912]
    ldr q31, [x1, #6128]
    add v21.2d, v21.2d, v26.2d
    smlal v24.2d, v0.2s, v11.2s
    smsubl x27, w8, w24, x27
    str q30, [x0, #1200]
    ldr q30, [x1, #7120]
    smlal2 v24.2d, v1.4s, v10.4s
    add v18.2d, v18.2d, v20.2d
    smlal v24.2d, v1.2s, v10.2s
    ldp w23, w24, [x1, #-104]
    add v20.2d, v28.2d, v26.2d
    smsubl x26, w10, w23, x26
    smlal2 v24.2d, v2.4s, v9.4s
    sub v26.2d, v18.2d, v25.2d
    smlal v24.2d, v2.2s, v9.2s
    smsubl x27, w11, w23, x27
    sub v25.2d, v18.2d, v29.2d
    smsubl x26, w9, w24, x26
    add v29.2d, v25.2d, v28.2d
    smlal2 v22.2d, v3.4s, v17.4s
    sub v28.2d, v21.2d, v31.2d
    smlal v22.2d, v3.2s, v17.2s
    smsubl x27, w10, w24, x27
    add v18.2d, v23.2d, v28.2d
    ldr q21, [x1, #1648]
    str q27, [x0, #2528]
    smlal2 v22.2d, v4.4s, v16.4s
    ldp w23, w24, [x1, #-120]
    sub v31.2d, v20.2d, v30.2d
    ldr q27, [x1, #1360]
    smlal v22.2d, v4.2s, v16.2s
    smsubl x26, w12, w23, x26
    add v20.2d, v26.2d, v31.2d
    smlal2 v22.2d, v5.4s, v15.4s
    smsubl x27, w13, w23, x27
    add v30.2d, v19.2d, v28.2d
    smlal v22.2d, v5.2s, v15.2s
    ldr q19, [x1, #800]
    smsubl x26, w11, w24, x26
    add v28.2d, v25.2d, v31.2d
    smlal2 v22.2d, v6.4s, v14.4s
    add v26.2d, v30.2d, v26.2d
    ldr q25, [x1, #3344]
    smsubl x27, w12, w24, x27
    add v31.2d, v28.2d, v23.2d
    smlal v22.2d, v6.2s, v14.2s
    ldr q28, [x1, #2208]
    ldr q30, [x1, #2496]
    str q29, [x0, #3248]
    smlal2 v22.2d, v7.4s, v13.4s
    ldp w23, w24, [x1, #-136]
    ldr q23, [x1, #3904]
    ldr q29, [x1, #4192]
    smsubl x26, w14, w23, x26
    str q18, [x0, #2672]
    ldr q18, [x1, #512]
    smlal v22.2d, v7.2s, v13.2s
    smlal2 v22.2d, v8.4s, v12.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3056]
    smsubl x27, w15, w23, x27
    smlal v22.2d, v8.2s, v12.2s
    smsubl x26, w13, w24, x26
    sub v28.2d, v19.2d, v28.2d
    smsubl x27, w14, w24, x27
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4752]
    str q20, [x0, #3104]
    ldr q20, [x1, #5040]
    add v21.2d, v21.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5600]
    str q24, [x0, #944]
    ldr q24, [x1, #5888]
    add v23.2d, v25.2d, v23.2d
    ldr q25, [x1, #6448]
    str q22, [x0, #1232]
    ldr q22, [x1, #6736]
    sub v30.2d, v23.2d, v30.2d
    sub v23.2d, v23.2d, v20.2d
    fmov d20, x26
    mov v20.d[1], x27
    str q31, [x0, #2960]
    add v31.2d, v28.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    add v21.2d, v29.2d, v21.2d
    add v29.2d, v23.2d, v29.2d
    sub v26.2d, v26.2d, v20.2d
    ldr q20, [x1, #832]
    ldp x28, x29, [x3, #-256]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1392]
    str q31, [x0, #400]
    ldr q31, [x1, #1680]
    ldp x26, x27, [x3, #448]
    add v24.2d, v24.2d, v25.2d
    add v25.2d, v19.2d, v18.2d
    add x26, x26, x28
    add x27, x27, x29
    sub v22.2d, v21.2d, v22.2d
    ldr q21, [x1, #2240]
    str q26, [x0, #2816]
    ldr q26, [x1, #2528]
    smsubl x28, w16, w23, x26
    add v28.2d, v28.2d, v18.2d
    add v18.2d, v30.2d, v22.2d
    add v23.2d, v23.2d, v22.2d
    ldr q22, [x1, #544]
    smsubl x29, w17, w23, x27
    add v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #3088]
    add v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #3376]
    sub v28.2d, v28.2d, v24.2d
    smsubl x28, w15, w24, x28
    str q29, [x0, #1840]
    ldr q29, [x1, #3936]
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #4224]
    add v20.2d, v20.2d, v27.2d
    ldr q27, [x1, #4784]
    str q25, [x0, #688]
    ldr q25, [x1, #5072]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x1, #-120]
    sub v21.2d, v20.2d, v21.2d
    smsubl x28, w14, w23, x28
    sub v20.2d, v20.2d, v26.2d
    smlal2 v28.2d, v0.4s, v12.4s
    smsubl x29, w15, w23, x29
    add v26.2d, v21.2d, v22.2d
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #5632]
    str q18, [x0, #1552]
    smsubl x28, w13, w24, x28
    ldr q18, [x1, #5920]
    smsubl x29, w14, w24, x29
    smlal v28.2d, v0.2s, v12.2s
    add v22.2d, v22.2d, v31.2d
    smlal2 v28.2d, v1.4s, v11.4s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6480]
    ldp w23, w24, [x1, #-104]
    smlal v28.2d, v1.2s, v11.2s
    smsubl x28, w12, w23, x28
    add v31.2d, v24.2d, v31.2d
    smlal2 v28.2d, v2.4s, v10.4s
    smsubl x29, w13, w23, x29
    sub v27.2d, v19.2d, v27.2d
    smlal v28.2d, v2.2s, v10.2s
    smsubl x28, w11, w24, x28
    sub v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #6768]
    add v24.2d, v19.2d, v24.2d
    smsubl x29, w12, w24, x29
    smlal2 v28.2d, v3.4s, v9.4s
    str q26, [x0, #432]
    smlal v28.2d, v3.2s, v9.2s
    sub v26.2d, v22.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w10, w23, x28
    add v22.2d, v20.2d, v26.2d
    ldr q30, [x1, #1056]
    smlal2 v23.2d, v4.4s, v17.4s
    smsubl x29, w11, w23, x29
    add v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1200]
    smlal v23.2d, v4.2s, v17.2s
    smlal2 v23.2d, v5.4s, v16.4s
    smsubl x28, w9, w24, x28
    smlal v23.2d, v5.2s, v16.2s
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1904]
    smsubl x29, w10, w24, x29
    smlal2 v23.2d, v6.4s, v15.4s
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #2048]
    smlal v23.2d, v6.2s, v15.2s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v31.2d
    add v31.2d, v27.2d, v31.2d
    str q24, [x0, #1872]
    ldr q24, [x1, #2752]
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #2896]
    smlal2 v23.2d, v7.4s, v14.4s
    smsubl x28, w8, w23, x28
    smlal v23.2d, v7.2s, v14.2s
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #3600]
    sub v21.2d, v21.2d, v18.2d
    str q22, [x0, #720]
    ldr q22, [x1, #3744]
    sub v18.2d, v19.2d, v18.2d
    ldr q19, [x1, #4448]
    smsubl x29, w9, w23, x29
    smlal2 v23.2d, v8.4s, v13.4s
    smsubl x28, w7, w24, x28
    add v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #4592]
    smsubl x29, w8, w24, x29
    smlal v23.2d, v8.2s, v13.2s
    sub v24.2d, v29.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w6, w23, x28
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5296]
    str q31, [x0, #1584]
    ldr q31, [x1, #5440]
    smsubl x29, w7, w23, x29
    smlal2 v21.2d, v0.4s, v13.4s
    add v26.2d, v26.2d, v20.2d
    add v20.2d, v24.2d, v30.2d
    smsubl x28, w5, w24, x28
    str q28, [x0, #976]
    ldr q28, [x1, #6144]
    add v30.2d, v30.2d, v26.2d
    smlal v21.2d, v0.2s, v13.2s
    smsubl x29, w6, w24, x29
    str q23, [x0, #1264]
    ldr q23, [x1, #7136]
    smlal2 v21.2d, v1.4s, v12.4s
    add v22.2d, v22.2d, v19.2d
    smlal v21.2d, v1.2s, v12.2s
    ldp w23, w24, [x1, #-40]
    add v19.2d, v25.2d, v26.2d
    smsubl x28, w4, w23, x28
    smlal2 v21.2d, v2.4s, v11.4s
    sub v26.2d, v22.2d, v27.2d
    smlal v21.2d, v2.2s, v11.2s
    smsubl x29, w5, w23, x29
    sub v27.2d, v22.2d, v31.2d
    smsubl x26, w22, w24, x26
    add v22.2d, v27.2d, v25.2d
    smlal2 v21.2d, v3.4s, v10.4s
    sub v31.2d, v30.2d, v28.2d
    smlal v21.2d, v3.2s, v10.2s
    smsubl x29, w4, w24, x29
    add v25.2d, v29.2d, v31.2d
    ldr q30, [x1, #1712]
    str q20, [x0, #2544]
    smlal2 v21.2d, v4.4s, v9.4s
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #1424]
    smlal v21.2d, v4.2s, v9.2s
    smsubl x26, w21, w23, x26
    add v28.2d, v26.2d, v19.2d
    smlal2 v18.2d, v5.4s, v17.4s
    smsubl x27, w22, w23, x27
    add v20.2d, v24.2d, v31.2d
    smlal v18.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    add v24.2d, v27.2d, v19.2d
    add v31.2d, v20.2d, v26.2d
    smlal2 v18.2d, v6.4s, v16.4s
    ldr q27, [x1, #2272]
    smsubl x27, w21, w24, x27
    add v24.2d, v24.2d, v29.2d
    ldr q19, [x1, #2560]
    smlal v18.2d, v6.2s, v16.2s
    str q22, [x0, #3264]
    ldp w23, w24, [x1, #-8]
    smlal2 v18.2d, v7.4s, v15.4s
    ldr q20, [x1, #864]
    ldr q26, [x1, #3408]
    ldr q29, [x1, #3968]
    ldr q22, [x1, #4256]
    str q25, [x0, #2688]
    smsubl x26, w19, w23, x26
    ldr q25, [x1, #576]
    smlal v18.2d, v7.2s, v15.2s
    smsubl x27, w20, w23, x27
    smsubl x26, w17, w24, x26
    smlal2 v18.2d, v8.4s, v14.4s
    smlal v18.2d, v8.2s, v14.2s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3120]
    smsubl x27, w19, w24, x27
    sub v27.2d, v20.2d, v27.2d
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #4816]
    str q28, [x0, #3120]
    ldr q28, [x1, #5104]
    add v30.2d, v30.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    sub v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #5664]
    str q21, [x0, #1008]
    ldr q21, [x1, #5952]
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #6512]
    str q18, [x0, #1296]
    ldr q18, [x1, #6800]
    sub v19.2d, v26.2d, v19.2d
    sub v26.2d, v26.2d, v28.2d
    fmov d28, x26
    mov v28.d[1], x27
    sub v24.2d, v24.2d, v28.2d
    add v28.2d, v27.2d, v25.2d
    add v25.2d, v25.2d, v30.2d
    add v30.2d, v22.2d, v30.2d
    str q31, [x0, #2832]
    ldr q31, [x1, #896]
    ldp x28, x29, [x3, #-240]
    add v22.2d, v26.2d, v22.2d
    sub v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #1456]
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    add v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #1744]
    str q24, [x0, #2976]
    add v24.2d, v20.2d, v25.2d
    add x27, x27, x29
    sub v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #2304]
    str q28, [x0, #464]
    ldr q28, [x1, #2592]
    smsubl x28, w21, w23, x26
    add v27.2d, v27.2d, v25.2d
    add v25.2d, v19.2d, v30.2d
    add v30.2d, v26.2d, v30.2d
    ldr q26, [x1, #608]
    smsubl x29, w22, w23, x27
    add v27.2d, v27.2d, v19.2d
    ldr q19, [x1, #3152]
    add v30.2d, v30.2d, v20.2d
    ldr q20, [x1, #3440]
    sub v27.2d, v27.2d, v21.2d
    smsubl x28, w20, w24, x28
    str q22, [x0, #1904]
    ldr q22, [x1, #4000]
    sub v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #4288]
    add v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #4848]
    str q24, [x0, #752]
    ldr q24, [x1, #5136]
    smsubl x29, w21, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v18.2d, v31.2d, v18.2d
    smsubl x26, w4, w23, x26
    sub v31.2d, v31.2d, v28.2d
    smlal2 v27.2d, v0.4s, v14.4s
    smsubl x27, w5, w23, x27
    add v28.2d, v18.2d, v26.2d
    add v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #5696]
    str q25, [x0, #1616]
    smsubl x28, w22, w24, x28
    ldr q25, [x1, #5984]
    smsubl x27, w4, w24, x27
    smlal v27.2d, v0.2s, v14.2s
    add v26.2d, v26.2d, v29.2d
    smlal2 v27.2d, v1.4s, v13.4s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #6544]
    ldp w23, w24, [x1, #-40]
    smlal v27.2d, v1.2s, v13.2s
    smsubl x26, w6, w23, x26
    add v29.2d, v21.2d, v29.2d
    smlal2 v27.2d, v2.4s, v12.4s
    smsubl x27, w7, w23, x27
    sub v23.2d, v20.2d, v23.2d
    smlal v27.2d, v2.2s, v12.2s
    smsubl x26, w5, w24, x26
    sub v20.2d, v20.2d, v24.2d
    ldr q24, [x1, #6832]
    add v21.2d, v20.2d, v21.2d
    smsubl x27, w6, w24, x27
    smlal2 v27.2d, v3.4s, v11.4s
    str q28, [x0, #496]
    smlal v27.2d, v3.2s, v11.2s
    sub v28.2d, v26.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w8, w23, x26
    add v26.2d, v31.2d, v28.2d
    ldr q19, [x1, #1072]
    smlal2 v27.2d, v4.4s, v10.4s
    smsubl x27, w9, w23, x27
    add v25.2d, v25.2d, v22.2d
    ldr q22, [x1, #1216]
    smlal v27.2d, v4.2s, v10.2s
    smlal2 v27.2d, v5.4s, v9.4s
    smsubl x26, w7, w24, x26
    smlal v27.2d, v5.2s, v9.2s
    sub v29.2d, v29.2d, v24.2d
    ldr q24, [x1, #1920]
    smsubl x27, w8, w24, x27
    smlal2 v30.2d, v6.4s, v17.4s
    add v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #2064]
    smlal v30.2d, v6.2s, v17.2s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v29.2d
    add v29.2d, v23.2d, v29.2d
    str q21, [x0, #1936]
    ldr q21, [x1, #2768]
    add v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #2912]
    smlal2 v30.2d, v7.4s, v16.4s
    smsubl x26, w10, w23, x26
    smlal v30.2d, v7.2s, v16.2s
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x1, #3616]
    sub v18.2d, v18.2d, v25.2d
    str q26, [x0, #784]
    ldr q26, [x1, #3760]
    sub v20.2d, v20.2d, v25.2d
    ldr q25, [x1, #4464]
    smsubl x27, w11, w23, x27
    smlal2 v30.2d, v8.4s, v15.4s
    smsubl x26, w9, w24, x26
    add v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #4608]
    smsubl x27, w10, w24, x27
    smlal v30.2d, v8.2s, v15.2s
    sub v21.2d, v22.2d, v21.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w12, w23, x26
    sub v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #5312]
    str q29, [x0, #1648]
    ldr q29, [x1, #5456]
    smsubl x27, w13, w23, x27
    smlal2 v18.2d, v0.4s, v15.4s
    add v28.2d, v28.2d, v31.2d
    add v31.2d, v21.2d, v19.2d
    smsubl x26, w11, w24, x26
    str q27, [x0, #1040]
    ldr q27, [x1, #6160]
    add v19.2d, v19.2d, v28.2d
    smlal v18.2d, v0.2s, v15.2s
    smsubl x27, w12, w24, x27
    str q30, [x0, #1328]
    ldr q30, [x1, #7152]
    smlal2 v18.2d, v1.4s, v14.4s
    add v26.2d, v26.2d, v25.2d
    smlal v18.2d, v1.2s, v14.2s
    ldp w23, w24, [x1, #-104]
    add v25.2d, v24.2d, v28.2d
    smsubl x26, w14, w23, x26
    smlal2 v18.2d, v2.4s, v13.4s
    sub v28.2d, v26.2d, v23.2d
    smlal v18.2d, v2.2s, v13.2s
    smsubl x27, w15, w23, x27
    sub v23.2d, v26.2d, v29.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v23.2d, v24.2d
    smlal2 v18.2d, v3.4s, v12.4s
    sub v29.2d, v19.2d, v27.2d
    smlal v18.2d, v3.2s, v12.2s
    smsubl x27, w14, w24, x27
    add v24.2d, v22.2d, v29.2d
    ldr q27, [x1, #1776]
    str q31, [x0, #2560]
    smlal2 v18.2d, v4.4s, v11.4s
    ldp w23, w24, [x1, #-120]
    sub v19.2d, v25.2d, v30.2d
    ldr q31, [x1, #1488]
    smlal v18.2d, v4.2s, v11.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v28.2d, v19.2d
    smlal2 v18.2d, v5.4s, v10.4s
    smsubl x27, w17, w23, x27
    add v29.2d, v21.2d, v29.2d
    smlal v18.2d, v5.2s, v10.2s
    ldr q25, [x1, #928]
    smsubl x26, w15, w24, x26
    add v21.2d, v23.2d, v19.2d
    smlal2 v18.2d, v6.4s, v9.4s
    add v23.2d, v29.2d, v28.2d
    ldr q29, [x1, #3472]
    smsubl x27, w16, w24, x27
    add v19.2d, v21.2d, v22.2d
    smlal v18.2d, v6.2s, v9.2s
    ldr q28, [x1, #2336]
    ldr q21, [x1, #2624]
    str q26, [x0, #3280]
    smlal2 v20.2d, v7.4s, v17.4s
    ldp w23, w24, [x1, #-136]
    ldr q22, [x1, #4032]
    ldr q26, [x1, #4320]
    smsubl x26, w19, w23, x26
    str q24, [x0, #2704]
    ldr q24, [x1, #640]
    smlal v20.2d, v7.2s, v17.2s
    smlal2 v20.2d, v8.4s, v16.4s
    add v25.2d, v25.2d, v31.2d
    ldr q31, [x1, #3184]
    smsubl x27, w20, w23, x27
    smlal v20.2d, v8.2s, v16.2s
    smsubl x26, w17, w24, x26
    sub v28.2d, v25.2d, v28.2d
    smsubl x27, w19, w24, x27
    sub v25.2d, v25.2d, v21.2d
    ldr q21, [x1, #4880]
    str q30, [x0, #3136]
    ldr q30, [x1, #5168]
    add v27.2d, v27.2d, v31.2d
    fmov d31, x28
    mov v31.d[1], x29
    sub v31.2d, v19.2d, v31.2d
    ldr q19, [x1, #5728]
    str q18, [x0, #1072]
    ldr q18, [x1, #6016]
    str q20, [x0, #1360]
    ldr q20, [x1, #6576]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v28.2d, v24.2d
    add v24.2d, v24.2d, v27.2d
    add v27.2d, v26.2d, v27.2d
    sub v21.2d, v29.2d, v21.2d
    sub v29.2d, v29.2d, v30.2d
    fmov d30, x26
    mov v30.d[1], x27
    sub v23.2d, v23.2d, v30.2d
    ldr q30, [x1, #6864]
    str q31, [x0, #2992]
    ldp x28, x29, [x3, #-224]
    ldr q31, [x1, #1520]
    add v26.2d, v29.2d, v26.2d
    str q22, [x0, #528]
    ldr q22, [x1, #2368]
    sub v24.2d, v24.2d, v19.2d
    ldp x26, x27, [x3, #480]
    ldr q19, [x1, #3216]
    add x26, x26, x28
    add x27, x27, x29
    add v18.2d, v18.2d, v20.2d
    add v20.2d, v25.2d, v24.2d
    str q23, [x0, #2848]
    ldr q23, [x1, #4064]
    smsubl x28, w21, w23, x26
    sub v30.2d, v27.2d, v30.2d
    ldr q27, [x1, #4912]
    smsubl x29, w22, w23, x27
    add v28.2d, v28.2d, v24.2d
    add v24.2d, v21.2d, v30.2d
    smsubl x28, w20, w24, x28
    add v29.2d, v29.2d, v30.2d
    ldr q30, [x1, #672]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #5760]
    add v29.2d, v29.2d, v25.2d
    sub v25.2d, v28.2d, v18.2d
    ldr q28, [x1, #6608]
    smsubl x29, w21, w24, x29
    sub v29.2d, v29.2d, v18.2d
    str q26, [x0, #1968]
    sub v18.2d, v31.2d, v22.2d
    add v26.2d, v18.2d, v30.2d
    ldp w23, w24, [x1, #-120]
    smsubl x28, w19, w23, x28
    str q20, [x0, #816]
    add v22.2d, v30.2d, v19.2d
    smsubl x29, w20, w23, x29
    smsubl x28, w17, w24, x28
    sub v20.2d, v23.2d, v27.2d
    smsubl x29, w19, w24, x29
    sub v30.2d, v22.2d, v21.2d
    ldr q22, [x1, #1088]
    smlal2 v25.2d, v0.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    smsubl x28, w16, w23, x28
    str q24, [x0, #1680]
    add v27.2d, v31.2d, v30.2d
    ldr d21, [x1, #1232]
    smlal v25.2d, v0.2s, v16.2s
    smsubl x29, w17, w23, x29
    ldr q24, [x1, #1936]
    smlal2 v25.2d, v1.4s, v15.4s
    smsubl x28, w15, w24, x28
    smlal v25.2d, v1.2s, v15.2s
    add v18.2d, v18.2d, v30.2d
    add v30.2d, v20.2d, v19.2d
    str q26, [x0, #560]
    ldr d26, [x1, #2080]
    smsubl x29, w16, w24, x29
    add v19.2d, v23.2d, v19.2d
    smlal2 v25.2d, v2.4s, v14.4s
    smlal v25.2d, v2.2s, v14.2s
    ldp w23, w24, [x1, #-88]
    add v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #2784]
    smlal2 v25.2d, v3.4s, v13.4s
    add v19.2d, v19.2d, v31.2d
    ldr q31, [x1, #2928]
    sub v18.2d, v18.2d, v28.2d
    smsubl x28, w14, w23, x28
    str q23, [x0, #2000]
    sub v23.2d, v19.2d, v28.2d
    smlal v25.2d, v3.2s, v13.2s
    smsubl x29, w15, w23, x29
    ldr q19, [x1, #3632]
    str q27, [x0, #848]
    smlal2 v25.2d, v4.4s, v12.4s
    smsubl x28, w13, w24, x28
    ldr d28, [x1, #3776]
    smsubl x29, w14, w24, x29
    smlal v25.2d, v4.2s, v12.2s
    smlal2 v25.2d, v5.4s, v11.4s
    ldr q27, [x1, #4480]
    ldp w23, w24, [x1, #-72]
    str q30, [x0, #1712]
    ldr q30, [x1, #4624]
    smlal v25.2d, v5.2s, v11.2s
    smlal2 v25.2d, v6.4s, v10.4s
    add v21.2d, v21.2d, v24.2d
    smlal v25.2d, v6.2s, v10.2s
    smsubl x28, w12, w23, x28
    ldr q24, [x1, #5328]
    smlal2 v25.2d, v7.4s, v9.4s
    smsubl x29, w13, w23, x29
    smlal v25.2d, v7.2s, v9.2s
    sub v20.2d, v21.2d, v20.2d
    smlal2 v29.2d, v8.4s, v17.4s
    smsubl x28, w11, w24, x28
    smlal v29.2d, v8.2s, v17.2s
    smsubl x29, w12, w24, x29
    sub v21.2d, v21.2d, v31.2d
    ldr d31, [x1, #5472]
    ldp w23, w24, [x1, #-56]
    smlal2 v18.2d, v0.4s, v17.4s
    add v26.2d, v26.2d, v19.2d
    add v19.2d, v20.2d, v22.2d
    smsubl x28, w10, w23, x28
    str q25, [x0, #1104]
    ldr q25, [x1, #6176]
    smlal v18.2d, v0.2s, v17.2s
    smsubl x29, w11, w23, x29
    add v22.2d, v22.2d, v26.2d
    str q29, [x0, #1392]
    ldr d29, [x1, #7168]
    smlal2 v18.2d, v1.4s, v16.4s
    add v28.2d, v28.2d, v27.2d
    smsubl x28, w9, w24, x28
    smlal v18.2d, v1.2s, v16.2s
    smsubl x29, w10, w24, x29
    add v27.2d, v30.2d, v26.2d
    smlal2 v18.2d, v2.4s, v15.4s
    ldp w23, w24, [x1, #-40]
    sub v26.2d, v28.2d, v24.2d
    smlal v18.2d, v2.2s, v15.2s
    smsubl x28, w8, w23, x28
    sub v24.2d, v28.2d, v31.2d
    add v28.2d, v24.2d, v30.2d
    smsubl x29, w9, w23, x29
    smlal2 v18.2d, v3.4s, v14.4s
    sub v31.2d, v22.2d, v25.2d
    str q19, [x0, #2576]
    smlal v18.2d, v3.2s, v14.2s
    smsubl x28, w7, w24, x28
    add v25.2d, v21.2d, v31.2d
    smsubl x29, w8, w24, x29
    smlal2 v18.2d, v4.4s, v13.4s
    sub v30.2d, v27.2d, v29.2d
    ldp w23, w24, [x1, #-24]
    smlal v18.2d, v4.2s, v13.2s
    add v22.2d, v26.2d, v30.2d
    smsubl x28, w6, w23, x28
    smlal2 v18.2d, v5.4s, v12.4s
    smsubl x29, w7, w23, x29
    add v29.2d, v20.2d, v31.2d
    add v24.2d, v24.2d, v30.2d
    smlal v18.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v19.2d, v29.2d, v26.2d
    smlal2 v18.2d, v6.4s, v11.4s
    add v21.2d, v24.2d, v21.2d
    smsubl x29, w6, w24, x29
    smlal v18.2d, v6.2s, v11.2s
    str q28, [x0, #3296]
    smlal2 v18.2d, v7.4s, v10.4s
    ldp w23, w24, [x1, #-8]
    smsubl x28, w4, w23, x28
    fmov d28, x28
    smlal v18.2d, v7.2s, v10.2s
    smsubl x29, w5, w23, x29
    smsubl x26, w22, w24, x26
    fmov d27, x26
    mov v27.d[1], x27
    sub v26.2d, v21.2d, v27.2d
    str q25, [x0, #2720]
    smlal2 v18.2d, v8.4s, v9.4s
    smsubl x29, w4, w24, x29
    mov v28.d[1], x29
    smlal v18.2d, v8.2s, v9.2s
    sub v21.2d, v19.2d, v28.2d
    str q22, [x0, #3152]
    str q18, [x0, #1136]
    str q23, [x0, #1424]
    str q26, [x0, #3008]
    str q21, [x0, #2864]
    ret
.p2align 6
.type .Lsingle_wk_fused_short9, %function
.Lsingle_wk_fused_short9:
    ldp q0, q1, [x1, #0]
    ldr q2, [x1, #128]
    ldp q3, q4, [x2, #0]
    ldp w12, w13, [x3, #40]
    ldp q5, q6, [x1, #32]
    ldp w4, w29, [x3, #16]
    ldp q7, q8, [x2, #32]
    ldp w10, w11, [x3, #24]
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ldp q12, q13, [x1, #64]
    ldp w6, w7, [x3, #32]
    ldp q14, q15, [x1, #96]
    ldp q16, q17, [x2, #96]
    ldp w1, w2, [x3, #0]
    ext v18.16B, v0.16B, v0.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    ldp w8, w9, [x3, #8]
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull v22.2D, v0.2S, v3.2S
    ext v23.16B, v1.16B, v5.16B, #8
    smull2 v24.2D, v1.4S, v7.4S
    smlal v19.2D, v18.2S, v3.2S
    smull x24, w4, w10
    smull v18.2D, v18.2S, v4.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w29, w13
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x24, w29, w12, x24
    smull v25.2D, v0.2S, v4.2S
    smull x27, w6, w13
    sub v26.4S, v0.4S, v23.4S
    smlal2 v18.2D, v21.4S, v3.4S
    smull x28, w7, w13
    smlal2 v18.2D, v1.4S, v4.4S
    ext v27.16B, v4.16B, v7.16B, #8
    smaddl x26, w6, w12, x26
    ext v28.16B, v4.16B, v4.16B, #8
    smlal v24.2D, v5.2S, v7.2S
    smull x14, w1, w8
    sub v21.4S, v21.4S, v5.4S
    sub v28.4S, v28.4S, v7.4S
    smull x15, w1, w9
    smlal2 v25.2D, v0.4S, v3.4S
    sub v29.4S, v3.4S, v27.4S
    smull x16, w1, w10
    add v30.2D, v19.2D, v20.2D
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w29
    add v31.2D, v22.2D, v18.2D
    smaddl x21, w4, w9, x21
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v18.2D, v21.4S, v29.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v21.16B, v21.16B, v26.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smaddl x27, w7, w12, x27
    smlsl v31.2D, v26.2S, v29.2S
    sub w10, w10, w13
    ldp w12, w13, [x3, #88]
    smlal v25.2D, v1.2S, v3.2S
    smaddl x21, w29, w11, x21
    sub w2, w2, w6
    ext v29.16B, v29.16B, v29.16B, #8
    smaddl x16, w4, w8, x16
    smull2 v23.2D, v23.4S, v7.4S
    stp q22, q19, [x0, #-320]
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #80]
    smlsl v30.2D, v26.2S, v29.2S
    sub w8, w8, w11
    sub w4, w4, w7
    smlsl2 v30.2D, v26.4S, v29.4S
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smull2 v19.2D, v12.4S, v10.4S
    smsubl x20, w4, w8, x20
    smull v22.2D, v6.2S, v9.2S
    ext v29.16B, v29.16B, v29.16B, #8
    sub v28.2D, v24.2D, v28.2D
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #240]
    add v28.2D, v25.2D, v28.2D
    smlsl v28.2D, v21.2S, v29.2S
    smlsl2 v28.2D, v26.4S, v29.4S
    smsubl x19, w2, w8, x19
    smlal2 v23.2D, v5.4S, v27.4S
    ext v27.16B, v9.16B, v10.16B, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #48]
    smull2 v29.2D, v5.4S, v7.4S
    ext v26.16B, v12.16B, v13.16B, #8
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #72]
    stp q25, q31, [x0, #-288]
    smlal v19.2D, v13.2S, v10.2S
    smsubl x21, w4, w9, x21
    ldp w4, w29, [x3, #64]
    ldp w8, w9, [x3, #56]
    smlal2 v22.2D, v6.4S, v8.4S
    smull x22, w6, w13
    smull x23, w5, w13
    ext v31.16B, v6.16B, v6.16B, #8
    sub v25.4S, v8.4S, v27.4S
    smull x15, w2, w10
    smlal v22.2D, v12.2S, v8.2S
    smull x7, w29, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smaddl x25, w5, w12, x22
    sub v21.4S, v6.4S, v26.4S
    smull x14, w4, w10
    smlal v29.2D, v31.2S, v8.2S
    stp x19, x20, [x0, #272]
    stp x16, x17, [x0, #256]
    smull v31.2D, v31.2S, v9.2S
    stp q30, q28, [x0, #-256]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    ext v28.16B, v6.16B, v12.16B, #8
    smlal v23.2D, v6.2S, v8.2S
    smull x22, w1, w10
    add v24.2D, v24.2D, v22.2D
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v30.2D, v12.2S, v9.2S
    add x24, x24, x28
    smlal2 v19.2D, v13.4S, v9.4S
    smaddl x19, w2, w9, x22
    smlal2 v31.2D, v28.4S, v8.4S
    sub w2, w2, w6
    add v20.2D, v20.2D, v29.2D
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v18.2D, v18.2D, v23.2D
    smaddl x17, w6, w12, x7
    smlal2 v31.2D, v12.4S, v9.4S
    sub w4, w4, w5
    smlal v30.2D, v26.2S, v10.2S
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    sub v28.4S, v28.4S, v13.4S
    smlal2 v30.2D, v26.4S, v9.4S
    smaddl x27, w1, w8, x27
    add v22.2D, v22.2D, v19.2D
    sub w8, w8, w11
    add x16, x20, x17
    add v23.2D, v23.2D, v31.2D
    smlsl2 v31.2D, v28.4S, v25.4S
    smaddl x15, w29, w11, x15
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x13, w2, w9, x16
    smlsl v23.2D, v21.2S, v25.2S
    add v29.2D, v29.2D, v30.2D
    add x21, x21, x27
    stp x21, x24, [x0, #288]
    smsubl x22, w4, w8, x13
    smull2 v26.2D, v26.4S, v10.4S
    stp q24, q23, [x0, #-192]
    ldp w19, w13, [x3, #136]
    sub w1, w1, w29
    add x27, x27, x15
    ext v23.16B, v28.16B, v21.16B, #8
    ldp w7, w5, [x3, #128]
    smsubl x15, w4, w9, x15
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smaddl x16, w29, w12, x14
    ldp w20, w29, [x3, #112]
    smaddl x16, w6, w11, x16
    ldp w21, w11, [x3, #120]
    smlsl v29.2D, v28.2S, v25.2S
    stp q18, q20, [x0, #-224]
    smull v20.2D, v14.2S, v17.2S
    smlal2 v26.2D, v13.4S, v27.4S
    smsubl x27, w1, w8, x27
    stp x26, x27, [x0, #304]
    sub v0.4S, v0.4S, v6.4S
    smsubl x14, w1, w10, x22
    smlal v26.2D, v14.2S, v16.2S
    smull2 v27.2D, v13.4S, v10.4S
    ldp w24, w12, [x3, #96]
    smsubl x15, w2, w10, x15
    ext v18.16B, v9.16B, v9.16B, #8
    add x28, x28, x16
    smsubl x28, w1, w9, x28
    sub v18.4S, v18.4S, v10.4S
    ldp w26, w9, [x3, #104]
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smsubl x16, w4, w10, x16
    sub v1.4S, v1.4S, v12.4S
    smull x27, w29, w13
    smlal2 v20.2D, v14.4S, v16.4S
    smsubl x28, w2, w8, x28
    stp q29, q22, [x0, #-160]
    stp x28, x14, [x0, #320]
    smlal v20.2D, v15.2S, v16.2S
    sub w10, w24, w29
    smull2 v22.2D, v15.4S, v11.4S
    smaddl x27, w7, w19, x27
    ext v29.16B, v16.16B, v17.16B, #8
    smlsl2 v30.2D, v28.4S, v18.4S
    smull x28, w7, w13
    ext v18.16B, v14.16B, v15.16B, #8
    smlal v27.2D, v14.2S, v29.2S
    smlal v27.2D, v18.2S, v16.2S
    ext v28.16B, v15.16B, v2.16B, #8
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smull x6, w20, w21
    smull x22, w24, w21
    sub w8, w21, w13
    smlal2 v22.2D, v28.4S, v21.4S
    sub v5.4S, v5.4S, v13.4S
    smlal2 v22.2D, v2.4S, v17.4S
    add v31.2D, v31.2D, v26.2D
    smaddl x1, w24, w9, x23
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x4, w24, w26, x25
    smull2 v25.2D, v18.4S, v29.4S
    sub v3.4S, v3.4S, v8.4S
    sub v8.4S, v8.4S, v16.4S
    sub w25, w26, w11
    smull x24, w12, w21
    smlal2 v23.2D, v15.4S, v17.4S
    sub v7.4S, v7.4S, v10.4S
    add v19.2D, v19.2D, v20.2D
    smaddl x2, w12, w9, x22
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smaddl x24, w20, w9, x24
    smlal2 v25.2D, v15.4S, v21.4S
    smaddl x24, w29, w11, x24
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x21, w20, w26, x2
    add v20.2D, v20.2D, v22.2D
    add x14, x4, x24
    smaddl x23, w12, w26, x1
    smlal2 v24.2D, v2.4S, v21.4S
    add x17, x17, x21
    add v26.2D, v26.2D, v23.2D
    add x16, x16, x23
    smaddl x27, w5, w11, x27
    smsubl x22, w10, w25, x14
    sub v4.4S, v4.4S, v9.4S
    sub w2, w12, w7
    ldp w14, w12, [x3, #80]
    sub v28.4S, v14.4S, v28.4S
    sub w9, w9, w19
    sub w4, w20, w5
    smaddl x28, w5, w19, x28
    add x21, x21, x27
    smaddl x26, w29, w19, x6
    add x1, x17, x27
    sub v21.4S, v16.4S, v21.4S
    smull2 v16.2D, v2.4S, v11.4S
    add v23.2D, v23.2D, v24.2D
    add x24, x24, x28
    sub v18.4S, v18.4S, v2.4S
    add x20, x22, x28
    add v30.2D, v30.2D, v27.2D
    stp x27, x28, [x0, #496]
    smlsl v26.2D, v28.2S, v21.2S
    smsubl x21, w2, w9, x21
    sub v29.4S, v29.4S, v11.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    stp x15, x16, [x0, #336]
    smull x29, w5, w13
    add v27.2D, v27.2D, v25.2D
    smlsl2 v20.2D, v28.4S, v21.4S
    ext v21.16B, v29.16B, v21.16B, #8
    sub w6, w12, w5
    smaddl x26, w7, w11, x26
    smlsl2 v20.2D, v18.4S, v21.4S
    sub w27, w14, w7
    str x29, [x0, #512]
    sub v14.4S, v6.4S, v14.4S
    smsubl x21, w4, w25, x21
    smsubl x24, w4, w9, x24
    sub v15.4S, v12.4S, v15.4S
    add x28, x23, x26
    ldp w12, w5, [x3, #88]
    add x26, x26, x29
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x26, w4, w8, x26
    ldp w4, w11, [x3, #112]
    smlsl2 v27.2D, v28.4S, v21.4S
    smsubl x14, w10, w9, x28
    ldp x7, x23, [x0, #320]
    stp q22, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v22.2D, v19.2D, v22.2D
    smsubl x21, w10, w8, x21
    add x16, x16, x26
    ldp w9, w28, [x3, #64]
    smsubl x24, w2, w8, x24
    sub w13, w5, w13
    smlsl2 v23.2D, v28.4S, v29.4S
    sub v11.4S, v10.4S, v11.4S
    sub w12, w12, w19
    smsubl x10, w2, w25, x14
    sub v17.4S, v9.4S, v17.4S
    ldp q9, q10, [x0, #-160]
    str x21, [x0, #472]
    stp x24, x26, [x0, #480]
    ldp x8, x26, [x0, #288]
    stp x10, x21, [x0, #368]
    add v12.2D, v12.2D, v22.2D
    smlsl v20.2D, v28.2S, v21.2S
    add x21, x21, x23
    add x15, x15, x24
    ldp w5, w2, [x3, #96]
    ldp w19, w25, [x3, #48]
    add x14, x10, x29
    add v25.2D, v25.2D, v16.2D
    sub w4, w9, w4
    sub w29, w28, w11
    smlsl v12.2D, v14.2S, v17.2S
    str q16, [x0, #224]
    ldp w10, w11, [x3, #120]
    smlsl2 v22.2D, v15.4S, v11.4S
    sub v2.4S, v13.4S, v2.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    add v16.2D, v27.2D, v16.2D
    add x26, x26, x16
    smsubl x16, w4, w13, x16
    smlsl v12.2D, v15.2S, v8.2S
    add x24, x8, x15
    ldp w8, w9, [x3, #104]
    smsubl x16, w29, w12, x16
    ldp w23, w28, [x3, #72]
    sub w19, w19, w5
    smlsl v22.2D, v2.2S, v11.2S
    add x5, x7, x14
    smsubl x7, w6, w13, x14
    smsubl x21, w19, w13, x21
    add v10.2D, v20.2D, v10.2D
    sub w2, w25, w2
    smlsl2 v25.2D, v18.4S, v29.4S
    smsubl x15, w2, w13, x15
    ldp w14, w25, [x3, #56]
    sub w11, w28, w11
    ext v29.16B, v14.16B, v14.16B, #8
    ldp q18, q13, [x0, #-224]
    smsubl x15, w4, w12, x15
    smlsl2 v22.2D, v2.4S, v17.4S
    sub w10, w23, w10
    add v9.2D, v9.2D, v16.2D
    smsubl x21, w2, w12, x21
    smlsl2 v16.2D, v2.4S, v11.4S
    ext v21.16B, v15.16B, v15.16B, #8
    smlsl2 v10.2D, v29.4S, v11.4S
    smsubl x21, w4, w11, x21
    stp q23, q25, [x0, #160]
    smsubl x28, w19, w12, x5
    smlsl v10.2D, v29.2S, v11.2S
    add v25.2D, v30.2D, v25.2D
    str q20, [x0, #144]
    smlsl2 v10.2D, v21.4S, v17.4S
    ext v28.16B, v2.16B, v2.16B, #8
    smsubl x21, w29, w10, x21
    smlsl v10.2D, v21.2S, v17.2S
    add v23.2D, v31.2D, v23.2D
    ldp x23, x5, [x0, #304]
    smsubl x28, w2, w11, x28
    sub w8, w14, w8
    smlsl v9.2D, v14.2S, v11.2S
    smsubl x16, w27, w11, x16
    sub w9, w25, w9
    add v13.2D, v13.2D, v25.2D
    smlsl2 v9.2D, v14.4S, v17.4S
    smsubl x24, w19, w8, x24
    add v18.2D, v18.2D, v23.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    add v24.2D, v26.2D, v24.2D
    smsubl x26, w19, w9, x26
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v13.2D, v29.4S, v8.4S
    smsubl x16, w6, w10, x16
    smsubl x26, w2, w8, x26
    add v6.2D, v6.2D, v24.2D
    add x14, x5, x20
    smlsl v23.2D, v15.2S, v11.2S
    smsubl x25, w27, w13, x20
    add x20, x23, x1
    smlsl v9.2D, v15.2S, v17.2S
    smsubl x25, w6, w12, x25
    smsubl x13, w29, w13, x1
    smlsl2 v24.2D, v28.4S, v11.4S
    stp x25, x7, [x0, #456]
    ldp w1, w25, [x3, #40]
    smsubl x7, w27, w12, x13
    ldp w12, w13, [x3, #136]
    smlsl v24.2D, v28.2S, v11.2S
    smsubl x14, w19, w11, x14
    smlsl2 v9.2D, v15.4S, v8.4S
    smsubl x14, w2, w10, x14
    smlsl2 v25.2D, v21.4S, v11.4S
    smsubl x19, w19, w10, x20
    smlsl v25.2D, v21.2S, v11.2S
    smsubl x20, w2, w9, x19
    ldp w2, w19, [x3, #0]
    sub w12, w1, w12
    smlsl v13.2D, v29.2S, v8.2S
    stp q24, q16, [x0, #112]
    sub w13, w25, w13
    ldp w1, w25, [x3, #96]
    add v11.4S, v7.4S, v11.4S
    smsubl x28, w4, w10, x28
    smlsl2 v23.2D, v15.4S, v17.4S
    add v15.4S, v1.4S, v15.4S
    smlsl v23.2D, v2.2S, v17.2S
    smsubl x7, w6, w11, x7
    smsubl x15, w29, w11, x15
    smlsl v18.2D, v14.2S, v8.2S
    smsubl x15, w27, w10, x15
    ldp w10, w11, [x3, #24]
    stp x16, x7, [x0, #440]
    ldp w16, w7, [x3, #120]
    smlsl v10.2D, v28.2S, v8.2S
    sub w1, w2, w1
    smsubl x2, w4, w8, x20
    add v14.4S, v0.4S, v14.4S
    sub w20, w19, w25
    smlsl2 v23.2D, v2.4S, v8.4S
    smsubl x19, w29, w9, x28
    ext v16.16B, v15.16B, v15.16B, #8
    smlsl2 v6.2D, v29.4S, v17.4S
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v25.2D, v28.4S, v17.4S
    ldp w25, w28, [x3, #112]
    smsubl x4, w4, w9, x14
    smlsl v25.2D, v28.2S, v17.2S
    smsubl x21, w27, w9, x21
    smlsl v6.2D, v29.2S, v17.2S
    sub w11, w11, w7
    add v17.4S, v4.4S, v17.4S
    ldp w14, w7, [x3, #104]
    sub w10, w10, w16
    stp q10, q23, [x0, #48]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x15, w6, w9, x15
    ldp w16, w9, [x3, #16]
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x29, w29, w8, x4
    stp q25, q22, [x0, #80]
    smlsl2 v20.2D, v24.4S, v11.4S
    smsubl x21, w6, w8, x21
    ldp w6, w4, [x3, #32]
    add v2.4S, v5.4S, v2.4S
    smsubl x22, w1, w11, x22
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x27, w27, w8, x19
    ldp x8, x19, [x0, #336]
    sub w9, w9, w28
    sub w28, w16, w25
    ldp w16, w25, [x3, #8]
    ext v22.16B, v2.16B, v2.16B, #8
    stp x21, x15, [x0, #424]
    ldp w21, w15, [x3, #128]
    sub w25, w25, w7
    sub w7, w16, w14
    ldp x16, x14, [x0, #368]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl v26.2D, v24.2S, v17.2S
    smsubl x24, w20, w13, x24
    smlsl2 v9.2D, v2.4S, v11.4S
    str q9, [x0, #32]
    sub w4, w4, w15
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x15, w9, w13, x2
    sub w6, w6, w21
    smlsl2 v18.2D, v14.4S, v11.4S
    smsubl x24, w28, w12, x24
    add v9.4S, v3.4S, v8.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl2 v20.2D, v16.4S, v17.4S
    smsubl x26, w28, w13, x26
    ldp w2, w21, [x3, #72]
    smlsl2 v6.2D, v21.4S, v8.4S
    ldp q25, q23, [x0, #-256]
    smsubl x26, w9, w12, x26
    smsubl x17, w1, w10, x17
    smlsl v20.2D, v16.2S, v17.2S
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x24, w9, w11, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    smsubl x27, w4, w13, x27
    str x27, [x0, #416]
    smlsl v6.2D, v21.2S, v8.2S
    smsubl x24, w6, w10, x24
    smlsl v27.2D, v15.2S, v17.2S
    smsubl x26, w6, w11, x26
    smlsl2 v13.2D, v16.4S, v11.4S
    smsubl x24, w4, w25, x24
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w6, w12, x15
    smlsl2 v12.2D, v2.4S, v17.4S
    smlsl2 v18.2D, v15.4S, v17.4S
    smsubl x27, w4, w11, x27
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x15, w1, w12, x16
    smsubl x16, w1, w13, x14
    smlsl2 v6.2D, v22.4S, v11.4S
    ldp q8, q21, [x0, #-160]
    smsubl x14, w6, w13, x29
    ldp x13, x29, [x0, #272]
    smlsl v6.2D, v22.2S, v11.2S
    stp q12, q6, [x0, #0]
    smsubl x15, w20, w11, x15
    ldp q6, q12, [x0, #-224]
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w20, w12, x16
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x11, w28, w11, x16
    smlsl v18.2D, v2.2S, v17.2S
    smsubl x16, w4, w12, x14
    ldp w12, w14, [x3, #24]
    stp x27, x16, [x0, #400]
    ldp x27, x16, [x0, #256]
    smsubl x15, w28, w10, x15
    smlsl2 v19.2D, v14.4S, v9.4S
    smsubl x11, w9, w10, x11
    smlsl2 v26.2D, v16.4S, v9.4S
    sub w12, w12, w2
    smsubl x2, w20, w10, x22
    smlsl2 v18.2D, v2.4S, v9.4S
    sub w22, w14, w21
    ldp x14, x21, [x0, #320]
    smlsl2 v27.2D, v15.4S, v9.4S
    smsubl x26, w4, w10, x26
    stp x24, x26, [x0, #384]
    ldp w10, w24, [x3, #80]
    ldp q10, q29, [x0, #-192]
    smsubl x26, w6, w25, x11
    smlsl v27.2D, v2.2S, v9.2S
    ldp q2, q28, [x0, #-288]
    smlsl v26.2D, v16.2S, v9.2S
    smsubl x11, w4, w7, x26
    ldp w4, w26, [x3, #32]
    add x13, x13, x14
    smlsl v30.2D, v24.2S, v9.2S
    smsubl x14, w9, w25, x15
    add x15, x29, x21
    ldp x29, x21, [x0, #288]
    smlsl v31.2D, v14.2S, v9.2S
    smsubl x6, w6, w7, x14
    add x14, x6, x13
    add v8.2D, v25.2D, v8.2D
    add x6, x11, x15
    smsubl x11, w20, w25, x17
    smlsl v19.2D, v15.2S, v9.2S
    smlsl v13.2D, v16.2S, v11.2S
    add v21.2D, v23.2D, v21.2D
    smsubl x17, w1, w25, x19
    str x6, [x0, #376]
    sub w26, w26, w24
    ldp x19, x6, [x0, #240]
    smsubl x20, w20, w7, x17
    sub w17, w4, w10
    add v27.2D, v27.2D, v8.2D
    ldp w4, w10, [x3, #8]
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x24, w28, w25, x2
    ldp w25, w2, [x3, #56]
    sub w10, w10, w2
    sub w2, w4, w25
    smlsl v13.2D, v22.2S, v17.2S
    stp q18, q13, [x0, #-32]
    smsubl x9, w9, w7, x24
    add x24, x19, x29
    ldp w19, w29, [x3, #48]
    ldp w4, w25, [x3, #0]
    smsubl x1, w1, w7, x8
    add x8, x6, x21
    ldp q13, q18, [x0, #-320]
    smsubl x6, w28, w7, x11
    ldp w21, w28, [x3, #16]
    ext v17.16B, v0.16B, v0.16B, #8
    add x7, x20, x8
    ldp w11, w20, [x3, #64]
    sub w4, w4, w19
    add x1, x1, x24
    sub w19, w25, w29
    add v20.2D, v20.2D, v21.2D
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v8.2D, v0.4S, v4.4S
    smlsl2 v27.2D, v5.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    add x25, x27, x23
    add x27, x16, x5
    add v10.2D, v2.2D, v10.2D
    smsubl x29, w4, w2, x24
    smlsl v8.2D, v1.2S, v4.2S
    smsubl x24, w4, w10, x8
    ldp w23, w16, [x3, #88]
    ldp w5, w8, [x3, #40]
    smsubl x24, w19, w2, x24
    stp x29, x24, [x0, #288]
    add x29, x6, x25
    add v19.2D, v19.2D, v10.2D
    add x24, x9, x27
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x6, w4, w12, x25
    sub w25, w28, w20
    smlsl2 v29.2D, v17.4S, v4.4S
    smsubl x9, w19, w10, x6
    sub w6, w21, w11
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    smsubl x27, w4, w22, x27
    smlsl2 v10.2D, v0.4S, v3.4S
    sub w20, w5, w23
    smlsl2 v19.2D, v1.4S, v7.4S
    smsubl x27, w19, w12, x27
    smsubl x28, w6, w2, x9
    add v12.2D, v18.2D, v12.2D
    sub w21, w8, w16
    smsubl x27, w6, w10, x27
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    smsubl x27, w25, w2, x27
    smlsl v19.2D, v5.2S, v7.2S
    add v30.2D, v30.2D, v12.2D
    smsubl x11, w4, w20, x13
    smlsl v29.2D, v17.2S, v4.2S
    smsubl x9, w4, w21, x15
    add v31.2D, v31.2D, v6.2D
    ext v18.16B, v5.16B, v5.16B, #8
    smsubl x5, w19, w22, x11
    smsubl x23, w19, w20, x9
    smlsl v21.2D, v17.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smsubl x15, w6, w21, x7
    smsubl x8, w19, w21, x1
    smlsl2 v29.2D, v13.4S, v3.4S
    smsubl x16, w6, w12, x5
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v30.2D, v13.4S, v7.4S
    smsubl x13, w6, w22, x23
    smlsl2 v8.2D, v1.4S, v3.4S
    smsubl x4, w6, w20, x8
    smlsl v21.2D, v13.2S, v4.2S
    smsubl x11, w25, w10, x16
    stp x28, x27, [x0, #304]
    smsubl x9, w25, w22, x4
    smlsl v30.2D, v13.2S, v7.2S
    smlsl2 v12.2D, v17.4S, v3.4S
    smsubl x7, w25, w12, x13
    smlsl v6.2D, v0.2S, v3.2S
    smsubl x16, w25, w21, x29
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w17, w2, x11
    smlsl v12.2D, v17.2S, v3.2S
    stp q6, q12, [x0, #-224]
    smsubl x15, w25, w20, x15
    smsubl x19, w17, w10, x7
    smlsl v30.2D, v18.2S, v4.2S
    smlsl v31.2D, v1.2S, v7.2S
    smsubl x1, w17, w12, x9
    smlsl2 v31.2D, v1.4S, v4.4S
    smsubl x15, w17, w22, x15
    smsubl x5, w17, w21, x24
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v21.2D, v18.4S, v3.4S
    smsubl x23, w26, w2, x19
    stp x28, x23, [x0, #320]
    smlsl2 v26.2D, v18.4S, v7.4S
    stp q27, q20, [x0, #-64]
    smlsl v21.2D, v18.2S, v3.2S
    smsubl x19, w26, w21, x14
    str x19, [x0, #368]
    smsubl x21, w26, w10, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    smlsl2 v19.2D, v5.4S, v4.4S
    smsubl x15, w26, w12, x15
    stp x21, x15, [x0, #336]
    smsubl x16, w17, w20, x16
    smlsl v26.2D, v18.2S, v7.2S
    stp q19, q26, [x0, #-96]
    smsubl x17, w26, w20, x5
    smlsl v29.2D, v13.2S, v3.2S
    stp q10, q29, [x0, #-192]
    smsubl x16, w26, w22, x16
    stp x16, x17, [x0, #352]
    smlsl v8.2D, v5.2S, v3.2S
    stp q8, q21, [x0, #-160]
    ret
.size .Lsingle_wk_fused_short9, .-.Lsingle_wk_fused_short9
.section .rodata
.p2align 4
.Lsingle_wk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.section .note.GNU-stack,"",%progbits
