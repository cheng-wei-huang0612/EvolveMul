// @id: gf_bls12_m0xd201000000010000_fp12_montmul__2
// @tags: bls12-381, fp12, montmul, ucano-ucano
// @parent: __0
// @note: Projected 32-bit convolution with top-column quotient prediction.
// @frame-bytes: 3600

// x0 = out, x1 = a, x2 = b. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wradK adds K*p*R in the high half. Top-column reduction accepts any 0 <= T < 2^768.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// Linear chains may read two more coefficients through x26 and x25.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montmul
.type febls12_m0xd201000000010000_fp12_montmul, %function
febls12_m0xd201000000010000_fp12_montmul:
    sub sp, sp, #3600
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
    mov x29, x0
    mov x27, x1
    mov x28, x2

    // n0 = add(a0, a2)
    add x0, sp, #384
    add x1, x27, #0
    add x2, x27, #96
    bl .Lleaf_add

    // n1 = add(a1, a3)
    add x0, sp, #432
    add x1, x27, #48
    add x2, x27, #144
    bl .Lleaf_add

    // n2 = add(a8, a10)
    add x0, sp, #480
    add x1, x27, #384
    add x2, x27, #480
    bl .Lleaf_add

    // n3 = add(a9, a11)
    add x0, sp, #528
    add x1, x27, #432
    add x2, x27, #528
    bl .Lleaf_add

    // n4 = add(n0, a6)
    add x0, sp, #576
    add x1, sp, #384
    add x2, x27, #288
    bl .Lleaf_add

    // n5 = add(n1, a7)
    add x0, sp, #384
    add x1, sp, #432
    add x2, x27, #336
    bl .Lleaf_add

    // n6 = add(n2, a4)
    add x0, sp, #432
    add x1, sp, #480
    add x2, x27, #192
    bl .Lleaf_add

    // n7 = add(n3, a5)
    add x0, sp, #480
    add x1, sp, #528
    add x2, x27, #240
    bl .Lleaf_add

    // n8 = half(n4)
    add x0, sp, #528
    add x1, sp, #576
    bl .Lleaf_half

    // n9 = half(n5)
    add x0, sp, #576
    add x1, sp, #384
    bl .Lleaf_half

    // n10 = half(n6)
    add x0, sp, #384
    add x1, sp, #432
    bl .Lleaf_half

    // n11 = half(n7)
    add x0, sp, #432
    add x1, sp, #480
    bl .Lleaf_half

    // n12 = sub(n8, a6)
    add x0, sp, #480
    add x1, sp, #528
    add x2, x27, #288
    bl .Lleaf_sub

    // n13 = sub(n9, a7)
    add x0, sp, #624
    add x1, sp, #576
    add x2, x27, #336
    bl .Lleaf_sub

    // n14 = sub(n10, a4)
    add x0, sp, #672
    add x1, sp, #384
    add x2, x27, #192
    bl .Lleaf_sub

    // n15 = sub(n11, a5)
    add x0, sp, #720
    add x1, sp, #432
    add x2, x27, #240
    bl .Lleaf_sub

    // n16 = sub(n12, a2)
    add x0, sp, #768
    add x1, sp, #480
    add x2, x27, #96
    bl .Lleaf_sub

    // n17 = sub(n13, a3)
    add x0, sp, #816
    add x1, sp, #624
    add x2, x27, #144
    bl .Lleaf_sub

    // n18 = sub(n14, a10)
    add x0, sp, #864
    add x1, sp, #672
    add x2, x27, #480
    bl .Lleaf_sub

    // n19 = sub(n15, a11)
    add x0, sp, #912
    add x1, sp, #720
    add x2, x27, #528
    bl .Lleaf_sub

    // n20 = sub(n8, a2)
    add x0, sp, #960
    add x1, sp, #528
    add x2, x27, #96
    bl .Lleaf_sub

    // n21 = sub(n9, a3)
    add x0, sp, #1008
    add x1, sp, #576
    add x2, x27, #144
    bl .Lleaf_sub

    // n22 = sub(n10, a10)
    add x0, sp, #1056
    add x1, sp, #384
    add x2, x27, #480
    bl .Lleaf_sub

    // n23 = sub(n11, a11)
    add x0, sp, #1104
    add x1, sp, #432
    add x2, x27, #528
    bl .Lleaf_sub

    // n24 = sub(n16, n21)
    add x0, sp, #1152
    add x1, sp, #768
    add x2, sp, #1008
    bl .Lleaf_sub

    // n25 = add(n17, n20)
    add x0, sp, #768
    add x1, sp, #816
    add x2, sp, #960
    bl .Lleaf_add

    // n26 = sub(n18, n23)
    add x0, sp, #816
    add x1, sp, #864
    add x2, sp, #1104
    bl .Lleaf_sub

    // n27 = add(n19, n22)
    add x0, sp, #864
    add x1, sp, #912
    add x2, sp, #1056
    bl .Lleaf_add

    // n28 = add(b0, b2)
    add x0, sp, #912
    add x1, x28, #0
    add x2, x28, #96
    bl .Lleaf_add

    // n29 = add(b1, b3)
    add x0, sp, #960
    add x1, x28, #48
    add x2, x28, #144
    bl .Lleaf_add

    // n30 = add(b8, b10)
    add x0, sp, #1008
    add x1, x28, #384
    add x2, x28, #480
    bl .Lleaf_add

    // n31 = add(b9, b11)
    add x0, sp, #1056
    add x1, x28, #432
    add x2, x28, #528
    bl .Lleaf_add

    // n32 = add(n28, b6)
    add x0, sp, #1104
    add x1, sp, #912
    add x2, x28, #288
    bl .Lleaf_add

    // n33 = add(n29, b7)
    add x0, sp, #912
    add x1, sp, #960
    add x2, x28, #336
    bl .Lleaf_add

    // n34 = add(n30, b4)
    add x0, sp, #960
    add x1, sp, #1008
    add x2, x28, #192
    bl .Lleaf_add

    // n35 = add(n31, b5)
    add x0, sp, #1008
    add x1, sp, #1056
    add x2, x28, #240
    bl .Lleaf_add

    // n36 = half(n32)
    add x0, sp, #1056
    add x1, sp, #1104
    bl .Lleaf_half

    // n37 = half(n33)
    add x0, sp, #1104
    add x1, sp, #912
    bl .Lleaf_half

    // n38 = half(n34)
    add x0, sp, #912
    add x1, sp, #960
    bl .Lleaf_half

    // n39 = half(n35)
    add x0, sp, #960
    add x1, sp, #1008
    bl .Lleaf_half

    // n40 = sub(n36, b6)
    add x0, sp, #1008
    add x1, sp, #1056
    add x2, x28, #288
    bl .Lleaf_sub

    // n41 = sub(n37, b7)
    add x0, sp, #1200
    add x1, sp, #1104
    add x2, x28, #336
    bl .Lleaf_sub

    // n42 = sub(n38, b4)
    add x0, sp, #1248
    add x1, sp, #912
    add x2, x28, #192
    bl .Lleaf_sub

    // n43 = sub(n39, b5)
    add x0, sp, #1296
    add x1, sp, #960
    add x2, x28, #240
    bl .Lleaf_sub

    // n44 = sub(n40, b2)
    add x0, sp, #1344
    add x1, sp, #1008
    add x2, x28, #96
    bl .Lleaf_sub

    // n45 = sub(n41, b3)
    add x0, sp, #1392
    add x1, sp, #1200
    add x2, x28, #144
    bl .Lleaf_sub

    // n46 = sub(n42, b10)
    add x0, sp, #1440
    add x1, sp, #1248
    add x2, x28, #480
    bl .Lleaf_sub

    // n47 = sub(n43, b11)
    add x0, sp, #1488
    add x1, sp, #1296
    add x2, x28, #528
    bl .Lleaf_sub

    // n48 = sub(n36, b2)
    add x0, sp, #1536
    add x1, sp, #1056
    add x2, x28, #96
    bl .Lleaf_sub

    // n49 = sub(n37, b3)
    add x0, sp, #1584
    add x1, sp, #1104
    add x2, x28, #144
    bl .Lleaf_sub

    // n50 = sub(n38, b10)
    add x0, sp, #1632
    add x1, sp, #912
    add x2, x28, #480
    bl .Lleaf_sub

    // n51 = sub(n39, b11)
    add x0, sp, #1680
    add x1, sp, #960
    add x2, x28, #528
    bl .Lleaf_sub

    // n52 = sub(n44, n49)
    add x0, sp, #1728
    add x1, sp, #1344
    add x2, sp, #1584
    bl .Lleaf_sub

    // n53 = add(n45, n48)
    add x0, sp, #1344
    add x1, sp, #1392
    add x2, sp, #1536
    bl .Lleaf_add

    // n54 = sub(n46, n51)
    add x0, sp, #1392
    add x1, sp, #1440
    add x2, sp, #1680
    bl .Lleaf_sub

    // n55 = add(n47, n50)
    add x0, sp, #1440
    add x1, sp, #1488
    add x2, sp, #1632
    bl .Lleaf_add

    // n56 = rawmul(a0, b0)
    add x0, sp, #1488
    add x1, x27, #0
    add x2, x28, #0
    bl .Lleaf_rawmul

    // n57 = rawmul(a1, b1)
    add x0, sp, #1584
    add x1, x27, #48
    add x2, x28, #48
    bl .Lleaf_rawmul

    // n58 = plus(a0, a1)
    add x0, sp, #1680
    add x1, x27, #0
    add x2, x27, #48
    bl .Lleaf_plus

    // n59 = plus(b0, b1)
    add x0, sp, #1776
    add x1, x28, #0
    add x2, x28, #48
    bl .Lleaf_plus

    // n60 = rawmul(n58, n59)
    add x0, sp, #1824
    add x1, sp, #1680
    add x2, sp, #1776
    bl .Lleaf_rawmul

    // n62 = wcss(n60, n56, n57)
    add x0, sp, #1920
    add x1, sp, #1824
    add x2, sp, #1488
    add x26, sp, #1584
    bl .Lleaf_wcss

    // n63 = wsub(n56, n57)
    add x0, sp, #1776
    add x1, sp, #1488
    add x2, sp, #1584
    bl .Lleaf_wsub

    // n64 = rawmul(a8, b8)
    add x0, sp, #1488
    add x1, x27, #384
    add x2, x28, #384
    bl .Lleaf_rawmul

    // n65 = rawmul(a9, b9)
    add x0, sp, #1584
    add x1, x27, #432
    add x2, x28, #432
    bl .Lleaf_rawmul

    // n66 = plus(a8, a9)
    add x0, sp, #1680
    add x1, x27, #384
    add x2, x27, #432
    bl .Lleaf_plus

    // n67 = plus(b8, b9)
    add x0, sp, #1872
    add x1, x28, #384
    add x2, x28, #432
    bl .Lleaf_plus

    // n68 = rawmul(n66, n67)
    add x0, sp, #2016
    add x1, sp, #1680
    add x2, sp, #1872
    bl .Lleaf_rawmul

    // n70 = wcss(n68, n64, n65)
    add x0, sp, #2112
    add x1, sp, #2016
    add x2, sp, #1488
    add x26, sp, #1584
    bl .Lleaf_wcss

    // n71 = wsub(n64, n65)
    add x0, sp, #2016
    add x1, sp, #1488
    add x2, sp, #1584
    bl .Lleaf_wsub

    // n74 = wcas(n63, n71, n70)
    add x0, sp, #1488
    add x1, sp, #1776
    add x2, sp, #2016
    add x26, sp, #2112
    bl .Lleaf_wcas

    // n75 = wcaa(n62, n71, n70)
    add x0, sp, #1584
    add x1, sp, #1920
    add x2, sp, #2016
    add x26, sp, #2112
    bl .Lleaf_wcaa

    // n76 = add(a0, a8)
    add x0, sp, #1680
    add x1, x27, #0
    add x2, x27, #384
    bl .Lleaf_add

    // n77 = add(a1, a9)
    add x0, sp, #1872
    add x1, x27, #48
    add x2, x27, #432
    bl .Lleaf_add

    // n78 = add(b0, b8)
    add x0, sp, #2208
    add x1, x28, #0
    add x2, x28, #384
    bl .Lleaf_add

    // n79 = add(b1, b9)
    add x0, sp, #2256
    add x1, x28, #48
    add x2, x28, #432
    bl .Lleaf_add

    // n80 = rawmul(n76, n78)
    add x0, sp, #2304
    add x1, sp, #1680
    add x2, sp, #2208
    bl .Lleaf_rawmul

    // n81 = rawmul(n77, n79)
    add x0, sp, #2400
    add x1, sp, #1872
    add x2, sp, #2256
    bl .Lleaf_rawmul

    // n82 = plus(n76, n77)
    add x0, sp, #2496
    add x1, sp, #1680
    add x2, sp, #1872
    bl .Lleaf_plus

    // n83 = plus(n78, n79)
    add x0, sp, #1680
    add x1, sp, #2208
    add x2, sp, #2256
    bl .Lleaf_plus

    // n84 = rawmul(n82, n83)
    add x0, sp, #2208
    add x1, sp, #2496
    add x2, sp, #1680
    bl .Lleaf_rawmul

    // n85 = wsub(n84, n80)
    add x0, sp, #2544
    add x1, sp, #2208
    add x2, sp, #2304
    bl .Lleaf_wsub

    // n90 = wcsss(n80, n81, n63, n71)
    add x0, sp, #2208
    add x1, sp, #2304
    add x2, sp, #2400
    add x26, sp, #1776
    add x25, sp, #2016
    bl .Lleaf_wcsss

    // n91 = wcsss(n85, n81, n62, n70)
    add x0, sp, #1776
    add x1, sp, #2544
    add x2, sp, #2400
    add x26, sp, #1920
    add x25, sp, #2112
    bl .Lleaf_wcsss

    // n92 = rawmul(a2, b2)
    add x0, sp, #1872
    add x1, x27, #96
    add x2, x28, #96
    bl .Lleaf_rawmul

    // n93 = rawmul(a3, b3)
    add x0, sp, #1968
    add x1, x27, #144
    add x2, x28, #144
    bl .Lleaf_rawmul

    // n94 = plus(a2, a3)
    add x0, sp, #1680
    add x1, x27, #96
    add x2, x27, #144
    bl .Lleaf_plus

    // n95 = plus(b2, b3)
    add x0, sp, #2064
    add x1, x28, #96
    add x2, x28, #144
    bl .Lleaf_plus

    // n96 = rawmul(n94, n95)
    add x0, sp, #2112
    add x1, sp, #1680
    add x2, sp, #2064
    bl .Lleaf_rawmul

    // n98 = wcss(n96, n92, n93)
    add x0, sp, #2304
    add x1, sp, #2112
    add x2, sp, #1872
    add x26, sp, #1968
    bl .Lleaf_wcss

    // n99 = wsub(n92, n93)
    add x0, sp, #2064
    add x1, sp, #1872
    add x2, sp, #1968
    bl .Lleaf_wsub

    // n100 = rawmul(a10, b10)
    add x0, sp, #1872
    add x1, x27, #480
    add x2, x28, #480
    bl .Lleaf_rawmul

    // n101 = rawmul(a11, b11)
    add x0, sp, #1968
    add x1, x27, #528
    add x2, x28, #528
    bl .Lleaf_rawmul

    // n102 = plus(a10, a11)
    add x0, sp, #1680
    add x1, x27, #480
    add x2, x27, #528
    bl .Lleaf_plus

    // n103 = plus(b10, b11)
    add x0, sp, #2160
    add x1, x28, #480
    add x2, x28, #528
    bl .Lleaf_plus

    // n104 = rawmul(n102, n103)
    add x0, sp, #2400
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n106 = wcss(n104, n100, n101)
    add x0, sp, #2496
    add x1, sp, #2400
    add x2, sp, #1872
    add x26, sp, #1968
    bl .Lleaf_wcss

    // n107 = wsub(n100, n101)
    add x0, sp, #2400
    add x1, sp, #1872
    add x2, sp, #1968
    bl .Lleaf_wsub

    // n110 = wcas(n99, n107, n106)
    add x0, sp, #1872
    add x1, sp, #2064
    add x2, sp, #2400
    add x26, sp, #2496
    bl .Lleaf_wcas

    // n111 = wcaa(n98, n107, n106)
    add x0, sp, #1968
    add x1, sp, #2304
    add x2, sp, #2400
    add x26, sp, #2496
    bl .Lleaf_wcaa

    // n112 = add(a2, a10)
    add x0, sp, #1680
    add x1, x27, #96
    add x2, x27, #480
    bl .Lleaf_add

    // n113 = add(a3, a11)
    add x0, sp, #2160
    add x1, x27, #144
    add x2, x27, #528
    bl .Lleaf_add

    // n114 = add(b2, b10)
    add x0, sp, #2592
    add x1, x28, #96
    add x2, x28, #480
    bl .Lleaf_add

    // n115 = add(b3, b11)
    add x0, sp, #2640
    add x1, x28, #144
    add x2, x28, #528
    bl .Lleaf_add

    // n116 = rawmul(n112, n114)
    add x0, sp, #2688
    add x1, sp, #1680
    add x2, sp, #2592
    bl .Lleaf_rawmul

    // n117 = rawmul(n113, n115)
    add x0, sp, #2784
    add x1, sp, #2160
    add x2, sp, #2640
    bl .Lleaf_rawmul

    // n118 = plus(n112, n113)
    add x0, sp, #2880
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_plus

    // n119 = plus(n114, n115)
    add x0, sp, #1680
    add x1, sp, #2592
    add x2, sp, #2640
    bl .Lleaf_plus

    // n120 = rawmul(n118, n119)
    add x0, sp, #2592
    add x1, sp, #2880
    add x2, sp, #1680
    bl .Lleaf_rawmul

    // n121 = wsub(n120, n116)
    add x0, sp, #2928
    add x1, sp, #2592
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n126 = wcsss(n116, n117, n99, n107)
    add x0, sp, #2592
    add x1, sp, #2688
    add x2, sp, #2784
    add x26, sp, #2064
    add x25, sp, #2400
    bl .Lleaf_wcsss

    // n127 = wcsss(n121, n117, n98, n106)
    add x0, sp, #2064
    add x1, sp, #2928
    add x2, sp, #2784
    add x26, sp, #2304
    add x25, sp, #2496
    bl .Lleaf_wcsss

    // n128 = rawmul(n8, n36)
    add x0, sp, #2304
    add x1, sp, #528
    add x2, sp, #1056
    bl .Lleaf_rawmul

    // n129 = rawmul(n9, n37)
    add x0, sp, #2400
    add x1, sp, #576
    add x2, sp, #1104
    bl .Lleaf_rawmul

    // n130 = plus(n8, n9)
    add x0, sp, #1680
    add x1, sp, #528
    add x2, sp, #576
    bl .Lleaf_plus

    // n131 = plus(n36, n37)
    add x0, sp, #2160
    add x1, sp, #1056
    add x2, sp, #1104
    bl .Lleaf_plus

    // n132 = rawmul(n130, n131)
    add x0, sp, #2496
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n134 = wcss(n132, n128, n129)
    add x0, sp, #2688
    add x1, sp, #2496
    add x2, sp, #2304
    add x26, sp, #2400
    bl .Lleaf_wcss

    // n135 = wsub(n128, n129)
    add x0, sp, #2496
    add x1, sp, #2304
    add x2, sp, #2400
    bl .Lleaf_wsub

    // n136 = rawmul(n10, n38)
    add x0, sp, #2304
    add x1, sp, #384
    add x2, sp, #912
    bl .Lleaf_rawmul

    // n137 = rawmul(n11, n39)
    add x0, sp, #2400
    add x1, sp, #432
    add x2, sp, #960
    bl .Lleaf_rawmul

    // n138 = plus(n10, n11)
    add x0, sp, #1680
    add x1, sp, #384
    add x2, sp, #432
    bl .Lleaf_plus

    // n139 = plus(n38, n39)
    add x0, sp, #2160
    add x1, sp, #912
    add x2, sp, #960
    bl .Lleaf_plus

    // n140 = rawmul(n138, n139)
    add x0, sp, #2784
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n142 = wcss(n140, n136, n137)
    add x0, sp, #2880
    add x1, sp, #2784
    add x2, sp, #2304
    add x26, sp, #2400
    bl .Lleaf_wcss

    // n143 = wsub(n136, n137)
    add x0, sp, #2784
    add x1, sp, #2304
    add x2, sp, #2400
    bl .Lleaf_wsub

    // n146 = wcas(n135, n143, n142)
    add x0, sp, #2304
    add x1, sp, #2496
    add x2, sp, #2784
    add x26, sp, #2880
    bl .Lleaf_wcas

    // n147 = wcaa(n134, n143, n142)
    add x0, sp, #2400
    add x1, sp, #2688
    add x2, sp, #2784
    add x26, sp, #2880
    bl .Lleaf_wcaa

    // n148 = add(n8, n10)
    add x0, sp, #1680
    add x1, sp, #528
    add x2, sp, #384
    bl .Lleaf_add

    // n149 = add(n9, n11)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #432
    bl .Lleaf_add

    // n150 = add(n36, n38)
    add x0, sp, #432
    add x1, sp, #1056
    add x2, sp, #912
    bl .Lleaf_add

    // n151 = add(n37, n39)
    add x0, sp, #528
    add x1, sp, #1104
    add x2, sp, #960
    bl .Lleaf_add

    // n152 = rawmul(n148, n150)
    add x0, sp, #912
    add x1, sp, #1680
    add x2, sp, #432
    bl .Lleaf_rawmul

    // n153 = rawmul(n149, n151)
    add x0, sp, #1056
    add x1, sp, #384
    add x2, sp, #528
    bl .Lleaf_rawmul

    // n154 = plus(n148, n149)
    add x0, sp, #576
    add x1, sp, #1680
    add x2, sp, #384
    bl .Lleaf_plus

    // n155 = plus(n150, n151)
    add x0, sp, #384
    add x1, sp, #432
    add x2, sp, #528
    bl .Lleaf_plus

    // n156 = rawmul(n154, n155)
    add x0, sp, #3024
    add x1, sp, #576
    add x2, sp, #384
    bl .Lleaf_rawmul

    // n157 = wsub(n156, n152)
    add x0, sp, #384
    add x1, sp, #3024
    add x2, sp, #912
    bl .Lleaf_wsub

    // n162 = wcsss(n152, n153, n135, n143)
    add x0, sp, #528
    add x1, sp, #912
    add x2, sp, #1056
    add x26, sp, #2496
    add x25, sp, #2784
    bl .Lleaf_wcsss

    // n163 = wcsss(n157, n153, n134, n142)
    add x0, sp, #912
    add x1, sp, #384
    add x2, sp, #1056
    add x26, sp, #2688
    add x25, sp, #2880
    bl .Lleaf_wcsss

    // n164 = rawmul(n12, n40)
    add x0, sp, #384
    add x1, sp, #480
    add x2, sp, #1008
    bl .Lleaf_rawmul

    // n165 = rawmul(n13, n41)
    add x0, sp, #1056
    add x1, sp, #624
    add x2, sp, #1200
    bl .Lleaf_rawmul

    // n166 = plus(n12, n13)
    add x0, sp, #1680
    add x1, sp, #480
    add x2, sp, #624
    bl .Lleaf_plus

    // n167 = plus(n40, n41)
    add x0, sp, #2160
    add x1, sp, #1008
    add x2, sp, #1200
    bl .Lleaf_plus

    // n168 = rawmul(n166, n167)
    add x0, sp, #2496
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n170 = wcss(n168, n164, n165)
    add x0, sp, #2688
    add x1, sp, #2496
    add x2, sp, #384
    add x26, sp, #1056
    bl .Lleaf_wcss

    // n171 = wsub(n164, n165)
    add x0, sp, #2496
    add x1, sp, #384
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n172 = rawmul(n14, n42)
    add x0, sp, #384
    add x1, sp, #672
    add x2, sp, #1248
    bl .Lleaf_rawmul

    // n173 = rawmul(n15, n43)
    add x0, sp, #1056
    add x1, sp, #720
    add x2, sp, #1296
    bl .Lleaf_rawmul

    // n174 = plus(n14, n15)
    add x0, sp, #1680
    add x1, sp, #672
    add x2, sp, #720
    bl .Lleaf_plus

    // n175 = plus(n42, n43)
    add x0, sp, #2160
    add x1, sp, #1248
    add x2, sp, #1296
    bl .Lleaf_plus

    // n176 = rawmul(n174, n175)
    add x0, sp, #2784
    add x1, sp, #1680
    add x2, sp, #2160
    bl .Lleaf_rawmul

    // n178 = wcss(n176, n172, n173)
    add x0, sp, #2880
    add x1, sp, #2784
    add x2, sp, #384
    add x26, sp, #1056
    bl .Lleaf_wcss

    // n179 = wsub(n172, n173)
    add x0, sp, #2784
    add x1, sp, #384
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n182 = wcas(n171, n179, n178)
    add x0, sp, #384
    add x1, sp, #2496
    add x2, sp, #2784
    add x26, sp, #2880
    bl .Lleaf_wcas

    // n183 = wcaa(n170, n179, n178)
    add x0, sp, #1056
    add x1, sp, #2688
    add x2, sp, #2784
    add x26, sp, #2880
    bl .Lleaf_wcaa

    // n184 = add(n12, n14)
    add x0, sp, #1680
    add x1, sp, #480
    add x2, sp, #672
    bl .Lleaf_add

    // n185 = add(n13, n15)
    add x0, sp, #480
    add x1, sp, #624
    add x2, sp, #720
    bl .Lleaf_add

    // n186 = add(n40, n42)
    add x0, sp, #624
    add x1, sp, #1008
    add x2, sp, #1248
    bl .Lleaf_add

    // n187 = add(n41, n43)
    add x0, sp, #672
    add x1, sp, #1200
    add x2, sp, #1296
    bl .Lleaf_add

    // n188 = rawmul(n184, n186)
    add x0, sp, #1200
    add x1, sp, #1680
    add x2, sp, #624
    bl .Lleaf_rawmul

    // n189 = rawmul(n185, n187)
    add x0, sp, #2976
    add x1, sp, #480
    add x2, sp, #672
    bl .Lleaf_rawmul

    // n190 = plus(n184, n185)
    add x0, sp, #720
    add x1, sp, #1680
    add x2, sp, #480
    bl .Lleaf_plus

    // n191 = plus(n186, n187)
    add x0, sp, #480
    add x1, sp, #624
    add x2, sp, #672
    bl .Lleaf_plus

    // n192 = rawmul(n190, n191)
    add x0, sp, #624
    add x1, sp, #720
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n193 = wsub(n192, n188)
    add x0, sp, #3120
    add x1, sp, #624
    add x2, sp, #1200
    bl .Lleaf_wsub

    // n198 = wcsss(n188, n189, n171, n179)
    add x0, sp, #624
    add x1, sp, #1200
    add x2, sp, #2976
    add x26, sp, #2496
    add x25, sp, #2784
    bl .Lleaf_wcsss

    // n199 = wcsss(n193, n189, n170, n178)
    add x0, sp, #1200
    add x1, sp, #3120
    add x2, sp, #2976
    add x26, sp, #2688
    add x25, sp, #2880
    bl .Lleaf_wcsss

    // n200 = rawmul(n24, n52)
    add x0, sp, #2496
    add x1, sp, #1152
    add x2, sp, #1728
    bl .Lleaf_rawmul

    // n201 = rawmul(n25, n53)
    add x0, sp, #2688
    add x1, sp, #768
    add x2, sp, #1344
    bl .Lleaf_rawmul

    // n202 = plus(n24, n25)
    add x0, sp, #480
    add x1, sp, #1152
    add x2, sp, #768
    bl .Lleaf_plus

    // n203 = plus(n52, n53)
    add x0, sp, #720
    add x1, sp, #1728
    add x2, sp, #1344
    bl .Lleaf_plus

    // n204 = rawmul(n202, n203)
    add x0, sp, #2784
    add x1, sp, #480
    add x2, sp, #720
    bl .Lleaf_rawmul

    // n206 = wcss(n204, n200, n201)
    add x0, sp, #2880
    add x1, sp, #2784
    add x2, sp, #2496
    add x26, sp, #2688
    bl .Lleaf_wcss

    // n207 = wsub(n200, n201)
    add x0, sp, #2784
    add x1, sp, #2496
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n208 = rawmul(n26, n54)
    add x0, sp, #2496
    add x1, sp, #816
    add x2, sp, #1392
    bl .Lleaf_rawmul

    // n209 = rawmul(n27, n55)
    add x0, sp, #2688
    add x1, sp, #864
    add x2, sp, #1440
    bl .Lleaf_rawmul

    // n210 = plus(n26, n27)
    add x0, sp, #480
    add x1, sp, #816
    add x2, sp, #864
    bl .Lleaf_plus

    // n211 = plus(n54, n55)
    add x0, sp, #720
    add x1, sp, #1392
    add x2, sp, #1440
    bl .Lleaf_plus

    // n212 = rawmul(n210, n211)
    add x0, sp, #2976
    add x1, sp, #480
    add x2, sp, #720
    bl .Lleaf_rawmul

    // n214 = wcss(n212, n208, n209)
    add x0, sp, #3072
    add x1, sp, #2976
    add x2, sp, #2496
    add x26, sp, #2688
    bl .Lleaf_wcss

    // n215 = wsub(n208, n209)
    add x0, sp, #2976
    add x1, sp, #2496
    add x2, sp, #2688
    bl .Lleaf_wsub

    // n220 = add(n24, n26)
    add x0, sp, #480
    add x1, sp, #1152
    add x2, sp, #816
    bl .Lleaf_add

    // n221 = add(n25, n27)
    add x0, sp, #720
    add x1, sp, #768
    add x2, sp, #864
    bl .Lleaf_add

    // n222 = add(n52, n54)
    add x0, sp, #768
    add x1, sp, #1728
    add x2, sp, #1392
    bl .Lleaf_add

    // n223 = add(n53, n55)
    add x0, sp, #816
    add x1, sp, #1344
    add x2, sp, #1440
    bl .Lleaf_add

    // n224 = rawmul(n220, n222)
    add x0, sp, #1296
    add x1, sp, #480
    add x2, sp, #768
    bl .Lleaf_rawmul

    // n225 = rawmul(n221, n223)
    add x0, sp, #1392
    add x1, sp, #720
    add x2, sp, #816
    bl .Lleaf_rawmul

    // n226 = plus(n220, n221)
    add x0, sp, #864
    add x1, sp, #480
    add x2, sp, #720
    bl .Lleaf_plus

    // n227 = plus(n222, n223)
    add x0, sp, #480
    add x1, sp, #768
    add x2, sp, #816
    bl .Lleaf_plus

    // n228 = rawmul(n226, n227)
    add x0, sp, #720
    add x1, sp, #864
    add x2, sp, #480
    bl .Lleaf_rawmul

    // n230 = wcss(n228, n224, n225)
    add x0, sp, #816
    add x1, sp, #720
    add x2, sp, #1296
    add x26, sp, #1392
    bl .Lleaf_wcss

    // n231 = wsub(n224, n225)
    add x0, sp, #720
    add x1, sp, #1296
    add x2, sp, #1392
    bl .Lleaf_wsub

    // n236 = wadd(n146, n182)
    add x0, sp, #1296
    add x1, sp, #2304
    add x2, sp, #384
    bl .Lleaf_wadd

    // n237 = wadd(n147, n183)
    add x0, sp, #1392
    add x1, sp, #2400
    add x2, sp, #1056
    bl .Lleaf_wadd

    // n238 = wadd(n162, n198)
    add x0, sp, #1680
    add x1, sp, #528
    add x2, sp, #624
    bl .Lleaf_wadd

    // n239 = wadd(n163, n199)
    add x0, sp, #2496
    add x1, sp, #912
    add x2, sp, #1200
    bl .Lleaf_wadd

    // n244 = wcss(n236, n74, n110)
    add x0, sp, #2688
    add x1, sp, #1296
    add x2, sp, #1488
    add x26, sp, #1872
    bl .Lleaf_wcss

    // n245 = wcss(n237, n75, n111)
    add x0, sp, #3216
    add x1, sp, #1392
    add x2, sp, #1584
    add x26, sp, #1968
    bl .Lleaf_wcss

    // n246 = wcss(n238, n90, n126)
    add x0, sp, #3312
    add x1, sp, #1680
    add x2, sp, #2208
    add x26, sp, #2592
    bl .Lleaf_wcss

    // n247 = wcss(n239, n91, n127)
    add x0, sp, #3408
    add x1, sp, #2496
    add x2, sp, #1776
    add x26, sp, #2064
    bl .Lleaf_wcss

    // n248 = wadd(n236, n244)
    add x0, sp, #3504
    add x1, sp, #1296
    add x2, sp, #2688
    bl .Lleaf_wadd

    // n249 = wadd(n237, n245)
    add x0, sp, #1296
    add x1, sp, #1392
    add x2, sp, #3216
    bl .Lleaf_wadd

    // n250 = wadd(n238, n246)
    add x0, sp, #1392
    add x1, sp, #1680
    add x2, sp, #3312
    bl .Lleaf_wadd

    // n251 = wadd(n239, n247)
    add x0, sp, #1680
    add x1, sp, #2496
    add x2, sp, #3408
    bl .Lleaf_wadd

    // n252 = wsub(n146, n182)
    add x0, sp, #2496
    add x1, sp, #2304
    add x2, sp, #384
    bl .Lleaf_wsub

    // n253 = wsub(n147, n183)
    add x0, sp, #384
    add x1, sp, #2400
    add x2, sp, #1056
    bl .Lleaf_wsub

    // n254 = wsub(n162, n198)
    add x0, sp, #1008
    add x1, sp, #528
    add x2, sp, #624
    bl .Lleaf_wsub

    // n255 = wsub(n163, n199)
    add x0, sp, #480
    add x1, sp, #912
    add x2, sp, #1200
    bl .Lleaf_wsub

    // n256 = wcass(n207, n215, n214, n245)
    add x0, sp, #576
    add x1, sp, #2784
    add x2, sp, #2976
    add x26, sp, #3072
    add x25, sp, #3216
    bl .Lleaf_wcass

    // n257 = wcaaa(n206, n215, n214, n244)
    add x0, sp, #912
    add x1, sp, #2880
    add x2, sp, #2976
    add x26, sp, #3072
    add x25, sp, #2688
    bl .Lleaf_wcaaa

    // n258 = wcsss(n231, n207, n215, n247)
    add x0, sp, #1104
    add x1, sp, #720
    add x2, sp, #2784
    add x26, sp, #2976
    add x25, sp, #3408
    bl .Lleaf_wcsss

    // n259 = wcssa(n230, n206, n214, n246)
    add x0, sp, #672
    add x1, sp, #816
    add x2, sp, #2880
    add x26, sp, #3072
    add x25, sp, #3312
    bl .Lleaf_wcssa

    // n262 = wadd(n254, n258)
    add x0, sp, #768
    add x1, sp, #1008
    add x2, sp, #1104
    bl .Lleaf_wadd

    // n263 = wadd(n255, n259)
    add x0, sp, #1200
    add x1, sp, #480
    add x2, sp, #672
    bl .Lleaf_wadd

    // n270 = wcas(n74, n262, n263)
    add x0, sp, #2304
    add x1, sp, #1488
    add x2, sp, #768
    add x26, sp, #1200
    bl .Lleaf_wcas

    // n271 = wcaa(n75, n262, n263)
    add x0, sp, #1488
    add x1, sp, #1584
    add x2, sp, #768
    add x26, sp, #1200
    bl .Lleaf_wcaa

    // n272 = wcaa(n90, n252, n256)
    add x0, sp, #768
    add x1, sp, #2208
    add x2, sp, #2496
    add x26, sp, #576
    bl .Lleaf_wcaa

    // n273 = wcaa(n91, n253, n257)
    add x0, sp, #1200
    add x1, sp, #1776
    add x2, sp, #384
    add x26, sp, #912
    bl .Lleaf_wcaa

    // n276 = wcsas(n252, n256, n126, n127)
    add x0, sp, #1584
    add x1, sp, #2496
    add x2, sp, #576
    add x26, sp, #2592
    add x25, sp, #2064
    bl .Lleaf_wcsas

    // n277 = wcsaa(n253, n257, n126, n127)
    add x0, sp, #576
    add x1, sp, #384
    add x2, sp, #912
    add x26, sp, #2592
    add x25, sp, #2064
    bl .Lleaf_wcsaa

    // n278 = wcsa(n254, n258, n110)
    add x0, sp, #384
    add x1, sp, #1008
    add x2, sp, #1104
    add x26, sp, #1872
    bl .Lleaf_wcsa

    // n279 = wcsa(n255, n259, n111)
    add x0, sp, #864
    add x1, sp, #480
    add x2, sp, #672
    add x26, sp, #1968
    bl .Lleaf_wcsa

    // n280 = wrad3(n270)
    add x0, sp, #480
    add x1, sp, #2304
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
    bl .Lleaf_wrad3

    // n281 = redc(n280)
    add x0, x29, #0
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n282 = wrad3(n271)
    add x0, sp, #480
    add x1, sp, #1488
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
    bl .Lleaf_wrad3

    // n283 = redc(n282)
    add x0, x29, #48
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n284 = wrad2(n248)
    add x0, sp, #480
    add x1, sp, #3504
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n285 = redc(n284)
    add x0, x29, #96
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n286 = wrad2(n249)
    add x0, sp, #480
    add x1, sp, #1296
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n287 = redc(n286)
    add x0, x29, #144
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n288 = wrad2(n278)
    add x0, sp, #480
    add x1, sp, #384
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n289 = redc(n288)
    add x0, x29, #192
    add x1, sp, #480
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n290 = wrad2(n279)
    add x0, sp, #384
    add x1, sp, #864
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n291 = redc(n290)
    add x0, x29, #240
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n292 = wrad2(n276)
    add x0, sp, #384
    add x1, sp, #1584
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n293 = redc(n292)
    add x0, x29, #288
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n294 = wrad2(n277)
    add x0, sp, #384
    add x1, sp, #576
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n295 = redc(n294)
    add x0, x29, #336
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n296 = wrad2(n272)
    add x0, sp, #384
    add x1, sp, #768
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n297 = redc(n296)
    add x0, x29, #384
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n298 = wrad2(n273)
    add x0, sp, #384
    add x1, sp, #1200
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n299 = redc(n298)
    add x0, x29, #432
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n300 = wrad2(n250)
    add x0, sp, #384
    add x1, sp, #1392
    adrp x2, .Lwrad2
    add x2, x2, :lo12:.Lwrad2
    bl .Lleaf_wrad2

    // n301 = redc(n300)
    add x0, x29, #480
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n302 = wrad3(n251)
    add x0, sp, #384
    add x1, sp, #1680
    adrp x2, .Lwrad3
    add x2, x2, :lo12:.Lwrad3
    bl .Lleaf_wrad3

    // n303 = redc(n302)
    add x0, x29, #528
    add x1, sp, #384
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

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
    add sp, sp, #3600
    ret

.p2align 4
.Lleaf_add:
slothy_zone0_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret

.p2align 4
.Lleaf_half:
slothy_zone1_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    and x<odd>, x<lin_a_0>, #1
    neg x<mask>, x<odd>
    and x<part>, x<mask>, x19
    adds x<lin_a_0>, x<lin_a_0>, x<part>
    and x<part>, x<mask>, x20
    adcs x<lin_a_1>, x<lin_a_1>, x<part>
    and x<part>, x<mask>, x21
    adcs x<lin_a_2>, x<lin_a_2>, x<part>
    and x<part>, x<mask>, x22
    adcs x<lin_a_3>, x<lin_a_3>, x<part>
    and x<part>, x<mask>, x23
    adcs x<lin_a_4>, x<lin_a_4>, x<part>
    and x<part>, x<mask>, x24
    adc x<lin_a_5>, x<lin_a_5>, x<part>
    extr x<lin_c_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<lin_c_1>, x<lin_a_2>, x<lin_a_1>, #1
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    extr x<lin_c_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<lin_c_3>, x<lin_a_4>, x<lin_a_3>, #1
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    extr x<lin_c_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<lin_c_5>, x<lin_a_5>, #1
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:
    ret

.p2align 4
.Lleaf_sub:
slothy_zone2_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    ret

.p2align 4
.Lleaf_rawmul:
slothy_zone3_begin:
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
slothy_zone3_end:
    ret

.p2align 4
.Lleaf_plus:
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
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone4_end:
    ret

.p2align 4
.Lleaf_wcss:
slothy_zone5_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone5_end:
    ret

.p2align 4
.Lleaf_wsub:
slothy_zone6_begin:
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
slothy_zone6_end:
    ret

.p2align 4
.Lleaf_wcas:
slothy_zone7_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone7_end:
    ret

.p2align 4
.Lleaf_wcaa:
slothy_zone8_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone8_end:
    ret

.p2align 4
.Lleaf_wcsss:
slothy_zone9_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone9_end:
    ret

.p2align 4
.Lleaf_wadd:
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
.Lleaf_wcass:
slothy_zone11_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone11_end:
    ret

.p2align 4
.Lleaf_wcaaa:
slothy_zone12_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone12_end:
    ret

.p2align 4
.Lleaf_wcssa:
slothy_zone13_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone13_end:
    ret

.p2align 4
.Lleaf_wcsas:
slothy_zone14_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone14_end:
    ret

.p2align 4
.Lleaf_wcsaa:
slothy_zone15_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone15_end:
    ret

.p2align 4
.Lleaf_wcsa:
slothy_zone16_begin:
    // Fold single-use linear terms into the register-resident carry chain.
    ldp x<rolling_0>, x<rolling_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<rhs_0>, x<rhs_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<rolling_0>, x<rolling_0>, x<rhs_0>
    sbcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    ldp x<rolling_2>, x<rolling_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    sbcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    ldp x<rolling_4>, x<rolling_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    sbcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    ldp x<rolling_6>, x<rolling_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    sbcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    ldp x<rolling_8>, x<rolling_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    sbcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    ldp x<rolling_10>, x<rolling_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    sbc x<rolling_11>, x<rolling_11>, x<rhs_11>
    ldp x<rhs_0>, x<rhs_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<rolling_0>, x<rolling_0>, x<rhs_0>
    adcs x<rolling_1>, x<rolling_1>, x<rhs_1>
    stp x<rolling_0>, x<rolling_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<rhs_2>, x<rhs_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<rolling_2>, x<rolling_2>, x<rhs_2>
    adcs x<rolling_3>, x<rolling_3>, x<rhs_3>
    stp x<rolling_2>, x<rolling_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<rhs_4>, x<rhs_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<rolling_4>, x<rolling_4>, x<rhs_4>
    adcs x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<rhs_6>, x<rhs_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<rolling_6>, x<rolling_6>, x<rhs_6>
    adcs x<rolling_7>, x<rolling_7>, x<rhs_7>
    stp x<rolling_6>, x<rolling_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<rhs_8>, x<rhs_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<rolling_8>, x<rolling_8>, x<rhs_8>
    adcs x<rolling_9>, x<rolling_9>, x<rhs_9>
    stp x<rolling_8>, x<rolling_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<rhs_10>, x<rhs_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<rolling_10>, x<rolling_10>, x<rhs_10>
    adc x<rolling_11>, x<rolling_11>, x<rhs_11>
    stp x<rolling_10>, x<rolling_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone16_end:
    ret

.p2align 4
.Lleaf_wrad3:
slothy_zone17_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone17_end:
    ret

.p2align 4
.Lleaf_redc:
slothy_zone18_begin:
    // X is the low half. Seed the matrix with the high digits of Y.
    ldp q<nrl0>, q<nrl1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<nrl2>, [x1, #32] // @slothy:reads=[field_buffers]
    movi v<nzero>.16b, #0
    movi v<napprox3>.16b, #0
    movi v<napprox4>.16b, #0
    movi v<napprox5>.16b, #0
    ldp w<nrsc0>, w<nrsc1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<nrsc2>, w<nrsc3>, [x1, #56] // @slothy:reads=[field_buffers]
    movi v<nrmask>.2d, #0xffffffff
    ldr q<nry1>, [x1, #64] // @slothy:reads=[field_buffers]
    and v<nre1a0>.16b, v<nry1>.16b, v<nrmask>.16b
    ushr v<nro1a0>.2d, v<nry1>.2d, #32
    ldr q<nry2>, [x1, #80] // @slothy:reads=[field_buffers]
    and v<nre2a0>.16b, v<nry2>.16b, v<nrmask>.16b
    ushr v<nro2a0>.2d, v<nry2>.2d, #32
    // UDOT on the high bytes estimates the unnormalized columns.
    uzp2 v<rxh0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<rxh1>.8h, v<nrl2>.8h, v<nzero>.8h
    uzp2 v<rxtop>.16b, v<rxh0>.16b, v<rxh1>.16b
    ldp q<nrk50>, q<nrk51>, [x2, #768] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x2, #800] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk44>, q<nrk45>, [x2, #672] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x2, #704] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x2, #720] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x2, #752] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs0>, w<nrxs1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<nrk16>, q<nrk17>, [x2, #224] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk16>.4s, v<nrl0>.s[0]
    umlal v<nre2a0>.2d, v<nrk17>.2s, v<nrl0>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk17>.4s, v<nrl0>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    ldp q<nrk18>, q<nrk19>, [x2, #256] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[1]
    umlal v<nre2a0>.2d, v<nrk19>.2s, v<nrl0>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk19>.4s, v<nrl0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs2>, w<nrxs3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp q<nrk20>, q<nrk21>, [x2, #288] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk20>.4s, v<nrl0>.s[2]
    umlal v<nre2a0>.2d, v<nrk21>.2s, v<nrl0>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk21>.4s, v<nrl0>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp q<nrk22>, q<nrk23>, [x2, #320] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl0>.s[3]
    umlal v<nre2a0>.2d, v<nrk23>.2s, v<nrl0>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk23>.4s, v<nrl0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs4>, w<nrxs5>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp q<nrk24>, q<nrk25>, [x2, #352] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrl1>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrl1>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrl1>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp q<nrk26>, q<nrk27>, [x2, #384] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[1]
    umlal v<nre2a0>.2d, v<nrk27>.2s, v<nrl1>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk27>.4s, v<nrl1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs6>, w<nrxs7>, [x1, #24] // @slothy:reads=[field_buffers]
    ldp q<nrk28>, q<nrk29>, [x2, #416] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk28>.4s, v<nrl1>.s[2]
    umlal v<nre2a0>.2d, v<nrk29>.2s, v<nrl1>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk29>.4s, v<nrl1>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp q<nrk30>, q<nrk31>, [x2, #448] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrl1>.s[3]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrl1>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrl1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs8>, w<nrxs9>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp q<nrk32>, q<nrk33>, [x2, #480] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk32>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk32>.4s, v<nrl2>.s[0]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrl2>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x2, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp q<nrk34>, q<nrk35>, [x2, #512] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk34>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre2a0>.2d, v<nrk35>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk35>.4s, v<nrl2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x2, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs10>, w<nrxs11>, [x1, #40] // @slothy:reads=[field_buffers]
    ldp q<nrk36>, q<nrk37>, [x2, #544] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk36>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk36>.4s, v<nrl2>.s[2]
    umlal v<nre2a0>.2d, v<nrk37>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk37>.4s, v<nrl2>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x2, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp q<nrk38>, q<nrk39>, [x2, #576] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk38>.2s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk38>.4s, v<nrl2>.s[3]
    umlal v<nre2a0>.2d, v<nrk39>.2s, v<nrl2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk39>.4s, v<nrl2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x2, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x2, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    // S=2^32. H_11<0.729*2^64. h estimates H_10/2^48 from below.
    // Include the complete bound on all lower columns in the error.
    ldr x<rtinverse>, [x2, #192] // @slothy:reads=[neonconstants]
    umov x<rthigh>, v<nro2a0>.d[1]
    umov w<rth>, v<napprox5>.s[2]
    // q=floor(u*floor(2^444/p)/2^92) underestimates M/p by <2.
    add x<rtu>, x<rthigh>, x<rth>, lsl #16
    umulh x<rqword>, x<rtu>, x<rtinverse>
    lsr x<rqword>, x<rqword>, #28
    lsr x<rqhigh>, x<rqword>, #32
    dup v<rqpair>.2d, x<rqword>
    // q*(R-p) adds a whole multiple of R that will be discarded.
    ldp w<rcomp0>, w<rcomp2>, [x2, #208] // @slothy:reads=[neonconstants]
    ldp w<rcomp1>, w<rcomp3>, [x2, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<rcomp0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<rcomp1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<rcomp0>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<rcomp2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<rcomp1>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<rcomp3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<rcomp2>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x2, #608] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x2, #640] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
    // Up to 25 large contributions share one high-column projection.
    // Each loses <511*2^48. The omitted q_high terms and boundary
    // carry add <9*S. Projected columns fit without an extra word.
    ldp q<nrk53>, q<nrk54>, [x2, #816] // @slothy:reads=[neonconstants]
    ldr q<nrk55>, [x2, #848] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk53>.16b, v<rqpair>.4b[0]
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    umov x<radja>, v<nh3>.d[0]
    umov x<radjb>, v<nh3>.d[1]
    extr x<radj2>, x<radjb>, x<radja>, #32
    add x<nrsc0>, x<nrsc0>, x<radja>, lsl #63
    add x<nrsc1>, x<nrsc1>, x<radja>, lsl #31
    add x<nrsc2>, x<nrsc2>, x<radj2>, lsl #31
    add x<nrsc3>, x<nrsc3>, x<radjb>, lsl #31
    udot v<napprox4>.4s, v<nrk54>.16b, v<rqpair>.4b[0]
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    udot v<napprox5>.4s, v<nrk55>.16b, v<rqpair>.4b[0]
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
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
    // M-q*p is below 2p for the full unsigned 768-bit input range.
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
slothy_zone18_end:
    ret

.p2align 4
.Lleaf_wrad2:
slothy_zone19_begin:
    // Add the correction to the upper half. The lower 384 bits are unchanged.
    ldr q<low0>, [x1, #0] // @slothy:reads=[field_buffers]
    str q<low0>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr q<low1>, [x1, #16] // @slothy:reads=[field_buffers]
    str q<low1>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr q<low2>, [x1, #32] // @slothy:reads=[field_buffers]
    str q<low2>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<bias_0>, x<bias_1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<offset_0>, x<offset_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<bias_0>, x<bias_0>, x<offset_0>
    adcs x<bias_1>, x<bias_1>, x<offset_1>
    stp x<bias_0>, x<bias_1>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<bias_2>, x<bias_3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<offset_2>, x<offset_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<bias_2>, x<bias_2>, x<offset_2>
    adcs x<bias_3>, x<bias_3>, x<offset_3>
    stp x<bias_2>, x<bias_3>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<bias_4>, x<bias_5>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<offset_4>, x<offset_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<bias_4>, x<bias_4>, x<offset_4>
    adc x<bias_5>, x<bias_5>, x<offset_5>
    stp x<bias_4>, x<bias_5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone19_end:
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
    .word 818361598, 828410769, 1024560389, 46528531
.Lbls_neonred_2:
    .word 1419968804, 1311067328, 2774239713, 1927199740
.Lbls_neonred_3:
    .word 974714966, 2560944861, 3751879690, 2690469139
.Lbls_neonred_4:
    .word 4188344376, 1017818917, 426853325, 562153422
.Lbls_neonred_5:
    .word 984988838, 636493050, 2545096924, 4180085211
.Lbls_neonred_6:
    .word 3291679804, 1036554117, 3724667958, 2708297539
.Lbls_neonred_7:
    .word 134235568, 2374461947, 2468549601, 2994997110
.Lbls_neonred_8:
    .word 371304168, 1316090329, 3276310694, 2412157759
.Lbls_neonred_9:
    .word 3865207162, 3496864026, 3719541856, 3778053149
.Lbls_neonred_10:
    .word 3188171784, 690207139, 1783278100, 1565460877
.Lbls_neonred_11:
    .word 3523390124, 1431563271, 2785268227, 1479328142
.Lbls_recipt:
    .quad 0x9d835d2f3cc9e45c
.p2align 4
.Lbls_neonred_15:
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_16:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_17:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_18:
    .word 1626611646, 711292884, 3564470479, 3806521331
.Lbls_neonred_19:
    .word 2959536173, 1803199004, 128461993, 434007588
.Lbls_neonred_20:
    .word 3888191177, 2979350828, 364675613, 2536452168
.Lbls_neonred_21:
    .word 4710497, 2847647938, 3582249682, 178430044
.Lbls_neonred_22:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_23:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_24:
    .word 3670093309, 3249514531, 338106177, 507877737
.Lbls_neonred_25:
    .word 1088348994, 3057323664, 3191950707, 44181570
.Lbls_neonred_26:
    .word 2437988112, 3364758473, 3412587355, 2268733748
.Lbls_neonred_27:
    .word 1516235778, 96075999, 3933042828, 243188469
.Lbls_neonred_28:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_29:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_30:
    .word 2834345295, 1144083457, 785673653, 3876869947
.Lbls_neonred_31:
    .word 373952312, 1070205046, 2305243139, 342353431
.Lbls_neonred_32:
    .word 1009626489, 3510782361, 78874170, 222395008
.Lbls_neonred_33:
    .word 803418254, 3641149143, 2870821871, 68879755
.Lbls_neonred_34:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_35:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_36:
    .word 2635067056, 591084387, 1646495204, 1605816722
.Lbls_neonred_37:
    .word 572135259, 503364750, 754961679, 235101083
.Lbls_neonred_38:
    .word 1228642862, 3817887137, 1415800016, 2483951512
.Lbls_neonred_39:
    .word 1792404433, 3049129051, 3939308180, 436257766
.Lbls_neonred_40:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_41:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_42:
    .word 3780378625, 2563714399, 156174811, 209382720
.Lbls_neonred_43:
    .word 2609427579, 3034863689, 3165934376, 3330283877
.Lbls_neonred_44:
    .word 978595896, 3752148468, 2555261400, 2691826303
.Lbls_neonred_45:
    .word 147077881, 2480838425, 2369594684, 2996959521
.Lbls_neonred_46:
    .word 3535726102, 2792021443, 1428803662, 1482547599
.Lbls_neonred_47:
    .word 3001507860, 2820002868, 716253784, 4053262871
.Lbls_neonred_48:
    .word 2821427674, 778947348, 1148504257, 3886450462
.Lbls_neonred_49:
    .word 1235086396, 1415725060, 3810762961, 2489281549
.Lbls_neonred_50:
    .word 4110463036, 3402958829, 3735645160, 369760532
.Lbls_neonred_51:
    .word 371743296, 2310007486, 1065420214, 335678978
.Lbls_neonred_52:
    .word 1780659759, 3928802731, 3038699225, 437130756
.Lbls_neonred_53:
    .word 0, 1174405120, 1308622848, 3774873600
.Lbls_neonred_54:
    .word 150994944, 2550136832, 201326592, 2600468480
.Lbls_neonred_55:
    .word 3154116608, 3019898880, 3321888768, 3841982464
.p2align 4
.Lwrad2:
.quad 0x73fdffffffff5556
.quad 0x3d57fffd62a7ffff
.quad 0xce61a541ed61ec48
.quad 0xc8ee9709e70a257e
.quad 0x96374f6c869759ae
.quad 0x340223d472ffcd34
.p2align 4
.Lwrad3:
.quad 0x2dfcffffffff0001
.quad 0x5c03fffc13fbffff
.quad 0x359277e2e412e26c
.quad 0x2d65e28eda8f383e
.quad 0xe152f722c9e30686
.quad 0x4e0335beac7fb3ce
.section .note.GNU-stack,"",%progbits
