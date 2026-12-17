// @id: mull_256bits__24
// @tags: radix32, dotprod, scalar, neon, exact-overflow-recovery
// @parent: mull_256bits__23
// @note: Distribute word pairs using a stripe partition with a 0-word scalar band.
// Multiply 8 unsigned base-B words with B=2^32. All three buffers are disjoint.
// U convolves their high bytes. For Q=B^2 and h=U>>15 the columns
// P[i]=C[i]-h[i]*Q/2+h[i-1]*B/2 telescope to the original product.
// Each column loses less than 8*511*2^48 before projection. Including the adjacent
// estimate, 0 <= P[i] < (4088+32768)*2^48 + 8*2^32 < Q.
// P[15] < B. The odd 32-bit offset requires exactly one final carry chain.
// All projected pairs transfer directly through registers.
// The 0-byte stack protects the callee-saved registers.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=7a469be12efb3a3bf4507fa4704891bc35c5cc67e9f9ba3d2a4253d650ffc176 preset=gq3 seed=434 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldp q<braw0>, q<braw1>, [x2, #0]
    ldr q<mpick0>, .Lmpick0
    ldp q<araw0>, q<araw1>, [x1, #0]
    movi v<dot0>.16b, #0
    uzp2 v<bh0>.8h, v<braw0>.8h, v<braw1>.8h
    uzp2 v<ah0>.8h, v<araw0>.8h, v<araw1>.8h
    tbl v<cut0>.16b, {v<bh0>.16b}, v<mpick0>.16b
    uzp2 v<atop0>.16b, v<ah0>.16b, v<ah0>.16b
    udot v<dot0>.4s, v<cut0>.16b, v<atop0>.4b[0]
    // One UDOT projection corrects all wrapped column products.
    movi v<zero>.16b, #0
    ushr v<h0>.4s, v<dot0>.4s, #15
    umull v<pair0_0_dag14>.2d, v<araw0>.2s, v<braw0>.2s
    // Columns 0 through 3.
    ext v<prev0>.16b, v<zero>.16b, v<h0>.16b, #12
    shl v<bias0_0>.2d, v<prev0>.2d, #31
    add v<pair0_0>.2d, v<pair0_0_dag14>.2d, v<bias0_0>.2d
    ext v<rolla4>.16b, v<araw0>.16b, v<araw1>.16b, #4
    ext v<rollb4>.16b, v<braw0>.16b, v<braw1>.16b, #4
    umull v<pair0_1_dag17>.2d, v<araw0>.2s, v<rollb4>.2s
    shl v<bias0_1>.2d, v<h0>.2d, #31
    umlal v<pair0_1_dag17>.2d, v<rolla4>.2s, v<braw0>.2s
    umov x<p2_dag23>, v<pair0_0>.d[1]
    umov x<p0>, v<pair0_0>.d[0]
    add v<pair0_1>.2d, v<pair0_1_dag17>.2d, v<bias0_1>.2d
    ldr q<mpick1>, .Lmpick1
    tbl v<cut1>.16b, {v<bh0>.16b}, v<mpick1>.16b
    umov x<p3_dag24>, v<pair0_1>.d[1]
    umov x<p1>, v<pair0_1>.d[0]
    movi v<dot1>.16b, #0
    umull v<pair1_0_dag47>.2d, v<araw0>.2s, v<braw1>.2s
    udot v<dot1>.4s, v<cut1>.16b, v<atop0>.4b[0]
    umlal v<pair1_0_dag47>.2d, v<araw1>.2s, v<braw0>.2s
    udot v<dot1>.4s, v<cut0>.16b, v<atop0>.4b[1]
    ext v<rollb2>.16b, v<zero>.16b, v<braw0>.16b, #12
    umlal2 v<pair1_0_dag47>.2d, v<rolla4>.4s, v<rollb2>.4s
    ext v<rollb6>.16b, v<braw0>.16b, v<braw1>.16b, #12
    ushr v<h1>.4s, v<dot1>.4s, #15
    umlal2 v<pair1_0_dag47>.2d, v<araw0>.4s, v<braw0>.4s
    umlal v<pair1_0_dag47>.2d, v<rolla4>.2s, v<rollb6>.2s
    // Columns 4 through 7.
    ext v<prev1>.16b, v<h0>.16b, v<h1>.16b, #12
    shl v<bias1_0>.2d, v<prev1>.2d, #31
    lsl x<align0>, x<p1>, #32
    add v<pair1_0>.2d, v<pair1_0_dag47>.2d, v<bias1_0>.2d
    ldp w<sb0>, w<sb1>, [x2, #0]
    ldp w<sa2>, w<sa3>, [x1, #8]
    adds x<out0>, x<p0>, x<align0>
    ext v<rollb8>.16b, v<braw1>.16b, v<zero>.16b, #4
    umaddl x<p3_dag33>, w<sa3>, w<sb0>, x<p3_dag24>
    umull v<pair1_1_dag56>.2d, v<araw0>.2s, v<rollb8>.2s
    ldp w<sb2>, w<sb3>, [x2, #8]
    ldp w<sa0>, w<sa1>, [x1, #0]
    umlal v<pair1_1_dag56>.2d, v<araw1>.2s, v<rollb4>.2s
    umlal2 v<pair1_1_dag56>.2d, v<rolla4>.4s, v<braw0>.4s
    umaddl x<p3>, w<sa0>, w<sb3>, x<p3_dag33>
    umaddl x<p2_dag29>, w<sa0>, w<sb2>, x<p2_dag23>
    extr x<align1>, x<p3>, x<p1>, #32
    umaddl x<p2>, w<sa2>, w<sb0>, x<p2_dag29>
    ext v<rolla8>.16b, v<araw1>.16b, v<zero>.16b, #4
    shl v<bias1_1>.2d, v<h1>.2d, #31
    umlal2 v<pair1_1_dag56>.2d, v<araw0>.4s, v<rollb4>.4s
    adcs x<out1>, x<p2>, x<align1>
    umlal v<pair1_1_dag56>.2d, v<rolla4>.2s, v<braw1>.2s
    stp x<out0>, x<out1>, [x0, #0]
    umlal v<pair1_1_dag56>.2d, v<rolla8>.2s, v<braw0>.2s
    add v<pair1_1>.2d, v<pair1_1_dag56>.2d, v<bias1_1>.2d
    umov x<p4>, v<pair1_0>.d[0]
    umov x<p6_dag66>, v<pair1_0>.d[1]
    ldr q<mpick2>, .Lmpick2
    tbl v<cut2>.16b, {v<bh0>.16b}, v<mpick2>.16b
    umull2 v<pair2_0_dag88>.2d, v<rolla4>.4s, v<rollb6>.4s
    umov x<p5>, v<pair1_1>.d[0]
    ldp w<sb6>, w<sb7>, [x2, #24]
    umov x<p7_dag67>, v<pair1_1>.d[1]
    movi v<dot2>.16b, #0
    umull v<pair2_1_dag94>.2d, v<araw1>.2s, v<rollb8>.2s
    extr x<align2>, x<p5>, x<p3>, #32
    udot v<dot2>.4s, v<cut2>.16b, v<atop0>.4b[0]
    adcs x<out2>, x<p4>, x<align2>
    umaddl x<p7_dag74>, w<sa0>, w<sb7>, x<p7_dag67>
    umlal2 v<pair2_1_dag94>.2d, v<rolla4>.4s, v<braw1>.4s
    umlal2 v<pair2_0_dag88>.2d, v<araw0>.4s, v<braw1>.4s
    umlal2 v<pair2_0_dag88>.2d, v<araw1>.4s, v<braw0>.4s
    udot v<dot2>.4s, v<cut1>.16b, v<atop0>.4b[1]
    ldp w<sa6>, w<sa7>, [x1, #24]
    umlal2 v<pair2_1_dag94>.2d, v<araw1>.4s, v<rollb4>.4s
    ushr v<h2>.4s, v<dot2>.4s, #15
    // Columns 8 through 11.
    ext v<prev2>.16b, v<h1>.16b, v<h2>.16b, #12
    umlal v<pair2_0_dag88>.2d, v<rolla8>.2s, v<rollb6>.2s
    umaddl x<p7>, w<sa7>, w<sb0>, x<p7_dag74>
    umaddl x<p6_dag71>, w<sa6>, w<sb0>, x<p6_dag66>
    extr x<align3>, x<p7>, x<p5>, #32
    umlal v<pair2_0_dag88>.2d, v<araw1>.2s, v<braw1>.2s
    umlal v<pair2_1_dag94>.2d, v<rolla8>.2s, v<braw1>.2s
    shl v<bias2_0>.2d, v<prev2>.2d, #31
    umaddl x<p6>, w<sa0>, w<sb6>, x<p6_dag71>
    shl v<bias2_1>.2d, v<h2>.2d, #31
    add v<pair2_1>.2d, v<pair2_1_dag94>.2d, v<bias2_1>.2d
    adcs x<out3>, x<p6>, x<align3>
    add v<pair2_0>.2d, v<pair2_0_dag88>.2d, v<bias2_0>.2d
    umov x<p11>, v<pair2_1>.d[1]
    stp x<out2>, x<out3>, [x0, #16]
    umov x<p9_dag100>, v<pair2_1>.d[0]
    umov x<p8_dag99>, v<pair2_0>.d[0]
    umaddl x<p9_dag105>, w<sa2>, w<sb7>, x<p9_dag100>
    movi v<dot3>.16b, #0
    umaddl x<p8_dag103>, w<sa1>, w<sb7>, x<p8_dag99>
    umaddl x<p8>, w<sa7>, w<sb1>, x<p8_dag103>
    udot v<dot3>.4s, v<cut2>.16b, v<atop0>.4b[1]
    umaddl x<p9>, w<sa7>, w<sb2>, x<p9_dag105>
    ushr v<h3>.4s, v<dot3>.4s, #15
    umov x<p10>, v<pair2_0>.d[1]
    extr x<align4>, x<p9>, x<p7>, #32
    adcs x<out4>, x<p8>, x<align4>
    extr x<align5>, x<p11>, x<p9>, #32
    umull2 v<pair3_0_dag118>.2d, v<araw1>.4s, v<braw1>.4s
    // Columns 12 through 15.
    ext v<prev3>.16b, v<h2>.16b, v<h3>.16b, #12
    shl v<bias3_1>.2d, v<h3>.2d, #31
    shl v<bias3_0>.2d, v<prev3>.2d, #31
    adcs x<out5>, x<p10>, x<align5>
    stp x<out4>, x<out5>, [x0, #32]
    add v<pair3_0>.2d, v<pair3_0_dag118>.2d, v<bias3_0>.2d
    umov x<p13_dag121>, v<bias3_1>.d[0]
    umov x<p12_dag120>, v<pair3_0>.d[0]
    ldp w<sa4>, w<sa5>, [x1, #16]
    umaddl x<p13_dag128>, w<sa6>, w<sb7>, x<p13_dag121>
    umaddl x<p12_dag125>, w<sa5>, w<sb7>, x<p12_dag120>
    umov x<p15>, v<bias3_1>.d[1]
    ldp w<sb4>, w<sb5>, [x2, #16]
    umaddl x<p13>, w<sa7>, w<sb6>, x<p13_dag128>
    umov x<p14>, v<pair3_0>.d[1]
    extr x<align6>, x<p13>, x<p11>, #32
    umaddl x<p12>, w<sa7>, w<sb5>, x<p12_dag125>
    extr x<align7>, x<p15>, x<p13>, #32
    adcs x<out6>, x<p12>, x<align6>
    adc x<out7>, x<p14>, x<align7>
    stp x<out6>, x<out7>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256

.section .rodata
.p2align 4
.Lmpick0:
    .word 4294967041, 4294902019, 4278256389, 16975111
.Lmpick1:
    .word 50661129, 84347147, 118033165, 151719183
.Lmpick2:
    .word 185405439, 219152383, 268435455, 4294967295
.section .note.GNU-stack,"",%progbits
