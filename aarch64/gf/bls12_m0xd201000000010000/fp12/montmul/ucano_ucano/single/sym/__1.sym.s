// @id: gf_bls12_m0xd201000000010000_fp12_montmul__1
// @tags: bls12-381, fp12, montmul, ucano-ucano
// @parent: __0
// @note: Projected 32-bit convolution with scalar and NEON residue projection.
// @frame-bytes: 3792

// x0 = out, x1 = a, x2 = b. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p. x25 holds -1/p modulo 2^64.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wbiasK adds K*p^2 before REDC. A single correction accepts up to 9p^2, two up to 27p^2.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montmul
.type febls12_m0xd201000000010000_fp12_montmul, %function
febls12_m0xd201000000010000_fp12_montmul:
    sub sp, sp, #3792
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #320]
    stp d10, d11, [sp, #336]
    stp d12, d13, [sp, #352]
    stp d14, d15, [sp, #368]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    ldr x25, [x16, #48]
    mov x26, x0
    mov x27, x1
    mov x28, x2

    // n0 = rawmul(a0, b0)
    add x0, sp, #384
    add x1, x27, #0
    add x2, x28, #0
    bl .Lleaf_rawmul

    // n1 = rawmul(a1, b1)
    add x0, sp, #480
    add x1, x27, #48
    add x2, x28, #48
    bl .Lleaf_rawmul

    // n2 = plus(a0, a1)
    add x0, sp, #576
    add x1, x27, #0
    add x2, x27, #48
    bl .Lleaf_plus

    // n3 = plus(b0, b1)
    add x0, sp, #624
    add x1, x28, #0
    add x2, x28, #48
    bl .Lleaf_plus

    // n4 = rawmul(n2, n3)
    add x0, sp, #672
    add x1, sp, #576
    add x2, sp, #624
    bl .Lleaf_rawmul

    // n5 = wsub(n4, n0)
    add x0, sp, #576
    add x1, sp, #672
    add x2, sp, #384
    bl .Lleaf_wsub

    // n6 = wsub(n5, n1)
    add x0, sp, #672
    add x1, sp, #576
    add x2, sp, #480
    bl .Lleaf_wsub

    // n7 = wsub(n0, n1)
    add x0, sp, #576
    add x1, sp, #384
    add x2, sp, #480
    bl .Lleaf_wsub

    // n8 = rawmul(a2, b2)
    add x0, sp, #384
    add x1, x27, #96
    add x2, x28, #96
    bl .Lleaf_rawmul

    // n9 = rawmul(a3, b3)
    add x0, sp, #480
    add x1, x27, #144
    add x2, x28, #144
    bl .Lleaf_rawmul

    // n10 = plus(a2, a3)
    add x0, sp, #768
    add x1, x27, #96
    add x2, x27, #144
    bl .Lleaf_plus

    // n11 = plus(b2, b3)
    add x0, sp, #816
    add x1, x28, #96
    add x2, x28, #144
    bl .Lleaf_plus

    // n12 = rawmul(n10, n11)
    add x0, sp, #864
    add x1, sp, #768
    add x2, sp, #816
    bl .Lleaf_rawmul

    // n13 = wsub(n12, n8)
    add x0, sp, #768
    add x1, sp, #864
    add x2, sp, #384
    bl .Lleaf_wsub

    // n14 = wsub(n13, n9)
    add x0, sp, #864
    add x1, sp, #768
    add x2, sp, #480
    bl .Lleaf_wsub

    // n15 = wsub(n8, n9)
    add x0, sp, #768
    add x1, sp, #384
    add x2, sp, #480
    bl .Lleaf_wsub

    // n16 = rawmul(a4, b4)
    add x0, sp, #384
    add x1, x27, #192
    add x2, x28, #192
    bl .Lleaf_rawmul

    // n17 = rawmul(a5, b5)
    add x0, sp, #480
    add x1, x27, #240
    add x2, x28, #240
    bl .Lleaf_rawmul

    // n18 = plus(a4, a5)
    add x0, sp, #960
    add x1, x27, #192
    add x2, x27, #240
    bl .Lleaf_plus

    // n19 = plus(b4, b5)
    add x0, sp, #1008
    add x1, x28, #192
    add x2, x28, #240
    bl .Lleaf_plus

    // n20 = rawmul(n18, n19)
    add x0, sp, #1056
    add x1, sp, #960
    add x2, sp, #1008
    bl .Lleaf_rawmul

    // n21 = wsub(n20, n16)
    add x0, sp, #960
    add x1, sp, #1056
    add x2, sp, #384
    bl .Lleaf_wsub

    // n22 = wsub(n21, n17)
    add x0, sp, #1056
    add x1, sp, #960
    add x2, sp, #480
    bl .Lleaf_wsub

    // n23 = wsub(n16, n17)
    add x0, sp, #960
    add x1, sp, #384
    add x2, sp, #480
    bl .Lleaf_wsub

    // n24 = plus(a2, a4)
    add x0, sp, #384
    add x1, x27, #96
    add x2, x27, #192
    bl .Lleaf_plus

    // n25 = plus(a3, a5)
    add x0, sp, #432
    add x1, x27, #144
    add x2, x27, #240
    bl .Lleaf_plus

    // n26 = plus(b2, b4)
    add x0, sp, #480
    add x1, x28, #96
    add x2, x28, #192
    bl .Lleaf_plus

    // n27 = plus(b3, b5)
    add x0, sp, #528
    add x1, x28, #144
    add x2, x28, #240
    bl .Lleaf_plus

    // n28 = rawmul(n24, n26)
    add x0, sp, #1152
    add x1, sp, #384
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n29 = rawmul(n25, n27)
    add x0, sp, #1248
    add x1, sp, #432
    add x2, sp, #528
    bl .Lleaf_rawmul

    // n30 = plus(n24, n25)
    add x0, sp, #1344
    add x1, sp, #384
    add x2, sp, #432
    bl .Lleaf_plus

    // n31 = plus(n26, n27)
    add x0, sp, #384
    add x1, sp, #480
    add x2, sp, #528
    bl .Lleaf_plus

    // n32 = rawmul(n30, n31)
    add x0, sp, #432
    add x1, sp, #1344
    add x2, sp, #384
    bl .Lleaf_rawmul

    // n33 = wsub(n32, n28)
    add x0, sp, #1392
    add x1, sp, #432
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n34 = wsub(n33, n29)
    add x0, sp, #384
    add x1, sp, #1392
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n35 = wsub(n28, n29)
    add x0, sp, #480
    add x1, sp, #1152
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n36 = wsub(n35, n15)
    add x0, sp, #1152
    add x1, sp, #480
    add x2, sp, #768
    bl .Lleaf_wsub

    // n37 = wsub(n34, n14)
    add x0, sp, #480
    add x1, sp, #384
    add x2, sp, #864
    bl .Lleaf_wsub

    // n38 = wsub(n36, n23)
    add x0, sp, #384
    add x1, sp, #1152
    add x2, sp, #960
    bl .Lleaf_wsub

    // n39 = wsub(n37, n22)
    add x0, sp, #1152
    add x1, sp, #480
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n40 = plus(a0, a2)
    add x0, sp, #480
    add x1, x27, #0
    add x2, x27, #96
    bl .Lleaf_plus

    // n41 = plus(a1, a3)
    add x0, sp, #528
    add x1, x27, #48
    add x2, x27, #144
    bl .Lleaf_plus

    // n42 = plus(b0, b2)
    add x0, sp, #1248
    add x1, x28, #0
    add x2, x28, #96
    bl .Lleaf_plus

    // n43 = plus(b1, b3)
    add x0, sp, #1296
    add x1, x28, #48
    add x2, x28, #144
    bl .Lleaf_plus

    // n44 = rawmul(n40, n42)
    add x0, sp, #1344
    add x1, sp, #480
    add x2, sp, #1248
    bl .Lleaf_rawmul

    // n45 = rawmul(n41, n43)
    add x0, sp, #1488
    add x1, sp, #528
    add x2, sp, #1296
    bl .Lleaf_rawmul

    // n46 = plus(n40, n41)
    add x0, sp, #1440
    add x1, sp, #480
    add x2, sp, #528
    bl .Lleaf_plus

    // n47 = plus(n42, n43)
    add x0, sp, #480
    add x1, sp, #1248
    add x2, sp, #1296
    bl .Lleaf_plus

    // n48 = rawmul(n46, n47)
    add x0, sp, #1248
    add x1, sp, #1440
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n49 = wsub(n48, n44)
    add x0, sp, #480
    add x1, sp, #1248
    add x2, sp, #1344
    bl .Lleaf_wsub

    // n50 = wsub(n49, n45)
    add x0, sp, #1248
    add x1, sp, #480
    add x2, sp, #1488
    bl .Lleaf_wsub

    // n51 = wsub(n44, n45)
    add x0, sp, #480
    add x1, sp, #1344
    add x2, sp, #1488
    bl .Lleaf_wsub

    // n52 = wsub(n51, n7)
    add x0, sp, #1344
    add x1, sp, #480
    add x2, sp, #576
    bl .Lleaf_wsub

    // n53 = wsub(n50, n6)
    add x0, sp, #480
    add x1, sp, #1248
    add x2, sp, #672
    bl .Lleaf_wsub

    // n54 = wsub(n52, n15)
    add x0, sp, #1248
    add x1, sp, #1344
    add x2, sp, #768
    bl .Lleaf_wsub

    // n55 = wsub(n53, n14)
    add x0, sp, #1344
    add x1, sp, #480
    add x2, sp, #864
    bl .Lleaf_wsub

    // n56 = plus(a0, a4)
    add x0, sp, #480
    add x1, x27, #0
    add x2, x27, #192
    bl .Lleaf_plus

    // n57 = plus(a1, a5)
    add x0, sp, #528
    add x1, x27, #48
    add x2, x27, #240
    bl .Lleaf_plus

    // n58 = plus(b0, b4)
    add x0, sp, #1440
    add x1, x28, #0
    add x2, x28, #192
    bl .Lleaf_plus

    // n59 = plus(b1, b5)
    add x0, sp, #1488
    add x1, x28, #48
    add x2, x28, #240
    bl .Lleaf_plus

    // n60 = rawmul(n56, n58)
    add x0, sp, #1584
    add x1, sp, #480
    add x2, sp, #1440
    bl .Lleaf_rawmul

    // n61 = rawmul(n57, n59)
    add x0, sp, #1680
    add x1, sp, #528
    add x2, sp, #1488
    bl .Lleaf_rawmul

    // n62 = plus(n56, n57)
    add x0, sp, #1536
    add x1, sp, #480
    add x2, sp, #528
    bl .Lleaf_plus

    // n63 = plus(n58, n59)
    add x0, sp, #480
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lleaf_plus

    // n64 = rawmul(n62, n63)
    add x0, sp, #1440
    add x1, sp, #1536
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n65 = wsub(n64, n60)
    add x0, sp, #480
    add x1, sp, #1440
    add x2, sp, #1584
    bl .Lleaf_wsub

    // n66 = wsub(n65, n61)
    add x0, sp, #1440
    add x1, sp, #480
    add x2, sp, #1680
    bl .Lleaf_wsub

    // n67 = wsub(n60, n61)
    add x0, sp, #480
    add x1, sp, #1584
    add x2, sp, #1680
    bl .Lleaf_wsub

    // n68 = wsub(n67, n7)
    add x0, sp, #1536
    add x1, sp, #480
    add x2, sp, #576
    bl .Lleaf_wsub

    // n69 = wsub(n66, n6)
    add x0, sp, #480
    add x1, sp, #1440
    add x2, sp, #672
    bl .Lleaf_wsub

    // n70 = wsub(n68, n23)
    add x0, sp, #1440
    add x1, sp, #1536
    add x2, sp, #960
    bl .Lleaf_wsub

    // n71 = wsub(n69, n22)
    add x0, sp, #1536
    add x1, sp, #480
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n72 = wadd(n15, n70)
    add x0, sp, #480
    add x1, sp, #768
    add x2, sp, #1440
    bl .Lleaf_wadd

    // n73 = wadd(n14, n71)
    add x0, sp, #768
    add x1, sp, #864
    add x2, sp, #1536
    bl .Lleaf_wadd

    // n74 = wsub(n38, n39)
    add x0, sp, #864
    add x1, sp, #384
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n75 = wadd(n38, n39)
    add x0, sp, #1440
    add x1, sp, #384
    add x2, sp, #1152
    bl .Lleaf_wadd

    // n76 = wadd(n7, n74)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #864
    bl .Lleaf_wadd

    // n77 = wadd(n6, n75)
    add x0, sp, #576
    add x1, sp, #672
    add x2, sp, #1440
    bl .Lleaf_wadd

    // n78 = wsub(n23, n22)
    add x0, sp, #672
    add x1, sp, #960
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n79 = wadd(n23, n22)
    add x0, sp, #864
    add x1, sp, #960
    add x2, sp, #1056
    bl .Lleaf_wadd

    // n80 = wadd(n54, n78)
    add x0, sp, #960
    add x1, sp, #1248
    add x2, sp, #672
    bl .Lleaf_wadd

    // n81 = wadd(n55, n79)
    add x0, sp, #672
    add x1, sp, #1344
    add x2, sp, #864
    bl .Lleaf_wadd

    // n82 = rawmul(a6, b6)
    add x0, sp, #864
    add x1, x27, #288
    add x2, x28, #288
    bl .Lleaf_rawmul

    // n83 = rawmul(a7, b7)
    add x0, sp, #1056
    add x1, x27, #336
    add x2, x28, #336
    bl .Lleaf_rawmul

    // n84 = plus(a6, a7)
    add x0, sp, #1152
    add x1, x27, #288
    add x2, x27, #336
    bl .Lleaf_plus

    // n85 = plus(b6, b7)
    add x0, sp, #1200
    add x1, x28, #288
    add x2, x28, #336
    bl .Lleaf_plus

    // n86 = rawmul(n84, n85)
    add x0, sp, #1248
    add x1, sp, #1152
    add x2, sp, #1200
    bl .Lleaf_rawmul

    // n87 = wsub(n86, n82)
    add x0, sp, #1152
    add x1, sp, #1248
    add x2, sp, #864
    bl .Lleaf_wsub

    // n88 = wsub(n87, n83)
    add x0, sp, #1248
    add x1, sp, #1152
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n89 = wsub(n82, n83)
    add x0, sp, #1152
    add x1, sp, #864
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n90 = rawmul(a8, b8)
    add x0, sp, #864
    add x1, x27, #384
    add x2, x28, #384
    bl .Lleaf_rawmul

    // n91 = rawmul(a9, b9)
    add x0, sp, #1056
    add x1, x27, #432
    add x2, x28, #432
    bl .Lleaf_rawmul

    // n92 = plus(a8, a9)
    add x0, sp, #1344
    add x1, x27, #384
    add x2, x27, #432
    bl .Lleaf_plus

    // n93 = plus(b8, b9)
    add x0, sp, #1392
    add x1, x28, #384
    add x2, x28, #432
    bl .Lleaf_plus

    // n94 = rawmul(n92, n93)
    add x0, sp, #1440
    add x1, sp, #1344
    add x2, sp, #1392
    bl .Lleaf_rawmul

    // n95 = wsub(n94, n90)
    add x0, sp, #1344
    add x1, sp, #1440
    add x2, sp, #864
    bl .Lleaf_wsub

    // n96 = wsub(n95, n91)
    add x0, sp, #1440
    add x1, sp, #1344
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n97 = wsub(n90, n91)
    add x0, sp, #1344
    add x1, sp, #864
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n98 = rawmul(a10, b10)
    add x0, sp, #864
    add x1, x27, #480
    add x2, x28, #480
    bl .Lleaf_rawmul

    // n99 = rawmul(a11, b11)
    add x0, sp, #1056
    add x1, x27, #528
    add x2, x28, #528
    bl .Lleaf_rawmul

    // n100 = plus(a10, a11)
    add x0, sp, #1536
    add x1, x27, #480
    add x2, x27, #528
    bl .Lleaf_plus

    // n101 = plus(b10, b11)
    add x0, sp, #1584
    add x1, x28, #480
    add x2, x28, #528
    bl .Lleaf_plus

    // n102 = rawmul(n100, n101)
    add x0, sp, #1632
    add x1, sp, #1536
    add x2, sp, #1584
    bl .Lleaf_rawmul

    // n103 = wsub(n102, n98)
    add x0, sp, #1536
    add x1, sp, #1632
    add x2, sp, #864
    bl .Lleaf_wsub

    // n104 = wsub(n103, n99)
    add x0, sp, #1632
    add x1, sp, #1536
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n105 = wsub(n98, n99)
    add x0, sp, #1536
    add x1, sp, #864
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n106 = plus(a8, a10)
    add x0, sp, #864
    add x1, x27, #384
    add x2, x27, #480
    bl .Lleaf_plus

    // n107 = plus(a9, a11)
    add x0, sp, #912
    add x1, x27, #432
    add x2, x27, #528
    bl .Lleaf_plus

    // n108 = plus(b8, b10)
    add x0, sp, #1056
    add x1, x28, #384
    add x2, x28, #480
    bl .Lleaf_plus

    // n109 = plus(b9, b11)
    add x0, sp, #1104
    add x1, x28, #432
    add x2, x28, #528
    bl .Lleaf_plus

    // n110 = rawmul(n106, n108)
    add x0, sp, #1776
    add x1, sp, #864
    add x2, sp, #1056
    bl .Lleaf_rawmul

    // n111 = rawmul(n107, n109)
    add x0, sp, #1872
    add x1, sp, #912
    add x2, sp, #1104
    bl .Lleaf_rawmul

    // n112 = plus(n106, n107)
    add x0, sp, #1728
    add x1, sp, #864
    add x2, sp, #912
    bl .Lleaf_plus

    // n113 = plus(n108, n109)
    add x0, sp, #864
    add x1, sp, #1056
    add x2, sp, #1104
    bl .Lleaf_plus

    // n114 = rawmul(n112, n113)
    add x0, sp, #1056
    add x1, sp, #1728
    add x2, sp, #864
    bl .Lleaf_rawmul

    // n115 = wsub(n114, n110)
    add x0, sp, #864
    add x1, sp, #1056
    add x2, sp, #1776
    bl .Lleaf_wsub

    // n116 = wsub(n115, n111)
    add x0, sp, #1056
    add x1, sp, #864
    add x2, sp, #1872
    bl .Lleaf_wsub

    // n117 = wsub(n110, n111)
    add x0, sp, #864
    add x1, sp, #1776
    add x2, sp, #1872
    bl .Lleaf_wsub

    // n118 = wsub(n117, n97)
    add x0, sp, #1728
    add x1, sp, #864
    add x2, sp, #1344
    bl .Lleaf_wsub

    // n119 = wsub(n116, n96)
    add x0, sp, #864
    add x1, sp, #1056
    add x2, sp, #1440
    bl .Lleaf_wsub

    // n120 = wsub(n118, n105)
    add x0, sp, #1056
    add x1, sp, #1728
    add x2, sp, #1536
    bl .Lleaf_wsub

    // n121 = wsub(n119, n104)
    add x0, sp, #1728
    add x1, sp, #864
    add x2, sp, #1632
    bl .Lleaf_wsub

    // n122 = plus(a6, a8)
    add x0, sp, #864
    add x1, x27, #288
    add x2, x27, #384
    bl .Lleaf_plus

    // n123 = plus(a7, a9)
    add x0, sp, #912
    add x1, x27, #336
    add x2, x27, #432
    bl .Lleaf_plus

    // n124 = plus(b6, b8)
    add x0, sp, #1824
    add x1, x28, #288
    add x2, x28, #384
    bl .Lleaf_plus

    // n125 = plus(b7, b9)
    add x0, sp, #1872
    add x1, x28, #336
    add x2, x28, #432
    bl .Lleaf_plus

    // n126 = rawmul(n122, n124)
    add x0, sp, #1968
    add x1, sp, #864
    add x2, sp, #1824
    bl .Lleaf_rawmul

    // n127 = rawmul(n123, n125)
    add x0, sp, #2064
    add x1, sp, #912
    add x2, sp, #1872
    bl .Lleaf_rawmul

    // n128 = plus(n122, n123)
    add x0, sp, #1920
    add x1, sp, #864
    add x2, sp, #912
    bl .Lleaf_plus

    // n129 = plus(n124, n125)
    add x0, sp, #864
    add x1, sp, #1824
    add x2, sp, #1872
    bl .Lleaf_plus

    // n130 = rawmul(n128, n129)
    add x0, sp, #1824
    add x1, sp, #1920
    add x2, sp, #864
    bl .Lleaf_rawmul

    // n131 = wsub(n130, n126)
    add x0, sp, #864
    add x1, sp, #1824
    add x2, sp, #1968
    bl .Lleaf_wsub

    // n132 = wsub(n131, n127)
    add x0, sp, #1824
    add x1, sp, #864
    add x2, sp, #2064
    bl .Lleaf_wsub

    // n133 = wsub(n126, n127)
    add x0, sp, #864
    add x1, sp, #1968
    add x2, sp, #2064
    bl .Lleaf_wsub

    // n134 = wsub(n133, n89)
    add x0, sp, #1920
    add x1, sp, #864
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n135 = wsub(n132, n88)
    add x0, sp, #864
    add x1, sp, #1824
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n136 = wsub(n134, n97)
    add x0, sp, #1824
    add x1, sp, #1920
    add x2, sp, #1344
    bl .Lleaf_wsub

    // n137 = wsub(n135, n96)
    add x0, sp, #1920
    add x1, sp, #864
    add x2, sp, #1440
    bl .Lleaf_wsub

    // n138 = plus(a6, a10)
    add x0, sp, #864
    add x1, x27, #288
    add x2, x27, #480
    bl .Lleaf_plus

    // n139 = plus(a7, a11)
    add x0, sp, #912
    add x1, x27, #336
    add x2, x27, #528
    bl .Lleaf_plus

    // n140 = plus(b6, b10)
    add x0, sp, #2016
    add x1, x28, #288
    add x2, x28, #480
    bl .Lleaf_plus

    // n141 = plus(b7, b11)
    add x0, sp, #2064
    add x1, x28, #336
    add x2, x28, #528
    bl .Lleaf_plus

    // n142 = rawmul(n138, n140)
    add x0, sp, #2160
    add x1, sp, #864
    add x2, sp, #2016
    bl .Lleaf_rawmul

    // n143 = rawmul(n139, n141)
    add x0, sp, #2256
    add x1, sp, #912
    add x2, sp, #2064
    bl .Lleaf_rawmul

    // n144 = plus(n138, n139)
    add x0, sp, #2112
    add x1, sp, #864
    add x2, sp, #912
    bl .Lleaf_plus

    // n145 = plus(n140, n141)
    add x0, sp, #864
    add x1, sp, #2016
    add x2, sp, #2064
    bl .Lleaf_plus

    // n146 = rawmul(n144, n145)
    add x0, sp, #2016
    add x1, sp, #2112
    add x2, sp, #864
    bl .Lleaf_rawmul

    // n147 = wsub(n146, n142)
    add x0, sp, #864
    add x1, sp, #2016
    add x2, sp, #2160
    bl .Lleaf_wsub

    // n148 = wsub(n147, n143)
    add x0, sp, #2016
    add x1, sp, #864
    add x2, sp, #2256
    bl .Lleaf_wsub

    // n149 = wsub(n142, n143)
    add x0, sp, #864
    add x1, sp, #2160
    add x2, sp, #2256
    bl .Lleaf_wsub

    // n150 = wsub(n149, n89)
    add x0, sp, #2112
    add x1, sp, #864
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n151 = wsub(n148, n88)
    add x0, sp, #864
    add x1, sp, #2016
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n152 = wsub(n150, n105)
    add x0, sp, #2016
    add x1, sp, #2112
    add x2, sp, #1536
    bl .Lleaf_wsub

    // n153 = wsub(n151, n104)
    add x0, sp, #2112
    add x1, sp, #864
    add x2, sp, #1632
    bl .Lleaf_wsub

    // n154 = wadd(n97, n152)
    add x0, sp, #864
    add x1, sp, #1344
    add x2, sp, #2016
    bl .Lleaf_wadd

    // n155 = wadd(n96, n153)
    add x0, sp, #1344
    add x1, sp, #1440
    add x2, sp, #2112
    bl .Lleaf_wadd

    // n156 = wsub(n120, n121)
    add x0, sp, #1440
    add x1, sp, #1056
    add x2, sp, #1728
    bl .Lleaf_wsub

    // n157 = wadd(n120, n121)
    add x0, sp, #2016
    add x1, sp, #1056
    add x2, sp, #1728
    bl .Lleaf_wadd

    // n158 = wadd(n89, n156)
    add x0, sp, #1056
    add x1, sp, #1152
    add x2, sp, #1440
    bl .Lleaf_wadd

    // n159 = wadd(n88, n157)
    add x0, sp, #1152
    add x1, sp, #1248
    add x2, sp, #2016
    bl .Lleaf_wadd

    // n160 = wsub(n105, n104)
    add x0, sp, #1248
    add x1, sp, #1536
    add x2, sp, #1632
    bl .Lleaf_wsub

    // n161 = wadd(n105, n104)
    add x0, sp, #1440
    add x1, sp, #1536
    add x2, sp, #1632
    bl .Lleaf_wadd

    // n162 = wadd(n136, n160)
    add x0, sp, #1536
    add x1, sp, #1824
    add x2, sp, #1248
    bl .Lleaf_wadd

    // n163 = wadd(n137, n161)
    add x0, sp, #1248
    add x1, sp, #1920
    add x2, sp, #1440
    bl .Lleaf_wadd

    // n164 = wsub(n154, n155)
    add x0, sp, #1440
    add x1, sp, #864
    add x2, sp, #1344
    bl .Lleaf_wsub

    // n165 = wadd(n154, n155)
    add x0, sp, #1632
    add x1, sp, #864
    add x2, sp, #1344
    bl .Lleaf_wadd

    // n166 = wadd(n76, n164)
    add x0, sp, #1728
    add x1, sp, #384
    add x2, sp, #1440
    bl .Lleaf_wadd

    // n167 = wadd(n77, n165)
    add x0, sp, #1440
    add x1, sp, #576
    add x2, sp, #1632
    bl .Lleaf_wadd

    // n168 = wadd(n80, n158)
    add x0, sp, #1632
    add x1, sp, #960
    add x2, sp, #1056
    bl .Lleaf_wadd

    // n169 = wadd(n81, n159)
    add x0, sp, #1824
    add x1, sp, #672
    add x2, sp, #1152
    bl .Lleaf_wadd

    // n170 = wadd(n72, n162)
    add x0, sp, #1920
    add x1, sp, #480
    add x2, sp, #1536
    bl .Lleaf_wadd

    // n171 = wadd(n73, n163)
    add x0, sp, #2016
    add x1, sp, #768
    add x2, sp, #1248
    bl .Lleaf_wadd

    // n172 = plus(a0, a6)
    add x0, sp, #2112
    add x1, x27, #0
    add x2, x27, #288
    bl .Lleaf_plus

    // n173 = plus(a1, a7)
    add x0, sp, #2160
    add x1, x27, #48
    add x2, x27, #336
    bl .Lleaf_plus

    // n174 = plus(a2, a8)
    add x0, sp, #2208
    add x1, x27, #96
    add x2, x27, #384
    bl .Lleaf_plus

    // n175 = plus(a3, a9)
    add x0, sp, #2256
    add x1, x27, #144
    add x2, x27, #432
    bl .Lleaf_plus

    // n176 = plus(a4, a10)
    add x0, sp, #2304
    add x1, x27, #192
    add x2, x27, #480
    bl .Lleaf_plus

    // n177 = plus(a5, a11)
    add x0, sp, #2352
    add x1, x27, #240
    add x2, x27, #528
    bl .Lleaf_plus

    // n178 = plus(b0, b6)
    add x0, sp, #2400
    add x1, x28, #0
    add x2, x28, #288
    bl .Lleaf_plus

    // n179 = plus(b1, b7)
    add x0, sp, #2448
    add x1, x28, #48
    add x2, x28, #336
    bl .Lleaf_plus

    // n180 = plus(b2, b8)
    add x0, sp, #2496
    add x1, x28, #96
    add x2, x28, #384
    bl .Lleaf_plus

    // n181 = plus(b3, b9)
    add x0, sp, #2544
    add x1, x28, #144
    add x2, x28, #432
    bl .Lleaf_plus

    // n182 = plus(b4, b10)
    add x0, sp, #2592
    add x1, x28, #192
    add x2, x28, #480
    bl .Lleaf_plus

    // n183 = plus(b5, b11)
    add x0, sp, #2640
    add x1, x28, #240
    add x2, x28, #528
    bl .Lleaf_plus

    // n184 = rawmul(n172, n178)
    add x0, sp, #2688
    add x1, sp, #2112
    add x2, sp, #2400
    bl .Lleaf_rawmul

    // n185 = rawmul(n173, n179)
    add x0, sp, #2784
    add x1, sp, #2160
    add x2, sp, #2448
    bl .Lleaf_rawmul

    // n186 = plus(n172, n173)
    add x0, sp, #2880
    add x1, sp, #2112
    add x2, sp, #2160
    bl .Lleaf_plus

    // n187 = plus(n178, n179)
    add x0, sp, #2928
    add x1, sp, #2400
    add x2, sp, #2448
    bl .Lleaf_plus

    // n188 = rawmul(n186, n187)
    add x0, sp, #2976
    add x1, sp, #2880
    add x2, sp, #2928
    bl .Lleaf_rawmul

    // n189 = wsub(n188, n184)
    add x0, sp, #2880
    add x1, sp, #2976
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n190 = wsub(n189, n185)
    add x0, sp, #2976
    add x1, sp, #2880
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n191 = wsub(n184, n185)
    add x0, sp, #2880
    add x1, sp, #2688
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n192 = rawmul(n174, n180)
    add x0, sp, #2688
    add x1, sp, #2208
    add x2, sp, #2496
    bl .Lleaf_rawmul

    // n193 = rawmul(n175, n181)
    add x0, sp, #2784
    add x1, sp, #2256
    add x2, sp, #2544
    bl .Lleaf_rawmul

    // n194 = plus(n174, n175)
    add x0, sp, #3072
    add x1, sp, #2208
    add x2, sp, #2256
    bl .Lleaf_plus

    // n195 = plus(n180, n181)
    add x0, sp, #3120
    add x1, sp, #2496
    add x2, sp, #2544
    bl .Lleaf_plus

    // n196 = rawmul(n194, n195)
    add x0, sp, #3168
    add x1, sp, #3072
    add x2, sp, #3120
    bl .Lleaf_rawmul

    // n197 = wsub(n196, n192)
    add x0, sp, #3072
    add x1, sp, #3168
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n198 = wsub(n197, n193)
    add x0, sp, #3168
    add x1, sp, #3072
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n199 = wsub(n192, n193)
    add x0, sp, #3072
    add x1, sp, #2688
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n200 = rawmul(n176, n182)
    add x0, sp, #2688
    add x1, sp, #2304
    add x2, sp, #2592
    bl .Lleaf_rawmul

    // n201 = rawmul(n177, n183)
    add x0, sp, #2784
    add x1, sp, #2352
    add x2, sp, #2640
    bl .Lleaf_rawmul

    // n202 = plus(n176, n177)
    add x0, sp, #3264
    add x1, sp, #2304
    add x2, sp, #2352
    bl .Lleaf_plus

    // n203 = plus(n182, n183)
    add x0, sp, #3312
    add x1, sp, #2592
    add x2, sp, #2640
    bl .Lleaf_plus

    // n204 = rawmul(n202, n203)
    add x0, sp, #3360
    add x1, sp, #3264
    add x2, sp, #3312
    bl .Lleaf_rawmul

    // n205 = wsub(n204, n200)
    add x0, sp, #3264
    add x1, sp, #3360
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n206 = wsub(n205, n201)
    add x0, sp, #3360
    add x1, sp, #3264
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n207 = wsub(n200, n201)
    add x0, sp, #3264
    add x1, sp, #2688
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n208 = plus(n174, n176)
    add x0, sp, #2688
    add x1, sp, #2208
    add x2, sp, #2304
    bl .Lleaf_plus

    // n209 = plus(n175, n177)
    add x0, sp, #2736
    add x1, sp, #2256
    add x2, sp, #2352
    bl .Lleaf_plus

    // n210 = plus(n180, n182)
    add x0, sp, #2784
    add x1, sp, #2496
    add x2, sp, #2592
    bl .Lleaf_plus

    // n211 = plus(n181, n183)
    add x0, sp, #2832
    add x1, sp, #2544
    add x2, sp, #2640
    bl .Lleaf_plus

    // n212 = rawmul(n208, n210)
    add x0, sp, #3456
    add x1, sp, #2688
    add x2, sp, #2784
    bl .Lleaf_rawmul

    // n213 = rawmul(n209, n211)
    add x0, sp, #3552
    add x1, sp, #2736
    add x2, sp, #2832
    bl .Lleaf_rawmul

    // n214 = plus(n208, n209)
    add x0, sp, #3648
    add x1, sp, #2688
    add x2, sp, #2736
    bl .Lleaf_plus

    // n215 = plus(n210, n211)
    add x0, sp, #2688
    add x1, sp, #2784
    add x2, sp, #2832
    bl .Lleaf_plus

    // n216 = rawmul(n214, n215)
    add x0, sp, #2736
    add x1, sp, #3648
    add x2, sp, #2688
    bl .Lleaf_rawmul

    // n217 = wsub(n216, n212)
    add x0, sp, #3696
    add x1, sp, #2736
    add x2, sp, #3456
    bl .Lleaf_wsub

    // n218 = wsub(n217, n213)
    add x0, sp, #2688
    add x1, sp, #3696
    add x2, sp, #3552
    bl .Lleaf_wsub

    // n219 = wsub(n212, n213)
    add x0, sp, #2784
    add x1, sp, #3456
    add x2, sp, #3552
    bl .Lleaf_wsub

    // n220 = wsub(n219, n199)
    add x0, sp, #3456
    add x1, sp, #2784
    add x2, sp, #3072
    bl .Lleaf_wsub

    // n221 = wsub(n218, n198)
    add x0, sp, #2784
    add x1, sp, #2688
    add x2, sp, #3168
    bl .Lleaf_wsub

    // n222 = wsub(n220, n207)
    add x0, sp, #2688
    add x1, sp, #3456
    add x2, sp, #3264
    bl .Lleaf_wsub

    // n223 = wsub(n221, n206)
    add x0, sp, #3456
    add x1, sp, #2784
    add x2, sp, #3360
    bl .Lleaf_wsub

    // n224 = plus(n172, n174)
    add x0, sp, #2784
    add x1, sp, #2112
    add x2, sp, #2208
    bl .Lleaf_plus

    // n225 = plus(n173, n175)
    add x0, sp, #2208
    add x1, sp, #2160
    add x2, sp, #2256
    bl .Lleaf_plus

    // n226 = plus(n178, n180)
    add x0, sp, #2256
    add x1, sp, #2400
    add x2, sp, #2496
    bl .Lleaf_plus

    // n227 = plus(n179, n181)
    add x0, sp, #2496
    add x1, sp, #2448
    add x2, sp, #2544
    bl .Lleaf_plus

    // n228 = rawmul(n224, n226)
    add x0, sp, #3552
    add x1, sp, #2784
    add x2, sp, #2256
    bl .Lleaf_rawmul

    // n229 = rawmul(n225, n227)
    add x0, sp, #3648
    add x1, sp, #2208
    add x2, sp, #2496
    bl .Lleaf_rawmul

    // n230 = plus(n224, n225)
    add x0, sp, #2544
    add x1, sp, #2784
    add x2, sp, #2208
    bl .Lleaf_plus

    // n231 = plus(n226, n227)
    add x0, sp, #2208
    add x1, sp, #2256
    add x2, sp, #2496
    bl .Lleaf_plus

    // n232 = rawmul(n230, n231)
    add x0, sp, #2784
    add x1, sp, #2544
    add x2, sp, #2208
    bl .Lleaf_rawmul

    // n233 = wsub(n232, n228)
    add x0, sp, #2208
    add x1, sp, #2784
    add x2, sp, #3552
    bl .Lleaf_wsub

    // n234 = wsub(n233, n229)
    add x0, sp, #2496
    add x1, sp, #2208
    add x2, sp, #3648
    bl .Lleaf_wsub

    // n235 = wsub(n228, n229)
    add x0, sp, #2208
    add x1, sp, #3552
    add x2, sp, #3648
    bl .Lleaf_wsub

    // n236 = wsub(n235, n191)
    add x0, sp, #2784
    add x1, sp, #2208
    add x2, sp, #2880
    bl .Lleaf_wsub

    // n237 = wsub(n234, n190)
    add x0, sp, #2208
    add x1, sp, #2496
    add x2, sp, #2976
    bl .Lleaf_wsub

    // n238 = wsub(n236, n199)
    add x0, sp, #2496
    add x1, sp, #2784
    add x2, sp, #3072
    bl .Lleaf_wsub

    // n239 = wsub(n237, n198)
    add x0, sp, #2784
    add x1, sp, #2208
    add x2, sp, #3168
    bl .Lleaf_wsub

    // n240 = plus(n172, n176)
    add x0, sp, #2208
    add x1, sp, #2112
    add x2, sp, #2304
    bl .Lleaf_plus

    // n241 = plus(n173, n177)
    add x0, sp, #2112
    add x1, sp, #2160
    add x2, sp, #2352
    bl .Lleaf_plus

    // n242 = plus(n178, n182)
    add x0, sp, #2160
    add x1, sp, #2400
    add x2, sp, #2592
    bl .Lleaf_plus

    // n243 = plus(n179, n183)
    add x0, sp, #2256
    add x1, sp, #2448
    add x2, sp, #2640
    bl .Lleaf_plus

    // n244 = rawmul(n240, n242)
    add x0, sp, #2304
    add x1, sp, #2208
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n245 = rawmul(n241, n243)
    add x0, sp, #2400
    add x1, sp, #2112
    add x2, sp, #2256
    bl .Lleaf_rawmul

    // n246 = plus(n240, n241)
    add x0, sp, #2592
    add x1, sp, #2208
    add x2, sp, #2112
    bl .Lleaf_plus

    // n247 = plus(n242, n243)
    add x0, sp, #2112
    add x1, sp, #2160
    add x2, sp, #2256
    bl .Lleaf_plus

    // n248 = rawmul(n246, n247)
    add x0, sp, #2160
    add x1, sp, #2592
    add x2, sp, #2112
    bl .Lleaf_rawmul

    // n249 = wsub(n248, n244)
    add x0, sp, #2592
    add x1, sp, #2160
    add x2, sp, #2304
    bl .Lleaf_wsub

    // n250 = wsub(n249, n245)
    add x0, sp, #2112
    add x1, sp, #2592
    add x2, sp, #2400
    bl .Lleaf_wsub

    // n251 = wsub(n244, n245)
    add x0, sp, #2208
    add x1, sp, #2304
    add x2, sp, #2400
    bl .Lleaf_wsub

    // n252 = wsub(n251, n191)
    add x0, sp, #2304
    add x1, sp, #2208
    add x2, sp, #2880
    bl .Lleaf_wsub

    // n253 = wsub(n250, n190)
    add x0, sp, #2208
    add x1, sp, #2112
    add x2, sp, #2976
    bl .Lleaf_wsub

    // n254 = wsub(n252, n207)
    add x0, sp, #2112
    add x1, sp, #2304
    add x2, sp, #3264
    bl .Lleaf_wsub

    // n255 = wsub(n253, n206)
    add x0, sp, #2304
    add x1, sp, #2208
    add x2, sp, #3360
    bl .Lleaf_wsub

    // n256 = wadd(n199, n254)
    add x0, sp, #2208
    add x1, sp, #3072
    add x2, sp, #2112
    bl .Lleaf_wadd

    // n257 = wadd(n198, n255)
    add x0, sp, #2112
    add x1, sp, #3168
    add x2, sp, #2304
    bl .Lleaf_wadd

    // n258 = wsub(n222, n223)
    add x0, sp, #2304
    add x1, sp, #2688
    add x2, sp, #3456
    bl .Lleaf_wsub

    // n259 = wadd(n222, n223)
    add x0, sp, #2400
    add x1, sp, #2688
    add x2, sp, #3456
    bl .Lleaf_wadd

    // n260 = wadd(n191, n258)
    add x0, sp, #2592
    add x1, sp, #2880
    add x2, sp, #2304
    bl .Lleaf_wadd

    // n261 = wadd(n190, n259)
    add x0, sp, #2304
    add x1, sp, #2976
    add x2, sp, #2400
    bl .Lleaf_wadd

    // n262 = wsub(n207, n206)
    add x0, sp, #2400
    add x1, sp, #3264
    add x2, sp, #3360
    bl .Lleaf_wsub

    // n263 = wadd(n207, n206)
    add x0, sp, #2688
    add x1, sp, #3264
    add x2, sp, #3360
    bl .Lleaf_wadd

    // n264 = wadd(n238, n262)
    add x0, sp, #2880
    add x1, sp, #2496
    add x2, sp, #2400
    bl .Lleaf_wadd

    // n265 = wadd(n239, n263)
    add x0, sp, #2400
    add x1, sp, #2784
    add x2, sp, #2688
    bl .Lleaf_wadd

    // n266 = wsub(n260, n76)
    add x0, sp, #2496
    add x1, sp, #2592
    add x2, sp, #384
    bl .Lleaf_wsub

    // n267 = wsub(n261, n77)
    add x0, sp, #384
    add x1, sp, #2304
    add x2, sp, #576
    bl .Lleaf_wsub

    // n268 = wsub(n264, n80)
    add x0, sp, #576
    add x1, sp, #2880
    add x2, sp, #960
    bl .Lleaf_wsub

    // n269 = wsub(n265, n81)
    add x0, sp, #960
    add x1, sp, #2400
    add x2, sp, #672
    bl .Lleaf_wsub

    // n270 = wsub(n256, n72)
    add x0, sp, #672
    add x1, sp, #2208
    add x2, sp, #480
    bl .Lleaf_wsub

    // n271 = wsub(n257, n73)
    add x0, sp, #480
    add x1, sp, #2112
    add x2, sp, #768
    bl .Lleaf_wsub

    // n272 = wsub(n266, n158)
    add x0, sp, #768
    add x1, sp, #2496
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n273 = wsub(n267, n159)
    add x0, sp, #1056
    add x1, sp, #384
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n274 = wsub(n268, n162)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #1536
    bl .Lleaf_wsub

    // n275 = wsub(n269, n163)
    add x0, sp, #576
    add x1, sp, #960
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n276 = wsub(n270, n154)
    add x0, sp, #960
    add x1, sp, #672
    add x2, sp, #864
    bl .Lleaf_wsub

    // n277 = wsub(n271, n155)
    add x0, sp, #672
    add x1, sp, #480
    add x2, sp, #1344
    bl .Lleaf_wsub

    // n278 = wbias11(n166)
    add x0, sp, #480
    add x1, sp, #1728
    adrp x2, .Lwbias11
    add x2, x2, :lo12:.Lwbias11
    bl .Lleaf_wbias11

    // n279 = redc2(n278)
    add x0, x26, #0
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n280 = wbias5(n167)
    add x0, sp, #480
    add x1, sp, #1440
    adrp x2, .Lwbias5
    add x2, x2, :lo12:.Lwbias5
    bl .Lleaf_wbias5

    // n281 = redc2(n280)
    add x0, x26, #48
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n282 = wbias9(n168)
    add x0, sp, #480
    add x1, sp, #1632
    adrp x2, .Lwbias9
    add x2, x2, :lo12:.Lwbias9
    bl .Lleaf_wbias9

    // n283 = redc2(n282)
    add x0, x26, #96
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n284 = wbias3(n169)
    add x0, sp, #480
    add x1, sp, #1824
    adrp x2, .Lwbias3
    add x2, x2, :lo12:.Lwbias3
    bl .Lleaf_wbias3

    // n285 = redc2(n284)
    add x0, x26, #144
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n286 = wbias7(n170)
    add x0, sp, #480
    add x1, sp, #1920
    adrp x2, .Lwbias7
    add x2, x2, :lo12:.Lwbias7
    bl .Lleaf_wbias7

    // n287 = redc2(n286)
    add x0, x26, #192
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n288 = wbias1(n171)
    add x0, sp, #480
    add x1, sp, #2016
    adrp x2, .Lwbias1
    add x2, x2, :lo12:.Lwbias1
    bl .Lleaf_wbias1

    // n289 = redc2(n288)
    add x0, x26, #240
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n290 = wbias10(n272)
    add x0, sp, #480
    add x1, sp, #768
    adrp x2, .Lwbias10
    add x2, x2, :lo12:.Lwbias10
    bl .Lleaf_wbias10

    // n291 = redc2(n290)
    add x0, x26, #288
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n292 = wbias4(n273)
    add x0, sp, #480
    add x1, sp, #1056
    adrp x2, .Lwbias4
    add x2, x2, :lo12:.Lwbias4
    bl .Lleaf_wbias4

    // n293 = redc2(n292)
    add x0, x26, #336
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n294 = wbias8(n274)
    add x0, sp, #480
    add x1, sp, #384
    adrp x2, .Lwbias8
    add x2, x2, :lo12:.Lwbias8
    bl .Lleaf_wbias8

    // n295 = redc2(n294)
    add x0, x26, #384
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n296 = wbias2(n275)
    add x0, sp, #384
    add x1, sp, #576
    adrp x2, .Lwbias2
    add x2, x2, :lo12:.Lwbias2
    bl .Lleaf_wbias2

    // n297 = redc2(n296)
    add x0, x26, #432
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n298 = wbias6(n276)
    add x0, sp, #384
    add x1, sp, #960
    adrp x2, .Lwbias6
    add x2, x2, :lo12:.Lwbias6
    bl .Lleaf_wbias6

    // n299 = redc2(n298)
    add x0, x26, #480
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    // n300 = redc2(n277)
    add x0, x26, #528
    add x1, sp, #672
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc2

    ldp d14, d15, [sp, #368]
    ldp d12, d13, [sp, #352]
    ldp d10, d11, [sp, #336]
    ldp d8, d9, [sp, #320]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #3792
    ret

.p2align 4
.Lleaf_rawmul:
slothy_zone0_begin:
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<na2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nbhi0>.8h, v<nb0>.8h, v<nb1>.8h
    uzp2 v<nbhi1>.8h, v<nb2>.8h, v<nzero>.8h
    uzp2 v<nbtop>.16b, v<nbhi0>.16b, v<nbhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<nset0>.16b, {v<nbtop>.16b}, v<npick0>.16b
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<nset0>.16b, v<natop>.4b[0]
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<nset0>.16b, v<natop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<nset1>.16b, v<natop>.4b[0]
    udot v<napprox2>.4s, v<nset1>.16b, v<natop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<nset1>.16b, v<natop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<nset2>.16b, {v<nbtop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<nset2>.16b, v<natop>.4b[0]
    udot v<napprox3>.4s, v<nset2>.16b, v<natop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<nset2>.16b, v<natop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<nset3>.16b, {v<nbtop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<nset3>.16b, v<natop>.4b[0]
    udot v<napprox4>.4s, v<nset3>.16b, v<natop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<nset3>.16b, v<natop>.4b[2]
    // X=high64(A0*B0)+a2*b0+a0*b2 < 3W for 64-bit A0,B0.
    // Keep both carry bits. Column 3 absorbs floor(X/S).
    ldr x<nleft>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<nright>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<nsa2>, w<nsa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<nsb0>, w<nsb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<nsb2>, w<nsb3>, [x2, #8] // @slothy:reads=[field_buffers]
    umull x<nterm>, w<nsa2>, w<nsb0>
    adds x<nupper>, x<nupper>, x<nterm>
    cset x<nwide>, cs
    umull x<nterm>, w<nsa0>, w<nsb2>
    adds x<nupper>, x<nupper>, x<nterm>
    adc x<nwide>, x<nwide>, xzr
    extr x<nwide>, x<nwide>, x<nupper>, #32
    umull x<nraw3>, w<nsa3>, w<nsb0>
    umaddl x<nraw3>, w<nsa2>, w<nsb1>, x<nraw3>
    umaddl x<nraw3>, w<nsa1>, w<nsb2>, x<nraw3>
    umaddl x<nraw3>, w<nsa0>, w<nsb3>, x<nraw3>
    add x<nproduct1>, x<nupper>, x<nraw3>, lsl #32
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<nadjust>, v<nh0>.s[3]
    add x<nc3>, x<nraw3>, x<nwide>
    add x<nc3>, x<nc3>, x<nadjust>, lsl #63
    stp x<nproduct0>, x<nproduct1>, [x0, #0] // @slothy:writes=[field_buffers]
    // Project columns 4..7 as even and odd pairs.
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<nprev1>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<nprev1>.2d, #31
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umull2 v<nmac4b0>.2d, v<nslide0g0>.4s, v<nb1>.s[2]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<nmac4b0>.2d, v<nslide1g0>.4s, v<nb1>.s[1]
    umlal v<nmac4b0>.2d, v<npar0g0>.2s, v<nb1>.s[0]
    add v<neven1>.2d, v<neven1>.2d, v<nmac4b0>.2d
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umull2 v<nmac5b0>.2d, v<nslide0g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac5b0>.2d, v<nslide1g0>.4s, v<nb1>.s[2]
    umlal v<nmac5b0>.2d, v<npar0g0>.2s, v<nb1>.s[1]
    umlal v<nmac5b0>.2d, v<npar1g0>.2s, v<nb1>.s[0]
    add v<nodd1>.2d, v<nodd1>.2d, v<nmac5b0>.2d
    stp q<neven1>, q<nodd1>, [sp, #160] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #160] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #176] // @slothy:reads=[neonpair1]
    ldp w<nsa4>, w<nsa5>, [x1, #16] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<nsa4>, w<nsb0>, x<nc4>
    umaddl x<nc4>, w<nsa3>, w<nsb1>, x<nc4>
    umaddl x<nc4>, w<nsa2>, w<nsb2>, x<nc4>
    umaddl x<nc4>, w<nsa1>, w<nsb3>, x<nc4>
    umaddl x<nc5>, w<nsa5>, w<nsb0>, x<nc5>
    umaddl x<nc5>, w<nsa4>, w<nsb1>, x<nc5>
    umaddl x<nc5>, w<nsa3>, w<nsb2>, x<nc5>
    umaddl x<nc5>, w<nsa2>, w<nsb3>, x<nc5>
    extr x<nshift>, x<nc5>, x<nc3>, #32
    adds x<nproduct2>, x<nc4>, x<nshift>
    ldp w<nsa6>, w<nsa7>, [x1, #24] // @slothy:reads=[field_buffers]
    umaddl x<nc6>, w<nsa6>, w<nsb0>, x<nc6>
    umaddl x<nc6>, w<nsa5>, w<nsb1>, x<nc6>
    umaddl x<nc6>, w<nsa4>, w<nsb2>, x<nc6>
    umaddl x<nc6>, w<nsa3>, w<nsb3>, x<nc6>
    umaddl x<nc7>, w<nsa7>, w<nsb0>, x<nc7>
    umaddl x<nc7>, w<nsa6>, w<nsb1>, x<nc7>
    umaddl x<nc7>, w<nsa5>, w<nsb2>, x<nc7>
    umaddl x<nc7>, w<nsa4>, w<nsb3>, x<nc7>
    extr x<nshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<nshift>
    stp x<nproduct2>, x<nproduct3>, [x0, #16] // @slothy:writes=[field_buffers]
    // Project columns 8..11 as even and odd pairs.
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    umull2 v<nmac8b0>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    umlal2 v<nmac8b0>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    umlal v<nmac8b0>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    umlal v<nmac8b0>.2d, v<npar1g0>.2s, v<nb1>.s[3]
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide1g1>.2s, v<nb1>.s[1]
    umlal2 v<nmac8b0>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    add v<neven2>.2d, v<neven2>.2d, v<nmac8b0>.2d
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umull2 v<nmac9b0>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac9b0>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal v<nmac9b0>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal v<nmac9b0>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nmac9b0>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nmac9b0>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal2 v<nmac9b0>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal2 v<nmac9b0>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    add v<nodd2>.2d, v<nodd2>.2d, v<nmac9b0>.2d
    stp q<neven2>, q<nodd2>, [sp, #192] // @slothy:writes=[neonpair2]
    ldp x<nc8>, x<nc10>, [sp, #192] // @slothy:reads=[neonpair2]
    ldp x<nc9>, x<nc11>, [sp, #208] // @slothy:reads=[neonpair2]
    ldp w<nsa8>, w<nsa9>, [x1, #32] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<nsa8>, w<nsb0>, x<nc8>
    umaddl x<nc8>, w<nsa7>, w<nsb1>, x<nc8>
    umaddl x<nc8>, w<nsa6>, w<nsb2>, x<nc8>
    umaddl x<nc8>, w<nsa5>, w<nsb3>, x<nc8>
    umaddl x<nc9>, w<nsa9>, w<nsb0>, x<nc9>
    umaddl x<nc9>, w<nsa8>, w<nsb1>, x<nc9>
    umaddl x<nc9>, w<nsa7>, w<nsb2>, x<nc9>
    umaddl x<nc9>, w<nsa6>, w<nsb3>, x<nc9>
    extr x<nshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<nshift>
    ldp w<nsa10>, w<nsa11>, [x1, #40] // @slothy:reads=[field_buffers]
    umaddl x<nc10>, w<nsa10>, w<nsb0>, x<nc10>
    umaddl x<nc10>, w<nsa9>, w<nsb1>, x<nc10>
    umaddl x<nc10>, w<nsa8>, w<nsb2>, x<nc10>
    umaddl x<nc10>, w<nsa7>, w<nsb3>, x<nc10>
    umaddl x<nc11>, w<nsa11>, w<nsb0>, x<nc11>
    umaddl x<nc11>, w<nsa10>, w<nsb1>, x<nc11>
    umaddl x<nc11>, w<nsa9>, w<nsb2>, x<nc11>
    umaddl x<nc11>, w<nsa8>, w<nsb3>, x<nc11>
    extr x<nshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<nshift>
    stp x<nproduct4>, x<nproduct5>, [x0, #32] // @slothy:writes=[field_buffers]
    // Project columns 12..15 as even and odd pairs.
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    ext v<nprev3>.16b, v<nh2>.16b, v<nh3>.16b, #12
    shl v<neven3>.2d, v<nprev3>.2d, #31
    umull v<nmac12b0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umlal v<nmac12b0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<nmac12b0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal2 v<nmac12b0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac12b0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac12b0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<nmac12b0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal v<nmac12b0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    add v<neven3>.2d, v<neven3>.2d, v<nmac12b0>.2d
    shl v<nodd3>.2d, v<nh3>.2d, #31
    umull v<nmac13b0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    umlal v<nmac13b0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal2 v<nmac13b0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal2 v<nmac13b0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac13b0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nmac13b0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal v<nmac13b0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal v<nmac13b0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    add v<nodd3>.2d, v<nodd3>.2d, v<nmac13b0>.2d
    stp q<neven3>, q<nodd3>, [sp, #224] // @slothy:writes=[neonpair3]
    ldp x<nc12>, x<nc14>, [sp, #224] // @slothy:reads=[neonpair3]
    ldp x<nc13>, x<nc15>, [sp, #240] // @slothy:reads=[neonpair3]
    umaddl x<nc12>, w<nsa11>, w<nsb1>, x<nc12>
    umaddl x<nc12>, w<nsa10>, w<nsb2>, x<nc12>
    umaddl x<nc12>, w<nsa9>, w<nsb3>, x<nc12>
    umaddl x<nc13>, w<nsa11>, w<nsb2>, x<nc13>
    umaddl x<nc13>, w<nsa10>, w<nsb3>, x<nc13>
    extr x<nshift>, x<nc13>, x<nc11>, #32
    adcs x<nproduct6>, x<nc12>, x<nshift>
    umaddl x<nc14>, w<nsa11>, w<nsb3>, x<nc14>
    extr x<nshift>, x<nc15>, x<nc13>, #32
    adcs x<nproduct7>, x<nc14>, x<nshift>
    stp x<nproduct6>, x<nproduct7>, [x0, #48] // @slothy:writes=[field_buffers]
    // Project columns 16..19 as even and odd pairs.
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<nprev4>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<neven4>.2d, v<nprev4>.2d, #31
    umull2 v<nmac16b0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac16b0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nmac16b0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal v<nmac16b0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal v<nmac16b0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    add v<neven4>.2d, v<neven4>.2d, v<nmac16b0>.2d
    shl v<nodd4>.2d, v<nh4>.2d, #31
    umull2 v<nmac17b0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    umlal2 v<nmac17b0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal v<nmac17b0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal v<nmac17b0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nmac17b0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nmac17b0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    add v<nodd4>.2d, v<nodd4>.2d, v<nmac17b0>.2d
    stp q<neven4>, q<nodd4>, [sp, #256] // @slothy:writes=[neonpair4]
    ldp x<nc16>, x<nc18>, [sp, #256] // @slothy:reads=[neonpair4]
    ldp x<nc17>, x<nc19>, [sp, #272] // @slothy:reads=[neonpair4]
    extr x<nshift>, x<nc17>, x<nc15>, #32
    adcs x<nproduct8>, x<nc16>, x<nshift>
    extr x<nshift>, x<nc19>, x<nc17>, #32
    adcs x<nproduct9>, x<nc18>, x<nshift>
    stp x<nproduct8>, x<nproduct9>, [x0, #64] // @slothy:writes=[field_buffers]
    // Project columns 20..23 as even and odd pairs.
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<nprev5>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<neven5>.2d, v<nprev5>.2d, #31
    umull v<nmac20b0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umlal v<nmac20b0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nmac20b0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    add v<neven5>.2d, v<neven5>.2d, v<nmac20b0>.2d
    shl v<nodd5>.2d, v<nh5>.2d, #31
    umull v<nmac21b0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umlal v<nmac21b0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    add v<nodd5>.2d, v<nodd5>.2d, v<nmac21b0>.2d
    stp q<neven5>, q<nodd5>, [sp, #288] // @slothy:writes=[neonpair5]
    ldp x<nc20>, x<nc22>, [sp, #288] // @slothy:reads=[neonpair5]
    ldp x<nc21>, x<nc23>, [sp, #304] // @slothy:reads=[neonpair5]
    extr x<nshift>, x<nc21>, x<nc19>, #32
    adcs x<nproduct10>, x<nc20>, x<nshift>
    extr x<nshift>, x<nc23>, x<nc21>, #32
    adc x<nproduct11>, x<nc22>, x<nshift>
    stp x<nproduct10>, x<nproduct11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret

.p2align 4
.Lleaf_plus:
slothy_zone1_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:
    ret

.p2align 4
.Lleaf_wsub:
slothy_zone2_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    sbcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    sbcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    sbc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    ret

.p2align 4
.Lleaf_wadd:
slothy_zone3_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone3_end:
    ret

.p2align 4
.Lleaf_wbias11:
slothy_zone4_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone4_end:
    ret

.p2align 4
.Lleaf_redc2:
slothy_zone5_begin:
    // T = X + R*Y. Gather sixteen contiguous 24-bit digits of X.
    ldp q<nrl0>, q<nrl1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<nrl2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<nrwindow1>.16b, v<nrl0>.16b, v<nrl1>.16b, #12
    ext v<nrwindow2>.16b, v<nrl1>.16b, v<nrl2>.16b, #8
    ldp q<nrk55>, q<nrk56>, [x2, #880] // @slothy:reads=[neonconstants]
    tbl v<nrx0>.16b, {v<nrl0>.16b}, v<nrk55>.16b
    tbl v<nrx1>.16b, {v<nrwindow1>.16b}, v<nrk55>.16b
    tbl v<nrx2>.16b, {v<nrwindow2>.16b}, v<nrk55>.16b
    tbl v<nrx3>.16b, {v<nrl2>.16b}, v<nrk56>.16b
    // d_i=floor(2^32*C_i/p). q=floor(sum(x_i*d_i)/2^32) is a single word.
    ldp q<nrk51>, q<nrk52>, [x2, #816] // @slothy:reads=[neonconstants]
    ldp q<nrk53>, q<nrk54>, [x2, #848] // @slothy:reads=[neonconstants]
    umull v<nrq0>.2d, v<nrx0>.2s, v<nrk51>.2s
    umull2 v<nrq1>.2d, v<nrx0>.4s, v<nrk51>.4s
    umlal v<nrq0>.2d, v<nrx1>.2s, v<nrk52>.2s
    umlal2 v<nrq1>.2d, v<nrx1>.4s, v<nrk52>.4s
    umlal v<nrq0>.2d, v<nrx2>.2s, v<nrk53>.2s
    umlal2 v<nrq1>.2d, v<nrx2>.4s, v<nrk53>.4s
    umlal v<nrq0>.2d, v<nrx3>.2s, v<nrk54>.2s
    umlal2 v<nrq1>.2d, v<nrx3>.4s, v<nrk54>.4s
    addp v<nrq0>.2d, v<nrq0>.2d, v<nrq1>.2d
    addp v<nrquot>.2d, v<nrq0>.2d, v<nrq0>.2d
    // One scalar 4-column block and two 4-column NEON blocks.
    // Compute Y + sum(x_i*C_i) + q*(R-p), ignoring the multiple qR.
    // q<2^28 and x_i<2^24, so all twelve columns fit 64 bits.
    ldp w<nrsc0>, w<nrsc1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<nrsc2>, w<nrsc3>, [x1, #56] // @slothy:reads=[field_buffers]
    movi v<nrmask>.2d, #0xffffffff
    ldr q<nry1>, [x1, #64] // @slothy:reads=[field_buffers]
    and v<nre1a0>.16b, v<nry1>.16b, v<nrmask>.16b
    ushr v<nro1a0>.2d, v<nry1>.2d, #32
    ldr q<nry2>, [x1, #80] // @slothy:reads=[field_buffers]
    and v<nre2a0>.16b, v<nry2>.16b, v<nrmask>.16b
    ushr v<nro2a0>.2d, v<nry2>.2d, #32
    stp q<nrx0>, q<nrx1>, [sp, #128] // @slothy:writes=[hybridinput0]
    stp q<nrx2>, q<nrx3>, [sp, #160] // @slothy:writes=[hybridinput1]
    ldp q<nrk16>, q<nrk17>, [x2, #256] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrx0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk16>.4s, v<nrx0>.s[0]
    umlal v<nre2a0>.2d, v<nrk17>.2s, v<nrx0>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk17>.4s, v<nrx0>.s[0]
    ldp w<nrxs0>, w<nrxs1>, [sp, #128] // @slothy:reads=[hybridinput0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    ldp q<nrk18>, q<nrk19>, [x2, #288] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrx0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrx0>.s[1]
    umlal v<nre2a0>.2d, v<nrk19>.2s, v<nrx0>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk19>.4s, v<nrx0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp q<nrk20>, q<nrk21>, [x2, #320] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrx0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk20>.4s, v<nrx0>.s[2]
    umlal v<nre2a0>.2d, v<nrk21>.2s, v<nrx0>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk21>.4s, v<nrx0>.s[2]
    ldp w<nrxs2>, w<nrxs3>, [sp, #136] // @slothy:reads=[hybridinput0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp q<nrk22>, q<nrk23>, [x2, #352] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrx0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrx0>.s[3]
    umlal v<nre2a0>.2d, v<nrk23>.2s, v<nrx0>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk23>.4s, v<nrx0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp q<nrk24>, q<nrk25>, [x2, #384] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrx1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrx1>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrx1>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrx1>.s[0]
    ldp w<nrxs4>, w<nrxs5>, [sp, #144] // @slothy:reads=[hybridinput0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp q<nrk26>, q<nrk27>, [x2, #416] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrx1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrx1>.s[1]
    umlal v<nre2a0>.2d, v<nrk27>.2s, v<nrx1>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk27>.4s, v<nrx1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp q<nrk28>, q<nrk29>, [x2, #448] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrx1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk28>.4s, v<nrx1>.s[2]
    umlal v<nre2a0>.2d, v<nrk29>.2s, v<nrx1>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk29>.4s, v<nrx1>.s[2]
    ldp w<nrxs6>, w<nrxs7>, [sp, #152] // @slothy:reads=[hybridinput0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp q<nrk30>, q<nrk31>, [x2, #480] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrx1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrx1>.s[3]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrx1>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrx1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp q<nrk32>, q<nrk33>, [x2, #512] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk32>.2s, v<nrx2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk32>.4s, v<nrx2>.s[0]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrx2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrx2>.s[0]
    ldp w<nrxs8>, w<nrxs9>, [sp, #160] // @slothy:reads=[hybridinput1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp q<nrk34>, q<nrk35>, [x2, #544] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk34>.2s, v<nrx2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk34>.4s, v<nrx2>.s[1]
    umlal v<nre2a0>.2d, v<nrk35>.2s, v<nrx2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk35>.4s, v<nrx2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp q<nrk36>, q<nrk37>, [x2, #576] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk36>.2s, v<nrx2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk36>.4s, v<nrx2>.s[2]
    umlal v<nre2a0>.2d, v<nrk37>.2s, v<nrx2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk37>.4s, v<nrx2>.s[2]
    ldp w<nrxs10>, w<nrxs11>, [sp, #168] // @slothy:reads=[hybridinput1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp q<nrk38>, q<nrk39>, [x2, #608] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk38>.2s, v<nrx2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk38>.4s, v<nrx2>.s[3]
    umlal v<nre2a0>.2d, v<nrk39>.2s, v<nrx2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk39>.4s, v<nrx2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x2, #640] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<nrx3>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<nrx3>.s[0]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<nrx3>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<nrx3>.s[0]
    ldp w<nrxs12>, w<nrxs13>, [sp, #176] // @slothy:reads=[hybridinput1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #192] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs12>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs12>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #200] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs12>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs12>, w<nrcol1>, x<nrsc3>
    ldp q<nrk42>, q<nrk43>, [x2, #672] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<nrx3>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<nrx3>.s[1]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<nrx3>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<nrx3>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #208] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs13>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs13>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs13>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs13>, w<nrcol1>, x<nrsc3>
    ldp q<nrk44>, q<nrk45>, [x2, #704] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk44>.2s, v<nrx3>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk44>.4s, v<nrx3>.s[2]
    umlal v<nre2a0>.2d, v<nrk45>.2s, v<nrx3>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk45>.4s, v<nrx3>.s[2]
    ldp w<nrxs14>, w<nrxs15>, [sp, #184] // @slothy:reads=[hybridinput1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #224] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs14>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs14>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #232] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs14>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs14>, w<nrcol1>, x<nrsc3>
    ldp q<nrk46>, q<nrk47>, [x2, #736] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk46>.2s, v<nrx3>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk46>.4s, v<nrx3>.s[3]
    umlal v<nre2a0>.2d, v<nrk47>.2s, v<nrx3>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk47>.4s, v<nrx3>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #240] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs15>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs15>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #248] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs15>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs15>, w<nrcol1>, x<nrsc3>
    ldp q<nrk49>, q<nrk50>, [x2, #784] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk49>.2s, v<nrquot>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk49>.4s, v<nrquot>.s[1]
    umlal v<nre2a0>.2d, v<nrk50>.2s, v<nrquot>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk50>.4s, v<nrquot>.s[1]
    umov w<nrqscalar>, v<nrquot>.s[1]
    ldr w<nrcol0>, [x2, #768] // @slothy:reads=[neonconstants]
    ldr w<nrcol1>, [x2, #772] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrqscalar>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrqscalar>, w<nrcol1>, x<nrsc2>
    ldr w<nrcol0>, [x2, #776] // @slothy:reads=[neonconstants]
    ldr w<nrcol1>, [x2, #780] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrqscalar>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrqscalar>, w<nrcol1>, x<nrsc3>
    // Combine all twelve columns in one scalar carry sweep.
    lsl x<nrshift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<nrshift>
    extr x<nrshift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<nrshift>
    stp q<nre1a0>, q<nro1a0>, [sp, #192] // @slothy:writes=[redcpair0]
    ldp x<nrv1d0>, x<nrv1d2>, [sp, #192] // @slothy:reads=[redcpair0]
    ldp x<nrv1d1>, x<nrv1d3>, [sp, #208] // @slothy:reads=[redcpair0]
    extr x<nrshift>, x<nrv1d1>, x<nrsc3>, #32
    adcs x<nrword2>, x<nrv1d0>, x<nrshift>
    extr x<nrshift>, x<nrv1d3>, x<nrv1d1>, #32
    adcs x<nrword3>, x<nrv1d2>, x<nrshift>
    stp q<nre2a0>, q<nro2a0>, [sp, #224] // @slothy:writes=[redcpair1]
    ldp x<nrv2d0>, x<nrv2d2>, [sp, #224] // @slothy:reads=[redcpair1]
    ldp x<nrv2d1>, x<nrv2d3>, [sp, #240] // @slothy:reads=[redcpair1]
    extr x<nrshift>, x<nrv2d1>, x<nrv1d3>, #32
    adcs x<nrword4>, x<nrv2d0>, x<nrshift>
    extr x<nrshift>, x<nrv2d3>, x<nrv2d1>, #32
    adc x<nrword5>, x<nrv2d2>, x<nrshift>
    // Conditionally subtract 2*p.
    lsl x<nrsub>, x19, #1
    subs x<nrdiff0>, x<nrword0>, x<nrsub>
    extr x<nrsub>, x20, x19, #63
    sbcs x<nrdiff1>, x<nrword1>, x<nrsub>
    extr x<nrsub>, x21, x20, #63
    sbcs x<nrdiff2>, x<nrword2>, x<nrsub>
    extr x<nrsub>, x22, x21, #63
    sbcs x<nrdiff3>, x<nrword3>, x<nrsub>
    extr x<nrsub>, x23, x22, #63
    sbcs x<nrdiff4>, x<nrword4>, x<nrsub>
    extr x<nrsub>, x24, x23, #63
    sbcs x<nrdiff5>, x<nrword5>, x<nrsub>
    csel x<nrword0>, x<nrdiff0>, x<nrword0>, cs
    csel x<nrword1>, x<nrdiff1>, x<nrword1>, cs
    csel x<nrword2>, x<nrdiff2>, x<nrword2>, cs
    csel x<nrword3>, x<nrdiff3>, x<nrword3>, cs
    csel x<nrword4>, x<nrdiff4>, x<nrword4>, cs
    csel x<nrword5>, x<nrdiff5>, x<nrword5>, cs
    // Conditionally subtract 1*p.
    subs x<nrdiff0>, x<nrword0>, x19
    sbcs x<nrdiff1>, x<nrword1>, x20
    sbcs x<nrdiff2>, x<nrword2>, x21
    sbcs x<nrdiff3>, x<nrword3>, x22
    sbcs x<nrdiff4>, x<nrword4>, x23
    sbcs x<nrdiff5>, x<nrword5>, x24
    csel x<nrword0>, x<nrdiff0>, x<nrword0>, cs
    csel x<nrword1>, x<nrdiff1>, x<nrword1>, cs
    csel x<nrword2>, x<nrdiff2>, x<nrword2>, cs
    csel x<nrword3>, x<nrdiff3>, x<nrword3>, cs
    csel x<nrword4>, x<nrdiff4>, x<nrword4>, cs
    csel x<nrword5>, x<nrdiff5>, x<nrword5>, cs
    stp x<nrword0>, x<nrword1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<nrword2>, x<nrword3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<nrword4>, x<nrword5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone5_end:
    ret

.p2align 4
.Lleaf_wbias5:
slothy_zone6_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone6_end:
    ret

.p2align 4
.Lleaf_wbias9:
slothy_zone7_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone7_end:
    ret

.p2align 4
.Lleaf_wbias3:
slothy_zone8_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone8_end:
    ret

.p2align 4
.Lleaf_wbias7:
slothy_zone9_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone9_end:
    ret

.p2align 4
.Lleaf_wbias1:
slothy_zone10_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone10_end:
    ret

.p2align 4
.Lleaf_wbias10:
slothy_zone11_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone11_end:
    ret

.p2align 4
.Lleaf_wbias4:
slothy_zone12_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone12_end:
    ret

.p2align 4
.Lleaf_wbias8:
slothy_zone13_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone13_end:
    ret

.p2align 4
.Lleaf_wbias2:
slothy_zone14_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone14_end:
    ret

.p2align 4
.Lleaf_wbias6:
slothy_zone15_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adcs x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<lin_a_6>, x<lin_a_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lin_b_6>, x<lin_b_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<lin_c_6>, x<lin_a_6>, x<lin_b_6>
    adcs x<lin_c_7>, x<lin_a_7>, x<lin_b_7>
    stp x<lin_c_6>, x<lin_c_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<lin_a_8>, x<lin_a_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lin_b_8>, x<lin_b_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<lin_c_8>, x<lin_a_8>, x<lin_b_8>
    adcs x<lin_c_9>, x<lin_a_9>, x<lin_b_9>
    stp x<lin_c_8>, x<lin_c_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<lin_a_10>, x<lin_a_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lin_b_10>, x<lin_b_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<lin_c_10>, x<lin_a_10>, x<lin_b_10>
    adc x<lin_c_11>, x<lin_a_11>, x<lin_b_11>
    stp x<lin_c_10>, x<lin_c_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone15_end:
    ret
.size febls12_m0xd201000000010000_fp12_montmul, . - febls12_m0xd201000000010000_fp12_montmul
.section .rodata
.p2align 4
.Lconstants:
.quad 0xb9feffffffffaaab
.quad 0x1eabfffeb153ffff
.quad 0x6730d2a0f6b0f624
.quad 0x64774b84f38512bf
.quad 0x4b1ba7b6434bacd7
.quad 0x1a0111ea397fe69a
.quad 0x89f3fffcfffcfffd
.p2align 4
.Lbls_neon_pick0:
    .word 4294967040, 4294901761, 4278190338, 66051
.Lbls_neon_pick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lbls_neon_pick2:
    .word 84281096, 101124105, 117967114, 134810123
.Lbls_neon_pick3:
    .word 151653375, 168558591, 201326591, 4294967295
.p2align 4
.Lbls_neonred:
.Lbls_neonred_0:
    .word 940263456, 3633904379, 4107502169, 2145456756
.Lbls_neonred_1:
    .word 87082293, 190404747, 2409171853, 2528824824
.Lbls_neonred_2:
    .word 2313224306, 1909031605, 128921799, 4057759309
.Lbls_neonred_3:
    .word 2737032840, 455917761, 3421626708, 1759247574
.Lbls_neonred_4:
    .word 974714966, 2560944861, 3751879690, 2690469139
.Lbls_neonred_5:
    .word 3455682491, 1529973423, 218700099, 1739366855
.Lbls_neonred_6:
    .word 417068892, 28647559, 3854170533, 3040763534
.Lbls_neonred_7:
    .word 3052141350, 2474965694, 2275859514, 597810143
.Lbls_neonred_8:
    .word 3291679804, 1036554117, 3724667958, 2708297539
.Lbls_neonred_9:
    .word 3775377478, 1020020585, 3119657747, 745784326
.Lbls_neonred_10:
    .word 2292585055, 2357185041, 4005824512, 1962120230
.Lbls_neonred_11:
    .word 565460296, 3167869390, 951100950, 4223352706
.Lbls_neonred_12:
    .word 3865207162, 3496864026, 3719541856, 3778053149
.Lbls_neonred_13:
    .word 347978319, 1574781881, 1677288106, 1814638344
.Lbls_neonred_14:
    .word 3523443887, 1927778307, 2785525255, 3762937211
.Lbls_neonred_15:
    .word 50310059, 2973763563, 3201369042, 2674757538
.Lbls_neonred_16:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_17:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_18:
    .word 2502498788, 283083752, 1363122800, 977120941
.Lbls_neonred_19:
    .word 4014222589, 2714008073, 3117043226, 11920601
.Lbls_neonred_20:
    .word 3120740442, 3101456632, 2305281356, 3553434237
.Lbls_neonred_21:
    .word 711943723, 2355089068, 3689249433, 430448867
.Lbls_neonred_22:
    .word 2301807302, 2805567059, 3500969091, 1589222062
.Lbls_neonred_23:
    .word 4045548054, 1605571623, 26128372, 305206658
.Lbls_neonred_24:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_25:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_26:
    .word 2527565258, 494366233, 4002213758, 1286031247
.Lbls_neonred_27:
    .word 442688077, 3329897043, 2593112820, 150143056
.Lbls_neonred_28:
    .word 2060497206, 715201184, 833484358, 1427122007
.Lbls_neonred_29:
    .word 1973272293, 2401441454, 1553193030, 344347312
.Lbls_neonred_30:
    .word 2056685808, 2052285344, 719226440, 2146783497
.Lbls_neonred_31:
    .word 200418061, 3574527572, 3290531137, 304809241
.Lbls_neonred_32:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_33:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_34:
    .word 2632898415, 3750818535, 1911331300, 655813411
.Lbls_neonred_35:
    .word 3794615321, 2905059897, 485708914, 410347697
.Lbls_neonred_36:
    .word 2920888454, 1851524733, 3369935739, 242446093
.Lbls_neonred_37:
    .word 1142316441, 535069673, 58129177, 19226669
.Lbls_neonred_38:
    .word 2718368746, 897493788, 2481279253, 2396435467
.Lbls_neonred_39:
    .word 1599966309, 193646479, 1626454709, 182107968
.Lbls_neonred_40:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_41:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_42:
    .word 3291311871, 248763448, 3638977127, 2389431106
.Lbls_neonred_43:
    .word 1008643770, 3745114552, 1648234442, 396295063
.Lbls_neonred_44:
    .word 285041819, 3708430395, 1909754433, 2632666549
.Lbls_neonred_45:
    .word 3070691966, 3049109080, 3037619732, 436257766
.Lbls_neonred_46:
    .word 2169831517, 4274517164, 2579694067, 4215496564
.Lbls_neonred_47:
    .word 3448416006, 2006820921, 4236674525, 431165030
.Lbls_neonred_48:
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_49:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_50:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_51:
    .word 3467665670, 117353212, 4237584563, 3004628706
.Lbls_neonred_52:
    .word 3798519640, 1478094026, 3389951666, 3000716310
.Lbls_neonred_53:
    .word 384773872, 4039697163, 189278314, 1792774873
.Lbls_neonred_54:
    .word 3654357992, 3901355007, 4294770684, 4244634880
.Lbls_neonred_55:
    .word 4278321408, 4278518787, 4278716166, 4278913545
.Lbls_neonred_56:
    .word 4278584580, 4278781959, 4278979338, 4279176717
.p2align 4
.Lwbias1:
.quad 0x26aa00001c718e39
.quad 0x7ced6b1d76382eab
.quad 0x162c338362113cfd
.quad 0x66bf91ed3e71b743
.quad 0x292e85a87091a049
.quad 0x1d68619c86185c7b
.quad 0xf53149330978ef01
.quad 0x50a62cfd16ddca6e
.quad 0x66e59e49349e8bd0
.quad 0xe2dc90e50e7046b4
.quad 0x4bd278eaa22f25e9
.quad 0x02a437a4b8c35fc7
.p2align 4
.Lwbias10:
.quad 0x82a400011c6f8e3a
.quad 0xe1462f269e31d2af
.quad 0xddba0321d4ac61e6
.quad 0x037bb3447071289e
.quad 0x9bd1389465b042de
.quad 0x2613d01d3cf39ccf
.quad 0x93ecdbfe5eb9560b
.quad 0x267dc1e2e4a9e855
.quad 0x04f82edc0e317623
.quad 0xdc9da8f29062c30c
.quad 0xf638b92a55d77b22
.quad 0x1a6a2c6f37a1bdc8
.p2align 4
.Lwbias11:
.quad 0xa94e000138e11c73
.quad 0x5e339a44146a015a
.quad 0xf3e636a536bd9ee4
.quad 0x6a3b4531aee2dfe1
.quad 0xc4ffbe3cd641e327
.quad 0x437c31b9c30bf94a
.quad 0x891e25316832450c
.quad 0x7723eedffb87b2c4
.quad 0x6bddcd2542d001f3
.quad 0xbf7a39d79ed309c0
.quad 0x420b3214f806a10c
.quad 0x1d0e6413f0651d90
.p2align 4
.Lwbias2:
.quad 0x4d54000038e31c72
.quad 0xf9dad63aec705d56
.quad 0x2c586706c42279fa
.quad 0xcd7f23da7ce36e86
.quad 0x525d0b50e1234092
.quad 0x3ad0c3390c30b8f6
.quad 0xea62926612f1de02
.quad 0xa14c59fa2dbb94dd
.quad 0xcdcb3c92693d17a0
.quad 0xc5b921ca1ce08d68
.quad 0x97a4f1d5445e4bd3
.quad 0x05486f497186bf8e
.p2align 4
.Lwbias3:
.quad 0x73fe00005554aaab
.quad 0x76c8415862a88c01
.quad 0x42849a8a2633b6f8
.quad 0x343eb5c7bb5525c9
.quad 0x7b8b90f951b4e0dc
.quad 0x583924d592491571
.quad 0xdf93db991c6acd03
.quad 0xf1f286f744995f4c
.quad 0x34b0dadb9ddba370
.quad 0xa895b2af2b50d41d
.quad 0xe3776abfe68d71bd
.quad 0x07eca6ee2a4a1f55
.p2align 4
.Lwbias4:
.quad 0x9aa8000071c638e4
.quad 0xf3b5ac75d8e0baac
.quad 0x58b0ce0d8844f3f5
.quad 0x9afe47b4f9c6dd0c
.quad 0xa4ba16a1c2468125
.quad 0x75a18672186171ec
.quad 0xd4c524cc25e3bc04
.quad 0x4298b3f45b7729bb
.quad 0x9b967924d27a2f41
.quad 0x8b72439439c11ad1
.quad 0x2f49e3aa88bc97a7
.quad 0x0a90de92e30d7f1d
.p2align 4
.Lwbias5:
.quad 0xc15200008e37c71d
.quad 0x70a317934f18e957
.quad 0x6edd0190ea5630f3
.quad 0x01bdd9a23838944f
.quad 0xcde89c4a32d8216f
.quad 0x9309e80e9e79ce67
.quad 0xc9f66dff2f5cab05
.quad 0x933ee0f17254f42a
.quad 0x027c176e0718bb11
.quad 0x6e4ed47948316186
.quad 0x7b1c5c952aebbd91
.quad 0x0d3516379bd0dee4
.p2align 4
.Lwbias6:
.quad 0xe7fc0000aaa95556
.quad 0xed9082b0c5511802
.quad 0x850935144c676df0
.quad 0x687d6b8f76aa4b92
.quad 0xf71721f2a369c1b8
.quad 0xb07249ab24922ae2
.quad 0xbf27b73238d59a06
.quad 0xe3e50dee8932be99
.quad 0x6961b5b73bb746e1
.quad 0x512b655e56a1a83a
.quad 0xc6eed57fcd1ae37b
.quad 0x0fd94ddc54943eab
.p2align 4
.Lwbias7:
.quad 0x0ea60000c71ae38f
.quad 0x6a7dedce3b8946ae
.quad 0x9b356897ae78aaee
.quad 0xcf3cfd7cb51c02d5
.quad 0x2045a79b13fb6201
.quad 0xcddaab47aaaa875e
.quad 0xb4590065424e8907
.quad 0x348b3aeba0108908
.quad 0xd04754007055d2b2
.quad 0x3407f6436511eeee
.quad 0x12c14e6a6f4a0965
.quad 0x127d85810d579e73
.p2align 4
.Lwbias8:
.quad 0x35500000e38c71c8
.quad 0xe76b58ebb1c17559
.quad 0xb1619c1b1089e7eb
.quad 0x35fc8f69f38dba18
.quad 0x49742d43848d024b
.quad 0xeb430ce430c2e3d9
.quad 0xa98a49984bc77808
.quad 0x853167e8b6ee5377
.quad 0x372cf249a4f45e82
.quad 0x16e48728738235a3
.quad 0x5e93c75511792f4f
.quad 0x1521bd25c61afe3a
.p2align 4
.Lwbias9:
.quad 0x5bfa0000fffe0001
.quad 0x6458c40927f9a404
.quad 0xc78dcf9e729b24e9
.quad 0x9cbc215731ff715b
.quad 0x72a2b2ebf51ea294
.quad 0x08ab6e80b6db4054
.quad 0x9ebb92cb5540670a
.quad 0xd5d794e5cdcc1de6
.quad 0x9e129092d992ea52
.quad 0xf9c1180d81f27c57
.quad 0xaa66403fb3a85538
.quad 0x17c5f4ca7ede5e01
.section .note.GNU-stack,"",%progbits
