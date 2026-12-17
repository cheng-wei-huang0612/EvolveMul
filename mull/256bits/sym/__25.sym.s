// @id: mull_256bits__25
// @tags: radix32, dotprod, scalar, neon, exact-overflow-recovery
// @parent: mull_256bits__23
// @note: Distribute word pairs using a stripe partition with a 0-word scalar band.
// Multiply 8 unsigned base-B words with B=2^32. All three buffers are disjoint.
// U convolves their high bytes. For Q=B^2 and h=U>>15 the columns
// P[i]=C[i]-h[i]*Q/2+h[i-1]*B/2 telescope to the original product.
// Each column loses less than 8*511*2^48 before projection. Including the adjacent
// estimate, 0 <= P[i] < (4088+32768)*2^48 + 8*2^32 < Q.
// P[15] < B. The interior words add the odd columns with a 32-bit offset.
// Fixed output slots hold temporary projected pairs only until their final reads.
// The 0-byte stack protects the callee-saved registers.
// The low 64-by-64 product supplies word 0. Replace P[0] and P[1]
// by that word and fold their carry into column 2. Its high word
// includes a[1]*b[1]. The excess is in [0,2B), keeping P[2] in [0,Q).
// Stop projection before the last four columns. At that boundary
// add the previous high half plus h[2n-5]*B/2 and the incoming carry
// to the full top 64-by-64 product and two remaining corner terms.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=773b296c916225b01a036b8229e82a3ef8b090810950935be25132a4a9054a12 preset=gq4 seed=78453 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<mpick0>, .Lmpick0
    ldp q<braw0>, q<braw1>, [x2, #0]
    uzp2 v<bh0>.8h, v<braw0>.8h, v<braw1>.8h
    ldp q<araw0>, q<araw1>, [x1, #0]
    uzp2 v<ah0>.8h, v<araw0>.8h, v<araw1>.8h
    uzp2 v<atop0>.16b, v<ah0>.16b, v<ah0>.16b
    movi v<dot0>.16b, #0
    tbl v<cut0>.16b, {v<bh0>.16b}, v<mpick0>.16b
    udot v<dot0>.4s, v<cut0>.16b, v<atop0>.4b[0]
    // One UDOT projection corrects all wrapped column products.
    movi v<zero>.16b, #0
    ext v<rollb8>.16b, v<braw1>.16b, v<zero>.16b, #4
    ushr v<h0>.4s, v<dot0>.4s, #15
    shl v<firstcorr>.2d, v<h0>.2d, #31
    movi v<dot1>.16b, #0
    // Columns 0 through 3.
    ldr x<loa>, [x1, #0]
    lsr x<sa1>, x<loa>, #32
    ldr q<mpick1>, .Lmpick1
    ldr x<lob>, [x2, #0]
    umulh x<initial>, x<loa>, x<lob>
    tbl v<cut1>.16b, {v<bh0>.16b}, v<mpick1>.16b
    udot v<dot1>.4s, v<cut1>.16b, v<atop0>.4b[0]
    ldp w<sb2>, w<sb3>, [x2, #8]
    ext v<rolla4>.16b, v<araw0>.16b, v<araw1>.16b, #4
    ext v<rolla2>.16b, v<zero>.16b, v<araw0>.16b, #12
    umull v<pair1_0_dag39>.2d, v<araw0>.2s, v<braw1>.2s
    umov x<coef3>, v<firstcorr>.d[1]
    ext v<rollb4>.16b, v<braw0>.16b, v<braw1>.16b, #4
    umlal2 v<pair1_0_dag39>.2d, v<rolla2>.4s, v<rollb4>.4s
    udot v<dot1>.4s, v<cut0>.16b, v<atop0>.4b[1]
    umaddl x<p3_dag24>, w<loa>, w<sb3>, x<coef3>
    umull v<pair1_1_dag49>.2d, v<araw0>.2s, v<rollb8>.2s
    umlal v<pair1_1_dag49>.2d, v<rolla4>.2s, v<braw1>.2s
    umlal2 v<pair1_1_dag49>.2d, v<araw0>.4s, v<rollb4>.4s
    add x<p2_dag21>, x<initial>, x<coef3>, lsl #32
    umaddl x<p2_dag22>, w<loa>, w<sb2>, x<p2_dag21>
    umlal2 v<pair1_0_dag39>.2d, v<araw0>.4s, v<braw0>.4s
    ldp w<sa2>, w<sa3>, [x1, #8]
    ext v<rolla8>.16b, v<araw1>.16b, v<zero>.16b, #4
    umlal2 v<pair1_1_dag49>.2d, v<rolla4>.4s, v<braw0>.4s
    ldr q<mpick2>, .Lmpick2
    tbl v<cut2>.16b, {v<bh0>.16b}, v<mpick2>.16b
    umlal v<pair1_1_dag49>.2d, v<araw1>.2s, v<rollb4>.2s
    umlal v<pair1_1_dag49>.2d, v<rolla8>.2s, v<braw0>.2s
    ldp w<sb0>, w<sb1>, [x2, #0]
    ushr v<h1>.4s, v<dot1>.4s, #15
    // Columns 4 through 7.
    ext v<prev1>.16b, v<h0>.16b, v<h1>.16b, #12
    shl v<bias1_0>.2d, v<prev1>.2d, #31
    umaddl x<p3_dag25>, w<sa1>, w<sb2>, x<p3_dag24>
    umaddl x<p3_dag26>, w<sa2>, w<sb1>, x<p3_dag25>
    umaddl x<p3>, w<sa3>, w<sb0>, x<p3_dag26>
    ext v<rolla6>.16b, v<araw0>.16b, v<araw1>.16b, #12
    umlal v<pair1_0_dag39>.2d, v<rolla6>.2s, v<rollb4>.2s
    umlal v<pair1_0_dag39>.2d, v<araw1>.2s, v<braw0>.2s
    umaddl x<p2>, w<sa2>, w<sb0>, x<p2_dag22>
    adds x<out1>, x<p2>, x<p3>, lsl #32
    umull2 v<pair2_1_dag89>.2d, v<rolla4>.4s, v<braw1>.4s
    mul x<out0>, x<loa>, x<lob>
    add v<pair1_0>.2d, v<pair1_0_dag39>.2d, v<bias1_0>.2d
    movi v<dot2>.16b, #0
    udot v<dot2>.4s, v<cut2>.16b, v<atop0>.4b[0]
    umull2 v<pair2_0_dag83>.2d, v<araw0>.4s, v<braw1>.4s
    shl v<bias1_1>.2d, v<h1>.2d, #31
    add v<pair1_1>.2d, v<pair1_1_dag49>.2d, v<bias1_1>.2d
    umlal v<pair2_1_dag89>.2d, v<araw1>.2s, v<rollb8>.2s
    umlal v<pair2_0_dag83>.2d, v<rolla6>.2s, v<rollb8>.2s
    umlal v<pair2_0_dag83>.2d, v<araw1>.2s, v<braw1>.2s
    udot v<dot2>.4s, v<cut1>.16b, v<atop0>.4b[1]
    umlal v<pair2_1_dag89>.2d, v<rolla8>.2s, v<braw1>.2s
    umlal2 v<pair2_1_dag89>.2d, v<araw1>.4s, v<rollb4>.4s
    stp q<pair1_0>, q<pair1_1>, [x0, #16] // @slothy:writes=[m0]
    stp x<out0>, x<out1>, [x0, #0]
    ldp w<sa6>, w<sa7>, [x1, #24]
    ldp w<sb6>, w<sb7>, [x2, #24]
    umaddl x<partial7_dag68>, w<loa>, w<sb7>, xzr
    umaddl x<partial6_dag64>, w<loa>, w<sb6>, xzr
    umaddl x<partial7>, w<sa7>, w<sb0>, x<partial7_dag68>
    umlal2 v<pair2_0_dag83>.2d, v<rolla6>.4s, v<rollb4>.4s
    umlal2 v<pair2_0_dag83>.2d, v<araw1>.4s, v<braw0>.4s
    ushr v<h2>.4s, v<dot2>.4s, #15
    // Columns 8 through 11.
    ext v<prev2>.16b, v<h1>.16b, v<h2>.16b, #12
    shl v<bias2_1>.2d, v<h2>.2d, #31
    add v<pair2_1>.2d, v<pair2_1_dag89>.2d, v<bias2_1>.2d
    ldp x<p5>, x<p7_dag60>, [x0, #32] // @slothy:reads=[m0] @slothy:writes=[m2]
    umov x<p9_dag95>, v<pair2_1>.d[0]
    umaddl x<p9_dag100>, w<sa2>, w<sb7>, x<p9_dag95>
    extr x<align2>, x<p5>, x<p3>, #32
    shl v<bias2_0>.2d, v<prev2>.2d, #31
    add v<pair2_0>.2d, v<pair2_0_dag83>.2d, v<bias2_0>.2d
    umov x<p8_dag94>, v<pair2_0>.d[0]
    umaddl x<p9>, w<sa7>, w<sb2>, x<p9_dag100>
    umaddl x<partial6>, w<sa6>, w<sb0>, x<partial6_dag64>
    add x<p7>, x<p7_dag60>, x<partial7>
    extr x<align3>, x<p7>, x<p5>, #32
    ldp x<p4>, x<p6_dag59>, [x0, #16] // @slothy:reads=[m0] @slothy:writes=[m1]
    add x<p6>, x<p6_dag59>, x<partial6>
    adcs x<out2>, x<p4>, x<align2>
    umaddl x<p8_dag98>, w<sa7>, w<sb1>, x<p8_dag94>
    umaddl x<p8>, w<sa1>, w<sb7>, x<p8_dag98>
    umov x<p11>, v<pair2_1>.d[1]
    extr x<align5>, x<p11>, x<p9>, #32
    umov x<p10>, v<pair2_0>.d[1]
    extr x<align4>, x<p9>, x<p7>, #32
    adcs x<out3>, x<p6>, x<align3>
    adcs x<out4>, x<p8>, x<align4>
    stp x<out2>, x<out3>, [x0, #16] // @slothy:reads=[m1]
    adcs x<out5>, x<p10>, x<align5>
    umov w<factor>, v<h2>.s[3]
    stp x<out4>, x<out5>, [x0, #32] // @slothy:reads=[m2]
    lsr x<cutoff>, x<p11>, #32
    ldr x<endb>, [x2, #24]
    add x<finish>, x<cutoff>, x<factor>, lsl #31
    // Columns 12 through 15.
    ldr x<enda>, [x1, #24]
    mul x<lowend_dag114>, x<enda>, x<endb>
    umulh x<highend_dag115>, x<enda>, x<endb>
    adcs x<lowend_dag118>, x<lowend_dag114>, x<finish>
    adc x<highend_dag119>, x<highend_dag115>, xzr
    ldp w<sa4>, w<sa5>, [x1, #16]
    umull x<outer5>, w<sa5>, w<sb7>
    adds x<lowend_dag120>, x<lowend_dag118>, x<outer5>
    adc x<highend_dag121>, x<highend_dag119>, xzr
    ldp w<sb4>, w<sb5>, [x2, #16]
    umull x<outer7>, w<sa7>, w<sb5>
    adds x<lowend>, x<lowend_dag120>, x<outer7>
    adc x<highend>, x<highend_dag121>, xzr
    stp x<lowend>, x<highend>, [x0, #48]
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
