// @id: mull_4096bits__18
// @tags: karatsuba, coefficient-domain, neon, ternary, fmov-pack, split-carry
// @parent: mull_4096bits__17
// @note: Prepare four radix-57 digits before applying their one-bit carry corrections.
// @wide-recipe: coefficient-depth3 triangle3 resident9 paired-raw overlap5 normalized-pairs readonly-tables fused-light scalar-carry byte-windows joint-projection terminal-projection symbolic-projection compact-edges split-carry4
// @wide-coeff-neon-pool: d8-d15
// Source parent: mull/4096bits/sym/__17.sym.s; SHA-256: 3cf95ffdf214a9e5c67e4247a6af8c065b40c78a8eea679805cb6807deeffa3e
.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    sub sp, sp, #6, lsl #12
    sub sp, sp, #3936
    mov x22, sp
    mov x0, x22
    bl .Lk4096_pack
    mov x20, x22
    add x21, x22, #2, lsl #12
    add x21, x21, #3904
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    add x20, x22, #2, lsl #12
    add x20, x20, #3904
    add x21, x22, #5, lsl #12
    add x21, x21, #3712
    add x23, x22, #6, lsl #12
    add x23, x23, #2352
    add x0, x21, #864
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #896
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #928
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #960
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #992
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1024
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1056
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1088
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1120
    mov x1, x20
    bl .Lk4096_project_terminal
    add x20, x20, #1344
    add x23, x23, #16
    sub x23, x23, #576
    mov x0, x19
    mov x1, x21
    mov x2, x23
    bl .Lk4096_finish
    b .Lk4096_return
.size mul4096, .-mul4096

.Lk4096_pack:
    add x10, x1, #256
    add x11, x2, #256
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v30.2d, v1.2d, #28
    trn1 v1.4s, v1.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #3
    ushr v30.2d, v2.2d, #31
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #26
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #4
    ushr v30.2d, v5.2d, #32
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v6.2d, v6.2d, v30.2d
    shl v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #27
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #30
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v30.2d, v9.2d, #28
    trn1 v9.4s, v9.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #3
    ushr v30.2d, v10.2d, #31
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #26
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v14.2d, v14.2d, v30.2d
    shl v29.2d, v14.2d, #1
    ushr v30.2d, v14.2d, #27
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #2
    ushr v30.2d, v15.2d, #30
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #3
    ushr v30.2d, v18.2d, #31
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v19.2d, v19.2d, v30.2d
    shl v29.2d, v19.2d, #2
    ushr v30.2d, v19.2d, #26
    trn1 v19.4s, v29.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #1
    ushr v30.2d, v20.2d, #29
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v29.2d, v21.2d, #4
    ushr v30.2d, v21.2d, #32
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v22.2d, v22.2d, v30.2d
    shl v29.2d, v22.2d, #1
    ushr v30.2d, v22.2d, #27
    trn1 v22.4s, v29.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #2
    ushr v30.2d, v23.2d, #30
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #0]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #32]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #144]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q3, q4, [x3, #0]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #32]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #144]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    stp q6, q7, [x3, #0]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #32]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #144]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q9, q10, [x3, #0]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #32]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #144]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #0]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #32]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #144]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    stp q27, q28, [x3, #0]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #32]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #144]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #0]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #144]
    str q25, [x3, #48]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #168]
    str q26, [x3, #96]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #192]
    add x3, x3, #432
    stp q12, q13, [x3, #0]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #32]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #144]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q15, q16, [x3, #0]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #32]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #144]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    stp q18, q19, [x3, #0]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #32]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #144]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q21, q22, [x3, #0]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #32]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #144]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #0]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #32]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #144]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    stp q27, q28, [x3, #0]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #32]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #144]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #0]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #144]
    str q25, [x3, #48]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #168]
    str q26, [x3, #96]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #192]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #0]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #32]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #144]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q3, q4, [x3, #0]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #32]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #144]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #0]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #144]
    str q25, [x3, #48]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #168]
    str q26, [x3, #96]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #192]
    add x3, x3, #432
    stp q6, q7, [x3, #0]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #32]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #144]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q9, q10, [x3, #0]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #32]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #144]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #0]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #144]
    str q25, [x3, #48]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #168]
    str q26, [x3, #96]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #192]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #0]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #144]
    str q1, [x3, #48]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #168]
    str q2, [x3, #96]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #192]
    add x3, x3, #432
    str q3, [x3, #0]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #144]
    str q4, [x3, #48]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #168]
    str q5, [x3, #96]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #192]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #0]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #144]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #48]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #168]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #96]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #192]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #0]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #144]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #48]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #168]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #96]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #192]
    add x3, x3, #432
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #2
    ushr v30.2d, v0.2d, #26
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #1
    ushr v30.2d, v1.2d, #29
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #4
    ushr v30.2d, v2.2d, #32
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #1
    ushr v30.2d, v3.2d, #27
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #2
    ushr v30.2d, v4.2d, #30
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #5
    ldur d5, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v30.2d, v5.2d, #25
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v30.2d, v6.2d, #28
    trn1 v6.4s, v6.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #3
    ushr v30.2d, v7.2d, #31
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #2
    ushr v30.2d, v8.2d, #26
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #1
    ushr v30.2d, v9.2d, #29
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #4
    ushr v30.2d, v10.2d, #32
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #1
    ushr v30.2d, v11.2d, #27
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #2
    ushr v30.2d, v12.2d, #30
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #5
    ldur d13, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #25
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v30.2d, v14.2d, #28
    trn1 v14.4s, v14.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #3
    ushr v30.2d, v15.2d, #31
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #2
    ushr v30.2d, v16.2d, #26
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #1
    ushr v30.2d, v17.2d, #29
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #4
    ushr v30.2d, v18.2d, #32
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v19.2d, v19.2d, v30.2d
    shl v29.2d, v19.2d, #1
    ushr v30.2d, v19.2d, #27
    trn1 v19.4s, v29.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #2
    ushr v30.2d, v20.2d, #30
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v29.2d, v21.2d, #5
    ldur d21, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v30.2d, v21.2d, #25
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v22.2d, v22.2d, v30.2d
    ushr v30.2d, v22.2d, #28
    trn1 v22.4s, v22.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #3
    ushr v30.2d, v23.2d, #31
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #48]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #80]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #192]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q3, q4, [x3, #48]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #80]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #192]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    stp q6, q7, [x3, #48]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #80]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #192]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q9, q10, [x3, #48]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #80]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #192]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #48]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #80]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #192]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    stp q27, q28, [x3, #48]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #80]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #192]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #16]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #152]
    str q25, [x3, #64]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #176]
    str q26, [x3, #112]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #200]
    add x3, x3, #432
    stp q12, q13, [x3, #48]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #80]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #192]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q15, q16, [x3, #48]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #80]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #192]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    stp q18, q19, [x3, #48]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #80]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #192]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q21, q22, [x3, #48]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #80]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #192]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #48]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #80]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #192]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    stp q27, q28, [x3, #48]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #80]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #192]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #16]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #152]
    str q25, [x3, #64]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #176]
    str q26, [x3, #112]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #200]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #48]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #80]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #192]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q3, q4, [x3, #48]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #80]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #192]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #16]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #152]
    str q25, [x3, #64]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #176]
    str q26, [x3, #112]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #200]
    add x3, x3, #432
    stp q6, q7, [x3, #48]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #80]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #192]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q9, q10, [x3, #48]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #80]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #192]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #16]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #152]
    str q25, [x3, #64]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #176]
    str q26, [x3, #112]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #200]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #16]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #152]
    str q1, [x3, #64]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #176]
    str q2, [x3, #112]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #200]
    add x3, x3, #432
    str q3, [x3, #16]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #152]
    str q4, [x3, #64]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #176]
    str q5, [x3, #112]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #200]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #16]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #152]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #64]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #176]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #112]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #200]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #16]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #152]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #64]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #176]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #112]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #200]
    add x3, x3, #432
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #27
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #30
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #5
    ldur d2, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v30.2d, v2.2d, #25
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #28
    trn1 v3.4s, v3.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #3
    ushr v30.2d, v4.2d, #31
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v5.2d, v5.2d, v30.2d
    shl v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #26
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #29
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #4
    ushr v30.2d, v7.2d, #32
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #27
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #30
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #5
    ldur d10, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v30.2d, v10.2d, #25
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v30.2d, v11.2d, #28
    trn1 v11.4s, v11.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v29.2d, v14.2d, #1
    ushr v30.2d, v14.2d, #29
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #4
    ushr v30.2d, v15.2d, #32
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #5
    ldur d18, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v30.2d, v18.2d, #25
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v19.2d, v19.2d, v30.2d
    ushr v30.2d, v19.2d, #28
    trn1 v19.4s, v19.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #3
    ushr v30.2d, v20.2d, #31
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v21.2d, v21.2d, v30.2d
    shl v29.2d, v21.2d, #2
    ushr v30.2d, v21.2d, #26
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v22.2d, v22.2d, v30.2d
    ushr v29.2d, v22.2d, #1
    ushr v30.2d, v22.2d, #29
    trn1 v22.4s, v29.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #12
    ushr v30.2d, v23.2d, #40
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #96]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #128]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #240]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q3, q4, [x3, #96]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #128]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #240]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    stp q6, q7, [x3, #96]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #128]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #240]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q9, q10, [x3, #96]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #128]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #240]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #96]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #128]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #240]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    stp q27, q28, [x3, #96]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #128]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #240]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #32]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #160]
    str q25, [x3, #80]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #184]
    str q26, [x3, #128]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #208]
    add x3, x3, #432
    stp q12, q13, [x3, #96]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #128]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #240]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q15, q16, [x3, #96]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #128]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #240]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    stp q18, q19, [x3, #96]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #128]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #240]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q21, q22, [x3, #96]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #128]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #240]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #96]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #128]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #240]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    stp q27, q28, [x3, #96]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #128]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #240]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #32]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #160]
    str q25, [x3, #80]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #184]
    str q26, [x3, #128]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #208]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #96]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #128]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #240]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q3, q4, [x3, #96]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #128]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #240]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #32]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #160]
    str q25, [x3, #80]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #184]
    str q26, [x3, #128]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #208]
    add x3, x3, #432
    stp q6, q7, [x3, #96]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #128]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #240]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q9, q10, [x3, #96]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #128]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #240]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #32]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #160]
    str q25, [x3, #80]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #184]
    str q26, [x3, #128]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #208]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #32]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #160]
    str q1, [x3, #80]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #184]
    str q2, [x3, #128]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #208]
    add x3, x3, #432
    str q3, [x3, #32]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #160]
    str q4, [x3, #80]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #184]
    str q5, [x3, #128]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #208]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #32]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #160]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #80]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #184]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #128]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #208]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #32]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #160]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #80]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #184]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #128]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #208]
    add x3, x3, #432
    ret
.p2align 5
.Lk4096_raw9:
slothy_zone0_begin:
    ldp d<a0>, d<b0>, [x1, #0]
    ldp w<sa0>, w<sb0>, [x1, #144]
    ldp d<a1>, d<b1>, [x1, #16]
    ldp w<sa1>, w<sb1>, [x1, #152]
    ldp d<a2>, d<b2>, [x1, #32]
    ldp w<sa2>, w<sb2>, [x1, #160]
    ldp d<a3>, d<b3>, [x1, #48]
    ldp w<sa3>, w<sb3>, [x1, #168]
    ldp d<a4>, d<b4>, [x1, #64]
    ldp w<sa4>, w<sb4>, [x1, #176]
    ldp d<a5>, d<b5>, [x1, #80]
    ldp w<sa5>, w<sb5>, [x1, #184]
    ldp d<a6>, d<b6>, [x1, #96]
    ldp w<sa6>, w<sb6>, [x1, #192]
    ldp d<a7>, d<b7>, [x1, #112]
    ldp w<sa7>, w<sb7>, [x1, #200]
    ldp d<a8>, d<b8>, [x1, #128]
    ldp w<sa8>, w<sb8>, [x1, #208]
    smull v<p0_0>.2d, v<a0>.2s, v<b0>.2s
    smull x<s0_0>, w<sa0>, w<sb0>
    smull v<p0_1>.2d, v<a1>.2s, v<b8>.2s
    smull x<s0_1>, w<sa1>, w<sb8>
    smlal v<p0_1>.2d, v<a2>.2s, v<b7>.2s
    smaddl x<s0_1>, w<sa2>, w<sb7>, x<s0_1>
    smlal v<p0_1>.2d, v<a3>.2s, v<b6>.2s
    smaddl x<s0_1>, w<sa3>, w<sb6>, x<s0_1>
    smlal v<p0_1>.2d, v<a4>.2s, v<b5>.2s
    smaddl x<s0_1>, w<sa4>, w<sb5>, x<s0_1>
    smlal v<p0_1>.2d, v<a5>.2s, v<b4>.2s
    smaddl x<s0_1>, w<sa5>, w<sb4>, x<s0_1>
    smlal v<p0_1>.2d, v<a6>.2s, v<b3>.2s
    smaddl x<s0_1>, w<sa6>, w<sb3>, x<s0_1>
    smlal v<p0_1>.2d, v<a7>.2s, v<b2>.2s
    smaddl x<s0_1>, w<sa7>, w<sb2>, x<s0_1>
    smlal v<p0_1>.2d, v<a8>.2s, v<b1>.2s
    smaddl x<s0_1>, w<sa8>, w<sb1>, x<s0_1>
    stp q<p0_0>, q<p0_1>, [x0, #0]
    stp x<s0_0>, x<s0_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p1_0>.2d, v<a0>.2s, v<b1>.2s
    smull x<s1_0>, w<sa0>, w<sb1>
    smull v<p1_1>.2d, v<a2>.2s, v<b8>.2s
    smull x<s1_1>, w<sa2>, w<sb8>
    smlal v<p1_0>.2d, v<a1>.2s, v<b0>.2s
    smaddl x<s1_0>, w<sa1>, w<sb0>, x<s1_0>
    smlal v<p1_1>.2d, v<a3>.2s, v<b7>.2s
    smaddl x<s1_1>, w<sa3>, w<sb7>, x<s1_1>
    smlal v<p1_1>.2d, v<a4>.2s, v<b6>.2s
    smaddl x<s1_1>, w<sa4>, w<sb6>, x<s1_1>
    smlal v<p1_1>.2d, v<a5>.2s, v<b5>.2s
    smaddl x<s1_1>, w<sa5>, w<sb5>, x<s1_1>
    smlal v<p1_1>.2d, v<a6>.2s, v<b4>.2s
    smaddl x<s1_1>, w<sa6>, w<sb4>, x<s1_1>
    smlal v<p1_1>.2d, v<a7>.2s, v<b3>.2s
    smaddl x<s1_1>, w<sa7>, w<sb3>, x<s1_1>
    smlal v<p1_1>.2d, v<a8>.2s, v<b2>.2s
    smaddl x<s1_1>, w<sa8>, w<sb2>, x<s1_1>
    stp q<p1_0>, q<p1_1>, [x0, #0]
    stp x<s1_0>, x<s1_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p2_0>.2d, v<a0>.2s, v<b2>.2s
    smull x<s2_0>, w<sa0>, w<sb2>
    smull v<p2_1>.2d, v<a3>.2s, v<b8>.2s
    smull x<s2_1>, w<sa3>, w<sb8>
    smlal v<p2_0>.2d, v<a1>.2s, v<b1>.2s
    smaddl x<s2_0>, w<sa1>, w<sb1>, x<s2_0>
    smlal v<p2_1>.2d, v<a4>.2s, v<b7>.2s
    smaddl x<s2_1>, w<sa4>, w<sb7>, x<s2_1>
    smlal v<p2_0>.2d, v<a2>.2s, v<b0>.2s
    smaddl x<s2_0>, w<sa2>, w<sb0>, x<s2_0>
    smlal v<p2_1>.2d, v<a5>.2s, v<b6>.2s
    smaddl x<s2_1>, w<sa5>, w<sb6>, x<s2_1>
    smlal v<p2_1>.2d, v<a6>.2s, v<b5>.2s
    smaddl x<s2_1>, w<sa6>, w<sb5>, x<s2_1>
    smlal v<p2_1>.2d, v<a7>.2s, v<b4>.2s
    smaddl x<s2_1>, w<sa7>, w<sb4>, x<s2_1>
    smlal v<p2_1>.2d, v<a8>.2s, v<b3>.2s
    smaddl x<s2_1>, w<sa8>, w<sb3>, x<s2_1>
    stp q<p2_0>, q<p2_1>, [x0, #0]
    stp x<s2_0>, x<s2_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p3_0>.2d, v<a0>.2s, v<b3>.2s
    smull x<s3_0>, w<sa0>, w<sb3>
    smull v<p3_1>.2d, v<a4>.2s, v<b8>.2s
    smull x<s3_1>, w<sa4>, w<sb8>
    smlal v<p3_0>.2d, v<a1>.2s, v<b2>.2s
    smaddl x<s3_0>, w<sa1>, w<sb2>, x<s3_0>
    smlal v<p3_1>.2d, v<a5>.2s, v<b7>.2s
    smaddl x<s3_1>, w<sa5>, w<sb7>, x<s3_1>
    smlal v<p3_0>.2d, v<a2>.2s, v<b1>.2s
    smaddl x<s3_0>, w<sa2>, w<sb1>, x<s3_0>
    smlal v<p3_1>.2d, v<a6>.2s, v<b6>.2s
    smaddl x<s3_1>, w<sa6>, w<sb6>, x<s3_1>
    smlal v<p3_0>.2d, v<a3>.2s, v<b0>.2s
    smaddl x<s3_0>, w<sa3>, w<sb0>, x<s3_0>
    smlal v<p3_1>.2d, v<a7>.2s, v<b5>.2s
    smaddl x<s3_1>, w<sa7>, w<sb5>, x<s3_1>
    smlal v<p3_1>.2d, v<a8>.2s, v<b4>.2s
    smaddl x<s3_1>, w<sa8>, w<sb4>, x<s3_1>
    stp q<p3_0>, q<p3_1>, [x0, #0]
    stp x<s3_0>, x<s3_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p4_0>.2d, v<a0>.2s, v<b4>.2s
    smull x<s4_0>, w<sa0>, w<sb4>
    smull v<p4_1>.2d, v<a5>.2s, v<b8>.2s
    smull x<s4_1>, w<sa5>, w<sb8>
    smlal v<p4_0>.2d, v<a1>.2s, v<b3>.2s
    smaddl x<s4_0>, w<sa1>, w<sb3>, x<s4_0>
    smlal v<p4_1>.2d, v<a6>.2s, v<b7>.2s
    smaddl x<s4_1>, w<sa6>, w<sb7>, x<s4_1>
    smlal v<p4_0>.2d, v<a2>.2s, v<b2>.2s
    smaddl x<s4_0>, w<sa2>, w<sb2>, x<s4_0>
    smlal v<p4_1>.2d, v<a7>.2s, v<b6>.2s
    smaddl x<s4_1>, w<sa7>, w<sb6>, x<s4_1>
    smlal v<p4_0>.2d, v<a3>.2s, v<b1>.2s
    smaddl x<s4_0>, w<sa3>, w<sb1>, x<s4_0>
    smlal v<p4_1>.2d, v<a8>.2s, v<b5>.2s
    smaddl x<s4_1>, w<sa8>, w<sb5>, x<s4_1>
    smlal v<p4_0>.2d, v<a4>.2s, v<b0>.2s
    smaddl x<s4_0>, w<sa4>, w<sb0>, x<s4_0>
    stp q<p4_0>, q<p4_1>, [x0, #0]
    stp x<s4_0>, x<s4_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p5_0>.2d, v<a0>.2s, v<b5>.2s
    smull x<s5_0>, w<sa0>, w<sb5>
    smull v<p5_1>.2d, v<a6>.2s, v<b8>.2s
    smull x<s5_1>, w<sa6>, w<sb8>
    smlal v<p5_0>.2d, v<a1>.2s, v<b4>.2s
    smaddl x<s5_0>, w<sa1>, w<sb4>, x<s5_0>
    smlal v<p5_1>.2d, v<a7>.2s, v<b7>.2s
    smaddl x<s5_1>, w<sa7>, w<sb7>, x<s5_1>
    smlal v<p5_0>.2d, v<a2>.2s, v<b3>.2s
    smaddl x<s5_0>, w<sa2>, w<sb3>, x<s5_0>
    smlal v<p5_1>.2d, v<a8>.2s, v<b6>.2s
    smaddl x<s5_1>, w<sa8>, w<sb6>, x<s5_1>
    smlal v<p5_0>.2d, v<a3>.2s, v<b2>.2s
    smaddl x<s5_0>, w<sa3>, w<sb2>, x<s5_0>
    smlal v<p5_0>.2d, v<a4>.2s, v<b1>.2s
    smaddl x<s5_0>, w<sa4>, w<sb1>, x<s5_0>
    smlal v<p5_0>.2d, v<a5>.2s, v<b0>.2s
    smaddl x<s5_0>, w<sa5>, w<sb0>, x<s5_0>
    stp q<p5_0>, q<p5_1>, [x0, #0]
    stp x<s5_0>, x<s5_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p6_0>.2d, v<a0>.2s, v<b6>.2s
    smull x<s6_0>, w<sa0>, w<sb6>
    smull v<p6_1>.2d, v<a7>.2s, v<b8>.2s
    smull x<s6_1>, w<sa7>, w<sb8>
    smlal v<p6_0>.2d, v<a1>.2s, v<b5>.2s
    smaddl x<s6_0>, w<sa1>, w<sb5>, x<s6_0>
    smlal v<p6_1>.2d, v<a8>.2s, v<b7>.2s
    smaddl x<s6_1>, w<sa8>, w<sb7>, x<s6_1>
    smlal v<p6_0>.2d, v<a2>.2s, v<b4>.2s
    smaddl x<s6_0>, w<sa2>, w<sb4>, x<s6_0>
    smlal v<p6_0>.2d, v<a3>.2s, v<b3>.2s
    smaddl x<s6_0>, w<sa3>, w<sb3>, x<s6_0>
    smlal v<p6_0>.2d, v<a4>.2s, v<b2>.2s
    smaddl x<s6_0>, w<sa4>, w<sb2>, x<s6_0>
    smlal v<p6_0>.2d, v<a5>.2s, v<b1>.2s
    smaddl x<s6_0>, w<sa5>, w<sb1>, x<s6_0>
    smlal v<p6_0>.2d, v<a6>.2s, v<b0>.2s
    smaddl x<s6_0>, w<sa6>, w<sb0>, x<s6_0>
    stp q<p6_0>, q<p6_1>, [x0, #0]
    stp x<s6_0>, x<s6_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p7_0>.2d, v<a0>.2s, v<b7>.2s
    smull x<s7_0>, w<sa0>, w<sb7>
    smull v<p7_1>.2d, v<a8>.2s, v<b8>.2s
    smull x<s7_1>, w<sa8>, w<sb8>
    smlal v<p7_0>.2d, v<a1>.2s, v<b6>.2s
    smaddl x<s7_0>, w<sa1>, w<sb6>, x<s7_0>
    smlal v<p7_0>.2d, v<a2>.2s, v<b5>.2s
    smaddl x<s7_0>, w<sa2>, w<sb5>, x<s7_0>
    smlal v<p7_0>.2d, v<a3>.2s, v<b4>.2s
    smaddl x<s7_0>, w<sa3>, w<sb4>, x<s7_0>
    smlal v<p7_0>.2d, v<a4>.2s, v<b3>.2s
    smaddl x<s7_0>, w<sa4>, w<sb3>, x<s7_0>
    smlal v<p7_0>.2d, v<a5>.2s, v<b2>.2s
    smaddl x<s7_0>, w<sa5>, w<sb2>, x<s7_0>
    smlal v<p7_0>.2d, v<a6>.2s, v<b1>.2s
    smaddl x<s7_0>, w<sa6>, w<sb1>, x<s7_0>
    smlal v<p7_0>.2d, v<a7>.2s, v<b0>.2s
    smaddl x<s7_0>, w<sa7>, w<sb0>, x<s7_0>
    stp q<p7_0>, q<p7_1>, [x0, #0]
    stp x<s7_0>, x<s7_1>, [x0, #32]
    add x0, x0, #1344
    smull v<p8_0>.2d, v<a0>.2s, v<b8>.2s
    smull x<s8_0>, w<sa0>, w<sb8>
    smlal v<p8_0>.2d, v<a1>.2s, v<b7>.2s
    smaddl x<s8_0>, w<sa1>, w<sb7>, x<s8_0>
    smlal v<p8_0>.2d, v<a2>.2s, v<b6>.2s
    smaddl x<s8_0>, w<sa2>, w<sb6>, x<s8_0>
    smlal v<p8_0>.2d, v<a3>.2s, v<b5>.2s
    smaddl x<s8_0>, w<sa3>, w<sb5>, x<s8_0>
    smlal v<p8_0>.2d, v<a4>.2s, v<b4>.2s
    smaddl x<s8_0>, w<sa4>, w<sb4>, x<s8_0>
    smlal v<p8_0>.2d, v<a5>.2s, v<b3>.2s
    smaddl x<s8_0>, w<sa5>, w<sb3>, x<s8_0>
    smlal v<p8_0>.2d, v<a6>.2s, v<b2>.2s
    smaddl x<s8_0>, w<sa6>, w<sb2>, x<s8_0>
    smlal v<p8_0>.2d, v<a7>.2s, v<b1>.2s
    smaddl x<s8_0>, w<sa7>, w<sb1>, x<s8_0>
    smlal v<p8_0>.2d, v<a8>.2s, v<b0>.2s
    smaddl x<s8_0>, w<sa8>, w<sb0>, x<s8_0>
    movi v<zero_d8>.2d, #0
    mov x<zero_s8>, #0
    stp q<p8_0>, q<zero_d8>, [x0, #0]
    stp x<s8_0>, x<zero_s8>, [x0, #32]
slothy_zone0_end:
    ret
.p2align 5
.Lk4096_light:
slothy_zone1_begin:
    ldp d<a0>, d<b0>, [x1, #0]
    ldp w<sa0>, w<sb0>, [x1, #32]
    ldp d<a1>, d<b1>, [x1, #48]
    ldp w<sa1>, w<sb1>, [x1, #80]
    ldp d<a2>, d<b2>, [x1, #96]
    ldp w<sa2>, w<sb2>, [x1, #128]
    ldp d<a3>, d<b3>, [x1, #16]
    ldp w<sa3>, w<sb3>, [x1, #40]
    ldp d<a4>, d<b4>, [x1, #64]
    ldp w<sa4>, w<sb4>, [x1, #88]
    ldp d<a5>, d<b5>, [x1, #112]
    ldp w<sa5>, w<sb5>, [x1, #136]
    smull v<p0_0>.2d, v<a0>.2s, v<b0>.2s
    smull x<s0_0>, w<sa0>, w<sb0>
    smull v<p0_1>.2d, v<a1>.2s, v<b2>.2s
    smull x<s0_1>, w<sa1>, w<sb2>
    smull v<p0_2>.2d, v<a3>.2s, v<b3>.2s
    smull x<s0_2>, w<sa3>, w<sb3>
    smull v<p0_3>.2d, v<a4>.2s, v<b5>.2s
    smull x<s0_3>, w<sa4>, w<sb5>
    smlal v<p0_1>.2d, v<a2>.2s, v<b1>.2s
    smaddl x<s0_1>, w<sa2>, w<sb1>, x<s0_1>
    smlal v<p0_3>.2d, v<a5>.2s, v<b4>.2s
    smaddl x<s0_3>, w<sa5>, w<sb4>, x<s0_3>
    add v<p0_1>.2d, v<p0_1>.2d, v<p0_2>.2d
    add x<s0_1>, x<s0_1>, x<s0_2>
    fmov d<diagonal0>, x<s0_0>
    ins v<diagonal0>.d[1], x<s0_1>
    smull v<p1_0>.2d, v<a0>.2s, v<b1>.2s
    smull x<s1_0>, w<sa0>, w<sb1>
    smull v<p1_1>.2d, v<a2>.2s, v<b2>.2s
    smull x<s1_1>, w<sa2>, w<sb2>
    smull v<p1_2>.2d, v<a3>.2s, v<b4>.2s
    smull x<s1_2>, w<sa3>, w<sb4>
    smull v<p1_3>.2d, v<a5>.2s, v<b5>.2s
    smull x<s1_3>, w<sa5>, w<sb5>
    smlal v<p1_0>.2d, v<a1>.2s, v<b0>.2s
    smaddl x<s1_0>, w<sa1>, w<sb0>, x<s1_0>
    smlal v<p1_2>.2d, v<a4>.2s, v<b3>.2s
    smaddl x<s1_2>, w<sa4>, w<sb3>, x<s1_2>
    add v<p1_1>.2d, v<p1_1>.2d, v<p1_2>.2d
    add x<s1_1>, x<s1_1>, x<s1_2>
    fmov d<diagonal1>, x<s1_0>
    ins v<diagonal1>.d[1], x<s1_1>
    fmov d<high_middle>, x<s0_3>
    ins v<high_middle>.d[1], x<s1_3>
    smull v<p2_0>.2d, v<a0>.2s, v<b2>.2s
    smull x<s2_0>, w<sa0>, w<sb2>
    smull v<p2_2>.2d, v<a3>.2s, v<b5>.2s
    smull x<s2_2>, w<sa3>, w<sb5>
    smlal v<p2_0>.2d, v<a1>.2s, v<b1>.2s
    smaddl x<s2_0>, w<sa1>, w<sb1>, x<s2_0>
    smlal v<p2_2>.2d, v<a4>.2s, v<b4>.2s
    smaddl x<s2_2>, w<sa4>, w<sb4>, x<s2_2>
    smlal v<p2_0>.2d, v<a2>.2s, v<b0>.2s
    smaddl x<s2_0>, w<sa2>, w<sb0>, x<s2_0>
    smlal v<p2_2>.2d, v<a5>.2s, v<b3>.2s
    smaddl x<s2_2>, w<sa5>, w<sb3>, x<s2_2>
    fmov d<diagonal2>, x<s2_0>
    ins v<diagonal2>.d[1], x<s2_2>
    add x1, x1, #144
    ldp d<a0>, d<b0>, [x1, #0]
    ldp w<sa0>, w<sb0>, [x1, #32]
    ldp d<a1>, d<b1>, [x1, #48]
    ldp w<sa1>, w<sb1>, [x1, #80]
    ldp d<a2>, d<b2>, [x1, #96]
    ldp w<sa2>, w<sb2>, [x1, #128]
    ldp d<a3>, d<b3>, [x1, #16]
    ldp w<sa3>, w<sb3>, [x1, #40]
    ldp d<a4>, d<b4>, [x1, #64]
    ldp w<sa4>, w<sb4>, [x1, #88]
    ldp d<a5>, d<b5>, [x1, #112]
    ldp w<sa5>, w<sb5>, [x1, #136]
    smull v<p3_0>.2d, v<a0>.2s, v<b0>.2s
    smull x<s3_0>, w<sa0>, w<sb0>
    smull v<p3_1>.2d, v<a1>.2s, v<b2>.2s
    smull x<s3_1>, w<sa1>, w<sb2>
    smull v<p3_2>.2d, v<a3>.2s, v<b3>.2s
    smull x<s3_2>, w<sa3>, w<sb3>
    smull v<p3_3>.2d, v<a4>.2s, v<b5>.2s
    smull x<s3_3>, w<sa4>, w<sb5>
    smlal v<p3_1>.2d, v<a2>.2s, v<b1>.2s
    smaddl x<s3_1>, w<sa2>, w<sb1>, x<s3_1>
    smlal v<p3_3>.2d, v<a5>.2s, v<b4>.2s
    smaddl x<s3_3>, w<sa5>, w<sb4>, x<s3_3>
    umov x<s0_0>, v<diagonal0>.d[0]
    str q<p0_0>, [x0, #0]
    str x<s0_0>, [x0, #32]
    umov x<s0_1>, v<diagonal0>.d[1]
    umov x<s0_3>, v<high_middle>.d[0]
    add v<p0_3>.2d, v<p0_3>.2d, v<p3_0>.2d
    add x<s0_3>, x<s0_3>, x<s3_0>
    add v<p3_0>.2d, v<p0_1>.2d, v<p0_3>.2d
    add x<s3_0>, x<s0_1>, x<s0_3>
    add v<p0_1>.2d, v<p0_1>.2d, v<p0_0>.2d
    add x<s0_1>, x<s0_1>, x<s0_0>
    sub v<p0_1>.2d, v<p0_1>.2d, v<p3_2>.2d
    sub x<s0_1>, x<s0_1>, x<s3_2>
    str q<p0_1>, [x0, #4032]
    str x<s0_1>, [x0, #4064]
    str q<p3_1>, [x0, #8080]
    str x<s3_1>, [x0, #8104]
    add v<p0_0>.2d, v<p3_0>.2d, v<p0_0>.2d
    add x<s0_0>, x<s3_0>, x<s0_0>
    sub v<p0_0>.2d, v<p0_0>.2d, v<p3_3>.2d
    sub x<s0_0>, x<s0_0>, x<s3_3>
    add v<p3_0>.2d, v<p3_0>.2d, v<p3_1>.2d
    add x<s3_0>, x<s3_0>, x<s3_1>
    add v<p0_3>.2d, v<p0_3>.2d, v<p3_1>.2d
    add x<s0_3>, x<s0_3>, x<s3_1>
    fmov d<middle0>, x<s0_0>
    ins v<middle0>.d[1], x<s3_0>
    smull v<p4_0>.2d, v<a0>.2s, v<b1>.2s
    smull x<s4_0>, w<sa0>, w<sb1>
    smull v<p4_1>.2d, v<a2>.2s, v<b2>.2s
    smull x<s4_1>, w<sa2>, w<sb2>
    smull v<p4_2>.2d, v<a3>.2s, v<b4>.2s
    smull x<s4_2>, w<sa3>, w<sb4>
    smull v<p4_3>.2d, v<a5>.2s, v<b5>.2s
    smull x<s4_3>, w<sa5>, w<sb5>
    smlal v<p4_0>.2d, v<a1>.2s, v<b0>.2s
    smaddl x<s4_0>, w<sa1>, w<sb0>, x<s4_0>
    smlal v<p4_2>.2d, v<a4>.2s, v<b3>.2s
    smaddl x<s4_2>, w<sa4>, w<sb3>, x<s4_2>
    umov x<s1_0>, v<diagonal1>.d[0]
    str q<p1_0>, [x0, #1344]
    str x<s1_0>, [x0, #1376]
    umov x<s1_1>, v<diagonal1>.d[1]
    umov x<s1_3>, v<high_middle>.d[1]
    add v<p1_3>.2d, v<p1_3>.2d, v<p4_0>.2d
    add x<s1_3>, x<s1_3>, x<s4_0>
    add v<p4_0>.2d, v<p1_1>.2d, v<p1_3>.2d
    add x<s4_0>, x<s1_1>, x<s1_3>
    add v<p1_1>.2d, v<p1_1>.2d, v<p1_0>.2d
    add x<s1_1>, x<s1_1>, x<s1_0>
    sub v<p1_1>.2d, v<p1_1>.2d, v<p4_2>.2d
    sub x<s1_1>, x<s1_1>, x<s4_2>
    str q<p1_1>, [x0, #5376]
    str x<s1_1>, [x0, #5408]
    str q<p4_1>, [x0, #9424]
    str x<s4_1>, [x0, #9448]
    add v<p1_0>.2d, v<p4_0>.2d, v<p1_0>.2d
    add x<s1_0>, x<s4_0>, x<s1_0>
    sub v<p1_0>.2d, v<p1_0>.2d, v<p4_3>.2d
    sub x<s1_0>, x<s1_0>, x<s4_3>
    add v<p4_0>.2d, v<p4_0>.2d, v<p4_1>.2d
    add x<s4_0>, x<s4_0>, x<s4_1>
    add v<p1_3>.2d, v<p1_3>.2d, v<p4_1>.2d
    add x<s1_3>, x<s1_3>, x<s4_1>
    fmov d<middle1>, x<s1_0>
    ins v<middle1>.d[1], x<s4_0>
    fmov d<middle_four>, x<s0_3>
    ins v<middle_four>.d[1], x<s1_3>
    smull v<p5_0>.2d, v<a0>.2s, v<b2>.2s
    smull x<s5_0>, w<sa0>, w<sb2>
    smull v<p5_2>.2d, v<a3>.2s, v<b5>.2s
    smull x<s5_2>, w<sa3>, w<sb5>
    smlal v<p5_0>.2d, v<a1>.2s, v<b1>.2s
    smaddl x<s5_0>, w<sa1>, w<sb1>, x<s5_0>
    smlal v<p5_2>.2d, v<a4>.2s, v<b4>.2s
    smaddl x<s5_2>, w<sa4>, w<sb4>, x<s5_2>
    smlal v<p5_0>.2d, v<a2>.2s, v<b0>.2s
    smaddl x<s5_0>, w<sa2>, w<sb0>, x<s5_0>
    smlal v<p5_2>.2d, v<a5>.2s, v<b3>.2s
    smaddl x<s5_2>, w<sa5>, w<sb3>, x<s5_2>
    umov x<s2_0>, v<diagonal2>.d[0]
    str q<p2_0>, [x0, #2688]
    str x<s2_0>, [x0, #2720]
    umov x<s2_2>, v<diagonal2>.d[1]
    add v<p2_0>.2d, v<p2_0>.2d, v<p2_2>.2d
    add x<s2_0>, x<s2_0>, x<s2_2>
    sub v<p5_2>.2d, v<p2_0>.2d, v<p5_2>.2d
    sub x<s5_2>, x<s2_0>, x<s5_2>
    str q<p5_2>, [x0, #6720]
    str x<s5_2>, [x0, #6752]
    str q<p5_0>, [x0, #6736]
    str x<s5_0>, [x0, #6760]
    add v<p2_0>.2d, v<p2_0>.2d, v<p5_0>.2d
    add x<s2_0>, x<s2_0>, x<s5_0>
    add v<p5_0>.2d, v<p2_2>.2d, v<p5_0>.2d
    add x<s5_0>, x<s2_2>, x<s5_0>
    fmov d<middle2>, x<s2_0>
    ins v<middle2>.d[1], x<s5_0>
    movi v<empty_d>.2d, #0
    mov x<empty_s>, #0
    str q<empty_d>, [x0, #10768]
    str x<empty_s>, [x0, #10792]
    add x1, x1, #144
    ldp d<a0>, d<b0>, [x1, #0]
    ldp w<sa0>, w<sb0>, [x1, #32]
    ldp d<a1>, d<b1>, [x1, #48]
    ldp w<sa1>, w<sb1>, [x1, #80]
    ldp d<a2>, d<b2>, [x1, #96]
    ldp w<sa2>, w<sb2>, [x1, #128]
    ldp d<a3>, d<b3>, [x1, #16]
    ldp w<sa3>, w<sb3>, [x1, #40]
    ldp d<a4>, d<b4>, [x1, #64]
    ldp w<sa4>, w<sb4>, [x1, #88]
    ldp d<a5>, d<b5>, [x1, #112]
    ldp w<sa5>, w<sb5>, [x1, #136]
    smull v<p6_0>.2d, v<a0>.2s, v<b0>.2s
    smull x<s6_0>, w<sa0>, w<sb0>
    smull v<p6_1>.2d, v<a1>.2s, v<b2>.2s
    smull x<s6_1>, w<sa1>, w<sb2>
    smull v<p6_2>.2d, v<a3>.2s, v<b3>.2s
    smull x<s6_2>, w<sa3>, w<sb3>
    smull v<p6_3>.2d, v<a4>.2s, v<b5>.2s
    smull x<s6_3>, w<sa4>, w<sb5>
    smlal v<p6_1>.2d, v<a2>.2s, v<b1>.2s
    smaddl x<s6_1>, w<sa2>, w<sb1>, x<s6_1>
    smlal v<p6_3>.2d, v<a5>.2s, v<b4>.2s
    smaddl x<s6_3>, w<sa5>, w<sb4>, x<s6_3>
    umov x<s0_0>, v<middle0>.d[0]
    umov x<s3_0>, v<middle0>.d[1]
    sub v<p0_0>.2d, v<p0_0>.2d, v<p6_0>.2d
    sub x<s0_0>, x<s0_0>, x<s6_0>
    sub v<p3_0>.2d, v<p3_0>.2d, v<p6_1>.2d
    sub x<s3_0>, x<s3_0>, x<s6_1>
    umov x<s0_3>, v<middle_four>.d[0]
    sub v<p0_3>.2d, v<p0_3>.2d, v<p6_3>.2d
    sub x<s0_3>, x<s0_3>, x<s6_3>
    str q<p0_3>, [x0, #4048]
    str x<s0_3>, [x0, #4072]
    sub v<p3_0>.2d, v<p3_0>.2d, v<p6_2>.2d
    sub x<s3_0>, x<s3_0>, x<s6_2>
    str q<p0_0>, [x0, #8064]
    str x<s0_0>, [x0, #8096]
    str q<p3_0>, [x0, #16]
    str x<s3_0>, [x0, #40]
    smull v<p7_0>.2d, v<a0>.2s, v<b1>.2s
    smull x<s7_0>, w<sa0>, w<sb1>
    smull v<p7_1>.2d, v<a2>.2s, v<b2>.2s
    smull x<s7_1>, w<sa2>, w<sb2>
    smull v<p7_2>.2d, v<a3>.2s, v<b4>.2s
    smull x<s7_2>, w<sa3>, w<sb4>
    smull v<p7_3>.2d, v<a5>.2s, v<b5>.2s
    smull x<s7_3>, w<sa5>, w<sb5>
    smlal v<p7_0>.2d, v<a1>.2s, v<b0>.2s
    smaddl x<s7_0>, w<sa1>, w<sb0>, x<s7_0>
    smlal v<p7_2>.2d, v<a4>.2s, v<b3>.2s
    smaddl x<s7_2>, w<sa4>, w<sb3>, x<s7_2>
    umov x<s1_0>, v<middle1>.d[0]
    umov x<s4_0>, v<middle1>.d[1]
    sub v<p1_0>.2d, v<p1_0>.2d, v<p7_0>.2d
    sub x<s1_0>, x<s1_0>, x<s7_0>
    sub v<p4_0>.2d, v<p4_0>.2d, v<p7_1>.2d
    sub x<s4_0>, x<s4_0>, x<s7_1>
    umov x<s1_3>, v<middle_four>.d[1]
    sub v<p1_3>.2d, v<p1_3>.2d, v<p7_3>.2d
    sub x<s1_3>, x<s1_3>, x<s7_3>
    str q<p1_3>, [x0, #5392]
    str x<s1_3>, [x0, #5416]
    sub v<p4_0>.2d, v<p4_0>.2d, v<p7_2>.2d
    sub x<s4_0>, x<s4_0>, x<s7_2>
    str q<p1_0>, [x0, #9408]
    str x<s1_0>, [x0, #9440]
    str q<p4_0>, [x0, #1360]
    str x<s4_0>, [x0, #1384]
    smull v<p8_0>.2d, v<a0>.2s, v<b2>.2s
    smull x<s8_0>, w<sa0>, w<sb2>
    smull v<p8_2>.2d, v<a3>.2s, v<b5>.2s
    smull x<s8_2>, w<sa3>, w<sb5>
    smlal v<p8_0>.2d, v<a1>.2s, v<b1>.2s
    smaddl x<s8_0>, w<sa1>, w<sb1>, x<s8_0>
    smlal v<p8_2>.2d, v<a4>.2s, v<b4>.2s
    smaddl x<s8_2>, w<sa4>, w<sb4>, x<s8_2>
    smlal v<p8_0>.2d, v<a2>.2s, v<b0>.2s
    smaddl x<s8_0>, w<sa2>, w<sb0>, x<s8_0>
    smlal v<p8_2>.2d, v<a5>.2s, v<b3>.2s
    smaddl x<s8_2>, w<sa5>, w<sb3>, x<s8_2>
    umov x<s2_0>, v<middle2>.d[0]
    umov x<s5_0>, v<middle2>.d[1]
    sub v<p2_0>.2d, v<p2_0>.2d, v<p8_0>.2d
    sub x<s2_0>, x<s2_0>, x<s8_0>
    sub v<p5_0>.2d, v<p5_0>.2d, v<p8_2>.2d
    sub x<s5_0>, x<s5_0>, x<s8_2>
    str q<p2_0>, [x0, #10752]
    str x<s2_0>, [x0, #10784]
    str q<p5_0>, [x0, #2704]
    str x<s5_0>, [x0, #2728]
slothy_zone1_end:
    ret
.p2align 4
.Lk4096_project_both:
slothy_zone2_begin:
    ldp q<projection_0>, q<projection_1>, [x1, #0]
    ldp x3, x4, [x1, #32]
    ldp q<projection_2>, q<projection_3>, [x1, #48]
    ldp x5, x6, [x1, #80]
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_2>.2d
    add x4, x4, x5
    add v<projection_2>.2d, v<projection_1>.2d, v<projection_0>.2d
    add x5, x4, x3
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_3>.2d
    add x4, x4, x6
    ldp q<projection_4>, q<projection_5>, [x1, #96]
    ldp x7, x8, [x1, #128]
    sub v<projection_2>.2d, v<projection_2>.2d, v<projection_4>.2d
    sub x5, x5, x7
    sub v<projection_1>.2d, v<projection_1>.2d, v<projection_5>.2d
    sub x4, x4, x8
    ldp q<projection_4>, q<projection_5>, [x1, #144]
    ldp x7, x8, [x1, #176]
    ldp q<projection_6>, q<projection_7>, [x1, #192]
    ldp x9, x10, [x1, #224]
    add v<projection_5>.2d, v<projection_5>.2d, v<projection_6>.2d
    add x8, x8, x9
    add v<projection_6>.2d, v<projection_5>.2d, v<projection_4>.2d
    add x9, x8, x7
    add v<projection_5>.2d, v<projection_5>.2d, v<projection_7>.2d
    add x8, x8, x10
    ldp q<projection_8>, q<projection_9>, [x1, #240]
    ldp x11, x12, [x1, #272]
    sub v<projection_6>.2d, v<projection_6>.2d, v<projection_8>.2d
    sub x9, x9, x11
    sub v<projection_5>.2d, v<projection_5>.2d, v<projection_9>.2d
    sub x8, x8, x12
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_4>.2d
    add x4, x4, x7
    add v<projection_4>.2d, v<projection_1>.2d, v<projection_0>.2d
    add x7, x4, x3
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_5>.2d
    add x4, x4, x8
    add v<projection_3>.2d, v<projection_3>.2d, v<projection_6>.2d
    add x6, x6, x9
    add v<projection_6>.2d, v<projection_3>.2d, v<projection_2>.2d
    add x9, x6, x5
    add v<projection_3>.2d, v<projection_3>.2d, v<projection_7>.2d
    add x6, x6, x10
    ldp q<projection_8>, q<projection_9>, [x1, #288]
    ldp x11, x12, [x1, #320]
    ldp q<projection_10>, q<projection_11>, [x1, #336]
    ldp x13, x14, [x1, #368]
    sub v<projection_4>.2d, v<projection_4>.2d, v<projection_8>.2d
    sub x7, x7, x11
    sub v<projection_3>.2d, v<projection_3>.2d, v<projection_11>.2d
    sub x6, x6, x14
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_10>.2d
    add x12, x12, x13
    add v<projection_8>.2d, v<projection_8>.2d, v<projection_9>.2d
    add x11, x11, x12
    add v<projection_11>.2d, v<projection_11>.2d, v<projection_9>.2d
    add x14, x14, x12
    sub v<projection_6>.2d, v<projection_6>.2d, v<projection_8>.2d
    sub x9, x9, x11
    sub v<projection_1>.2d, v<projection_1>.2d, v<projection_11>.2d
    sub x4, x4, x14
    ldp q<projection_8>, q<projection_9>, [x1, #384]
    ldp x11, x12, [x1, #416]
    add v<projection_6>.2d, v<projection_6>.2d, v<projection_8>.2d
    add x9, x9, x11
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_9>.2d
    add x4, x4, x12
    add x2, x1, #432
    ldp q<projection_8>, q<projection_9>, [x2, #0]
    ldp x11, x12, [x2, #32]
    ldp q<projection_10>, q<projection_11>, [x2, #48]
    ldp x13, x14, [x2, #80]
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_10>.2d
    add x12, x12, x13
    add v<projection_10>.2d, v<projection_9>.2d, v<projection_8>.2d
    add x13, x12, x11
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_11>.2d
    add x12, x12, x14
    ldp q<projection_12>, q<projection_13>, [x2, #96]
    ldp x15, x16, [x2, #128]
    sub v<projection_10>.2d, v<projection_10>.2d, v<projection_12>.2d
    sub x13, x13, x15
    sub v<projection_9>.2d, v<projection_9>.2d, v<projection_13>.2d
    sub x12, x12, x16
    ldp q<projection_12>, q<projection_13>, [x2, #144]
    ldp x15, x16, [x2, #176]
    ldp q<projection_14>, q<projection_15>, [x2, #192]
    ldp x17, x24, [x2, #224]
    add v<projection_13>.2d, v<projection_13>.2d, v<projection_14>.2d
    add x16, x16, x17
    add v<projection_14>.2d, v<projection_13>.2d, v<projection_12>.2d
    add x17, x16, x15
    add v<projection_13>.2d, v<projection_13>.2d, v<projection_15>.2d
    add x16, x16, x24
    ldp q<projection_16>, q<projection_17>, [x2, #240]
    ldp x25, x26, [x2, #272]
    sub v<projection_14>.2d, v<projection_14>.2d, v<projection_16>.2d
    sub x17, x17, x25
    sub v<projection_13>.2d, v<projection_13>.2d, v<projection_17>.2d
    sub x16, x16, x26
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_12>.2d
    add x12, x12, x15
    add v<projection_12>.2d, v<projection_9>.2d, v<projection_8>.2d
    add x15, x12, x11
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_13>.2d
    add x12, x12, x16
    add v<projection_11>.2d, v<projection_11>.2d, v<projection_14>.2d
    add x14, x14, x17
    add v<projection_14>.2d, v<projection_11>.2d, v<projection_10>.2d
    add x17, x14, x13
    add v<projection_11>.2d, v<projection_11>.2d, v<projection_15>.2d
    add x14, x14, x24
    ldp q<projection_16>, q<projection_17>, [x2, #288]
    ldp x25, x26, [x2, #320]
    ldp q<projection_18>, q<projection_19>, [x2, #336]
    ldp x27, x28, [x2, #368]
    sub v<projection_12>.2d, v<projection_12>.2d, v<projection_16>.2d
    sub x15, x15, x25
    sub v<projection_11>.2d, v<projection_11>.2d, v<projection_19>.2d
    sub x14, x14, x28
    add v<projection_17>.2d, v<projection_17>.2d, v<projection_18>.2d
    add x26, x26, x27
    add v<projection_16>.2d, v<projection_16>.2d, v<projection_17>.2d
    add x25, x25, x26
    add v<projection_19>.2d, v<projection_19>.2d, v<projection_17>.2d
    add x28, x28, x26
    sub v<projection_14>.2d, v<projection_14>.2d, v<projection_16>.2d
    sub x17, x17, x25
    sub v<projection_9>.2d, v<projection_9>.2d, v<projection_19>.2d
    sub x12, x12, x28
    ldp q<projection_16>, q<projection_17>, [x2, #384]
    ldp x25, x26, [x2, #416]
    add v<projection_14>.2d, v<projection_14>.2d, v<projection_16>.2d
    add x17, x17, x25
    add v<projection_9>.2d, v<projection_9>.2d, v<projection_17>.2d
    add x12, x12, x26
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_8>.2d
    add x4, x4, x11
    add v<projection_8>.2d, v<projection_1>.2d, v<projection_0>.2d
    add x11, x4, x3
    add v<projection_1>.2d, v<projection_1>.2d, v<projection_9>.2d
    add x4, x4, x12
    add v<projection_3>.2d, v<projection_3>.2d, v<projection_10>.2d
    add x6, x6, x13
    add v<projection_10>.2d, v<projection_3>.2d, v<projection_2>.2d
    add x13, x6, x5
    add v<projection_3>.2d, v<projection_3>.2d, v<projection_11>.2d
    add x6, x6, x14
    add v<projection_5>.2d, v<projection_5>.2d, v<projection_12>.2d
    add x8, x8, x15
    add v<projection_12>.2d, v<projection_5>.2d, v<projection_4>.2d
    add x15, x8, x7
    add v<projection_5>.2d, v<projection_5>.2d, v<projection_13>.2d
    add x8, x8, x16
    add v<projection_7>.2d, v<projection_7>.2d, v<projection_14>.2d
    add x10, x10, x17
    add v<projection_14>.2d, v<projection_7>.2d, v<projection_6>.2d
    add x17, x10, x9
    add v<projection_7>.2d, v<projection_7>.2d, v<projection_15>.2d
    add x10, x10, x24
    str q<projection_2>, [x0, #864]
    str x5, [x23, #432]
    stp q<projection_4>, q<projection_6>, [x0, #-864]
    stp x7, x9, [x23, #-432]
    stp q<projection_9>, q<projection_11>, [x0, #576]
    stp x12, x14, [x23, #288]
    str q<projection_13>, [x0, #880]
    str x16, [x23, #440]
    add x2, x1, #864
    ldp q<projection_0>, q<projection_2>, [x2, #0]
    ldp x3, x5, [x2, #32]
    ldp q<projection_4>, q<projection_6>, [x2, #48]
    ldp x7, x9, [x2, #80]
    add v<projection_2>.2d, v<projection_2>.2d, v<projection_4>.2d
    add x5, x5, x7
    add v<projection_4>.2d, v<projection_2>.2d, v<projection_0>.2d
    add x7, x5, x3
    add v<projection_2>.2d, v<projection_2>.2d, v<projection_6>.2d
    add x5, x5, x9
    ldp q<projection_9>, q<projection_11>, [x2, #96]
    ldp x12, x14, [x2, #128]
    sub v<projection_4>.2d, v<projection_4>.2d, v<projection_9>.2d
    sub x7, x7, x12
    sub v<projection_2>.2d, v<projection_2>.2d, v<projection_11>.2d
    sub x5, x5, x14
    ldp q<projection_9>, q<projection_11>, [x2, #144]
    ldp x12, x14, [x2, #176]
    ldp q<projection_13>, q<projection_15>, [x2, #192]
    ldp x16, x24, [x2, #224]
    add v<projection_11>.2d, v<projection_11>.2d, v<projection_13>.2d
    add x14, x14, x16
    add v<projection_13>.2d, v<projection_11>.2d, v<projection_9>.2d
    add x16, x14, x12
    add v<projection_11>.2d, v<projection_11>.2d, v<projection_15>.2d
    add x14, x14, x24
    ldp q<projection_16>, q<projection_17>, [x2, #240]
    ldp x25, x26, [x2, #272]
    sub v<projection_13>.2d, v<projection_13>.2d, v<projection_16>.2d
    sub x16, x16, x25
    sub v<projection_11>.2d, v<projection_11>.2d, v<projection_17>.2d
    sub x14, x14, x26
    add v<projection_2>.2d, v<projection_2>.2d, v<projection_9>.2d
    add x5, x5, x12
    add v<projection_9>.2d, v<projection_2>.2d, v<projection_0>.2d
    add x12, x5, x3
    add v<projection_2>.2d, v<projection_2>.2d, v<projection_11>.2d
    add x5, x5, x14
    add v<projection_6>.2d, v<projection_6>.2d, v<projection_13>.2d
    add x9, x9, x16
    add v<projection_13>.2d, v<projection_6>.2d, v<projection_4>.2d
    add x16, x9, x7
    add v<projection_6>.2d, v<projection_6>.2d, v<projection_15>.2d
    add x9, x9, x24
    ldp q<projection_16>, q<projection_17>, [x2, #288]
    ldp x25, x26, [x2, #320]
    ldp q<projection_18>, q<projection_19>, [x2, #336]
    ldp x27, x28, [x2, #368]
    sub v<projection_9>.2d, v<projection_9>.2d, v<projection_16>.2d
    sub x12, x12, x25
    sub v<projection_6>.2d, v<projection_6>.2d, v<projection_19>.2d
    sub x9, x9, x28
    sub v<projection_13>.2d, v<projection_13>.2d, v<projection_17>.2d
    sub x16, x16, x26
    sub v<projection_2>.2d, v<projection_2>.2d, v<projection_18>.2d
    sub x5, x5, x27
    ldp q<projection_16>, q<projection_17>, [x2, #384]
    ldp x25, x26, [x2, #416]
    sub v<projection_13>.2d, v<projection_13>.2d, v<projection_16>.2d
    sub x16, x16, x25
    sub v<projection_2>.2d, v<projection_2>.2d, v<projection_17>.2d
    sub x5, x5, x26
    add x2, x1, #1296
    ldp q<projection_16>, q<projection_17>, [x2, #0]
    ldp x25, x26, [x2, #32]
    sub v<projection_13>.2d, v<projection_13>.2d, v<projection_16>.2d
    sub x16, x16, x25
    sub v<projection_2>.2d, v<projection_2>.2d, v<projection_17>.2d
    sub x5, x5, x26
    sub v<projection_8>.2d, v<projection_8>.2d, v<projection_0>.2d
    sub x11, x11, x3
    sub v<projection_10>.2d, v<projection_10>.2d, v<projection_4>.2d
    sub x13, x13, x7
    sub v<projection_12>.2d, v<projection_12>.2d, v<projection_9>.2d
    sub x15, x15, x12
    sub v<projection_14>.2d, v<projection_14>.2d, v<projection_13>.2d
    sub x17, x17, x16
    sub v<projection_1>.2d, v<projection_1>.2d, v<projection_2>.2d
    sub x4, x4, x5
    sub v<projection_3>.2d, v<projection_3>.2d, v<projection_6>.2d
    sub x6, x6, x9
    sub v<projection_5>.2d, v<projection_5>.2d, v<projection_11>.2d
    sub x8, x8, x14
    sub v<projection_7>.2d, v<projection_7>.2d, v<projection_15>.2d
    sub x10, x10, x24
    stp q<projection_8>, q<projection_10>, [x0, #-576]
    stp x11, x13, [x23, #-288]
    stp q<projection_12>, q<projection_14>, [x0, #-288]
    stp x15, x17, [x23, #-144]
    stp q<projection_1>, q<projection_3>, [x0, #0]
    stp x4, x6, [x23, #0]
    stp q<projection_5>, q<projection_7>, [x0, #288]
    stp x8, x10, [x23, #144]
slothy_zone2_end:
    ret
.p2align 4
.Lk4096_project_terminal:
    movi v31.2d, #0
    ldr q0, [x1, #0]
    ldr x3, [x1, #32]
    ldr q1, [x1, #48]
    ldr x4, [x1, #80]
    ldr q2, [x1, #96]
    ldr x5, [x1, #128]
    add v3.2d, v0.2d, v1.2d
    add x6, x3, x4
    sub v2.2d, v3.2d, v2.2d
    sub x5, x6, x5
    ldr q3, [x1, #144]
    ldr x6, [x1, #176]
    ldr q4, [x1, #192]
    ldr x7, [x1, #224]
    ldr q5, [x1, #240]
    ldr x8, [x1, #272]
    add v6.2d, v3.2d, v4.2d
    add x9, x6, x7
    sub v5.2d, v6.2d, v5.2d
    sub x8, x9, x8
    add v1.2d, v1.2d, v3.2d
    add x4, x4, x6
    add v3.2d, v1.2d, v0.2d
    add x6, x4, x3
    add v6.2d, v5.2d, v2.2d
    add x9, x8, x5
    add v1.2d, v1.2d, v4.2d
    add x4, x4, x7
    ldr q7, [x1, #288]
    ldr x10, [x1, #320]
    ldr q8, [x1, #336]
    ldr x11, [x1, #368]
    ldr q9, [x1, #384]
    ldr x12, [x1, #416]
    add v10.2d, v7.2d, v8.2d
    add x13, x10, x11
    sub v9.2d, v10.2d, v9.2d
    sub x12, x13, x12
    sub v3.2d, v3.2d, v7.2d
    sub x6, x6, x10
    sub v6.2d, v6.2d, v9.2d
    sub x9, x9, x12
    sub v1.2d, v1.2d, v8.2d
    sub x4, x4, x11
    ldr q7, [x1, #432]
    ldr x10, [x1, #464]
    ldr q8, [x1, #480]
    ldr x11, [x1, #512]
    ldr q9, [x1, #528]
    ldr x12, [x1, #560]
    add v10.2d, v7.2d, v8.2d
    add x13, x10, x11
    sub v9.2d, v10.2d, v9.2d
    sub x12, x13, x12
    ldr q10, [x1, #576]
    ldr x13, [x1, #608]
    ldr q11, [x1, #624]
    ldr x14, [x1, #656]
    ldr q12, [x1, #672]
    ldr x15, [x1, #704]
    add v13.2d, v10.2d, v11.2d
    add x16, x13, x14
    sub v12.2d, v13.2d, v12.2d
    sub x15, x16, x15
    add v8.2d, v8.2d, v10.2d
    add x11, x11, x13
    add v10.2d, v8.2d, v7.2d
    add x13, x11, x10
    add v13.2d, v12.2d, v9.2d
    add x16, x15, x12
    add v8.2d, v8.2d, v11.2d
    add x11, x11, x14
    ldr q14, [x1, #720]
    ldr x17, [x1, #752]
    ldr q15, [x1, #768]
    ldr x24, [x1, #800]
    ldr q16, [x1, #816]
    ldr x25, [x1, #848]
    add v17.2d, v14.2d, v15.2d
    add x26, x17, x24
    sub v16.2d, v17.2d, v16.2d
    sub x25, x26, x25
    sub v10.2d, v10.2d, v14.2d
    sub x13, x13, x17
    sub v13.2d, v13.2d, v16.2d
    sub x16, x16, x25
    sub v8.2d, v8.2d, v15.2d
    sub x11, x11, x24
    add v1.2d, v1.2d, v7.2d
    add x4, x4, x10
    add v5.2d, v5.2d, v9.2d
    add x8, x8, x12
    add v4.2d, v4.2d, v10.2d
    add x7, x7, x13
    add v7.2d, v1.2d, v0.2d
    add x10, x4, x3
    add v9.2d, v5.2d, v2.2d
    add x12, x8, x5
    add v10.2d, v4.2d, v3.2d
    add x13, x7, x6
    add v14.2d, v13.2d, v6.2d
    add x17, x16, x9
    add v1.2d, v1.2d, v8.2d
    add x4, x4, x11
    add v5.2d, v5.2d, v12.2d
    add x8, x8, x15
    add v4.2d, v4.2d, v11.2d
    add x7, x7, x14
    str q2, [x0, #864]
    str x5, [x23, #432]
    stp q3, q6, [x0, #-864]
    stp x6, x9, [x23, #-432]
    stp q8, q12, [x0, #576]
    stp x11, x15, [x23, #288]
    str q11, [x0, #880]
    str x14, [x23, #440]
    ldr q0, [x1, #864]
    ldr x3, [x1, #896]
    ldr q2, [x1, #912]
    ldr x5, [x1, #944]
    ldr q3, [x1, #960]
    ldr x6, [x1, #992]
    add v6.2d, v0.2d, v2.2d
    add x9, x3, x5
    sub v3.2d, v6.2d, v3.2d
    sub x6, x9, x6
    ldr q6, [x1, #1008]
    ldr x9, [x1, #1040]
    ldr q8, [x1, #1056]
    ldr x11, [x1, #1088]
    ldr q11, [x1, #1104]
    ldr x14, [x1, #1136]
    add v12.2d, v6.2d, v8.2d
    add x15, x9, x11
    sub v11.2d, v12.2d, v11.2d
    sub x14, x15, x14
    add v2.2d, v2.2d, v6.2d
    add x5, x5, x9
    add v6.2d, v2.2d, v0.2d
    add x9, x5, x3
    add v12.2d, v11.2d, v3.2d
    add x15, x14, x6
    add v2.2d, v2.2d, v8.2d
    add x5, x5, x11
    ldr q15, [x1, #1152]
    ldr x24, [x1, #1184]
    ldr q16, [x1, #1200]
    ldr x25, [x1, #1232]
    ldr q17, [x1, #1248]
    ldr x26, [x1, #1280]
    ldr q18, [x1, #1296]
    ldr x27, [x1, #1328]
    add v17.2d, v17.2d, v18.2d
    add x26, x26, x27
    sub v6.2d, v6.2d, v15.2d
    sub x9, x9, x24
    sub v12.2d, v12.2d, v17.2d
    sub x15, x15, x26
    sub v2.2d, v2.2d, v16.2d
    sub x5, x5, x25
    sub v0.2d, v7.2d, v0.2d
    sub x3, x10, x3
    sub v3.2d, v9.2d, v3.2d
    sub x6, x12, x6
    stp q0, q3, [x0, #-576]
    stp x3, x6, [x23, #-288]
    sub v0.2d, v10.2d, v6.2d
    sub x3, x13, x9
    sub v3.2d, v14.2d, v12.2d
    sub x6, x17, x15
    stp q0, q3, [x0, #-288]
    stp x3, x6, [x23, #-144]
    sub v0.2d, v1.2d, v2.2d
    sub x3, x4, x5
    sub v1.2d, v5.2d, v11.2d
    sub x4, x8, x14
    stp q0, q1, [x0, #0]
    stp x3, x4, [x23, #0]
    sub v0.2d, v4.2d, v8.2d
    sub x3, x7, x11
    stp q0, q13, [x0, #288]
    stp x3, x16, [x23, #144]
    ret
.Lk4096_finish:
    mov x4, #0
    mov x7, #0
    mov x9, #0
    mov x11, #0
    add x3, x1, #1728
    ldr x5, [x22, #12096]
    ldr x6, [x22, #12104]
    ldr x8, [x22, #12128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #13440]
    ldr x7, [x22, #13448]
    ldr x8, [x22, #13472]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #14784]
    ldr x6, [x22, #14792]
    ldr x8, [x22, #14816]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #16128]
    ldr x7, [x22, #16136]
    ldr x8, [x22, #16160]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #0]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #8]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #16]
    ubfx x4, x11, #21, #36
    ldr x5, [x22, #17472]
    ldr x6, [x22, #17480]
    ldr x8, [x22, #17504]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #18816]
    ldr x7, [x22, #18824]
    ldr x8, [x22, #18848]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #20160]
    ldr x6, [x22, #20168]
    ldr x8, [x22, #20192]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #21504]
    ldr x7, [x22, #21512]
    ldr x8, [x22, #21536]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #24]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #32]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #40]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #48]
    ubfx x4, x11, #49, #8
    ldr x5, [x22, #22848]
    ldr x6, [x22, #22856]
    ldr x8, [x22, #22880]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #0]
    ldr x8, [x2, #864]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #32]
    ldr x8, [x2, #880]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #64]
    ldr x8, [x2, #896]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #56]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #64]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #72]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x3, #96]
    ldr x8, [x2, #912]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #128]
    ldr x8, [x2, #928]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #160]
    ldr x8, [x2, #944]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #192]
    ldr x8, [x2, #960]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    str x4, [x0, #80]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #88]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #96]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #104]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x3, #224]
    ldr x8, [x2, #976]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #256]
    ldr x8, [x2, #992]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #16]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    str x4, [x0, #112]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    str x4, [x0, #120]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    str x4, [x0, #128]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #48]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #80]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    str x4, [x0, #136]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    str x4, [x0, #144]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    str x4, [x0, #152]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    str x4, [x0, #160]
    ubfx x4, x11, #33, #24
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #112]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #8]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    str x4, [x0, #168]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    str x4, [x0, #176]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    str x4, [x0, #184]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #24]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #40]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #56]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #72]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    str x4, [x0, #192]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    str x4, [x0, #200]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    str x4, [x0, #208]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    str x4, [x0, #216]
    ubfx x4, x11, #25, #32
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #88]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #104]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #120]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #136]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    str x4, [x0, #224]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    str x4, [x0, #232]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    str x4, [x0, #240]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    str x4, [x0, #248]
    ubfx x4, x11, #53, #4
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #144]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #160]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #176]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #192]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    str x4, [x0, #256]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    str x4, [x0, #264]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    str x4, [x0, #272]
    ubfx x4, x11, #17, #40
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #208]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #224]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #240]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #256]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    str x4, [x0, #280]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    str x4, [x0, #288]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    str x4, [x0, #296]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    str x4, [x0, #304]
    ubfx x4, x11, #45, #12
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #272]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #152]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #168]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #184]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    str x4, [x0, #312]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    str x4, [x0, #320]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    str x4, [x0, #328]
    ubfx x4, x11, #9, #48
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #200]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #216]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #232]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #248]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    str x4, [x0, #336]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    str x4, [x0, #344]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    str x4, [x0, #352]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    str x4, [x0, #360]
    ubfx x4, x11, #37, #20
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #264]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #280]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #288]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #304]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    str x4, [x0, #368]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    str x4, [x0, #376]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    str x4, [x0, #384]
    ubfx x4, x11, #1, #56
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #320]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #336]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #352]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #368]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    str x4, [x0, #392]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    str x4, [x0, #400]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    str x4, [x0, #408]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    str x4, [x0, #416]
    ubfx x4, x11, #29, #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #384]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #400]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #416]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #296]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    str x4, [x0, #424]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    str x4, [x0, #432]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    str x4, [x0, #440]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #312]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #328]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #344]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #360]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #456]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #464]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #472]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #376]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #392]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #408]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #424]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #480]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #488]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #496]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #504]
    ubfx x4, x11, #49, #8
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #432]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #448]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #464]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #480]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #512]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #520]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #528]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #496]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #512]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #528]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #544]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    str x4, [x0, #536]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #544]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #552]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #560]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #560]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #440]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #456]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #472]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    str x4, [x0, #568]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    str x4, [x0, #576]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    str x4, [x0, #584]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #488]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #504]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #520]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #536]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    str x4, [x0, #592]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    str x4, [x0, #600]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    str x4, [x0, #608]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    str x4, [x0, #616]
    ubfx x4, x11, #33, #24
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #552]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #568]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #576]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #592]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    str x4, [x0, #624]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    str x4, [x0, #632]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    str x4, [x0, #640]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #608]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #624]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #640]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #656]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    str x4, [x0, #648]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    str x4, [x0, #656]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    str x4, [x0, #664]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    str x4, [x0, #672]
    ubfx x4, x11, #25, #32
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #672]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #688]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #704]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #584]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    str x4, [x0, #680]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    str x4, [x0, #688]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    str x4, [x0, #696]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    str x4, [x0, #704]
    ubfx x4, x11, #53, #4
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #600]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #616]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #632]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #648]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    str x4, [x0, #712]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    str x4, [x0, #720]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    str x4, [x0, #728]
    ubfx x4, x11, #17, #40
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #664]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #680]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #696]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #712]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    str x4, [x0, #736]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    str x4, [x0, #744]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    str x4, [x0, #752]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    str x4, [x0, #760]
    ubfx x4, x11, #45, #12
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #720]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #736]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #752]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #768]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    str x4, [x0, #768]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    str x4, [x0, #776]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    str x4, [x0, #784]
    ubfx x4, x11, #9, #48
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #784]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #800]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #816]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #832]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    str x4, [x0, #792]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    str x4, [x0, #800]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    str x4, [x0, #808]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    str x4, [x0, #816]
    ubfx x4, x11, #37, #20
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #848]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #728]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #744]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #760]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    str x4, [x0, #824]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    str x4, [x0, #832]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    str x4, [x0, #840]
    ubfx x4, x11, #1, #56
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #776]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #792]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #808]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #824]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    str x4, [x0, #848]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    str x4, [x0, #856]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    str x4, [x0, #864]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    str x4, [x0, #872]
    ubfx x4, x11, #29, #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #840]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #856]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #16]
    ldr x8, [x2, #872]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #48]
    ldr x8, [x2, #888]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    str x4, [x0, #880]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    str x4, [x0, #888]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    str x4, [x0, #896]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    ldp x5, x6, [x3, #80]
    ldr x8, [x2, #904]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #112]
    ldr x8, [x2, #920]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #144]
    ldr x8, [x2, #936]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #176]
    ldr x8, [x2, #952]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #912]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #920]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #928]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x3, #208]
    ldr x8, [x2, #968]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #240]
    ldr x8, [x2, #984]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #272]
    ldr x8, [x2, #1000]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #12736]
    ldr x7, [x22, #12744]
    ldr x8, [x22, #12760]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #936]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #944]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #952]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #960]
    ubfx x4, x11, #49, #8
    ldr x5, [x22, #14080]
    ldr x6, [x22, #14088]
    ldr x8, [x22, #14104]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #15424]
    ldr x7, [x22, #15432]
    ldr x8, [x22, #15448]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #16768]
    ldr x6, [x22, #16776]
    ldr x8, [x22, #16792]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #18112]
    ldr x7, [x22, #18120]
    ldr x8, [x22, #18136]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #968]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #976]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #984]
    ubfx x4, x11, #13, #44
    ldr x5, [x22, #19456]
    ldr x6, [x22, #19464]
    ldr x8, [x22, #19480]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #20800]
    ldr x7, [x22, #20808]
    ldr x8, [x22, #20824]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #22144]
    ldr x6, [x22, #22152]
    ldr x8, [x22, #22168]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    lsl x5, x6, #1
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    str x4, [x0, #992]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #1016]
    ret
.Lk4096_return:
    add sp, sp, #3936
    add sp, sp, #6, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.section .rodata
.p2align 4
.Lk4096_round:
    .word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
