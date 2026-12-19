// @id: mull_512bits__19
// @tags: radix64, scalar, split-carry, streamed-inputs
// @parent:
// @note: Accumulate each row in two independent flag chains. High-first mask 0x00.

// Input buffers x1 and x2 hold eight limbs. Output x0 holds sixteen limbs.
// Buffers are disjoint, little-endian, 8-byte aligned. Only ABI saves use stack.
// For B=2^64, the row-i prefix product is below B^(i+9). Both carry chains
// add nonnegative terms, so the top limb and either partial sum fit exactly.
// Limbs 0..i are final once the low terms and earlier high terms are present.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp x19, x20, [sp, #-16]!
slothy_zone0_begin:
// CFGpreprocessor v1 input=5c0fd16eff602a1b13df1963cdc4a6c96226df80f26a2b1eda37be2d5bdf3325 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    // Exchange L[j] and H[j-1] between the chains under bit j of 0xaa.
    // Their column weights coincide. The top carries are still bounded by the prefix.
    // Seed the rolling sum from the first scalar row.
    ldr x<row0>, [x1, #0]
    ldp x<col2>, x<col3>, [x2, #16]
    ldp x<col0>, x<col1>, [x2, #0]
    ldp x<col4>, x<col5>, [x2, #32]
    ldp x<col6>, x<col7>, [x2, #48]
    mul x<part_dag8>, x<row0>, x<col2>
    umulh x<sum1_dag3>, x<row0>, x<col0>
    mul x<part_dag4>, x<row0>, x<col1>
    umulh x<sum2_dag6>, x<row0>, x<col1>
    adds x<sum1_dag5>, x<sum1_dag3>, x<part_dag4>
    adcs x<sum2_dag9>, x<sum2_dag6>, x<part_dag8>
    mul x<part_dag11>, x<row0>, x<col3>
    mul x<part_dag15>, x<row0>, x<col4>
    umulh x<sum4_dag13>, x<row0>, x<col3>
    umulh x<sum3_dag10>, x<row0>, x<col2>
    adcs x<sum3_dag12>, x<sum3_dag10>, x<part_dag11>
    adcs x<sum4_dag16>, x<sum4_dag13>, x<part_dag15>
    umulh x<sum5_dag17>, x<row0>, x<col4>
    mul x<sum0>, x<row0>, x<col0>
    umulh x<sum6_dag20>, x<row0>, x<col5>
    mul x<part_dag18>, x<row0>, x<col5>
    mul x<part_dag22>, x<row0>, x<col6>
    adcs x<sum5_dag19>, x<sum5_dag17>, x<part_dag18>
    mul x<part_dag25>, x<row0>, x<col7>
    adcs x<sum6_dag23>, x<sum6_dag20>, x<part_dag22>
    str x<sum0>, [x0, #0]
    umulh x<sum7_dag24>, x<row0>, x<col6>
    // Row 1 adds the low halves first.
    ldr x<row1>, [x1, #8]
    umulh x<sum8_dag27>, x<row0>, x<col7>
    adcs x<sum7_dag26>, x<sum7_dag24>, x<part_dag25>
    adc x<sum8_dag28>, x<sum8_dag27>, xzr
    mul x<part_dag31>, x<row1>, x<col0>
    adds x<sum1>, x<sum1_dag5>, x<part_dag31>
    umulh x<part_dag33>, x<row1>, x<col0>
    adcs x<sum2_dag34>, x<sum2_dag9>, x<part_dag33>
    mul x<part_dag35>, x<row1>, x<col2>
    adcs x<sum3_dag36>, x<sum3_dag12>, x<part_dag35>
    umulh x<part_dag37>, x<row1>, x<col2>
    adcs x<sum4_dag38>, x<sum4_dag16>, x<part_dag37>
    mul x<part_dag39>, x<row1>, x<col4>
    str x<sum1>, [x0, #8]
    adcs x<sum5_dag40>, x<sum5_dag19>, x<part_dag39>
    umulh x<part_dag41>, x<row1>, x<col4>
    adcs x<sum6_dag42>, x<sum6_dag23>, x<part_dag41>
    mul x<part_dag43>, x<row1>, x<col6>
    adcs x<sum7_dag44>, x<sum7_dag26>, x<part_dag43>
    umulh x<part_dag45>, x<row1>, x<col6>
    adcs x<sum8_dag46>, x<sum8_dag28>, x<part_dag45>
    umulh x<sum9_dag47>, x<row1>, x<col7>
    adc x<sum9_dag48>, x<sum9_dag47>, xzr
    mul x<part_dag50>, x<row1>, x<col1>
    adds x<sum2_dag51>, x<sum2_dag34>, x<part_dag50>
    umulh x<part_dag52>, x<row1>, x<col1>
    adcs x<sum3_dag53>, x<sum3_dag36>, x<part_dag52>
    mul x<part_dag54>, x<row1>, x<col3>
    adcs x<sum4_dag55>, x<sum4_dag38>, x<part_dag54>
    umulh x<part_dag56>, x<row1>, x<col3>
    adcs x<sum5_dag57>, x<sum5_dag40>, x<part_dag56>
    mul x<part_dag58>, x<row1>, x<col5>
    adcs x<sum6_dag59>, x<sum6_dag42>, x<part_dag58>
    umulh x<part_dag60>, x<row1>, x<col5>
    adcs x<sum7_dag61>, x<sum7_dag44>, x<part_dag60>
    mul x<part_dag62>, x<row1>, x<col7>
    adcs x<sum8_dag63>, x<sum8_dag46>, x<part_dag62>
    adc x<sum9_dag64>, x<sum9_dag48>, xzr
    // Row 2 adds the low halves first.
    ldr x<row2>, [x1, #16]
    mul x<part_dag66>, x<row2>, x<col0>
    adds x<sum2>, x<sum2_dag51>, x<part_dag66>
    umulh x<part_dag68>, x<row2>, x<col0>
    adcs x<sum3_dag69>, x<sum3_dag53>, x<part_dag68>
    mul x<part_dag70>, x<row2>, x<col2>
    adcs x<sum4_dag71>, x<sum4_dag55>, x<part_dag70>
    umulh x<part_dag72>, x<row2>, x<col2>
    adcs x<sum5_dag73>, x<sum5_dag57>, x<part_dag72>
    mul x<part_dag74>, x<row2>, x<col4>
    adcs x<sum6_dag75>, x<sum6_dag59>, x<part_dag74>
    umulh x<part_dag76>, x<row2>, x<col4>
    adcs x<sum7_dag77>, x<sum7_dag61>, x<part_dag76>
    mul x<part_dag78>, x<row2>, x<col6>
    adcs x<sum8_dag79>, x<sum8_dag63>, x<part_dag78>
    umulh x<part_dag80>, x<row2>, x<col6>
    adcs x<sum9_dag81>, x<sum9_dag64>, x<part_dag80>
    umulh x<sum10_dag82>, x<row2>, x<col7>
    adc x<sum10_dag83>, x<sum10_dag82>, xzr
    str x<sum2>, [x0, #16]
    mul x<part_dag85>, x<row2>, x<col1>
    adds x<sum3_dag86>, x<sum3_dag69>, x<part_dag85>
    umulh x<part_dag87>, x<row2>, x<col1>
    adcs x<sum4_dag88>, x<sum4_dag71>, x<part_dag87>
    mul x<part_dag89>, x<row2>, x<col3>
    adcs x<sum5_dag90>, x<sum5_dag73>, x<part_dag89>
    umulh x<part_dag91>, x<row2>, x<col3>
    adcs x<sum6_dag92>, x<sum6_dag75>, x<part_dag91>
    mul x<part_dag93>, x<row2>, x<col5>
    adcs x<sum7_dag94>, x<sum7_dag77>, x<part_dag93>
    umulh x<part_dag95>, x<row2>, x<col5>
    adcs x<sum8_dag96>, x<sum8_dag79>, x<part_dag95>
    mul x<part_dag97>, x<row2>, x<col7>
    adcs x<sum9_dag98>, x<sum9_dag81>, x<part_dag97>
    // Row 3 adds the low halves first.
    ldr x<row3>, [x1, #24]
    adc x<sum10_dag99>, x<sum10_dag83>, xzr
    mul x<part_dag101>, x<row3>, x<col0>
    adds x<sum3>, x<sum3_dag86>, x<part_dag101>
    umulh x<part_dag103>, x<row3>, x<col0>
    adcs x<sum4_dag104>, x<sum4_dag88>, x<part_dag103>
    mul x<part_dag105>, x<row3>, x<col2>
    str x<sum3>, [x0, #24]
    adcs x<sum5_dag106>, x<sum5_dag90>, x<part_dag105>
    umulh x<part_dag107>, x<row3>, x<col2>
    umulh x<part_dag111>, x<row3>, x<col4>
    adcs x<sum6_dag108>, x<sum6_dag92>, x<part_dag107>
    mul x<part_dag109>, x<row3>, x<col4>
    adcs x<sum7_dag110>, x<sum7_dag94>, x<part_dag109>
    adcs x<sum8_dag112>, x<sum8_dag96>, x<part_dag111>
    mul x<part_dag113>, x<row3>, x<col6>
    adcs x<sum9_dag114>, x<sum9_dag98>, x<part_dag113>
    umulh x<part_dag115>, x<row3>, x<col6>
    mul x<part_dag120>, x<row3>, x<col1>
    adcs x<sum10_dag116>, x<sum10_dag99>, x<part_dag115>
    umulh x<sum11_dag117>, x<row3>, x<col7>
    adc x<sum11_dag118>, x<sum11_dag117>, xzr
    adds x<sum4_dag121>, x<sum4_dag104>, x<part_dag120>
    umulh x<part_dag122>, x<row3>, x<col1>
    adcs x<sum5_dag123>, x<sum5_dag106>, x<part_dag122>
    mul x<part_dag124>, x<row3>, x<col3>
    adcs x<sum6_dag125>, x<sum6_dag108>, x<part_dag124>
    umulh x<part_dag126>, x<row3>, x<col3>
    adcs x<sum7_dag127>, x<sum7_dag110>, x<part_dag126>
    mul x<part_dag128>, x<row3>, x<col5>
    adcs x<sum8_dag129>, x<sum8_dag112>, x<part_dag128>
    umulh x<part_dag130>, x<row3>, x<col5>
    mul x<part_dag132>, x<row3>, x<col7>
    adcs x<sum9_dag131>, x<sum9_dag114>, x<part_dag130>
    adcs x<sum10_dag133>, x<sum10_dag116>, x<part_dag132>
    adc x<sum11_dag134>, x<sum11_dag118>, xzr
    // Row 4 adds the low halves first.
    ldr x<row4>, [x1, #32]
    mul x<part_dag136>, x<row4>, x<col0>
    adds x<sum4>, x<sum4_dag121>, x<part_dag136>
    umulh x<part_dag138>, x<row4>, x<col0>
    adcs x<sum5_dag139>, x<sum5_dag123>, x<part_dag138>
    mul x<part_dag140>, x<row4>, x<col2>
    adcs x<sum6_dag141>, x<sum6_dag125>, x<part_dag140>
    umulh x<part_dag142>, x<row4>, x<col2>
    adcs x<sum7_dag143>, x<sum7_dag127>, x<part_dag142>
    mul x<part_dag144>, x<row4>, x<col4>
    adcs x<sum8_dag145>, x<sum8_dag129>, x<part_dag144>
    umulh x<part_dag146>, x<row4>, x<col4>
    adcs x<sum9_dag147>, x<sum9_dag131>, x<part_dag146>
    mul x<part_dag148>, x<row4>, x<col6>
    adcs x<sum10_dag149>, x<sum10_dag133>, x<part_dag148>
    umulh x<part_dag150>, x<row4>, x<col6>
    adcs x<sum11_dag151>, x<sum11_dag134>, x<part_dag150>
    umulh x<sum12_dag152>, x<row4>, x<col7>
    adc x<sum12_dag153>, x<sum12_dag152>, xzr
    str x<sum4>, [x0, #32]
    mul x<part_dag155>, x<row4>, x<col1>
    adds x<sum5_dag156>, x<sum5_dag139>, x<part_dag155>
    umulh x<part_dag157>, x<row4>, x<col1>
    adcs x<sum6_dag158>, x<sum6_dag141>, x<part_dag157>
    mul x<part_dag159>, x<row4>, x<col3>
    adcs x<sum7_dag160>, x<sum7_dag143>, x<part_dag159>
    umulh x<part_dag161>, x<row4>, x<col3>
    adcs x<sum8_dag162>, x<sum8_dag145>, x<part_dag161>
    mul x<part_dag163>, x<row4>, x<col5>
    adcs x<sum9_dag164>, x<sum9_dag147>, x<part_dag163>
    mul x<part_dag167>, x<row4>, x<col7>
    umulh x<part_dag165>, x<row4>, x<col5>
    adcs x<sum10_dag166>, x<sum10_dag149>, x<part_dag165>
    adcs x<sum11_dag168>, x<sum11_dag151>, x<part_dag167>
    // Row 5 adds the low halves first.
    ldr x<row5>, [x1, #40]
    mul x<part_dag171>, x<row5>, x<col0>
    adc x<sum12_dag169>, x<sum12_dag153>, xzr
    adds x<sum5>, x<sum5_dag156>, x<part_dag171>
    umulh x<part_dag173>, x<row5>, x<col0>
    adcs x<sum6_dag174>, x<sum6_dag158>, x<part_dag173>
    mul x<part_dag175>, x<row5>, x<col2>
    adcs x<sum7_dag176>, x<sum7_dag160>, x<part_dag175>
    umulh x<part_dag177>, x<row5>, x<col2>
    adcs x<sum8_dag178>, x<sum8_dag162>, x<part_dag177>
    mul x<part_dag179>, x<row5>, x<col4>
    adcs x<sum9_dag180>, x<sum9_dag164>, x<part_dag179>
    umulh x<part_dag181>, x<row5>, x<col4>
    adcs x<sum10_dag182>, x<sum10_dag166>, x<part_dag181>
    mul x<part_dag183>, x<row5>, x<col6>
    adcs x<sum11_dag184>, x<sum11_dag168>, x<part_dag183>
    umulh x<part_dag185>, x<row5>, x<col6>
    adcs x<sum12_dag186>, x<sum12_dag169>, x<part_dag185>
    umulh x<sum13_dag187>, x<row5>, x<col7>
    adc x<sum13_dag188>, x<sum13_dag187>, xzr
    str x<sum5>, [x0, #40]
    mul x<part_dag190>, x<row5>, x<col1>
    adds x<sum6_dag191>, x<sum6_dag174>, x<part_dag190>
    umulh x<part_dag192>, x<row5>, x<col1>
    adcs x<sum7_dag193>, x<sum7_dag176>, x<part_dag192>
    mul x<part_dag194>, x<row5>, x<col3>
    adcs x<sum8_dag195>, x<sum8_dag178>, x<part_dag194>
    umulh x<part_dag196>, x<row5>, x<col3>
    adcs x<sum9_dag197>, x<sum9_dag180>, x<part_dag196>
    mul x<part_dag198>, x<row5>, x<col5>
    adcs x<sum10_dag199>, x<sum10_dag182>, x<part_dag198>
    umulh x<part_dag200>, x<row5>, x<col5>
    adcs x<sum11_dag201>, x<sum11_dag184>, x<part_dag200>
    mul x<part_dag202>, x<row5>, x<col7>
    // Row 6 adds the low halves first.
    ldr x<row6>, [x1, #48]
    adcs x<sum12_dag203>, x<sum12_dag186>, x<part_dag202>
    mul x<part_dag206>, x<row6>, x<col0>
    adc x<sum13_dag204>, x<sum13_dag188>, xzr
    adds x<sum6>, x<sum6_dag191>, x<part_dag206>
    umulh x<part_dag208>, x<row6>, x<col0>
    adcs x<sum7_dag209>, x<sum7_dag193>, x<part_dag208>
    mul x<part_dag210>, x<row6>, x<col2>
    adcs x<sum8_dag211>, x<sum8_dag195>, x<part_dag210>
    umulh x<part_dag212>, x<row6>, x<col2>
    adcs x<sum9_dag213>, x<sum9_dag197>, x<part_dag212>
    mul x<part_dag214>, x<row6>, x<col4>
    adcs x<sum10_dag215>, x<sum10_dag199>, x<part_dag214>
    str x<sum6>, [x0, #48]
    umulh x<part_dag216>, x<row6>, x<col4>
    adcs x<sum11_dag217>, x<sum11_dag201>, x<part_dag216>
    umulh x<part_dag220>, x<row6>, x<col6>
    mul x<part_dag218>, x<row6>, x<col6>
    adcs x<sum12_dag219>, x<sum12_dag203>, x<part_dag218>
    adcs x<sum13_dag221>, x<sum13_dag204>, x<part_dag220>
    umulh x<sum14_dag222>, x<row6>, x<col7>
    adc x<sum14_dag223>, x<sum14_dag222>, xzr
    mul x<part_dag225>, x<row6>, x<col1>
    adds x<sum7_dag226>, x<sum7_dag209>, x<part_dag225>
    umulh x<part_dag227>, x<row6>, x<col1>
    adcs x<sum8_dag228>, x<sum8_dag211>, x<part_dag227>
    mul x<part_dag229>, x<row6>, x<col3>
    adcs x<sum9_dag230>, x<sum9_dag213>, x<part_dag229>
    umulh x<part_dag231>, x<row6>, x<col3>
    adcs x<sum10_dag232>, x<sum10_dag215>, x<part_dag231>
    mul x<part_dag233>, x<row6>, x<col5>
    adcs x<sum11_dag234>, x<sum11_dag217>, x<part_dag233>
    umulh x<part_dag235>, x<row6>, x<col5>
    adcs x<sum12_dag236>, x<sum12_dag219>, x<part_dag235>
    mul x<part_dag237>, x<row6>, x<col7>
    adcs x<sum13_dag238>, x<sum13_dag221>, x<part_dag237>
    // Row 7 adds the low halves first.
    ldr x<row7>, [x1, #56]
    mul x<part_dag241>, x<row7>, x<col0>
    umulh x<part_dag243>, x<row7>, x<col0>
    adc x<sum14_dag239>, x<sum14_dag223>, xzr
    adds x<sum7>, x<sum7_dag226>, x<part_dag241>
    umulh x<part_dag247>, x<row7>, x<col2>
    adcs x<sum8_dag244>, x<sum8_dag228>, x<part_dag243>
    str x<sum7>, [x0, #56]
    mul x<part_dag245>, x<row7>, x<col2>
    umulh x<sum15_dag257>, x<row7>, x<col7>
    adcs x<sum9_dag246>, x<sum9_dag230>, x<part_dag245>
    umulh x<part_dag266>, x<row7>, x<col3>
    mul x<part_dag249>, x<row7>, x<col4>
    adcs x<sum10_dag248>, x<sum10_dag232>, x<part_dag247>
    umulh x<part_dag251>, x<row7>, x<col4>
    adcs x<sum11_dag250>, x<sum11_dag234>, x<part_dag249>
    mul x<part_dag253>, x<row7>, x<col6>
    umulh x<part_dag262>, x<row7>, x<col1>
    mul x<part_dag264>, x<row7>, x<col3>
    adcs x<sum12_dag252>, x<sum12_dag236>, x<part_dag251>
    mul x<part_dag268>, x<row7>, x<col5>
    umulh x<part_dag255>, x<row7>, x<col6>
    mul x<part_dag260>, x<row7>, x<col1>
    adcs x<sum13_dag254>, x<sum13_dag238>, x<part_dag253>
    adcs x<sum14_dag256>, x<sum14_dag239>, x<part_dag255>
    umulh x<part_dag270>, x<row7>, x<col5>
    adc x<sum15_dag258>, x<sum15_dag257>, xzr
    adds x<sum8>, x<sum8_dag244>, x<part_dag260>
    adcs x<sum9>, x<sum9_dag246>, x<part_dag262>
    mul x<part>, x<row7>, x<col7>
    adcs x<sum10>, x<sum10_dag248>, x<part_dag264>
    stp x<sum8>, x<sum9>, [x0, #64]
    adcs x<sum11>, x<sum11_dag250>, x<part_dag266>
    adcs x<sum12>, x<sum12_dag252>, x<part_dag268>
    adcs x<sum13>, x<sum13_dag254>, x<part_dag270>
    adcs x<sum14>, x<sum14_dag256>, x<part>
    stp x<sum10>, x<sum11>, [x0, #80]
    stp x<sum12>, x<sum13>, [x0, #96]
    adc x<sum15>, x<sum15_dag258>, xzr
    stp x<sum14>, x<sum15>, [x0, #112]
slothy_zone0_end:
    ldp x19, x20, [sp], #16
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
