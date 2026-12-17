// @id: gf_bls12_m0xd201000000010000_fp12_montsqr__4
// @tags: bls12-381, fp12, montsqr, ucano-ucano
// @parent: __0
// @note: Projected 32-bit convolution with a split 30+5-bit quotient.
// @frame-bytes: 3648

// x0 = out, x1 = a. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wradK adds K*p*R in the high half. Top-column reduction accepts any 0 <= T < 2^768.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// Linear chains may read two more coefficients through x26 and x25.
// wlK combines a single-use chain with a K*p*R lift. Only the high half takes the lift.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montsqr
.type febls12_m0xd201000000010000_fp12_montsqr, %function
febls12_m0xd201000000010000_fp12_montsqr:
    sub sp, sp, #3648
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

    // n0 = plus(a2, a3)
    add x0, sp, #384
    add x1, x27, #96
    add x2, x27, #144
    bl .Lleaf_plus

    // n1 = diff(a2, a3)
    add x0, sp, #432
    add x1, x27, #96
    add x2, x27, #144
    bl .Lleaf_diff

    // n2 = plus(a0, a1)
    add x0, sp, #480
    add x1, x27, #0
    add x2, x27, #48
    bl .Lleaf_plus

    // n3 = sub(a0, a1)
    add x0, sp, #528
    add x1, x27, #0
    add x2, x27, #48
    bl .Lleaf_sub

    // n4 = plus(a6, a7)
    add x0, sp, #576
    add x1, x27, #288
    add x2, x27, #336
    bl .Lleaf_plus

    // n5 = diff(a7, a6)
    add x0, sp, #624
    add x1, x27, #336
    add x2, x27, #288
    bl .Lleaf_diff

    // n6 = diff(a6, a7)
    add x0, sp, #672
    add x1, x27, #288
    add x2, x27, #336
    bl .Lleaf_diff

    // n7 = plus(n4, n3)
    add x0, sp, #720
    add x1, sp, #576
    add x2, sp, #528
    bl .Lleaf_plus

    // n8 = half3(n7)
    add x0, sp, #768
    add x1, sp, #720
    bl .Lleaf_half3

    // n9 = diff(a7, n8)
    add x0, sp, #720
    add x1, x27, #336
    add x2, sp, #768
    bl .Lleaf_diff

    // n10 = plus(a6, n9)
    add x0, sp, #816
    add x1, x27, #288
    add x2, sp, #720
    bl .Lleaf_plus

    // n11 = plus(a2, a2)
    add x0, sp, #720
    add x1, x27, #96
    add x2, x27, #96
    bl .Lleaf_plus

    // n12 = plus(a10, a10)
    add x0, sp, #864
    add x1, x27, #480
    add x2, x27, #480
    bl .Lleaf_plus

    // n13 = plus(n4, n12)
    add x0, sp, #912
    add x1, sp, #576
    add x2, sp, #864
    bl .Lleaf_plus

    // n15 = ncaa(n5, a11, a11)
    add x0, sp, #576
    add x1, sp, #624
    add x2, x27, #528
    add x26, x27, #528
    bl .Lleaf_ncaa

    // n16 = sub(a10, a11)
    add x0, sp, #960
    add x1, x27, #480
    add x2, x27, #528
    bl .Lleaf_sub

    // n17 = plus(a6, n16)
    add x0, sp, #1008
    add x1, x27, #288
    add x2, sp, #960
    bl .Lleaf_plus

    // n18 = plus(n17, n17)
    add x0, sp, #1056
    add x1, sp, #1008
    add x2, sp, #1008
    bl .Lleaf_plus

    // n19 = plus(a10, a11)
    add x0, sp, #1008
    add x1, x27, #480
    add x2, x27, #528
    bl .Lleaf_plus

    // n20 = plus(a7, n19)
    add x0, sp, #1104
    add x1, x27, #336
    add x2, sp, #1008
    bl .Lleaf_plus

    // n21 = plus(n2, n0)
    add x0, sp, #1152
    add x1, sp, #480
    add x2, sp, #384
    bl .Lleaf_plus

    // n22 = plus(n3, n1)
    add x0, sp, #1200
    add x1, sp, #528
    add x2, sp, #432
    bl .Lleaf_plus

    // n23 = plus(a0, a2)
    add x0, sp, #528
    add x1, x27, #0
    add x2, x27, #96
    bl .Lleaf_plus

    // n24 = plus(n23, n23)
    add x0, sp, #1248
    add x1, sp, #528
    add x2, sp, #528
    bl .Lleaf_plus

    // n25 = plus(a1, a3)
    add x0, sp, #528
    add x1, x27, #48
    add x2, x27, #144
    bl .Lleaf_plus

    // n26 = plus(n5, n2)
    add x0, sp, #1296
    add x1, sp, #624
    add x2, sp, #480
    bl .Lleaf_plus

    // n27 = diff(a6, a1)
    add x0, sp, #624
    add x1, x27, #288
    add x2, x27, #48
    bl .Lleaf_diff

    // n28 = plus(a7, a0)
    add x0, sp, #1344
    add x1, x27, #336
    add x2, x27, #0
    bl .Lleaf_plus

    // n29 = plus(n6, n2)
    add x0, sp, #1392
    add x1, sp, #672
    add x2, sp, #480
    bl .Lleaf_plus

    // n30 = plus(a6, a1)
    add x0, sp, #672
    add x1, x27, #288
    add x2, x27, #48
    bl .Lleaf_plus

    // n31 = diff(a7, a0)
    add x0, sp, #480
    add x1, x27, #336
    add x2, x27, #0
    bl .Lleaf_diff

    // n32 = plus(a8, a9)
    add x0, sp, #1440
    add x1, x27, #384
    add x2, x27, #432
    bl .Lleaf_plus

    // n33 = sub(a8, a9)
    add x0, sp, #1488
    add x1, x27, #384
    add x2, x27, #432
    bl .Lleaf_sub

    // n34 = plus(a4, a5)
    add x0, sp, #1536
    add x1, x27, #192
    add x2, x27, #240
    bl .Lleaf_plus

    // n35 = diff(a5, a4)
    add x0, sp, #1584
    add x1, x27, #240
    add x2, x27, #192
    bl .Lleaf_diff

    // n36 = diff(a4, a5)
    add x0, sp, #1632
    add x1, x27, #192
    add x2, x27, #240
    bl .Lleaf_diff

    // n37 = plus(n34, n33)
    add x0, sp, #1680
    add x1, sp, #1536
    add x2, sp, #1488
    bl .Lleaf_plus

    // n38 = half3(n37)
    add x0, sp, #1728
    add x1, sp, #1680
    bl .Lleaf_half3

    // n39 = diff(a5, n38)
    add x0, sp, #1680
    add x1, x27, #240
    add x2, sp, #1728
    bl .Lleaf_diff

    // n40 = plus(a4, n39)
    add x0, sp, #1776
    add x1, x27, #192
    add x2, sp, #1680
    bl .Lleaf_plus

    // n41 = plus(n34, n0)
    add x0, sp, #1680
    add x1, sp, #1536
    add x2, sp, #384
    bl .Lleaf_plus

    // n42 = diff(a3, a2)
    add x0, sp, #1536
    add x1, x27, #144
    add x2, x27, #96
    bl .Lleaf_diff

    // n43 = plus(n35, n42)
    add x0, sp, #1824
    add x1, sp, #1584
    add x2, sp, #1536
    bl .Lleaf_plus

    // n44 = plus(a4, a2)
    add x0, sp, #1536
    add x1, x27, #192
    add x2, x27, #96
    bl .Lleaf_plus

    // n45 = plus(n44, n44)
    add x0, sp, #1872
    add x1, sp, #1536
    add x2, sp, #1536
    bl .Lleaf_plus

    // n46 = plus(a5, a3)
    add x0, sp, #1536
    add x1, x27, #240
    add x2, x27, #144
    bl .Lleaf_plus

    // n47 = plus(n32, n19)
    add x0, sp, #1920
    add x1, sp, #1440
    add x2, sp, #1008
    bl .Lleaf_plus

    // n48 = plus(n33, n16)
    add x0, sp, #1968
    add x1, sp, #1488
    add x2, sp, #960
    bl .Lleaf_plus

    // n49 = plus(a8, a10)
    add x0, sp, #1488
    add x1, x27, #384
    add x2, x27, #480
    bl .Lleaf_plus

    // n50 = plus(n49, n49)
    add x0, sp, #2016
    add x1, sp, #1488
    add x2, sp, #1488
    bl .Lleaf_plus

    // n51 = plus(a9, a11)
    add x0, sp, #1488
    add x1, x27, #432
    add x2, x27, #528
    bl .Lleaf_plus

    // n52 = plus(n35, n32)
    add x0, sp, #2064
    add x1, sp, #1584
    add x2, sp, #1440
    bl .Lleaf_plus

    // n53 = diff(a4, a9)
    add x0, sp, #1584
    add x1, x27, #192
    add x2, x27, #432
    bl .Lleaf_diff

    // n54 = plus(a5, a8)
    add x0, sp, #2112
    add x1, x27, #240
    add x2, x27, #384
    bl .Lleaf_plus

    // n55 = plus(n36, n32)
    add x0, sp, #2160
    add x1, sp, #1632
    add x2, sp, #1440
    bl .Lleaf_plus

    // n56 = plus(a4, a9)
    add x0, sp, #1632
    add x1, x27, #192
    add x2, x27, #432
    bl .Lleaf_plus

    // n57 = diff(a5, a8)
    add x0, sp, #1440
    add x1, x27, #240
    add x2, x27, #384
    bl .Lleaf_diff

    // n58 = plus(n0, n19)
    add x0, sp, #2208
    add x1, sp, #384
    add x2, sp, #1008
    bl .Lleaf_plus

    // n59 = plus(n1, n16)
    add x0, sp, #2256
    add x1, sp, #432
    add x2, sp, #960
    bl .Lleaf_plus

    // n60 = plus(n11, n12)
    add x0, sp, #2304
    add x1, sp, #720
    add x2, sp, #864
    bl .Lleaf_plus

    // n61 = plus(a3, a11)
    add x0, sp, #2352
    add x1, x27, #144
    add x2, x27, #528
    bl .Lleaf_plus

    // n62 = plus(n13, n41)
    add x0, sp, #2400
    add x1, sp, #912
    add x2, sp, #1680
    bl .Lleaf_plus

    // n63 = plus(n15, n43)
    add x0, sp, #2448
    add x1, sp, #576
    add x2, sp, #1824
    bl .Lleaf_plus

    // n64 = plus(n18, n45)
    add x0, sp, #2496
    add x1, sp, #1056
    add x2, sp, #1872
    bl .Lleaf_plus

    // n65 = plus(n20, n46)
    add x0, sp, #2544
    add x1, sp, #1104
    add x2, sp, #1536
    bl .Lleaf_plus

    // n66 = plus(n21, n47)
    add x0, sp, #2592
    add x1, sp, #1152
    add x2, sp, #1920
    bl .Lleaf_plus

    // n67 = plus(n22, n48)
    add x0, sp, #2640
    add x1, sp, #1200
    add x2, sp, #1968
    bl .Lleaf_plus

    // n68 = plus(n24, n50)
    add x0, sp, #2688
    add x1, sp, #1248
    add x2, sp, #2016
    bl .Lleaf_plus

    // n69 = plus(n25, n51)
    add x0, sp, #2736
    add x1, sp, #528
    add x2, sp, #1488
    bl .Lleaf_plus

    // n70 = plus(n8, n38)
    add x0, sp, #2784
    add x1, sp, #768
    add x2, sp, #1728
    bl .Lleaf_plus

    // n71 = plus(n26, n52)
    add x0, sp, #2832
    add x1, sp, #1296
    add x2, sp, #2064
    bl .Lleaf_plus

    // n72 = plus(n27, n53)
    add x0, sp, #2880
    add x1, sp, #624
    add x2, sp, #1584
    bl .Lleaf_plus

    // n73 = plus(n28, n54)
    add x0, sp, #2928
    add x1, sp, #1344
    add x2, sp, #2112
    bl .Lleaf_plus

    // n74 = plus(n10, n40)
    add x0, sp, #2976
    add x1, sp, #816
    add x2, sp, #1776
    bl .Lleaf_plus

    // n75 = plus(n29, n55)
    add x0, sp, #3024
    add x1, sp, #1392
    add x2, sp, #2160
    bl .Lleaf_plus

    // n76 = plus(n30, n56)
    add x0, sp, #3072
    add x1, sp, #672
    add x2, sp, #1632
    bl .Lleaf_plus

    // n77 = plus(n31, n57)
    add x0, sp, #3120
    add x1, sp, #480
    add x2, sp, #1440
    bl .Lleaf_plus

    // n78 = rawmul(n1, n0)
    add x0, sp, #3168
    add x1, sp, #432
    add x2, sp, #384
    bl .Lleaf_rawmul

    // n79 = rawmul(a3, n11)
    add x0, sp, #384
    add x1, x27, #144
    add x2, sp, #720
    bl .Lleaf_rawmul

    // n80 = rawmul(n15, n13)
    add x0, sp, #3264
    add x1, sp, #576
    add x2, sp, #912
    bl .Lleaf_rawmul

    // n81 = rawmul(n20, n18)
    add x0, sp, #3360
    add x1, sp, #1104
    add x2, sp, #1056
    bl .Lleaf_rawmul

    // n82 = rawmul(n22, n21)
    add x0, sp, #1056
    add x1, sp, #1200
    add x2, sp, #1152
    bl .Lleaf_rawmul

    // n83 = rawmul(n25, n24)
    add x0, sp, #1152
    add x1, sp, #528
    add x2, sp, #1248
    bl .Lleaf_rawmul

    // n84 = rawmul(n26, n8)
    add x0, sp, #528
    add x1, sp, #1296
    add x2, sp, #768
    bl .Lleaf_rawmul

    // n85 = rawmul(n28, n27)
    add x0, sp, #1248
    add x1, sp, #1344
    add x2, sp, #624
    bl .Lleaf_rawmul

    // n86 = rawmul(n29, n10)
    add x0, sp, #720
    add x1, sp, #1392
    add x2, sp, #816
    bl .Lleaf_rawmul

    // n87 = rawmul(n31, n30)
    add x0, sp, #1344
    add x1, sp, #480
    add x2, sp, #672
    bl .Lleaf_rawmul

    // n88 = rawmul(n16, n19)
    add x0, sp, #624
    add x1, sp, #960
    add x2, sp, #1008
    bl .Lleaf_rawmul

    // n89 = rawmul(a11, n12)
    add x0, sp, #960
    add x1, x27, #528
    add x2, sp, #864
    bl .Lleaf_rawmul

    // n90 = rawmul(n43, n41)
    add x0, sp, #864
    add x1, sp, #1824
    add x2, sp, #1680
    bl .Lleaf_rawmul

    // n91 = rawmul(n46, n45)
    add x0, sp, #3456
    add x1, sp, #1536
    add x2, sp, #1872
    bl .Lleaf_rawmul

    // n92 = rawmul(n48, n47)
    add x0, sp, #1824
    add x1, sp, #1968
    add x2, sp, #1920
    bl .Lleaf_rawmul

    // n93 = rawmul(n51, n50)
    add x0, sp, #1920
    add x1, sp, #1488
    add x2, sp, #2016
    bl .Lleaf_rawmul

    // n94 = rawmul(n52, n38)
    add x0, sp, #1488
    add x1, sp, #2064
    add x2, sp, #1728
    bl .Lleaf_rawmul

    // n95 = rawmul(n54, n53)
    add x0, sp, #2016
    add x1, sp, #2112
    add x2, sp, #1584
    bl .Lleaf_rawmul

    // n96 = rawmul(n55, n40)
    add x0, sp, #1680
    add x1, sp, #2160
    add x2, sp, #1776
    bl .Lleaf_rawmul

    // n97 = rawmul(n57, n56)
    add x0, sp, #2112
    add x1, sp, #1440
    add x2, sp, #1632
    bl .Lleaf_rawmul

    // n98 = rawmul(n59, n58)
    add x0, sp, #1584
    add x1, sp, #2256
    add x2, sp, #2208
    bl .Lleaf_rawmul

    // n99 = rawmul(n61, n60)
    add x0, sp, #2208
    add x1, sp, #2352
    add x2, sp, #2304
    bl .Lleaf_rawmul

    // n100 = rawmul(n63, n62)
    add x0, sp, #2304
    add x1, sp, #2448
    add x2, sp, #2400
    bl .Lleaf_rawmul

    // n101 = rawmul(n65, n64)
    add x0, sp, #2400
    add x1, sp, #2544
    add x2, sp, #2496
    bl .Lleaf_rawmul

    // n102 = rawmul(n67, n66)
    add x0, sp, #2496
    add x1, sp, #2640
    add x2, sp, #2592
    bl .Lleaf_rawmul

    // n103 = rawmul(n69, n68)
    add x0, sp, #2592
    add x1, sp, #2736
    add x2, sp, #2688
    bl .Lleaf_rawmul

    // n104 = rawmul(n71, n70)
    add x0, sp, #2688
    add x1, sp, #2832
    add x2, sp, #2784
    bl .Lleaf_rawmul

    // n105 = rawmul(n73, n72)
    add x0, sp, #2784
    add x1, sp, #2928
    add x2, sp, #2880
    bl .Lleaf_rawmul

    // n106 = rawmul(n75, n74)
    add x0, sp, #2880
    add x1, sp, #3024
    add x2, sp, #2976
    bl .Lleaf_rawmul

    // n107 = rawmul(n77, n76)
    add x0, sp, #2976
    add x1, sp, #3120
    add x2, sp, #3072
    bl .Lleaf_rawmul

    // n108 = wadd(n78, n88)
    add x0, sp, #3072
    add x1, sp, #3168
    add x2, sp, #624
    bl .Lleaf_wadd

    // n109 = wadd(n79, n89)
    add x0, sp, #3168
    add x1, sp, #384
    add x2, sp, #960
    bl .Lleaf_wadd

    // n110 = wsub(n108, n89)
    add x0, sp, #432
    add x1, sp, #3072
    add x2, sp, #960
    bl .Lleaf_wsub

    // n111 = wadd(n109, n88)
    add x0, sp, #960
    add x1, sp, #3168
    add x2, sp, #624
    bl .Lleaf_wadd

    // n112 = wsub(n98, n108)
    add x0, sp, #624
    add x1, sp, #1584
    add x2, sp, #3072
    bl .Lleaf_wsub

    // n113 = wsub(n99, n109)
    add x0, sp, #3072
    add x1, sp, #2208
    add x2, sp, #3168
    bl .Lleaf_wsub

    // n114 = wadd(n80, n90)
    add x0, sp, #3168
    add x1, sp, #3264
    add x2, sp, #864
    bl .Lleaf_wadd

    // n115 = wadd(n81, n91)
    add x0, sp, #3264
    add x1, sp, #3360
    add x2, sp, #3456
    bl .Lleaf_wadd

    // n116 = wadd(n114, n91)
    add x0, sp, #3360
    add x1, sp, #3168
    add x2, sp, #3456
    bl .Lleaf_wadd

    // n120 = wadd(n82, n92)
    add x0, sp, #3456
    add x1, sp, #1056
    add x2, sp, #1824
    bl .Lleaf_wadd

    // n121 = wadd(n83, n93)
    add x0, sp, #2208
    add x1, sp, #1152
    add x2, sp, #1920
    bl .Lleaf_wadd

    // n126 = wadd(n84, n94)
    add x0, sp, #1584
    add x1, sp, #528
    add x2, sp, #1488
    bl .Lleaf_wadd

    // n127 = wadd(n85, n95)
    add x0, sp, #1152
    add x1, sp, #1248
    add x2, sp, #2016
    bl .Lleaf_wadd

    // n128 = wadd(n126, n95)
    add x0, sp, #1248
    add x1, sp, #1584
    add x2, sp, #2016
    bl .Lleaf_wadd

    // n129 = wsub(n127, n94)
    add x0, sp, #2016
    add x1, sp, #1152
    add x2, sp, #1488
    bl .Lleaf_wsub

    // n130 = wsub(n104, n126)
    add x0, sp, #1488
    add x1, sp, #2688
    add x2, sp, #1584
    bl .Lleaf_wsub

    // n131 = wsub(n105, n127)
    add x0, sp, #2688
    add x1, sp, #2784
    add x2, sp, #1152
    bl .Lleaf_wsub

    // n132 = wadd(n86, n96)
    add x0, sp, #2784
    add x1, sp, #720
    add x2, sp, #1680
    bl .Lleaf_wadd

    // n133 = wadd(n87, n97)
    add x0, sp, #1584
    add x1, sp, #1344
    add x2, sp, #2112
    bl .Lleaf_wadd

    // n134 = wsub(n132, n97)
    add x0, sp, #1392
    add x1, sp, #2784
    add x2, sp, #2112
    bl .Lleaf_wsub

    // n135 = wadd(n133, n96)
    add x0, sp, #2112
    add x1, sp, #1584
    add x2, sp, #1680
    bl .Lleaf_wadd

    // n136 = wsub(n106, n132)
    add x0, sp, #1728
    add x1, sp, #2880
    add x2, sp, #2784
    bl .Lleaf_wsub

    // n137 = wsub(n107, n133)
    add x0, sp, #2880
    add x1, sp, #2976
    add x2, sp, #1584
    bl .Lleaf_wsub

    // n138 = wsub(n134, n128)
    add x0, sp, #2976
    add x1, sp, #1392
    add x2, sp, #1248
    bl .Lleaf_wsub

    // n139 = wadd(n135, n129)
    add x0, sp, #2784
    add x1, sp, #2112
    add x2, sp, #2016
    bl .Lleaf_wadd

    // n140 = wsub(n136, n130)
    add x0, sp, #1632
    add x1, sp, #1728
    add x2, sp, #1488
    bl .Lleaf_wsub

    // n141 = wadd(n137, n131)
    add x0, sp, #1152
    add x1, sp, #2880
    add x2, sp, #2688
    bl .Lleaf_wadd

    // n147 = wadd(n110, n111)
    add x0, sp, #1056
    add x1, sp, #432
    add x2, sp, #960
    bl .Lleaf_wadd

    // n148 = wsub(n113, n112)
    add x0, sp, #768
    add x1, sp, #3072
    add x2, sp, #624
    bl .Lleaf_wsub

    // n149 = wadd(n112, n113)
    add x0, sp, #528
    add x1, sp, #624
    add x2, sp, #3072
    bl .Lleaf_wadd

    // n169 = wcssa(n103, n121, n113, n141)
    add x0, sp, #3552
    add x1, sp, #2592
    add x2, sp, #2208
    add x26, sp, #3072
    add x25, sp, #1152
    bl .Lleaf_wcssa

    // n170 = wl4x2sss(n111, n110, n116, n138)
    add x0, sp, #3072
    add x1, sp, #960
    add x2, sp, #432
    add x26, sp, #3360
    add x25, sp, #2976
    adrp x28, .Lwrad4
    add x28, x28, :lo12:.Lwrad4
    bl .Lleaf_wl4x2sss

    // n171 = redc(n170)
    add x0, x29, #0
    add x1, sp, #3072
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n172 = wl3x2sss(n115, n90, n147, n139)
    add x0, sp, #3360
    add x1, sp, #3264
    add x2, sp, #864
    add x26, sp, #1056
    add x25, sp, #2784
    adrp x28, .Lwrad3
    add x28, x28, :lo12:.Lwrad3
    bl .Lleaf_wl3x2sss

    // n173 = redc(n172)
    add x0, x29, #48
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n174 = wl3x2ssa(n120, n93, n110, n138)
    add x0, sp, #3360
    add x1, sp, #3456
    add x2, sp, #1920
    add x26, sp, #432
    add x25, sp, #2976
    adrp x28, .Lwrad3
    add x28, x28, :lo12:.Lwrad3
    bl .Lleaf_wl3x2ssa

    // n175 = redc(n174)
    add x0, x29, #96
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n176 = wl1x2asa(n121, n92, n111, n139)
    add x0, sp, #3360
    add x1, sp, #2208
    add x2, sp, #1824
    add x26, sp, #960
    add x25, sp, #2784
    bl .Lleaf_wl1x2asa

    // n177 = redc(n176)
    add x0, x29, #144
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n178 = wl2x2as(n110, n131, n137)
    add x0, sp, #3360
    add x1, sp, #432
    add x2, sp, #2688
    add x26, sp, #2880
    adrp x25, .Lwrad2
    add x25, x25, :lo12:.Lwrad2
    bl .Lleaf_wl2x2as

    // n179 = redc(n178)
    add x0, x29, #192
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n180 = wl1x2aa(n111, n136, n130)
    add x0, sp, #3360
    add x1, sp, #960
    add x2, sp, #1728
    add x26, sp, #1488
    bl .Lleaf_wl1x2aa

    // n181 = redc(n180)
    add x0, x29, #240
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n182 = wl3x2ss(n129, n135, n148)
    add x0, sp, #3360
    add x1, sp, #2016
    add x2, sp, #2112
    add x26, sp, #768
    adrp x25, .Lwrad3
    add x25, x25, :lo12:.Lwrad3
    bl .Lleaf_wl3x2ss

    // n183 = redc(n182)
    add x0, x29, #288
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n184 = wl1x2aa(n149, n134, n128)
    add x0, sp, #3360
    add x1, sp, #528
    add x2, sp, #1392
    add x26, sp, #1248
    bl .Lleaf_wl1x2aa

    // n185 = redc(n184)
    add x0, x29, #336
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n186 = wl5x2sas(n148, n100, n114, n140)
    add x0, sp, #3360
    add x1, sp, #768
    add x2, sp, #2304
    add x26, sp, #3168
    add x25, sp, #1632
    adrp x28, .Lwrad5
    add x28, x28, :lo12:.Lwrad5
    bl .Lleaf_wl5x2sas

    // n187 = redc(n186)
    add x0, x29, #384
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n188 = wl2x2sss(n101, n115, n149, n141)
    add x0, sp, #3360
    add x1, sp, #2400
    add x2, sp, #3264
    add x26, sp, #528
    add x25, sp, #1152
    adrp x28, .Lwrad2
    add x28, x28, :lo12:.Lwrad2
    bl .Lleaf_wl2x2sss

    // n189 = redc(n188)
    add x0, x29, #432
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n190 = wl2x2ssa(n102, n120, n112, n140)
    add x0, sp, #3360
    add x1, sp, #2496
    add x2, sp, #3456
    add x26, sp, #624
    add x25, sp, #1632
    adrp x28, .Lwrad2
    add x28, x28, :lo12:.Lwrad2
    bl .Lleaf_wl2x2ssa

    // n191 = redc(n190)
    add x0, x29, #480
    add x1, sp, #3360
    adrp x2, .Lbls_neonred
    add x2, x2, :lo12:.Lbls_neonred
    bl .Lleaf_redc

    // n192 = redc(n169)
    add x0, x29, #528
    add x1, sp, #3552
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
    add sp, sp, #3648
    ret

.p2align 4
.Lleaf_plus:
slothy_zone0_begin:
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
slothy_zone0_end:
    ret

.p2align 4
.Lleaf_diff:
slothy_zone1_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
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
.Lleaf_half3:
slothy_zone3_begin:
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
    extr x<sum_0>, x<lin_a_1>, x<lin_a_0>, #1
    extr x<sum_1>, x<lin_a_2>, x<lin_a_1>, #1
    extr x<sum_2>, x<lin_a_3>, x<lin_a_2>, #1
    extr x<sum_3>, x<lin_a_4>, x<lin_a_3>, #1
    extr x<sum_4>, x<lin_a_5>, x<lin_a_4>, #1
    lsr x<sum_5>, x<lin_a_5>, #1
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
slothy_zone3_end:
    ret

.p2align 4
.Lleaf_ncaa:
slothy_zone4_begin:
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
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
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
    adc x<rolling_5>, x<rolling_5>, x<rhs_5>
    stp x<rolling_4>, x<rolling_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone4_end:
    ret

.p2align 4
.Lleaf_rawmul:
slothy_zone5_begin:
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
slothy_zone5_end:
    ret

.p2align 4
.Lleaf_wadd:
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
.Lleaf_wsub:
slothy_zone7_begin:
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
slothy_zone7_end:
    ret

.p2align 4
.Lleaf_wcssa:
slothy_zone8_begin:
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
slothy_zone8_end:
    ret

.p2align 4
.Lleaf_wl4x2sss:
slothy_zone9_begin:
    // Lift the high six words by 4p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone9_end:
    ret

.p2align 4
.Lleaf_redc:
slothy_zone10_begin:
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
    ldp q<nrk50>, q<nrk51>, [x2, #784] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x2, #816] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk44>, q<nrk45>, [x2, #688] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x2, #720] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x2, #736] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x2, #768] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs0>, w<nrxs1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<nrk16>, q<nrk17>, [x2, #240] // @slothy:reads=[neonconstants]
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
    ldp q<nrk18>, q<nrk19>, [x2, #272] // @slothy:reads=[neonconstants]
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
    ldp q<nrk20>, q<nrk21>, [x2, #304] // @slothy:reads=[neonconstants]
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
    ldp q<nrk22>, q<nrk23>, [x2, #336] // @slothy:reads=[neonconstants]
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
    ldp q<nrk24>, q<nrk25>, [x2, #368] // @slothy:reads=[neonconstants]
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
    ldp q<nrk26>, q<nrk27>, [x2, #400] // @slothy:reads=[neonconstants]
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
    ldp q<nrk28>, q<nrk29>, [x2, #432] // @slothy:reads=[neonconstants]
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
    ldp q<nrk30>, q<nrk31>, [x2, #464] // @slothy:reads=[neonconstants]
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
    ldp q<nrk32>, q<nrk33>, [x2, #496] // @slothy:reads=[neonconstants]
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
    ldp q<nrk34>, q<nrk35>, [x2, #528] // @slothy:reads=[neonconstants]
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
    ldp q<nrk36>, q<nrk37>, [x2, #560] // @slothy:reads=[neonconstants]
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
    ldp q<nrk38>, q<nrk39>, [x2, #592] // @slothy:reads=[neonconstants]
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
    ldr x<rtinverse>, [x2, #224] // @slothy:reads=[neonconstants]
    umov x<rthigh>, v<nro2a0>.d[1]
    umov w<rth>, v<napprox5>.s[2]
    // q=floor(u*floor(2^444/p)/2^92) underestimates M/p by <2.
    add x<rtu>, x<rthigh>, x<rth>, lsl #16
    umulh x<rqfull>, x<rtu>, x<rtinverse>
    ubfx x<rqword>, x<rqfull>, #28, #30
    lsr x<rqhigh>, x<rqfull>, #58
    add x<rqjoined>, x<rqword>, x<rqhigh>, lsl #32
    dup v<rqpair>.2d, x<rqjoined>
    // Project at most 24 product and matrix terms per column.
    // Each projected column is below 0.688*W before q0 and q1.
    // The two late terms add less than W/4 + 32*S.
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    umov x<radja>, v<nh3>.d[0]
    umov x<radjb>, v<nh3>.d[1]
    extr x<radj2>, x<radjb>, x<radja>, #32
    add x<nrsc0>, x<nrsc0>, x<radja>, lsl #63
    add x<nrsc1>, x<nrsc1>, x<radja>, lsl #31
    add x<nrsc2>, x<nrsc2>, x<radj2>, lsl #31
    add x<nrsc3>, x<nrsc3>, x<radjb>, lsl #31
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
    // The two corrections use C = R-p and (C << 30) mod R.
    ldp w<bl0>, w<bl2>, [x2, #192] // @slothy:reads=[neonconstants]
    ldp w<bl1>, w<bl3>, [x2, #200] // @slothy:reads=[neonconstants]
    ldp w<bh0>, w<bh2>, [x2, #208] // @slothy:reads=[neonconstants]
    ldp w<bh1>, w<bh3>, [x2, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<bl0>, x<nrsc0>
    umaddl x<nrsc0>, w<rqhigh>, w<bh0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<bl1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<bh1>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<bl2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<bh2>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<bl3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<bh3>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x2, #624] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x2, #656] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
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
slothy_zone10_end:
    ret

.p2align 4
.Lleaf_wl3x2sss:
slothy_zone11_begin:
    // Lift the high six words by 3p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone11_end:
    ret

.p2align 4
.Lleaf_wl3x2ssa:
slothy_zone12_begin:
    // Lift the high six words by 3p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone12_end:
    ret

.p2align 4
.Lleaf_wl1x2asa:
slothy_zone13_begin:
    // Lift the high six words by 1p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    adds x<running_6>, x<running_6>, x19
    adcs x<running_7>, x<running_7>, x20
    adcs x<running_8>, x<running_8>, x21
    adcs x<running_9>, x<running_9>, x22
    adcs x<running_10>, x<running_10>, x23
    adc x<running_11>, x<running_11>, x24
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone13_end:
    ret

.p2align 4
.Lleaf_wl2x2as:
slothy_zone14_begin:
    // Lift the high six words by 2p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone14_end:
    ret

.p2align 4
.Lleaf_wl1x2aa:
slothy_zone15_begin:
    // Lift the high six words by 1p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    adds x<running_6>, x<running_6>, x19
    adcs x<running_7>, x<running_7>, x20
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<running_8>, x<running_8>, x21
    adcs x<running_9>, x<running_9>, x22
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<running_10>, x<running_10>, x23
    adc x<running_11>, x<running_11>, x24
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone15_end:
    ret

.p2align 4
.Lleaf_wl3x2ss:
slothy_zone16_begin:
    // Lift the high six words by 3p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone16_end:
    ret

.p2align 4
.Lleaf_wl5x2sas:
slothy_zone17_begin:
    // Lift the high six words by 5p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone17_end:
    ret

.p2align 4
.Lleaf_wl2x2sss:
slothy_zone18_begin:
    // Lift the high six words by 2p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone18_end:
    ret

.p2align 4
.Lleaf_wl2x2ssa:
slothy_zone19_begin:
    // Lift the high six words by 2p before the last store. Arithmetic here is modulo R^2.
    ldp x<running_0>, x<running_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<feed_0>, x<feed_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<running_2>, x<running_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<running_4>, x<running_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<running_6>, x<running_7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x2, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<running_8>, x<running_9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<running_10>, x<running_11>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x26, #0] // @slothy:reads=[field_buffers]
    subs x<running_0>, x<running_0>, x<feed_0>
    sbcs x<running_1>, x<running_1>, x<feed_1>
    ldp x<feed_2>, x<feed_3>, [x26, #16] // @slothy:reads=[field_buffers]
    sbcs x<running_2>, x<running_2>, x<feed_2>
    sbcs x<running_3>, x<running_3>, x<feed_3>
    ldp x<feed_4>, x<feed_5>, [x26, #32] // @slothy:reads=[field_buffers]
    sbcs x<running_4>, x<running_4>, x<feed_4>
    sbcs x<running_5>, x<running_5>, x<feed_5>
    ldp x<feed_6>, x<feed_7>, [x26, #48] // @slothy:reads=[field_buffers]
    sbcs x<running_6>, x<running_6>, x<feed_6>
    sbcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x26, #64] // @slothy:reads=[field_buffers]
    sbcs x<running_8>, x<running_8>, x<feed_8>
    sbcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x26, #80] // @slothy:reads=[field_buffers]
    sbcs x<running_10>, x<running_10>, x<feed_10>
    sbc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_6>, x<feed_7>, [x28, #0] // @slothy:reads=[field_buffers]
    adds x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    ldp x<feed_8>, x<feed_9>, [x28, #16] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    ldp x<feed_10>, x<feed_11>, [x28, #32] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    ldp x<feed_0>, x<feed_1>, [x25, #0] // @slothy:reads=[field_buffers]
    adds x<running_0>, x<running_0>, x<feed_0>
    adcs x<running_1>, x<running_1>, x<feed_1>
    stp x<running_0>, x<running_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<feed_2>, x<feed_3>, [x25, #16] // @slothy:reads=[field_buffers]
    adcs x<running_2>, x<running_2>, x<feed_2>
    adcs x<running_3>, x<running_3>, x<feed_3>
    stp x<running_2>, x<running_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<feed_4>, x<feed_5>, [x25, #32] // @slothy:reads=[field_buffers]
    adcs x<running_4>, x<running_4>, x<feed_4>
    adcs x<running_5>, x<running_5>, x<feed_5>
    stp x<running_4>, x<running_5>, [x0, #32] // @slothy:writes=[field_buffers]
    ldp x<feed_6>, x<feed_7>, [x25, #48] // @slothy:reads=[field_buffers]
    adcs x<running_6>, x<running_6>, x<feed_6>
    adcs x<running_7>, x<running_7>, x<feed_7>
    stp x<running_6>, x<running_7>, [x0, #48] // @slothy:writes=[field_buffers]
    ldp x<feed_8>, x<feed_9>, [x25, #64] // @slothy:reads=[field_buffers]
    adcs x<running_8>, x<running_8>, x<feed_8>
    adcs x<running_9>, x<running_9>, x<feed_9>
    stp x<running_8>, x<running_9>, [x0, #64] // @slothy:writes=[field_buffers]
    ldp x<feed_10>, x<feed_11>, [x25, #80] // @slothy:reads=[field_buffers]
    adcs x<running_10>, x<running_10>, x<feed_10>
    adc x<running_11>, x<running_11>, x<feed_11>
    stp x<running_10>, x<running_11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone19_end:
    ret
.size febls12_m0xd201000000010000_fp12_montsqr, . - febls12_m0xd201000000010000_fp12_montsqr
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
.Lbls_neonred_12:
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_13:
    .word 1073741824, 293617664, 5461, 1403715584
.Lbls_neonred_14:
    .quad 0x9d835d2f3cc9e45c, 0
.Lbls_neonred_15:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_16:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_17:
    .word 1626611646, 711292884, 3564470479, 3806521331
.Lbls_neonred_18:
    .word 2959536173, 1803199004, 128461993, 434007588
.Lbls_neonred_19:
    .word 3888191177, 2979350828, 364675613, 2536452168
.Lbls_neonred_20:
    .word 4710497, 2847647938, 3582249682, 178430044
.Lbls_neonred_21:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_22:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_23:
    .word 3670093309, 3249514531, 338106177, 507877737
.Lbls_neonred_24:
    .word 1088348994, 3057323664, 3191950707, 44181570
.Lbls_neonred_25:
    .word 2437988112, 3364758473, 3412587355, 2268733748
.Lbls_neonred_26:
    .word 1516235778, 96075999, 3933042828, 243188469
.Lbls_neonred_27:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_28:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_29:
    .word 2834345295, 1144083457, 785673653, 3876869947
.Lbls_neonred_30:
    .word 373952312, 1070205046, 2305243139, 342353431
.Lbls_neonred_31:
    .word 1009626489, 3510782361, 78874170, 222395008
.Lbls_neonred_32:
    .word 803418254, 3641149143, 2870821871, 68879755
.Lbls_neonred_33:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_34:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_35:
    .word 2635067056, 591084387, 1646495204, 1605816722
.Lbls_neonred_36:
    .word 572135259, 503364750, 754961679, 235101083
.Lbls_neonred_37:
    .word 1228642862, 3817887137, 1415800016, 2483951512
.Lbls_neonred_38:
    .word 1792404433, 3049129051, 3939308180, 436257766
.Lbls_neonred_39:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_40:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_41:
    .word 4166320128, 640928599, 3260269174, 3273571152
.Lbls_neonred_42:
    .word 652356894, 1832457746, 1865225418, 1906312793
.Lbls_neonred_43:
    .word 978595896, 3752148468, 2555261400, 2691826303
.Lbls_neonred_44:
    .word 147077881, 2480838425, 2369594684, 2996959521
.Lbls_neonred_45:
    .word 3535726102, 2792021443, 1428803662, 1482547599
.Lbls_neonred_46:
    .word 3001507860, 2820002868, 716253784, 4053262871
.Lbls_neonred_47:
    .word 2821427674, 778947348, 1148504257, 3886450462
.Lbls_neonred_48:
    .word 1235086396, 1415725060, 3810762961, 2489281549
.Lbls_neonred_49:
    .word 4110463036, 3402958829, 3735645160, 369760532
.Lbls_neonred_50:
    .word 371743296, 2310007486, 1065420214, 335678978
.Lbls_neonred_51:
    .word 1780659759, 3928802731, 3038699225, 437130756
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
.p2align 4
.Lwrad4:
.quad 0xe7fbfffffffeaaac
.quad 0x7aaffffac54ffffe
.quad 0x9cc34a83dac3d890
.quad 0x91dd2e13ce144afd
.quad 0x2c6e9ed90d2eb35d
.quad 0x680447a8e5ff9a69
.p2align 4
.Lwrad5:
.quad 0xa1fafffffffe5557
.quad 0x995bfff976a3fffe
.quad 0x03f41d24d174ceb4
.quad 0xf6547998c1995dbd
.quad 0x778a468f507a6034
.quad 0x820559931f7f8103
.section .note.GNU-stack,"",%progbits
