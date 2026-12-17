// @id: mull_256bits__26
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
// For f=floor((C[11]+h[10]*B/2)/B), h[10]<=9 implies f<=4B-4.
// Add floor(f/2) to one corner and ceil(f/2) to the other.
// Each sum is at most (B-1)^2 + 2B-2 < 2^64.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=f7b170a3e878e31344e8f68c1ae4a237c3180e726be9cd544281da11eccac1ec preset=gq5 seed=80254 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<mpick0>, .Lmpick0
    ldp q<braw0>, q<braw1>, [x1, #0]
    ldp q<araw0>, q<araw1>, [x2, #0]
    uzp2 v<ah0>.8h, v<araw0>.8h, v<araw1>.8h
    movi v<dot0>.16b, #0
    uzp2 v<bh0>.8h, v<braw0>.8h, v<braw1>.8h
    uzp2 v<atop0>.16b, v<ah0>.16b, v<ah0>.16b
    tbl v<cut0>.16b, {v<bh0>.16b}, v<mpick0>.16b
    udot v<dot0>.4s, v<cut0>.16b, v<atop0>.4b[0]
    uzp1 v<line0_0>.4s, v<araw0>.4s, v<araw1>.4s
    // One UDOT projection corrects all wrapped column products.
    movi v<zero>.16b, #0
    ushr v<h0>.4s, v<dot0>.4s, #15
    ext v<shift0_0>.16b, v<zero>.16b, v<line0_0>.16b, #12
    umull v<pair1_0_dag40>.2d, v<line0_0>.2s, v<braw1>.s[0]
    shl v<firstcorr>.2d, v<h0>.2d, #31
    ldr q<mpick1>, .Lmpick1
    umov x<coef3>, v<firstcorr>.d[1]
    tbl v<cut1>.16b, {v<bh0>.16b}, v<mpick1>.16b
    movi v<dot1>.16b, #0
    umlal2 v<pair1_0_dag40>.2d, v<shift0_0>.4s, v<braw0>.s[2]
    udot v<dot1>.4s, v<cut1>.16b, v<atop0>.4b[0]
    uzp2 v<line0_1>.4s, v<araw0>.4s, v<araw1>.4s
    umlal2 v<pair1_0_dag40>.2d, v<line0_0>.4s, v<braw0>.s[0]
    udot v<dot1>.4s, v<cut0>.16b, v<atop0>.4b[1]
    ushr v<h1>.4s, v<dot1>.4s, #15
    umlal v<pair1_0_dag40>.2d, v<line0_1>.2s, v<braw0>.s[3]
    ext v<shift0_1>.16b, v<zero>.16b, v<line0_1>.16b, #12
    // Columns 0 through 3.
    ldr x<loa>, [x2, #0]
    ldr x<lob>, [x1, #0]
    umlal2 v<pair1_0_dag40>.2d, v<shift0_1>.4s, v<braw0>.s[1]
    umulh x<initial>, x<loa>, x<lob>
    // Columns 4 through 7.
    ext v<prev1>.16b, v<h0>.16b, v<h1>.16b, #12
    shl v<bias1_0>.2d, v<prev1>.2d, #31
    add x<p2_dag21>, x<initial>, x<coef3>, lsl #32
    add v<pair1_0>.2d, v<pair1_0_dag40>.2d, v<bias1_0>.2d
    ldp w<sa2>, w<sa3>, [x2, #8]
    umaddl x<p3_dag24>, w<sa3>, w<lob>, x<coef3>
    lsr x<sb1>, x<lob>, #32
    umull v<pair1_1_dag49>.2d, v<line0_0>.2s, v<braw1>.s[1]
    umlal2 v<pair1_1_dag49>.2d, v<shift0_0>.4s, v<braw0>.s[3]
    lsr x<sa1>, x<loa>, #32
    ldp w<sb2>, w<sb3>, [x1, #8]
    umaddl x<p3_dag25>, w<sa2>, w<sb1>, x<p3_dag24>
    umlal2 v<pair1_1_dag49>.2d, v<line0_0>.4s, v<braw0>.s[1]
    umaddl x<p2_dag22>, w<sa2>, w<lob>, x<p2_dag21>
    umaddl x<p3_dag26>, w<sa1>, w<sb2>, x<p3_dag25>
    umlal v<pair1_1_dag49>.2d, v<line0_1>.2s, v<braw1>.s[0]
    umaddl x<p2>, w<loa>, w<sb2>, x<p2_dag22>
    shl v<bias1_1>.2d, v<h1>.2d, #31
    umlal2 v<pair1_1_dag49>.2d, v<shift0_1>.4s, v<braw0>.s[2]
    mul x<out0>, x<loa>, x<lob>
    umlal2 v<pair1_1_dag49>.2d, v<line0_1>.4s, v<braw0>.s[0]
    umaddl x<p3>, w<loa>, w<sb3>, x<p3_dag26>
    add v<pair1_1>.2d, v<pair1_1_dag49>.2d, v<bias1_1>.2d
    adds x<out1>, x<p2>, x<p3>, lsl #32
    stp x<out0>, x<out1>, [x0, #0]
    stp q<pair1_0>, q<pair1_1>, [x0, #16] // @slothy:writes=[m0]
    ldr q<mpick2>, .Lmpick2
    tbl v<cut2>.16b, {v<bh0>.16b}, v<mpick2>.16b
    movi v<dot2>.16b, #0
    udot v<dot2>.4s, v<cut2>.16b, v<atop0>.4b[0]
    udot v<dot2>.4s, v<cut1>.16b, v<atop0>.4b[1]
    ldp x<p5>, x<p7_dag58>, [x0, #32] // @slothy:reads=[m0] @slothy:writes=[m2]
    ldp x<p4>, x<p6_dag57>, [x0, #16] // @slothy:reads=[m0] @slothy:writes=[m1]
    extr x<align2>, x<p5>, x<p3>, #32
    umull v<pair2_0_dag82>.2d, v<line0_1>.2s, v<braw1>.s[3]
    adcs x<out2>, x<p4>, x<align2>
    ldp w<sb4>, w<sb5>, [x1, #16]
    ldr x<endb>, [x1, #24]
    umlal2 v<pair2_0_dag82>.2d, v<shift0_1>.4s, v<braw1>.s[1]
    umaddl x<partial6_dag62>, w<sa1>, w<sb5>, xzr
    lsr x<sb7>, x<endb>, #32
    ushr v<h2>.4s, v<dot2>.4s, #15
    umaddl x<partial7_dag67>, w<sa1>, w<endb>, xzr
    umlal2 v<pair2_0_dag82>.2d, v<line0_1>.4s, v<braw0>.s[3]
    // Columns 8 through 11.
    ext v<prev2>.16b, v<h1>.16b, v<h2>.16b, #12
    umlal2 v<pair2_0_dag82>.2d, v<shift0_0>.4s, v<braw1>.s[2]
    umull2 v<pair2_1_dag88>.2d, v<shift0_0>.4s, v<braw1>.s[3]
    umaddl x<partial7>, w<loa>, w<sb7>, x<partial7_dag67>
    ext v<rollb4>.16b, v<braw0>.16b, v<braw1>.16b, #4
    umaddl x<partial6>, w<loa>, w<endb>, x<partial6_dag62>
    add x<p6>, x<p6_dag57>, x<partial6>
    umlal2 v<pair2_1_dag88>.2d, v<line0_0>.4s, v<braw1>.s[1]
    add x<p7>, x<p7_dag58>, x<partial7>
    umlal2 v<pair2_0_dag82>.2d, v<line0_0>.4s, v<braw1>.s[0]
    shl v<bias2_0>.2d, v<prev2>.2d, #31
    extr x<align3>, x<p7>, x<p5>, #32
    add v<pair2_0>.2d, v<pair2_0_dag82>.2d, v<bias2_0>.2d
    adcs x<out3>, x<p6>, x<align3>
    umlal2 v<pair2_1_dag88>.2d, v<araw1>.4s, v<rollb4>.4s
    umlal2 v<pair2_1_dag88>.2d, v<shift0_1>.4s, v<braw1>.s[2]
    stp x<out2>, x<out3>, [x0, #16] // @slothy:reads=[m1]
    shl v<bias2_1>.2d, v<h2>.2d, #31
    ldr x<enda>, [x2, #24]
    umov x<p8_dag94>, v<pair2_0>.d[0]
    add v<pair2_1>.2d, v<pair2_1_dag88>.2d, v<bias2_1>.2d
    lsr x<sa7>, x<enda>, #32
    umaddl x<p8_dag100>, w<enda>, w<sb2>, x<p8_dag94>
    umov x<p9_dag95>, v<pair2_1>.d[0]
    umaddl x<p8>, w<sa7>, w<sb1>, x<p8_dag100>
    ldp w<sa4>, w<sa5>, [x2, #16]
    umaddl x<p9_dag103>, w<sa5>, w<sb4>, x<p9_dag95>
    umaddl x<p9>, w<sa7>, w<sb2>, x<p9_dag103>
    umov x<p11>, v<pair2_1>.d[1]
    extr x<align4>, x<p9>, x<p7>, #32
    umov x<p10>, v<pair2_0>.d[1]
    adcs x<out4>, x<p8>, x<align4>
    extr x<align5>, x<p11>, x<p9>, #32
    adcs x<out5>, x<p10>, x<align5>
    stp x<out4>, x<out5>, [x0, #32] // @slothy:reads=[m2]
    lsr x<cutoff>, x<p11>, #32
    // Columns 12 through 15.
    umov w<factor>, v<h2>.s[3]
    add x<finish>, x<cutoff>, x<factor>, lsl #31
    lsr x<halfLo>, x<finish>, #1
    mul x<lowend_dag115>, x<enda>, x<endb>
    sub x<halfHi>, x<finish>, x<halfLo>
    umulh x<highend_dag116>, x<enda>, x<endb>
    umaddl x<outer5>, w<sa5>, w<sb7>, x<halfLo>
    umaddl x<outer7>, w<sa7>, w<sb5>, x<halfHi>
    adcs x<lowend_dag119>, x<lowend_dag115>, x<outer5>
    adc x<highend_dag120>, x<highend_dag116>, xzr
    adds x<lowend>, x<lowend_dag119>, x<outer7>
    adc x<highend>, x<highend_dag120>, xzr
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
