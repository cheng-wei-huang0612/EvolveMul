// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: gf/17t2p664m1/fp2/montsqr/ulazy2p_ulazy2p/single/sym/__15.sym.s; SHA-256: f6420020fe170afeb14b3e72cdcf4c4fa82b4d8ae0a9da9eb7078883daa5ea81
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: 03f8da89b9795c0aacc29edf6b65072c4ac22ab1687007ca87ea1f115fa0d2a6
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allow_spills": false, "blend": 90, "delay_penalty": 1, "dual_lead": 0, "fixed_flag_order": false, "flag_order_changes": 115, "graph_driver_sha256": "cf9b79316b1de0fef5d972616f84da9b87d897bbb4f8196c6ae1ca2445e7f560", "model_fallback": {}, "oldest_register": false, "parent_sha256": "86d2128dac9ac8107779506b8678e32bf23dce82fc4f74323310786765a783c7", "peak_live": [28, 32], "pressure_weight": 1, "rank_model_horizon": 177, "replay_scope": "whole arithmetic body with fixed ABI wrapper", "schedule_driver_sha256": "1eea575c6251c64dc30c40b0b390b25c6c96be1936b8487408ba2bd51ebc001d", "schedule_sha256": "dba4da2bb253218acce20a5c342ce8b026cf1bca3e65310969983f0c3240b248", "selfcheck": true, "split": "output coefficient", "stream_reorder": false, "workers": 3}
// Selfcheck passed. Native correctness and speed are recorded in README.md.
// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__15

.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    ldp x3, x4, [x1, #0]
    ldp x5, x6, [x1, #88]
    ldp x9, x10, [x1, #120]
    ldp x11, x12, [x1, #136]
    ldp x7, x8, [x1, #104]
    adds x3, x3, x5
    mvni v12.4S, #192, lsl #24
    adcs x4, x4, x6
    ldp x5, x6, [x1, #16]
    dup v13.2D, x3
    extr x14, x4, x3, #60
    adcs x5, x5, x7
    adcs x6, x6, x8
    ldp x7, x8, [x1, #32]
    adcs x7, x7, x9
    adcs x8, x8, x10
    ldp x9, x10, [x1, #48]
    adcs x9, x9, x11
    adcs x10, x10, x12
    ldp x11, x12, [x1, #64]
    extr x15, x9, x8, #60
    ins v13.d[1], x8
    ushr v14.2D, v13.2D, #30
    uzp1 v13.4S, v13.4S, v14.4S
    dup v14.2D, x14
    ldp x13, x14, [x1, #152]
    and v13.16B, v13.16B, v12.16B
    ins v14.d[1], x15
    adcs x11, x11, x13
    extr x15, x10, x9, #56
    adcs x12, x12, x14
    extr x14, x5, x4, #56
    ldr x13, [x1, #80]
    ushr v15.2D, v14.2D, #30
    uzp1 v14.4S, v14.4S, v15.4S
    dup v15.2D, x14
    ldr x14, [x1, #168]
    and v14.16B, v14.16B, v12.16B
    adc x13, x13, x14
    ins v15.d[1], x15
    extr x14, x6, x5, #52
    adds x3, x3, x8
    extr x15, x11, x10, #52
    ushr v16.2D, v15.2D, #30
    adcs x4, x4, x9
    adcs x5, x5, x10
    ldp x9, x10, [x1, #0]
    uzp1 v15.4S, v15.4S, v16.4S
    dup v16.2D, x14
    and v15.16B, v15.16B, v12.16B
    ldp x17, x19, [x1, #136]
    ldp x20, x21, [x1, #152]
    extr x14, x7, x6, #48
    adcs x6, x6, x11
    ins v16.d[1], x15
    extr x15, x12, x11, #48
    ushr v17.2D, v16.2D, #30
    uzp1 v16.4S, v16.4S, v17.4S
    dup v17.2D, x14
    and v16.16B, v16.16B, v12.16B
    ubfx x14, x7, #44, #20
    adcs x7, x7, x12
    adc x8, xzr, x13
    ins v17.d[1], x15
    extr x15, x13, x12, #44
    ldp x11, x12, [x1, #88]
    ushr v18.2D, v17.2D, #30
    subs x9, x9, x11
    sbcs x10, x10, x12
    ldp x11, x12, [x1, #16]
    uzp1 v17.4S, v17.4S, v18.4S
    dup v18.2D, x14
    ldp x13, x14, [x1, #104]
    and v17.16B, v17.16B, v12.16B
    ins v18.d[1], x15
    ldp x15, x16, [x1, #120]
    sbcs x11, x11, x13
    sbcs x12, x12, x14
    ldp x13, x14, [x1, #32]
    ushr v19.2D, v18.2D, #30
    uzp1 v18.4S, v18.4S, v19.4S
    sbcs x13, x13, x15
    and v12.16B, v18.16B, v12.16B
    sbcs x14, x14, x16
    ldp x15, x16, [x1, #48]
    mvni v18.4S, #192, lsl #24
    sbcs x15, x15, x17
    sbcs x16, x16, x19
    ldp x17, x19, [x1, #64]
    sbcs x17, x17, x20
    sbcs x19, x19, x21
    ldr x20, [x1, #80]
    ldr x21, [x1, #168]
    sbc x20, x20, x21
    subs x9, x9, #2
    sbcs x10, x10, xzr
    sbcs x11, x11, xzr
    sbcs x12, x12, xzr
    sbcs x13, x13, xzr
    dup v19.2D, x9
    sbcs x14, x14, xzr
    extr x21, x10, x9, #60
    sbcs x15, x15, xzr
    sbcs x16, x16, xzr
    extr x22, x15, x14, #60
    sbcs x17, x17, xzr
    ins v19.d[1], x14
    sbcs x19, x19, xzr
    sbc x20, x20, xzr
    ushr v20.2D, v19.2D, #30
    uzp1 v19.4S, v19.4S, v20.4S
    dup v20.2D, x21
    mov x21, #0x22000000
    add x20, x20, x21
    and v19.16B, v19.16B, v18.16B
    extr x21, x11, x10, #56
    adds x9, x9, x14
    ins v20.d[1], x22
    adcs x10, x10, x15
    ldr q0, [x1, #30]
    ldr q1, [x1, #70]
    ldr q10, [x1, #0]
    ldr q11, [x1, #40]
    mvni v2.4S, #192, lsl #24
    ldr q21, [x1, #55]
    ushr v22.2D, v20.2D, #30
    extr x22, x16, x15, #56
    uzp1 v20.4S, v20.4S, v22.4S
    dup v23.2D, x21
    ins v23.d[1], x22
    extr x21, x12, x11, #52
    ushr v22.2D, v23.2D, #30
    extr x22, x17, x16, #52
    and v20.16B, v20.16B, v18.16B
    uzp1 v24.4S, v23.4S, v22.4S
    dup v22.2D, x21
    addp v6.2D, v13.2D, v14.2D
    addp v7.2D, v19.2D, v20.2D
    addp v8.2D, v15.2D, v16.2D
    ext v25.16B, v7.16B, v7.16B, #8
    addp v26.2D, v17.2D, v12.2D
    mul x15, x3, x9
    and v27.16B, v24.16B, v18.16B
    adcs x11, x11, x16
    umull2 v28.2D, v6.4S, v25.4S
    extr x21, x13, x12, #48
    adcs x12, x12, x17
    ins v22.d[1], x22
    extr x22, x19, x17, #48
    umull2 v29.2D, v14.4S, v19.4S
    mul x17, x3, x10
    ushr v23.2D, v22.2D, #30
    umlal v28.2D, v6.2S, v25.2S
    umull2 v3.2D, v13.4S, v19.4S
    uzp1 v22.4S, v22.4S, v23.4S
    dup v23.2D, x21
    ubfx x21, x13, #44, #20
    adcs x13, x13, x19
    and v22.16B, v22.16B, v18.16B
    umlal2 v29.2D, v13.4S, v20.4S
    umulh x23, x4, x10
    adc x14, xzr, x20
    addp v9.2D, v27.2D, v22.2D
    ins v23.d[1], x22
    extr x22, x20, x19, #44
    mul x20, x4, x9
    ushr v24.2D, v23.2D, #30
    uzp1 v23.4S, v23.4S, v24.4S
    dup v24.2D, x21
    and v23.16B, v23.16B, v18.16B
    umulh x19, x3, x10
    adds x17, x17, x20
    umull2 v30.2D, v15.4S, v19.4S
    umulh x21, x4, x9
    ins v24.d[1], x22
    umlal2 v30.2D, v14.4S, v20.4S
    umlal2 v30.2D, v13.4S, v27.4S
    ushr v25.2D, v24.2D, #30
    umulh x16, x3, x9
    adcs x19, x19, x21
    uzp1 v24.4S, v24.4S, v25.4S
    umull v25.2D, v13.2S, v19.2S
    adc x20, xzr, xzr
    and v18.16B, v24.16B, v18.16B
    mul x22, x4, x10
    umull v24.2D, v6.2S, v7.2S
    adds x16, x17, x16
    addp v31.2D, v23.2D, v18.2D
    adcs x17, x19, xzr
    umulh x21, x3, x11
    adc x19, x20, xzr
    sub v24.2D, v24.2D, v25.2D
    sub v24.2D, v24.2D, v3.2D
    usra v24.2D, v25.2D, #30
    mul x20, x3, x11
    orr v25.16B, v25.16B, v25.16B
    sli v25.2D, v24.2D, #30
    adds x20, x20, x22
    adcs x21, x21, x23
    umulh x24, x5, x9
    usra v3.2D, v24.2D, #30
    umull v24.2D, v14.2S, v19.2S
    adc x22, xzr, xzr
    umlal v24.2D, v13.2S, v20.2S
    mul x23, x5, x9
    sub v4.2D, v28.2D, v24.2D
    add v24.2D, v24.2D, v3.2D
    adds x20, x20, x23
    sub v5.2D, v4.2D, v29.2D
    adcs x21, x21, x24
    umulh x24, x4, x11
    umull2 v28.2D, v16.4S, v19.4S
    umull v3.2D, v8.2S, v7.2S
    adc x22, x22, xzr
    adds x17, x20, x17
    usra v5.2D, v24.2D, #30
    sli v25.2D, v24.2D, #60
    adcs x19, x21, x19
    umlal2 v28.2D, v15.4S, v20.4S
    ushr v24.2D, v24.2D, #4
    adc x20, x22, xzr
    umlal2 v3.2D, v6.4S, v7.4S
    mul x21, x3, x12
    usra v29.2D, v5.2D, #30
    umlal2 v28.2D, v14.4S, v27.4S
    sli v24.2D, v5.2D, #26
    umull v4.2D, v15.2S, v19.2S
    umlal v3.2D, v6.2S, v9.2S
    mul x23, x4, x11
    umlal2 v28.2D, v13.4S, v22.4S
    umlal v4.2D, v14.2S, v20.2S
    umlal v4.2D, v13.2S, v27.2S
    umulh x22, x3, x12
    adds x21, x21, x23
    sub v5.2D, v3.2D, v4.2D
    add v3.2D, v4.2D, v29.2D
    umulh x25, x5, x10
    sub v29.2D, v5.2D, v30.2D
    sli v24.2D, v3.2D, #56
    adcs x22, x22, x24
    umull2 v4.2D, v17.4S, v19.4S
    usra v29.2D, v3.2D, #30
    adc x23, xzr, xzr
    mul x24, x5, x10
    ushr v5.2D, v3.2D, #8
    umlal2 v4.2D, v16.4S, v20.4S
    sli v5.2D, v29.2D, #22
    adds x21, x21, x24
    mul x24, x6, x9
    usra v30.2D, v29.2D, #30
    ext v3.16B, v7.16B, v7.16B, #8
    adcs x22, x22, x25
    adc x23, x23, xzr
    umull2 v29.2D, v8.4S, v3.4S
    adds x21, x21, x24
    mul x24, x4, x12
    umlal v29.2D, v8.2S, v3.2S
    ext v3.16B, v9.16B, v9.16B, #8
    umlal2 v4.2D, v15.4S, v27.4S
    umlal2 v29.2D, v6.4S, v3.4S
    umlal v29.2D, v6.2S, v3.2S
    umulh x25, x6, x9
    umull v3.2D, v16.2S, v19.2S
    umlal2 v4.2D, v14.4S, v22.4S
    umlal2 v4.2D, v13.4S, v23.4S
    umlal v3.2D, v15.2S, v20.2S
    adcs x22, x22, x25
    umlal v3.2D, v14.2S, v27.2S
    umulh x25, x4, x12
    adc x23, x23, xzr
    umlal v3.2D, v13.2S, v22.2S
    adds x19, x21, x19
    adcs x20, x22, x20
    mul x22, x3, x13
    sub v29.2D, v29.2D, v3.2D
    adc x21, x23, xzr
    add v3.2D, v3.2D, v30.2D
    umull v30.2D, v17.2S, v19.2S
    sub v29.2D, v29.2D, v28.2D
    umulh x23, x3, x13
    sli v5.2D, v3.2D, #52
    usra v29.2D, v3.2D, #30
    adds x22, x22, x24
    umlal v30.2D, v16.2S, v20.2S
    ushr v3.2D, v3.2D, #12
    umlal v30.2D, v15.2S, v27.2S
    umlal v30.2D, v14.2S, v22.2S
    umlal v30.2D, v13.2S, v23.2S
    sli v3.2D, v29.2D, #18
    adcs x23, x23, x25
    mul x25, x5, x11
    usra v28.2D, v29.2D, #30
    umull v29.2D, v26.2S, v7.2S
    adc x24, xzr, xzr
    umulh x26, x5, x11
    umlal2 v29.2D, v8.4S, v7.4S
    adds x22, x22, x25
    umlal v29.2D, v8.2S, v9.2S
    umlal2 v29.2D, v6.4S, v9.4S
    umlal v29.2D, v6.2S, v31.2S
    mul x25, x6, x10
    adcs x23, x23, x26
    adc x24, x24, xzr
    umulh x26, x6, x10
    sub v29.2D, v29.2D, v30.2D
    add v28.2D, v30.2D, v28.2D
    adds x22, x22, x25
    sub v30.2D, v29.2D, v4.2D
    mul x25, x7, x9
    adcs x23, x23, x26
    adc x24, x24, xzr
    usra v30.2D, v28.2D, #30
    sli v3.2D, v28.2D, #48
    umulh x26, x7, x9
    ushr v29.2D, v28.2D, #16
    adds x22, x22, x25
    usra v4.2D, v30.2D, #30
    sli v29.2D, v30.2D, #14
    ext v28.16B, v7.16B, v7.16B, #8
    adcs x23, x23, x26
    adc x24, x24, xzr
    adds x20, x22, x20
    umull2 v30.2D, v26.4S, v28.4S
    adcs x21, x23, x21
    mul x23, x3, x14
    adc x22, x24, xzr
    umlal v30.2D, v26.2S, v28.2S
    ext v28.16B, v9.16B, v9.16B, #8
    umulh x25, x4, x13
    umlal2 v30.2D, v8.4S, v28.4S
    umlal v30.2D, v8.2S, v28.2S
    ext v28.16B, v31.16B, v31.16B, #8
    mul x24, x4, x13
    umlal2 v30.2D, v6.4S, v28.4S
    umlal v30.2D, v6.2S, v28.2S
    umull v28.2D, v12.2S, v19.2S
    umulh x3, x3, x14
    umull2 v19.2D, v12.4S, v19.4S
    adds x23, x23, x24
    umlal v28.2D, v17.2S, v20.2S
    umulh x26, x5, x12
    umlal v28.2D, v16.2S, v27.2S
    adcs x3, x3, x25
    umlal v28.2D, v15.2S, v22.2S
    adc x24, xzr, xzr
    umlal v28.2D, v14.2S, v23.2S
    umlal v28.2D, v13.2S, v18.2S
    mul x25, x5, x12
    umlal2 v19.2D, v17.4S, v20.4S
    umlal2 v19.2D, v16.4S, v27.4S
    umlal2 v19.2D, v15.4S, v22.4S
    umlal2 v19.2D, v14.4S, v23.4S
    adds x23, x23, x25
    mul x25, x6, x11
    umlal2 v19.2D, v13.4S, v18.4S
    sub v13.2D, v30.2D, v28.2D
    adcs x3, x3, x26
    add v28.2D, v28.2D, v4.2D
    adc x24, x24, xzr
    umull v30.2D, v12.2S, v20.2S
    umulh x26, x6, x11
    adds x23, x23, x25
    sli v29.2D, v28.2D, #44
    sub v13.2D, v13.2D, v19.2D
    umull2 v20.2D, v12.4S, v20.4S
    usra v13.2D, v28.2D, #30
    umlal v30.2D, v17.2S, v27.2S
    mul x25, x7, x10
    umlal v30.2D, v16.2S, v22.2S
    ushr v28.2D, v28.2D, #20
    umlal2 v20.2D, v17.4S, v27.4S
    adcs x3, x3, x26
    umlal2 v20.2D, v16.4S, v22.4S
    adc x24, x24, xzr
    sli v28.2D, v13.2D, #10
    umulh x26, x7, x10
    umlal v30.2D, v15.2S, v23.2S
    adds x23, x23, x25
    usra v19.2D, v13.2D, #30
    umull2 v13.2D, v26.4S, v7.4S
    umlal2 v20.2D, v15.4S, v23.4S
    umlal v30.2D, v14.2S, v18.2S
    mul x25, x8, x9
    umlal v13.2D, v26.2S, v9.2S
    adcs x3, x3, x26
    umlal2 v13.2D, v8.4S, v9.4S
    adc x24, x24, xzr
    umlal v13.2D, v8.2S, v31.2S
    umulh x9, x8, x9
    umlal2 v13.2D, v6.4S, v31.4S
    adds x23, x23, x25
    umlal2 v20.2D, v14.4S, v18.4S
    add v14.2D, v30.2D, v19.2D
    umull2 v19.2D, v12.4S, v27.4S
    sli v28.2D, v14.2D, #40
    umulh x25, x6, x12
    sub v13.2D, v13.2D, v30.2D
    ushr v6.2D, v14.2D, #24
    adcs x3, x3, x9
    umlal2 v19.2D, v17.4S, v22.4S
    adc x9, x24, xzr
    adds x21, x23, x21
    sub v13.2D, v13.2D, v20.2D
    umlal2 v19.2D, v16.4S, v23.4S
    adcs x3, x3, x22
    umlal2 v19.2D, v15.4S, v18.4S
    adc x9, x9, xzr
    mul x22, x4, x14
    usra v13.2D, v14.2D, #30
    umulh x4, x4, x14
    sli v6.2D, v13.2D, #6
    usra v20.2D, v13.2D, #30
    ext v13.16B, v9.16B, v9.16B, #8
    mul x23, x5, x13
    umull2 v14.2D, v26.4S, v13.4S
    umulh x24, x5, x13
    umlal v14.2D, v26.2S, v13.2S
    ext v13.16B, v31.16B, v31.16B, #8
    adds x22, x22, x23
    umlal2 v14.2D, v8.4S, v13.4S
    umlal v14.2D, v8.2S, v13.2S
    umull v13.2D, v12.2S, v27.2S
    adcs x4, x4, x24
    mul x24, x6, x12
    umlal v13.2D, v17.2S, v22.2S
    adc x23, xzr, xzr
    umlal v13.2D, v16.2S, v23.2S
    umlal v13.2D, v15.2S, v18.2S
    adds x22, x22, x24
    mul x24, x7, x11
    adcs x4, x4, x25
    adc x23, x23, xzr
    sub v14.2D, v14.2D, v13.2D
    umulh x25, x7, x11
    add v13.2D, v13.2D, v20.2D
    sub v14.2D, v14.2D, v19.2D
    adds x22, x22, x24
    sli v6.2D, v13.2D, #36
    usra v14.2D, v13.2D, #30
    umull2 v15.2D, v12.4S, v22.4S
    mul x24, x8, x10
    adcs x4, x4, x25
    ushr v7.2D, v13.2D, #28
    umull2 v13.2D, v26.4S, v9.4S
    adc x23, x23, xzr
    umlal2 v15.2D, v17.4S, v23.4S
    umulh x10, x8, x10
    sli v7.2D, v14.2D, #2
    umlal v13.2D, v26.2S, v31.2S
    adds x22, x22, x24
    usra v19.2D, v14.2D, #30
    umlal2 v13.2D, v8.4S, v31.4S
    umull v14.2D, v12.2S, v22.2S
    umlal2 v15.2D, v16.4S, v18.4S
    umulh x24, x7, x12
    adcs x4, x4, x10
    umlal v14.2D, v17.2S, v23.2S
    adc x10, x23, xzr
    adds x3, x22, x3
    umlal v14.2D, v16.2S, v18.2S
    mul x22, x6, x13
    adcs x4, x4, x9
    umull2 v16.2D, v12.4S, v23.4S
    adc x9, x10, xzr
    mul x10, x5, x14
    sub v13.2D, v13.2D, v14.2D
    add v14.2D, v14.2D, v19.2D
    umlal2 v16.2D, v17.4S, v18.4S
    sub v13.2D, v13.2D, v15.2D
    sli v7.2D, v14.2D, #32
    umulh x5, x5, x14
    adds x10, x10, x22
    usra v13.2D, v14.2D, #30
    umulh x23, x6, x13
    sli v7.2D, v13.2D, #62
    adcs x5, x5, x23
    usra v15.2D, v13.2D, #30
    mul x23, x7, x12
    ushr v8.2D, v13.2D, #2
    adc x22, xzr, xzr
    ext v13.16B, v31.16B, v31.16B, #8
    umull2 v14.2D, v26.4S, v13.4S
    adds x10, x10, x23
    mul x23, x8, x11
    adcs x5, x5, x24
    adc x22, x22, xzr
    umlal v14.2D, v26.2S, v13.2S
    umulh x11, x8, x11
    umull v13.2D, v12.2S, v23.2S
    adds x10, x10, x23
    adcs x5, x5, x11
    adc x11, x22, xzr
    umulh x22, x7, x13
    umlal v13.2D, v17.2S, v18.2S
    adds x4, x10, x4
    adcs x5, x5, x9
    adc x9, x11, xzr
    mul x11, x7, x13
    sub v14.2D, v14.2D, v13.2D
    add v13.2D, v13.2D, v15.2D
    sub v14.2D, v14.2D, v16.2D
    mul x10, x6, x14
    sli v8.2D, v13.2D, #28
    usra v14.2D, v13.2D, #30
    umull2 v13.2D, v26.4S, v31.4S
    umulh x6, x6, x14
    usra v16.2D, v14.2D, #30
    adds x10, x10, x11
    sli v8.2D, v14.2D, #58
    ushr v9.2D, v14.2D, #6
    umull v14.2D, v12.2S, v18.2S
    umull2 v12.2D, v12.4S, v18.4S
    adcs x6, x6, x22
    mul x22, x8, x12
    adc x11, xzr, xzr
    sub v13.2D, v13.2D, v14.2D
    add v14.2D, v14.2D, v16.2D
    umulh x12, x8, x12
    sub v13.2D, v13.2D, v12.2D
    adds x10, x10, x22
    sli v9.2D, v14.2D, #24
    usra v13.2D, v14.2D, #30
    adcs x6, x6, x12
    umulh x12, x8, x13
    adc x11, x11, xzr
    adds x5, x10, x5
    adcs x6, x6, x9
    adc x9, x11, xzr
    ushr v4.2D, v13.2D, #10
    mul x10, x7, x14
    sli v9.2D, v13.2D, #54
    usra v12.2D, v13.2D, #30
    mul x11, x8, x13
    umov x13, v3.d[0]
    sli v4.2D, v12.2D, #20
    umulh x7, x7, x14
    adds x10, x10, x11
    mul x8, x8, x14
    umov x14, v29.d[0]
    adc x7, x7, x12
    adds x6, x10, x6
    umov x10, v24.d[0]
    adc x7, x7, x9
    adds x7, x8, x7
    umov x8, v25.d[0]
    umov x12, v5.d[0]
    subs x9, x15, x8
    umov x15, v28.d[0]
    sbcs x11, x16, x10
    umov x16, v6.d[0]
    sbcs x12, x17, x12
    umov x17, v24.d[1]
    sbcs x13, x19, x13
    umov x25, v8.d[1]
    sbcs x14, x20, x14
    umov x19, v5.d[1]
    sbcs x15, x21, x15
    sbcs x3, x3, x16
    umov x16, v7.d[0]
    umov x27, v4.d[1]
    sbcs x4, x4, x16
    umov x16, v8.d[0]
    umov x20, v3.d[1]
    sbcs x5, x5, x16
    umov x16, v9.d[0]
    umov x21, v29.d[1]
    sbcs x6, x6, x16
    umov x16, v25.d[1]
    umov x24, v7.d[1]
    sbc x7, x7, xzr
    umov x22, v28.d[1]
    subs x9, x9, x16
    umov x23, v6.d[1]
    sbcs x11, x11, x17
    umov x26, v9.d[1]
    sbcs x12, x12, x19
    sbcs x13, x13, x20
    sbcs x14, x14, x21
    sbcs x15, x15, x22
    sbcs x3, x3, x23
    sbcs x4, x4, x24
    sbcs x5, x5, x25
    sbcs x6, x6, x26
    sbc x7, x7, x27
    adds x15, x16, x15
    adcs x3, x17, x3
    adcs x4, x19, x4
    adcs x5, x20, x5
    adcs x6, x21, x6
    adcs x7, x22, x7
    umov x22, v5.d[0]
    adcs x16, x23, xzr
    umov x23, v3.d[0]
    adcs x17, x24, xzr
    umov x24, v29.d[0]
    adcs x19, x25, xzr
    umov x25, v28.d[0]
    adcs x20, x26, xzr
    mov x26, #0x11000000
    adc x21, x27, xzr
    mul x27, x8, x26
    adds x9, x25, x9
    umov x25, v6.d[0]
    adcs x11, x25, x11
    umov x25, v7.d[0]
    umulh x8, x8, x26
    adcs x12, x25, x12
    umov x25, v8.d[0]
    adcs x13, x25, x13
    umov x25, v9.d[0]
    mul x28, x10, x26
    adcs x14, x25, x14
    adc x25, xzr, xzr
    umulh x10, x10, x26
    adds x8, x28, x8
    mul x28, x22, x26
    umulh x22, x22, x26
    adcs x10, x28, x10
    mul x28, x23, x26
    umulh x23, x23, x26
    adcs x22, x28, x22
    mul x28, x24, x26
    umulh x24, x24, x26
    adcs x23, x28, x23
    mul x28, x9, x26
    umulh x9, x9, x26
    adcs x24, x28, x24
    mul x28, x11, x26
    umulh x11, x11, x26
    adcs x9, x28, x9
    mul x28, x12, x26
    umulh x12, x12, x26
    adcs x11, x28, x11
    mul x28, x13, x26
    umulh x13, x13, x26
    adcs x12, x28, x12
    mul x28, x14, x26
    umulh x14, x14, x26
    adcs x13, x28, x13
    ldp x2, x28, [x1, #64]
    zip1 v19.2D, v0.2D, v1.2D
    zip2 v17.2D, v0.2D, v1.2D
    ldr q15, [x1, #15]
    mul x25, x25, x26
    adc x14, x25, x14
    ldp x26, x25, [x1, #16]
    adds x15, x27, x15
    adcs x3, x8, x3
    ldp x27, x8, [x1, #32]
    ushr v18.2D, v19.2D, #60
    adcs x4, x10, x4
    fmov d0, x3
    ldp x3, x10, [x1, #0]
    adcs x5, x22, x5
    adcs x6, x23, x6
    ldp x22, x23, [x1, #48]
    sli v18.2D, v17.2D, #4
    zip1 v17.2D, v15.2D, v21.2D
    fmov d1, x5
    ldr x5, [x1, #80]
    zip2 v15.2D, v15.2D, v21.2D
    adcs x7, x24, x7
    mov x24, #0xfffff
    adcs x16, x9, x16
    ins v0.d[1], x4
    fmov d30, x7
    adcs x9, x11, x17
    adcs x4, x12, x19
    ins v1.d[1], x6
    fmov d3, x9
    adcs x11, x13, x20
    and x13, x15, #0xffffffffff
    adc x12, x14, x21
    adds x3, x3, x8
    ldp x7, x17, [x1, #136]
    ushr v16.2D, v17.2D, #60
    adcs x19, x10, x22
    ldp x6, x9, [x1, #152]
    adcs x20, x26, x23
    ldp x14, x10, [x1, #88]
    sli v16.2D, v15.2D, #4
    zip1 v15.2D, v10.2D, v11.2D
    adcs x21, x25, x2
    ldr x8, [x1, #168]
    zip2 v13.2D, v10.2D, v11.2D
    adcs x22, x27, x28
    ldp x23, x26, [x1, #104]
    ushr v14.2D, v15.2D, #60
    adc x2, xzr, x5
    ldr q20, [x1, #128]
    ldr q21, [x1, #103]
    sli v14.2D, v13.2D, #4
    ldr q22, [x1, #143]
    ushr v13.2D, v15.2D, #30
    uzp1 v13.4S, v15.4S, v13.4S
    ushr v15.2D, v14.2D, #30
    zip1 v23.2D, v21.2D, v22.2D
    zip2 v21.2D, v21.2D, v22.2D
    uzp1 v14.4S, v14.4S, v15.4S
    ushr v15.2D, v17.2D, #30
    uzp1 v15.4S, v17.4S, v15.4S
    ushr v17.2D, v16.2D, #30
    ldr q24, [x1, #158]
    mov x25, #0xfffff
    ushr v22.2D, v23.2D, #60
    and v14.16B, v14.16B, v2.16B
    uzp1 v16.4S, v16.4S, v17.4S
    ushr v17.2D, v19.2D, #30
    and v13.16B, v13.16B, v2.16B
    sli v22.2D, v21.2D, #4
    uzp1 v17.4S, v19.4S, v17.4S
    ushr v19.2D, v18.2D, #30
    and v16.16B, v16.16B, v2.16B
    and v17.16B, v17.16B, v2.16B
    uzp1 v18.4S, v18.4S, v19.4S
    ldr q19, [x1, #88]
    and v15.16B, v15.16B, v2.16B
    zip1 v21.2D, v19.2D, v20.2D
    zip2 v19.2D, v19.2D, v20.2D
    addp v6.2D, v13.2D, v14.2D
    ushr v20.2D, v21.2D, #60
    ins v2.s[0], w24
    ldp x28, x27, [x1, #120]
    sli v20.2D, v19.2D, #4
    ins v2.s[2], wzr
    ushr v19.2D, v21.2D, #30
    uzp1 v19.4S, v21.4S, v19.4S
    ushr v21.2D, v20.2D, #30
    adds x5, x14, x27
    and v12.16B, v18.16B, v2.16B
    mvni v18.4S, #192, lsl #24
    adcs x10, x10, x7
    adcs x24, x23, x17
    uzp1 v20.4S, v20.4S, v21.4S
    ushr v21.2D, v23.2D, #30
    umulh x14, x3, x5
    adcs x27, x26, x6
    and v19.16B, v19.16B, v18.16B
    uzp1 v21.4S, v23.4S, v21.4S
    ldr q23, [x1, #118]
    adcs x7, x28, x9
    adc x17, xzr, x8
    and v20.16B, v20.16B, v18.16B
    zip1 v25.2D, v23.2D, v24.2D
    mul x23, x3, x10
    addp v7.2D, v19.2D, v20.2D
    addp v8.2D, v15.2D, v16.2D
    zip2 v23.2D, v23.2D, v24.2D
    ext v24.16B, v7.16B, v7.16B, #8
    addp v10.2D, v17.2D, v12.2D
    mul x26, x19, x5
    and v21.16B, v21.16B, v18.16B
    umull2 v28.2D, v14.4S, v19.4S
    umull2 v27.2D, v6.4S, v24.4S
    umull2 v26.2D, v13.4S, v19.4S
    umlal2 v28.2D, v13.4S, v20.4S
    adds x6, x23, x26
    umlal v27.2D, v6.2S, v24.2S
    ushr v24.2D, v25.2D, #60
    umulh x1, x3, x10
    sli v24.2D, v23.2D, #4
    ushr v23.2D, v22.2D, #30
    mul x28, x19, x10
    uzp1 v22.4S, v22.4S, v23.4S
    ushr v23.2D, v25.2D, #30
    uzp1 v23.4S, v25.4S, v23.4S
    and v22.16B, v22.16B, v18.16B
    ushr v25.2D, v24.2D, #30
    and v23.16B, v23.16B, v18.16B
    ins v18.s[0], w25
    umulh x9, x19, x5
    uzp1 v24.4S, v24.4S, v25.4S
    addp v9.2D, v21.2D, v22.2D
    umull v25.2D, v13.2S, v19.2S
    mul x8, x3, x5
    adcs x23, x1, x9
    adc x26, xzr, xzr
    ins v18.s[2], wzr
    adds x25, x6, x14
    adcs x1, x23, xzr
    umulh x23, x19, x10
    and v18.16B, v24.16B, v18.16B
    umull v24.2D, v6.2S, v7.2S
    adc x9, x26, xzr
    addp v11.2D, v23.2D, v18.2D
    umulh x14, x3, x24
    sub v24.2D, v24.2D, v25.2D
    umull2 v29.2D, v15.4S, v19.4S
    sub v24.2D, v24.2D, v26.2D
    mul x6, x3, x24
    umlal2 v29.2D, v14.4S, v20.4S
    umlal2 v29.2D, v13.4S, v21.4S
    usra v24.2D, v25.2D, #30
    orr v25.16B, v25.16B, v25.16B
    umulh x26, x20, x5
    adds x28, x6, x28
    adcs x6, x14, x23
    usra v26.2D, v24.2D, #30
    sli v25.2D, v24.2D, #30
    umull v24.2D, v14.2S, v19.2S
    adc x14, xzr, xzr
    mul x23, x20, x5
    umlal v24.2D, v13.2S, v20.2S
    adds x23, x28, x23
    mul x28, x19, x24
    sub v27.2D, v27.2D, v24.2D
    add v24.2D, v24.2D, v26.2D
    adcs x26, x6, x26
    umull v26.2D, v8.2S, v7.2S
    adc x6, x14, xzr
    adds x14, x23, x1
    sub v27.2D, v27.2D, v28.2D
    sli v25.2D, v24.2D, #60
    umulh x1, x19, x24
    adcs x23, x26, x9
    umull2 v31.2D, v16.4S, v19.4S
    adc x26, x6, xzr
    usra v27.2D, v24.2D, #30
    umlal2 v26.2D, v6.4S, v7.4S
    ushr v24.2D, v24.2D, #4
    umlal v26.2D, v6.2S, v9.2S
    mul x9, x3, x27
    umlal2 v31.2D, v15.4S, v20.4S
    usra v28.2D, v27.2D, #30
    sli v24.2D, v27.2D, #26
    umull v27.2D, v15.2S, v19.2S
    umlal2 v31.2D, v14.4S, v21.4S
    umulh x6, x3, x27
    adds x28, x9, x28
    umlal2 v31.2D, v13.4S, v22.4S
    umlal v27.2D, v14.2S, v20.2S
    umlal v27.2D, v13.2S, v21.2S
    adcs x9, x6, x1
    sub v26.2D, v26.2D, v27.2D
    mul x1, x20, x10
    adc x6, xzr, xzr
    add v27.2D, v27.2D, v28.2D
    sub v26.2D, v26.2D, v29.2D
    add x13, x13, x13, lsl    #4
    lsr x15, x15, #40
    add x15, x15, x15, lsl    #4
    fmov d4, x11
    umulh x11, x20, x10
    umull2 v5.2D, v17.4S, v19.4S
    adds x1, x28, x1
    usra v26.2D, v27.2D, #30
    sli v24.2D, v27.2D, #56
    ushr v27.2D, v27.2D, #8
    mul x28, x21, x5
    adcs x11, x9, x11
    sli v27.2D, v26.2D, #22
    usra v29.2D, v26.2D, #30
    adc x9, x6, xzr
    ext v26.16B, v7.16B, v7.16B, #8
    adds x6, x1, x28
    umull2 v28.2D, v8.4S, v26.4S
    mul x1, x19, x27
    umlal v28.2D, v8.2S, v26.2S
    ext v26.16B, v9.16B, v9.16B, #8
    umulh x28, x21, x5
    umlal2 v28.2D, v6.4S, v26.4S
    umlal v28.2D, v6.2S, v26.2S
    umull v26.2D, v16.2S, v19.2S
    adcs x11, x11, x28
    umulh x28, x19, x27
    umlal2 v5.2D, v16.4S, v20.4S
    adc x9, x9, xzr
    umlal2 v5.2D, v15.4S, v21.4S
    umlal v26.2D, v15.2S, v20.2S
    adds x23, x6, x23
    umlal v26.2D, v14.2S, v21.2S
    adcs x6, x11, x26
    mul x11, x3, x7
    umlal v26.2D, v13.2S, v22.2S
    adc x26, x9, xzr
    umlal2 v5.2D, v14.4S, v22.4S
    umlal2 v5.2D, v13.4S, v23.4S
    umulh x9, x3, x7
    sub v28.2D, v28.2D, v26.2D
    add v26.2D, v26.2D, v29.2D
    umull v29.2D, v17.2S, v19.2S
    sub v28.2D, v28.2D, v31.2D
    sli v27.2D, v26.2D, #52
    adds x1, x11, x1
    usra v28.2D, v26.2D, #30
    umlal v29.2D, v16.2S, v20.2S
    umulh x11, x20, x24
    adcs x28, x9, x28
    ushr v26.2D, v26.2D, #12
    umlal v29.2D, v15.2S, v21.2S
    adc x9, xzr, xzr
    umlal v29.2D, v14.2S, v22.2S
    usra v31.2D, v28.2D, #30
    sli v26.2D, v28.2D, #18
    umull v28.2D, v10.2S, v7.2S
    umlal v29.2D, v13.2S, v23.2S
    add x15, x15, x13, lsr    #40
    lsl x13, x13, #24
    ins v30.d[1], x16
    mul x16, x20, x24
    umlal2 v28.2D, v8.4S, v7.4S
    umlal v28.2D, v8.2S, v9.2S
    umlal2 v28.2D, v6.4S, v9.4S
    adds x1, x1, x16
    mul x16, x21, x10
    umlal v28.2D, v6.2S, v11.2S
    adcs x11, x28, x11
    umulh x28, x21, x10
    adc x9, x9, xzr
    adds x1, x1, x16
    sub v28.2D, v28.2D, v29.2D
    add v29.2D, v29.2D, v31.2D
    mul x16, x22, x5
    adcs x11, x11, x28
    sub v28.2D, v28.2D, v5.2D
    sli v26.2D, v29.2D, #48
    adc x28, x9, xzr
    umulh x9, x22, x5
    usra v28.2D, v29.2D, #30
    adds x1, x1, x16
    ushr v29.2D, v29.2D, #16
    adcs x16, x11, x9
    usra v5.2D, v28.2D, #30
    adc x11, x28, xzr
    adds x9, x1, x6
    umulh x28, x19, x7
    sli v29.2D, v28.2D, #14
    ext v28.16B, v7.16B, v7.16B, #8
    adcs x1, x16, x26
    adc x6, x11, xzr
    umull2 v2.2D, v10.4S, v28.4S
    mul x16, x19, x7
    umlal v2.2D, v10.2S, v28.2S
    ext v28.16B, v9.16B, v9.16B, #8
    umlal2 v2.2D, v8.4S, v28.4S
    mul x26, x3, x17
    umlal v2.2D, v8.2S, v28.2S
    ext v28.16B, v11.16B, v11.16B, #8
    umulh x3, x3, x17
    adds x11, x26, x16
    umlal2 v2.2D, v6.4S, v28.4S
    umlal v2.2D, v6.2S, v28.2S
    umull v28.2D, v12.2S, v19.2S
    umulh x26, x20, x27
    umull2 v19.2D, v12.4S, v19.4S
    adcs x3, x3, x28
    adc x16, xzr, xzr
    umlal v28.2D, v17.2S, v20.2S
    umlal2 v19.2D, v17.4S, v20.4S
    mul x28, x20, x27
    umlal v28.2D, v16.2S, v21.2S
    umlal2 v19.2D, v16.4S, v21.4S
    umlal v28.2D, v15.2S, v22.2S
    adds x11, x11, x28
    mul x28, x21, x24
    umlal v28.2D, v14.2S, v23.2S
    adcs x3, x3, x26
    umlal v28.2D, v13.2S, v18.2S
    adc x26, x16, xzr
    umlal2 v19.2D, v15.4S, v22.4S
    umulh x16, x21, x24
    adds x11, x11, x28
    umlal2 v19.2D, v14.4S, v23.4S
    umlal2 v19.2D, v13.4S, v18.4S
    sub v13.2D, v2.2D, v28.2D
    add v28.2D, v28.2D, v5.2D
    mul x28, x22, x10
    sli v29.2D, v28.2D, #44
    adcs x3, x3, x16
    umull v31.2D, v12.2S, v20.2S
    sub v13.2D, v13.2D, v19.2D
    umulh x16, x22, x10
    umull2 v20.2D, v12.4S, v20.4S
    adc x26, x26, xzr
    adds x11, x11, x28
    usra v13.2D, v28.2D, #30
    umlal v31.2D, v17.2S, v21.2S
    ushr v28.2D, v28.2D, #20
    umlal2 v20.2D, v17.4S, v21.4S
    mul x28, x2, x5
    umlal v31.2D, v16.2S, v22.2S
    adcs x3, x3, x16
    umlal2 v20.2D, v16.4S, v22.4S
    sli v28.2D, v13.2D, #10
    adc x16, x26, xzr
    umlal v31.2D, v15.2S, v23.2S
    umulh x26, x2, x5
    usra v19.2D, v13.2D, #30
    umull2 v13.2D, v10.4S, v7.4S
    adds x5, x11, x28
    umlal2 v20.2D, v15.4S, v23.4S
    umlal v31.2D, v14.2S, v18.2S
    umlal v13.2D, v10.2S, v9.2S
    umulh x11, x21, x27
    umlal2 v13.2D, v8.4S, v9.4S
    adcs x3, x3, x26
    umlal v13.2D, v8.2S, v11.2S
    adc x28, x16, xzr
    adds x26, x5, x1
    umlal2 v13.2D, v6.4S, v11.4S
    adcs x3, x3, x6
    mul x16, x20, x7
    umlal2 v20.2D, v14.4S, v18.4S
    add v14.2D, v31.2D, v19.2D
    adc x1, x28, xzr
    umull2 v19.2D, v12.4S, v21.4S
    sli v28.2D, v14.2D, #40
    mul x5, x19, x17
    sub v13.2D, v13.2D, v31.2D
    ushr v6.2D, v14.2D, #24
    umlal2 v19.2D, v17.4S, v22.4S
    sub v13.2D, v13.2D, v20.2D
    umulh x6, x19, x17
    umlal2 v19.2D, v16.4S, v23.4S
    adds x28, x5, x16
    umlal2 v19.2D, v15.4S, v18.4S
    usra v13.2D, v14.2D, #30
    umulh x19, x20, x7
    sli v6.2D, v13.2D, #6
    adcs x16, x6, x19
    usra v20.2D, v13.2D, #30
    ext v13.16B, v9.16B, v9.16B, #8
    mul x5, x21, x27
    adc x19, xzr, xzr
    umull2 v14.2D, v10.4S, v13.4S
    adds x6, x28, x5
    mul x28, x22, x24
    umlal v14.2D, v10.2S, v13.2S
    adcs x5, x16, x11
    ext v13.16B, v11.16B, v11.16B, #8
    adc x11, x19, xzr
    umlal2 v14.2D, v8.4S, v13.4S
    umulh x16, x22, x24
    adds x19, x6, x28
    umlal v14.2D, v8.2S, v13.2S
    umull v13.2D, v12.2S, v21.2S
    mul x28, x2, x10
    adcs x6, x5, x16
    umlal v13.2D, v17.2S, v22.2S
    adc x16, x11, xzr
    umlal v13.2D, v16.2S, v23.2S
    umlal v13.2D, v15.2S, v18.2S
    umulh x10, x2, x10
    adds x5, x19, x28
    umull2 v15.2D, v12.4S, v22.4S
    sub v14.2D, v14.2D, v13.2D
    add v13.2D, v13.2D, v20.2D
    adcs x11, x6, x10
    umlal2 v15.2D, v17.4S, v23.4S
    umulh x19, x22, x27
    sub v14.2D, v14.2D, v19.2D
    adc x10, x16, xzr
    adds x3, x5, x3
    umlal2 v15.2D, v16.4S, v18.4S
    sli v6.2D, v13.2D, #36
    adcs x28, x11, x1
    ushr v7.2D, v13.2D, #28
    adc x6, x10, xzr
    umulh x16, x21, x7
    usra v14.2D, v13.2D, #30
    umull2 v13.2D, v10.4S, v9.4S
    umlal v13.2D, v10.2S, v11.2S
    mul x10, x20, x17
    sli v7.2D, v14.2D, #2
    umlal2 v13.2D, v8.4S, v11.4S
    usra v19.2D, v14.2D, #30
    umull v14.2D, v12.2S, v22.2S
    mul x5, x21, x7
    umlal v14.2D, v17.2S, v23.2S
    umlal v14.2D, v16.2S, v18.2S
    umulh x1, x20, x17
    umull2 v16.2D, v12.4S, v23.4S
    adds x10, x10, x5
    sub v13.2D, v13.2D, v14.2D
    add v14.2D, v14.2D, v19.2D
    umlal2 v16.2D, v17.4S, v18.4S
    adcs x5, x1, x16
    mul x11, x22, x27
    sub v13.2D, v13.2D, v15.2D
    adc x20, xzr, xzr
    adds x10, x10, x11
    mul x1, x2, x24
    sli v7.2D, v14.2D, #32
    adcs x5, x5, x19
    usra v13.2D, v14.2D, #30
    adc x16, x20, xzr
    umulh x11, x2, x24
    adds x10, x10, x1
    sli v7.2D, v13.2D, #62
    ushr v8.2D, v13.2D, #2
    usra v15.2D, v13.2D, #30
    ext v13.16B, v11.16B, v11.16B, #8
    adcs x5, x5, x11
    adc x11, x16, xzr
    adds x19, x10, x28
    mul x10, x21, x17
    umull2 v14.2D, v10.4S, v13.4S
    adcs x5, x5, x6
    adc x20, x11, xzr
    umlal v14.2D, v10.2S, v13.2S
    umulh x6, x21, x17
    umull v13.2D, v12.2S, v23.2S
    umlal v13.2D, v17.2S, v18.2S
    mul x11, x22, x7
    umulh x24, x22, x7
    adds x10, x10, x11
    sub v14.2D, v14.2D, v13.2D
    add v13.2D, v13.2D, v15.2D
    sub v14.2D, v14.2D, v16.2D
    sli v8.2D, v13.2D, #28
    adcs x6, x6, x24
    mul x1, x2, x27
    usra v14.2D, v13.2D, #30
    umull2 v13.2D, v10.4S, v11.4S
    adc x11, xzr, xzr
    umulh x16, x2, x27
    adds x10, x10, x1
    ushr v9.2D, v14.2D, #6
    sli v8.2D, v14.2D, #58
    usra v16.2D, v14.2D, #30
    umull v14.2D, v12.2S, v18.2S
    umull2 v12.2D, v12.4S, v18.4S
    adcs x6, x6, x16
    umulh x28, x2, x7
    adc x11, x11, xzr
    adds x5, x10, x5
    mul x10, x22, x17
    sub v13.2D, v13.2D, v14.2D
    add v14.2D, v14.2D, v16.2D
    adcs x6, x6, x20
    adc x21, x11, xzr
    sub v13.2D, v13.2D, v12.2D
    sli v9.2D, v14.2D, #24
    mul x11, x2, x7
    usra v13.2D, v14.2D, #30
    umov x24, v26.d[0]
    umulh x7, x22, x17
    adds x10, x10, x11
    sli v9.2D, v13.2D, #54
    usra v12.2D, v13.2D, #30
    ushr v10.2D, v13.2D, #10
    mul x27, x2, x17
    adc x7, x7, x28
    adds x6, x10, x6
    umov x1, v27.d[0]
    adc x7, x7, x21
    umov x10, v24.d[0]
    sli v10.2D, v12.2D, #20
    adds x7, x27, x7
    adds x12, x12, x13
    umov x16, v25.d[0]
    umov x20, v29.d[0]
    adc x13, x15, xzr
    subs x22, x8, x16
    umov x15, v28.d[0]
    sbcs x11, x25, x10
    umov x17, v6.d[0]
    sbcs x2, x14, x1
    umov x28, v24.d[1]
    sbcs x21, x23, x24
    dup v5.2D, x13
    ins v3.d[1], x4
    ins v4.d[1], x12
    umov x27, v27.d[1]
    sbcs x14, x9, x20
    umov x8, v5.d[0]
    str q1, [x0, #16]
    str q0, [x0, #0]
    umov x20, v26.d[1]
    sbcs x15, x26, x15
    sbcs x3, x3, x17
    umov x25, v7.d[0]
    umov x1, v28.d[1]
    sbcs x4, x19, x25
    umov x23, v8.d[0]
    umov x24, v6.d[1]
    sbcs x5, x5, x23
    umov x13, v9.d[0]
    umov x12, v7.d[1]
    sbcs x6, x6, x13
    umov x9, v25.d[1]
    str q30, [x0, #32]
    sbc x7, x7, xzr
    umov x25, v8.d[1]
    umov x26, v29.d[1]
    subs x17, x22, x9
    umov x19, v9.d[1]
    sbcs x11, x11, x28
    umov x23, v10.d[1]
    sbcs x13, x2, x27
    sbcs x22, x21, x20
    sbcs x14, x14, x26
    sbcs x15, x15, x1
    str q3, [x0, #48]
    sbcs x3, x3, x24
    sbcs x4, x4, x12
    sbcs x5, x5, x25
    sbcs x6, x6, x19
    sbc x7, x7, x23
    adds x15, x9, x15
    adcs x3, x28, x3
    adcs x4, x27, x4
    adcs x5, x20, x5
    adcs x6, x26, x6
    adcs x7, x1, x7
    umov x2, v27.d[0]
    str q4, [x0, #64]
    adcs x21, x24, xzr
    umov x9, v26.d[0]
    adcs x28, x12, xzr
    umov x24, v29.d[0]
    adcs x27, x25, xzr
    umov x25, v28.d[0]
    adcs x20, x19, xzr
    mov x26, #0x11000000
    adc x1, x23, xzr
    adds x12, x25, x17
    umov x25, v6.d[0]
    mul x19, x16, x26
    adcs x11, x25, x11
    umov x25, v7.d[0]
    umulh x23, x16, x26
    adcs x17, x25, x13
    umov x25, v8.d[0]
    adcs x13, x25, x22
    umov x25, v9.d[0]
    mul x16, x10, x26
    adcs x14, x25, x14
    adc x25, xzr, xzr
    umulh x10, x10, x26
    adds x22, x16, x23
    mul x16, x2, x26
    str x8, [x0, #80]
    umulh x23, x2, x26
    adcs x10, x16, x10
    mul x8, x9, x26
    umulh x2, x9, x26
    adcs x16, x8, x23
    mul x9, x24, x26
    umulh x24, x24, x26
    adcs x23, x9, x2
    mul x8, x12, x26
    umulh x9, x12, x26
    adcs x24, x8, x24
    mul x2, x11, x26
    umulh x11, x11, x26
    adcs x9, x2, x9
    mul x12, x17, x26
    umulh x8, x17, x26
    adcs x11, x12, x11
    mul x2, x13, x26
    umulh x13, x13, x26
    adcs x12, x2, x8
    mul x17, x14, x26
    umulh x14, x14, x26
    adcs x13, x17, x13
    mul x25, x25, x26
    adc x14, x25, x14
    adds x15, x19, x15
    adcs x3, x22, x3
    adcs x4, x10, x4
    adcs x5, x16, x5
    adcs x6, x23, x6
    adcs x7, x24, x7
    adcs x8, x9, x21
    adcs x9, x11, x28
    adcs x10, x12, x27
    adcs x11, x13, x20
    and x13, x15, #0x7fffffffffffffff
    adc x12, x14, x1
    extr x14, x3, x15, #63
    extr x3, x4, x3, #63
    extr x4, x5, x4, #63
    extr x5, x6, x5, #63
    extr x6, x7, x6, #63
    stp x14, x3, [x0, #88]
    mov x14, #17
    mul x16, x13, x14
    extr x7, x8, x7, #63
    stp x4, x5, [x0, #104]
    extr x8, x9, x8, #63
    umulh x13, x13, x14
    extr x9, x10, x9, #63
    extr x10, x11, x10, #63
    lsl x15, x16, #25
    extr x11, x12, x11, #63
    lsr x12, x12, #63
    stp x6, x7, [x0, #120]
    extr x13, x13, x16, #39
    stp x8, x9, [x0, #136]
    adds x11, x11, x15
    adc x12, x12, x13
    stp x10, x11, [x0, #152]
    str x12, [x0, #168]
slothy_zone0_end:



    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
