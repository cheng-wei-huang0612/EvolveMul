// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: gf/17t2p664m1/fp2/montsqr/ulazy2p_ulazy2p/single/sym/__3.sym.s; SHA-256: dc9922293b5295131f695e8aff19bbcb8bcb617c195dd85d26cfbbcfb9238c61
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: 03f8da89b9795c0aacc29edf6b65072c4ac22ab1687007ca87ea1f115fa0d2a6
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: FCL_colossus.
// Effective configuration: {"allow_spills": false, "band": 256, "beam": 148, "blend": 81, "fanout": 15, "frontier_driver_sha256": "60d34b99757daba1c8535a6315edffa410ed8456fe054499d06e200fcb1b8faf", "graph_driver_sha256": "686ed303d411a342389fff3066ca639a750725f3490c33401d09ee6f6d460c9b", "heuristic_issue_horizon": 169, "lag_weight": 70, "late_weight": 1, "mixed_integer": true, "oldest_register": false, "order_sha256": "9537f1343d65bef3871ee6cdacd3d2692b29f3c4c47208f551c51671a99dc61f", "parent_sha256": "72e2701c88db0ecba4658258720e0297608da0a358afe2186d091281aff0cb3b", "pressure": 2, "pressure_soft": true, "product_bias": 10, "replay_seconds": 42, "selfcheck": true, "shared_flags": false, "slothy_renaming": false, "states_visited": 187911, "store_bias": 4, "vector_bias": -3, "whole_arithmetic_body": true, "wide_neon": true, "workers": 3}
// Selfcheck passed. Native correctness and speed are recorded in README.md.
// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__3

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
    ldp x5, x6, [x1, #88]
    ldp x3, x4, [x1, #0]
    ldp x7, x8, [x1, #104]
    mvni v12.4S, #192, lsl #24
    ldp x10, x11, [x1, #16]
    ldp x9, x12, [x1, #120]
    adds x3, x3, x5
    ldp x13, x14, [x1, #136]
    adcs x4, x4, x6
    dup v13.2D, x3
    extr x15, x4, x3, #60
    adcs x5, x10, x7
    adcs x6, x11, x8
    ldp x7, x8, [x1, #32]
    adcs x7, x7, x9
    adcs x8, x8, x12
    ldp x9, x10, [x1, #48]
    ins v13.d[1], x8
    adcs x9, x9, x13
    extr x16, x9, x8, #60
    ushr v14.2D, v13.2D, #30
    adcs x10, x10, x14
    ldp x11, x12, [x1, #64]
    uzp1 v13.4S, v13.4S, v14.4S
    dup v14.2D, x15
    ldp x13, x14, [x1, #152]
    adcs x11, x11, x13
    ldr x13, [x1, #80]
    ins v14.d[1], x16
    and v13.16B, v13.16B, v12.16B
    adcs x12, x12, x14
    extr x14, x5, x4, #56
    extr x15, x10, x9, #56
    ushr v15.2D, v14.2D, #30
    uzp1 v14.4S, v14.4S, v15.4S
    dup v15.2D, x14
    ins v15.d[1], x15
    and v14.16B, v14.16B, v12.16B
    extr x14, x6, x5, #52
    extr x15, x11, x10, #52
    ushr v16.2D, v15.2D, #30
    uzp1 v15.4S, v15.4S, v16.4S
    dup v16.2D, x14
    ldr x14, [x1, #168]
    and v15.16B, v15.16B, v12.16B
    adc x13, x13, x14
    ins v16.d[1], x15
    adds x3, x3, x8
    adcs x4, x4, x9
    extr x14, x7, x6, #48
    adcs x5, x5, x10
    extr x15, x12, x11, #48
    ldp x9, x10, [x1, #0]
    ushr v17.2D, v16.2D, #30
    adcs x6, x6, x11
    uzp1 v16.4S, v16.4S, v17.4S
    dup v17.2D, x14
    ubfx x14, x7, #44, #20
    adcs x7, x7, x12
    adc x8, xzr, x13
    ins v17.d[1], x15
    extr x15, x13, x12, #44
    ldp x11, x12, [x1, #88]
    and v16.16B, v16.16B, v12.16B
    ushr v18.2D, v17.2D, #30
    ldp x17, x19, [x1, #136]
    subs x9, x9, x11
    uzp1 v17.4S, v17.4S, v18.4S
    dup v18.2D, x14
    ldp x13, x14, [x1, #104]
    sbcs x10, x10, x12
    ldp x11, x12, [x1, #16]
    ldp x20, x21, [x1, #152]
    and v17.16B, v17.16B, v12.16B
    ins v18.d[1], x15
    ldp x15, x16, [x1, #120]
    sbcs x11, x11, x13
    sbcs x12, x12, x14
    ushr v19.2D, v18.2D, #30
    ldp x13, x14, [x1, #32]
    uzp1 v18.4S, v18.4S, v19.4S
    and v12.16B, v18.16B, v12.16B
    sbcs x13, x13, x15
    mvni v18.4S, #192, lsl #24
    sbcs x14, x14, x16
    ldp x15, x16, [x1, #48]
    sbcs x15, x15, x17
    sbcs x16, x16, x19
    ldp x17, x19, [x1, #64]
    sbcs x17, x17, x20
    ldr x20, [x1, #80]
    sbcs x19, x19, x21
    ldr x21, [x1, #168]
    sbc x20, x20, x21
    subs x9, x9, #2
    sbcs x10, x10, xzr
    dup v19.2D, x9
    sbcs x11, x11, xzr
    extr x21, x10, x9, #60
    sbcs x12, x12, xzr
    sbcs x13, x13, xzr
    sbcs x14, x14, xzr
    sbcs x15, x15, xzr
    sbcs x16, x16, xzr
    sbcs x17, x17, xzr
    extr x22, x15, x14, #60
    sbcs x19, x19, xzr
    ins v19.d[1], x14
    sbc x20, x20, xzr
    ushr v20.2D, v19.2D, #30
    uzp1 v19.4S, v19.4S, v20.4S
    dup v20.2D, x21
    mov x21, #0x22000000
    and v19.16B, v19.16B, v18.16B
    add x20, x20, x21
    umull v30.2D, v13.2S, v19.2S
    ins v20.d[1], x22
    extr x22, x16, x15, #56
    extr x21, x11, x10, #56
    orr v6.16B, v30.16B, v30.16B
    ushr v21.2D, v20.2D, #30
    uzp1 v20.4S, v20.4S, v21.4S
    dup v21.2D, x21
    and v20.16B, v20.16B, v18.16B
    extr x21, x12, x11, #52
    ins v21.d[1], x22
    extr x22, x17, x16, #52
    ushr v22.2D, v21.2D, #30
    uzp1 v21.4S, v21.4S, v22.4S
    dup v22.2D, x21
    extr x21, x13, x12, #48
    and v21.16B, v21.16B, v18.16B
    adds x9, x9, x14
    adcs x10, x10, x15
    ins v22.d[1], x22
    extr x22, x19, x17, #48
    adcs x11, x11, x16
    umulh x16, x3, x9
    adcs x12, x12, x17
    ushr v23.2D, v22.2D, #30
    uzp1 v22.4S, v22.4S, v23.4S
    dup v23.2D, x21
    ubfx x21, x13, #44, #20
    ext v26.16B, v21.16B, v21.16B, #8
    and v22.16B, v22.16B, v18.16B
    adcs x13, x13, x19
    mul x17, x3, x10
    adc x14, xzr, x20
    ext v27.16B, v22.16B, v22.16B, #8
    ins v23.d[1], x22
    mul x15, x3, x9
    extr x22, x20, x19, #44
    ushr v24.2D, v23.2D, #30
    umulh x19, x3, x10
    uzp1 v23.4S, v23.4S, v24.4S
    dup v24.2D, x21
    and v23.16B, v23.16B, v18.16B
    mul x20, x4, x9
    ext v28.16B, v23.16B, v23.16B, #8
    ins v24.d[1], x22
    umulh x21, x4, x9
    ushr v25.2D, v24.2D, #30
    adds x17, x17, x20
    uzp1 v24.4S, v24.4S, v25.4S
    ext v25.16B, v20.16B, v20.16B, #8
    and v18.16B, v24.16B, v18.16B
    ext v24.16B, v19.16B, v19.16B, #8
    adcs x19, x19, x21
    adc x20, xzr, xzr
    mul x22, x4, x10
    adds x16, x17, x16
    umull2 v31.2D, v13.4S, v24.4S
    ext v29.16B, v18.16B, v18.16B, #8
    adcs x17, x19, xzr
    adc x19, x20, xzr
    ldr q1, [x1, #30]
    mul x2, x3, x11
    umulh x24, x4, x10
    ldr q10, [x1, #70]
    adds x25, x2, x22
    umulh x23, x3, x11
    adcs x21, x23, x24
    mul x23, x5, x9
    adc x22, xzr, xzr
    umulh x27, x5, x9
    adds x20, x25, x23
    adcs x21, x21, x27
    adc x22, x22, xzr
    mul x23, x4, x11
    umulh x2, x4, x11
    adds x17, x20, x17
    mul x28, x5, x10
    umulh x25, x5, x10
    adcs x19, x21, x19
    adc x20, x22, xzr
    mul x21, x3, x12
    umulh x22, x3, x12
    adds x21, x21, x23
    adcs x22, x22, x2
    mul x24, x6, x9
    adc x23, xzr, xzr
    adds x21, x21, x28
    adcs x28, x22, x25
    adc x23, x23, xzr
    adds x27, x21, x24
    umulh x25, x6, x9
    adcs x22, x28, x25
    mul x21, x6, x10
    adc x23, x23, xzr
    adds x19, x27, x19
    umulh x2, x4, x12
    mul x24, x3, x13
    adcs x27, x22, x20
    mul x20, x4, x12
    adc x26, x23, xzr
    umulh x23, x3, x13
    adds x22, x24, x20
    adcs x23, x23, x2
    umulh x28, x6, x10
    mul x20, x5, x11
    umull v0.2D, v15.2S, v19.2S
    adc x24, xzr, xzr
    umull2 v5.2D, v15.4S, v24.4S
    umull2 v9.2D, v14.4S, v24.4S
    umulh x2, x5, x11
    umull2 v4.2D, v16.4S, v24.4S
    mul x25, x7, x9
    umlal v4.2D, v16.2S, v24.2S
    adds x22, x22, x20
    umlal v31.2D, v13.2S, v24.2S
    umlal2 v4.2D, v15.4S, v25.4S
    umulh x20, x7, x9
    adcs x2, x23, x2
    adc x23, x24, xzr
    adds x21, x22, x21
    mul x22, x3, x14
    umull v11.2D, v14.2S, v19.2S
    umull v2.2D, v17.2S, v19.2S
    umlal v4.2D, v15.2S, v25.2S
    adcs x2, x2, x28
    umull v3.2D, v16.2S, v19.2S
    adc x23, x23, xzr
    adds x21, x21, x25
    adcs x2, x2, x20
    adc x25, x23, xzr
    adds x20, x21, x27
    adcs x21, x2, x26
    mul x27, x4, x13
    adc x28, x25, xzr
    adds x22, x22, x27
    umulh x26, x5, x12
    umull2 v7.2D, v12.4S, v24.4S
    umulh x2, x3, x14
    umulh x25, x4, x13
    mul x27, x5, x12
    umlal2 v11.2D, v13.4S, v19.4S
    adcs x23, x2, x25
    umlal2 v0.2D, v14.4S, v19.4S
    umull v8.2D, v12.2S, v19.2S
    umlal v5.2D, v15.2S, v24.2S
    usra v31.2D, v30.2D, #30
    umlal v11.2D, v13.2S, v20.2S
    adc x24, xzr, xzr
    adds x2, x22, x27
    adcs x3, x23, x26
    sli v6.2D, v31.2D, #30
    mul x26, x6, x11
    usra v11.2D, v31.2D, #30
    umulh x27, x6, x11
    umlal2 v8.2D, v17.4S, v19.4S
    adc x24, x24, xzr
    adds x22, x2, x26
    umlal v9.2D, v14.2S, v24.2S
    adcs x3, x3, x27
    sli v6.2D, v11.2D, #60
    umlal2 v9.2D, v13.4S, v25.4S
    umlal v9.2D, v13.2S, v25.2S
    ushr v30.2D, v11.2D, #4
    umlal2 v3.2D, v15.4S, v19.4S
    umull2 v31.2D, v17.4S, v24.4S
    usra v9.2D, v11.2D, #30
    umulh x26, x7, x10
    mul x27, x7, x10
    umlal v31.2D, v17.2S, v24.2S
    mul x25, x8, x9
    umlal v0.2D, v14.2S, v20.2S
    adc x24, x24, xzr
    adds x23, x22, x27
    sli v30.2D, v9.2D, #26
    umulh x9, x8, x9
    umlal2 v0.2D, v13.4S, v20.4S
    adcs x3, x3, x26
    umlal v0.2D, v13.2S, v21.2S
    adc x24, x24, xzr
    usra v0.2D, v9.2D, #30
    adds x23, x23, x25
    umulh x25, x6, x12
    umlal2 v5.2D, v14.4S, v25.4S
    adcs x3, x3, x9
    sli v30.2D, v0.2D, #56
    umlal v5.2D, v14.2S, v25.2S
    ushr v11.2D, v0.2D, #8
    adc x9, x24, xzr
    umlal2 v5.2D, v13.4S, v26.4S
    umlal v5.2D, v13.2S, v26.2S
    adds x21, x23, x21
    adcs x3, x3, x28
    adc x9, x9, xzr
    usra v5.2D, v0.2D, #30
    mul x22, x4, x14
    mul x24, x5, x13
    umlal v3.2D, v15.2S, v20.2S
    umlal2 v3.2D, v14.4S, v20.4S
    sli v11.2D, v5.2D, #22
    umlal v3.2D, v14.2S, v21.2S
    umlal v7.2D, v12.2S, v24.2S
    umulh x4, x4, x14
    umlal2 v3.2D, v13.4S, v21.4S
    umlal2 v7.2D, v17.4S, v25.4S
    umlal v3.2D, v13.2S, v22.2S
    umlal v8.2D, v17.2S, v20.2S
    adds x22, x22, x24
    usra v3.2D, v5.2D, #30
    umlal2 v31.2D, v16.4S, v25.4S
    umlal2 v8.2D, v16.4S, v20.4S
    umlal v7.2D, v17.2S, v25.2S
    umulh x23, x5, x13
    mul x24, x6, x12
    adcs x4, x4, x23
    sli v11.2D, v3.2D, #52
    umlal2 v2.2D, v16.4S, v19.4S
    adc x23, xzr, xzr
    ushr v9.2D, v3.2D, #12
    umlal2 v7.2D, v16.4S, v26.4S
    mul x26, x7, x11
    adds x22, x22, x24
    adcs x27, x4, x25
    umlal2 v4.2D, v14.4S, v26.4S
    umlal v4.2D, v14.2S, v26.2S
    umlal2 v4.2D, v13.4S, v27.4S
    umlal v2.2D, v16.2S, v20.2S
    umlal v4.2D, v13.2S, v27.2S
    adc x2, x23, xzr
    usra v4.2D, v3.2D, #30
    adds x22, x22, x26
    umulh x26, x7, x11
    umlal2 v2.2D, v15.4S, v20.4S
    adcs x28, x27, x26
    sli v9.2D, v4.2D, #18
    adc x23, x2, xzr
    mul x24, x8, x10
    umlal v2.2D, v15.2S, v21.2S
    umlal2 v2.2D, v14.4S, v21.4S
    umulh x4, x8, x10
    umlal v2.2D, v14.2S, v22.2S
    umlal2 v2.2D, v13.4S, v22.4S
    umlal v2.2D, v13.2S, v23.2S
    adds x22, x22, x24
    umlal v31.2D, v16.2S, v25.2S
    adcs x27, x28, x4
    usra v2.2D, v4.2D, #30
    adc x25, x23, xzr
    adds x3, x22, x3
    umlal v7.2D, v16.2S, v26.2S
    adcs x4, x27, x9
    sli v9.2D, v2.2D, #48
    mul x23, x6, x13
    adc x9, x25, xzr
    umull2 v19.2D, v12.4S, v19.4S
    ushr v0.2D, v2.2D, #16
    mul x10, x5, x14
    umlal2 v31.2D, v15.4S, v26.4S
    umlal v31.2D, v15.2S, v26.2S
    umull2 v24.2D, v12.4S, v25.4S
    adds x10, x10, x23
    umlal2 v31.2D, v14.4S, v27.4S
    umlal v31.2D, v14.2S, v27.2S
    umlal2 v31.2D, v13.4S, v28.4S
    umulh x27, x7, x12
    umlal v31.2D, v13.2S, v28.2S
    umlal v8.2D, v16.2S, v21.2S
    umulh x26, x5, x14
    umulh x28, x6, x13
    umlal v19.2D, v12.2S, v20.2S
    usra v31.2D, v2.2D, #30
    umlal2 v8.2D, v15.4S, v21.4S
    umlal2 v19.2D, v17.4S, v20.4S
    adcs x5, x26, x28
    adc x28, xzr, xzr
    mul x2, x7, x12
    umlal v8.2D, v15.2S, v22.2S
    sli v0.2D, v31.2D, #14
    umlal v19.2D, v17.2S, v21.2S
    mul x22, x8, x11
    adds x10, x10, x2
    adcs x24, x5, x27
    umlal2 v7.2D, v15.4S, v27.4S
    adc x25, x28, xzr
    umulh x2, x8, x11
    umlal2 v8.2D, v14.4S, v22.4S
    umlal v7.2D, v15.2S, v27.2S
    adds x23, x10, x22
    umlal v8.2D, v14.2S, v23.2S
    umlal2 v7.2D, v14.4S, v28.4S
    umlal2 v8.2D, v13.4S, v23.4S
    umlal v8.2D, v13.2S, v18.2S
    umlal v7.2D, v14.2S, v28.2S
    usra v8.2D, v31.2D, #30
    adcs x5, x24, x2
    umull2 v4.2D, v12.4S, v26.4S
    adc x11, x25, xzr
    umulh x26, x7, x13
    adds x4, x23, x4
    adcs x5, x5, x9
    adc x9, x11, xzr
    mul x28, x6, x14
    sli v0.2D, v8.2D, #44
    ushr v5.2D, v8.2D, #20
    umlal v24.2D, v12.2S, v25.2S
    umulh x24, x6, x14
    mul x27, x7, x13
    adds x10, x28, x27
    umlal2 v19.2D, v16.4S, v21.4S
    umlal v19.2D, v16.2S, v22.2S
    umlal2 v7.2D, v13.4S, v29.4S
    umull2 v3.2D, v12.4S, v20.4S
    umlal v3.2D, v12.2S, v21.2S
    umlal2 v24.2D, v17.4S, v26.4S
    umlal v7.2D, v13.2S, v29.2S
    umlal v24.2D, v17.2S, v26.2S
    umlal2 v24.2D, v16.4S, v27.4S
    umlal2 v3.2D, v17.4S, v21.4S
    umlal v3.2D, v17.2S, v22.2S
    umlal v24.2D, v16.2S, v27.2S
    umlal2 v24.2D, v15.4S, v28.4S
    umlal v24.2D, v15.2S, v28.2S
    adcs x6, x24, x26
    umlal2 v19.2D, v15.4S, v22.4S
    umlal2 v3.2D, v16.4S, v22.4S
    umlal v3.2D, v16.2S, v23.2S
    umlal2 v3.2D, v15.4S, v23.4S
    umlal v3.2D, v15.2S, v18.2S
    adc x11, xzr, xzr
    umlal2 v24.2D, v14.4S, v29.4S
    mul x22, x8, x12
    umlal v19.2D, v15.2S, v23.2S
    umlal2 v19.2D, v14.4S, v23.4S
    usra v7.2D, v8.2D, #30
    umlal v4.2D, v12.2S, v26.2S
    umlal2 v4.2D, v17.4S, v27.4S
    umlal v4.2D, v17.2S, v27.2S
    umlal2 v4.2D, v16.4S, v28.4S
    umlal v24.2D, v14.2S, v29.2S
    umlal v19.2D, v14.2S, v18.2S
    umlal2 v19.2D, v13.4S, v18.4S
    sli v5.2D, v7.2D, #10
    umlal v4.2D, v16.2S, v28.2S
    umlal2 v4.2D, v15.4S, v29.4S
    umlal2 v3.2D, v14.4S, v18.4S
    usra v19.2D, v7.2D, #30
    usra v24.2D, v19.2D, #30
    usra v3.2D, v24.2D, #30
    adds x10, x10, x22
    umlal v4.2D, v15.2S, v29.2S
    umulh x12, x8, x12
    usra v4.2D, v3.2D, #30
    umull2 v2.2D, v12.4S, v21.4S
    umlal v2.2D, v12.2S, v22.2S
    umlal2 v2.2D, v17.4S, v22.4S
    umlal v2.2D, v17.2S, v23.2S
    umlal2 v2.2D, v16.4S, v23.4S
    umlal v2.2D, v16.2S, v18.2S
    sli v5.2D, v19.2D, #40
    ushr v13.2D, v19.2D, #24
    umlal2 v2.2D, v15.4S, v18.4S
    umull2 v15.2D, v12.4S, v27.4S
    usra v2.2D, v4.2D, #30
    ushr v14.2D, v3.2D, #28
    umlal v15.2D, v12.2S, v27.2S
    umlal2 v15.2D, v17.4S, v28.4S
    umlal v15.2D, v17.2S, v28.2S
    umlal2 v15.2D, v16.4S, v29.4S
    umlal v15.2D, v16.2S, v29.2S
    sli v13.2D, v24.2D, #6
    usra v15.2D, v2.2D, #30
    sli v14.2D, v4.2D, #2
    sli v14.2D, v2.2D, #32
    sli v14.2D, v15.2D, #62
    umull2 v20.2D, v12.4S, v22.4S
    umlal v20.2D, v12.2S, v23.2S
    umlal2 v20.2D, v17.4S, v23.4S
    umlal v20.2D, v17.2S, v18.2S
    umull2 v31.2D, v12.4S, v28.4S
    umlal2 v20.2D, v16.4S, v18.4S
    ushr v19.2D, v15.2D, #2
    umlal v31.2D, v12.2S, v28.2S
    umlal2 v31.2D, v17.4S, v29.4S
    umlal v31.2D, v17.2S, v29.2S
    sli v13.2D, v3.2D, #36
    usra v20.2D, v15.2D, #30
    usra v31.2D, v20.2D, #30
    umull2 v28.2D, v12.4S, v23.4S
    umlal v28.2D, v12.2S, v18.2S
    sli v19.2D, v20.2D, #28
    umull2 v15.2D, v12.4S, v29.4S
    umlal2 v28.2D, v17.4S, v18.4S
    usra v28.2D, v31.2D, #30
    ushr v16.2D, v31.2D, #6
    umlal v15.2D, v12.2S, v29.2S
    umull2 v12.2D, v12.4S, v18.4S
    sli v16.2D, v28.2D, #24
    usra v15.2D, v28.2D, #30
    sli v19.2D, v31.2D, #58
    adcs x6, x6, x12
    umulh x12, x8, x13
    adc x11, x11, xzr
    sli v16.2D, v15.2D, #54
    adds x5, x10, x5
    ushr v17.2D, v15.2D, #10
    adcs x6, x6, x9
    adc x9, x11, xzr
    usra v12.2D, v15.2D, #30
    mul x10, x7, x14
    sli v17.2D, v12.2D, #20
    mul x11, x8, x13
    umov x13, v9.d[0]
    umulh x7, x7, x14
    adds x10, x10, x11
    mul x8, x8, x14
    umov x14, v0.d[0]
    adc x7, x7, x12
    umov x12, v11.d[0]
    adds x6, x10, x6
    umov x10, v30.d[0]
    adc x7, x7, x9
    add x7, x8, x7
    umov x8, v6.d[0]
    umov x22, v5.d[1]
    subs x9, x15, x8
    umov x15, v5.d[0]
    sbcs x11, x16, x10
    umov x16, v13.d[0]
    sbcs x12, x17, x12
    umov x17, v30.d[1]
    sbcs x13, x19, x13
    umov x19, v11.d[1]
    sbcs x14, x20, x14
    umov x20, v9.d[1]
    sbcs x15, x21, x15
    sbcs x3, x3, x16
    umov x16, v14.d[0]
    umov x23, v13.d[1]
    sbcs x4, x4, x16
    umov x16, v19.d[0]
    umov x24, v14.d[1]
    sbcs x5, x5, x16
    umov x16, v16.d[0]
    umov x25, v19.d[1]
    sbcs x6, x6, x16
    umov x16, v6.d[1]
    umov x27, v17.d[1]
    sbc x7, x7, xzr
    umov x26, v16.d[1]
    subs x9, x9, x16
    umov x21, v0.d[1]
    sbcs x11, x11, x17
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
    umov x22, v11.d[0]
    adcs x16, x23, xzr
    umov x23, v9.d[0]
    adcs x17, x24, xzr
    umov x24, v0.d[0]
    adcs x19, x25, xzr
    umov x25, v5.d[0]
    adcs x20, x26, xzr
    mov x26, #0x11000000
    adc x21, x27, xzr
    mul x28, x10, x26
    adds x9, x25, x9
    umov x25, v13.d[0]
    mul x27, x8, x26
    adcs x11, x25, x11
    umov x25, v14.d[0]
    umulh x8, x8, x26
    adcs x12, x25, x12
    umov x25, v19.d[0]
    adcs x13, x25, x13
    umov x25, v16.d[0]
    umulh x10, x10, x26
    adcs x14, x25, x14
    adc x25, xzr, xzr
    adds x8, x28, x8
    mul x28, x22, x26
    umulh x22, x22, x26
    adcs x10, x28, x10
    mul x28, x23, x26
    adcs x22, x28, x22
    umulh x23, x23, x26
    mul x28, x24, x26
    adcs x23, x28, x23
    umulh x24, x24, x26
    mul x28, x9, x26
    adcs x24, x28, x24
    umulh x9, x9, x26
    mul x28, x11, x26
    adcs x9, x28, x9
    umulh x11, x11, x26
    mul x28, x12, x26
    adcs x11, x28, x11
    umulh x12, x12, x26
    mul x28, x13, x26
    adcs x12, x28, x12
    umulh x13, x13, x26
    mul x28, x14, x26
    adcs x13, x28, x13
    umulh x14, x14, x26
    ldp x2, x28, [x1, #64]
    ldr q14, [x1, #40]
    ldr q13, [x1, #0]
    mul x25, x25, x26
    adc x14, x25, x14
    ldp x25, x26, [x1, #32]
    ldr q16, [x1, #55]
    zip1 v19.2D, v1.2D, v10.2D
    ldr q15, [x1, #15]
    adds x15, x27, x15
    adcs x3, x8, x3
    ldp x27, x8, [x1, #0]
    zip2 v17.2D, v1.2D, v10.2D
    adcs x4, x10, x4
    fmov d0, x3
    ldp x10, x3, [x1, #48]
    ushr v18.2D, v19.2D, #60
    adcs x5, x22, x5
    adcs x6, x23, x6
    ldp x22, x23, [x1, #16]
    fmov d25, x5
    ldr x5, [x1, #80]
    sli v18.2D, v17.2D, #4
    zip1 v17.2D, v15.2D, v16.2D
    zip2 v15.2D, v15.2D, v16.2D
    adcs x7, x24, x7
    adcs x24, x9, x16
    ins v0.d[1], x4
    fmov d2, x7
    adcs x9, x11, x17
    adcs x16, x12, x19
    ins v25.d[1], x6
    fmov d3, x9
    adcs x4, x13, x20
    and x13, x15, #0xffffffffff
    adc x7, x14, x21
    adds x11, x27, x26
    mov x14, #0xfffff
    adcs x17, x8, x10
    mvni v12.4S, #192, lsl #24
    ldp x12, x19, [x1, #136]
    ushr v16.2D, v17.2D, #60
    adcs x6, x22, x3
    ldp x9, x20, [x1, #88]
    adcs x21, x23, x2
    ldp x26, x27, [x1, #152]
    sli v16.2D, v15.2D, #4
    zip1 v15.2D, v13.2D, v14.2D
    adcs x10, x25, x28
    ldp x8, x22, [x1, #104]
    zip2 v13.2D, v13.2D, v14.2D
    adc x3, xzr, x5
    ushr v14.2D, v15.2D, #60
    ldr x2, [x1, #168]
    ldr q20, [x1, #128]
    sli v14.2D, v13.2D, #4
    ldr q21, [x1, #103]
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
    and v14.16B, v14.16B, v12.16B
    ushr v22.2D, v23.2D, #60
    uzp1 v16.4S, v16.4S, v17.4S
    ushr v17.2D, v19.2D, #30
    and v13.16B, v13.16B, v12.16B
    and v15.16B, v15.16B, v12.16B
    uzp1 v17.4S, v19.4S, v17.4S
    ushr v19.2D, v18.2D, #30
    and v16.16B, v16.16B, v12.16B
    and v17.16B, v17.16B, v12.16B
    uzp1 v18.4S, v18.4S, v19.4S
    ldr q19, [x1, #88]
    ins v12.s[0], w14
    ldp x23, x14, [x1, #120]
    sli v22.2D, v21.2D, #4
    zip1 v21.2D, v19.2D, v20.2D
    ldr q24, [x1, #158]
    mov x28, #0xfffff
    zip2 v19.2D, v19.2D, v20.2D
    ushr v20.2D, v21.2D, #60
    ins v12.s[2], wzr
    sli v20.2D, v19.2D, #4
    and v12.16B, v18.16B, v12.16B
    ushr v19.2D, v21.2D, #30
    uzp1 v19.4S, v21.4S, v19.4S
    ushr v21.2D, v20.2D, #30
    adds x9, x9, x14
    uzp1 v20.4S, v20.4S, v21.4S
    ushr v21.2D, v23.2D, #30
    adcs x25, x20, x12
    uzp1 v21.4S, v23.4S, v21.4S
    ushr v23.2D, v22.2D, #30
    adcs x5, x8, x19
    umulh x14, x11, x9
    mvni v18.4S, #192, lsl #24
    uzp1 v22.4S, v22.4S, v23.4S
    ldr q23, [x1, #118]
    adcs x12, x22, x26
    adcs x20, x23, x27
    and v20.16B, v20.16B, v18.16B
    and v21.16B, v21.16B, v18.16B
    adc x19, xzr, x2
    zip1 v8.2D, v23.2D, v24.2D
    zip2 v23.2D, v23.2D, v24.2D
    mul x23, x17, x9
    and v19.16B, v19.16B, v18.16B
    and v22.16B, v22.16B, v18.16B
    ushr v24.2D, v8.2D, #60
    ext v26.16B, v21.16B, v21.16B, #8
    mul x8, x11, x25
    umull v30.2D, v13.2S, v19.2S
    ext v27.16B, v22.16B, v22.16B, #8
    sli v24.2D, v23.2D, #4
    ushr v23.2D, v8.2D, #30
    uzp1 v23.4S, v8.4S, v23.4S
    adds x1, x8, x23
    orr v6.16B, v30.16B, v30.16B
    ushr v7.2D, v24.2D, #30
    umulh x22, x11, x25
    and v23.16B, v23.16B, v18.16B
    ins v18.s[0], w28
    uzp1 v24.4S, v24.4S, v7.4S
    ext v28.16B, v23.16B, v23.16B, #8
    ins v18.s[2], wzr
    umulh x26, x17, x9
    ext v4.16B, v20.16B, v20.16B, #8
    and v18.16B, v24.16B, v18.16B
    ext v24.16B, v19.16B, v19.16B, #8
    ext v29.16B, v18.16B, v18.16B, #8
    umull2 v31.2D, v13.4S, v24.4S
    adcs x27, x22, x26
    umulh x2, x11, x5
    adc x23, xzr, xzr
    adds x8, x1, x14
    adcs x28, x27, xzr
    umlal v31.2D, v13.2S, v24.2S
    adc x22, x23, xzr
    umulh x23, x17, x25
    usra v31.2D, v30.2D, #30
    umull v30.2D, v14.2S, v19.2S
    mul x1, x17, x25
    mul x26, x11, x5
    adds x14, x26, x1
    adcs x27, x2, x23
    mul x1, x6, x9
    adc x26, xzr, xzr
    adds x2, x14, x1
    umulh x23, x6, x9
    adcs x1, x27, x23
    mul x14, x11, x12
    umull2 v8.2D, v14.4S, v24.4S
    umull2 v10.2D, v16.4S, v24.4S
    umull v11.2D, v17.2S, v19.2S
    mul x23, x17, x5
    mul x27, x6, x25
    add x13, x13, x13, lsl    #4
    lsr x15, x15, #40
    add x15, x15, x15, lsl    #4
    fmov d9, x4
    umulh x4, x17, x5
    adc x26, x26, xzr
    adds x2, x2, x28
    adcs x28, x1, x22
    adc x1, x26, xzr
    add x22, x15, x13, lsr    #40
    lsl x13, x13, #24
    ins v2.d[1], x24
    adds x26, x7, x13
    adc x13, x22, xzr
    adds x15, x14, x23
    umull v1.2D, v15.2S, v19.2S
    umull v5.2D, v16.2S, v19.2S
    dup v7.2D, x13
    ins v3.d[1], x16
    ins v9.d[1], x26
    str q0, [x0, #0]
    umull2 v0.2D, v17.4S, v24.4S
    mul x24, x11, x20
    mul x7, x21, x9
    umulh x22, x11, x12
    adcs x22, x22, x4
    adc x23, xzr, xzr
    umlal2 v1.2D, v14.4S, v19.4S
    umulh x14, x11, x20
    adds x13, x15, x27
    umulh x16, x6, x25
    adcs x22, x22, x16
    adc x23, x23, xzr
    adds x26, x13, x7
    umulh x4, x21, x9
    adcs x27, x22, x4
    umlal2 v30.2D, v13.4S, v19.4S
    umlal v8.2D, v14.2S, v24.2S
    umulh x15, x17, x12
    mul x16, x6, x5
    mul x13, x17, x12
    umlal2 v11.2D, v16.4S, v19.4S
    umulh x22, x6, x5
    str q25, [x0, #16]
    umull v25.2D, v12.2S, v19.2S
    adc x23, x23, xzr
    adds x7, x26, x28
    umlal2 v25.2D, v17.4S, v19.4S
    adcs x4, x27, x1
    adc x26, x23, xzr
    adds x28, x24, x13
    umulh x23, x17, x20
    adcs x1, x14, x15
    adc x27, xzr, xzr
    mul x13, x11, x19
    umlal2 v5.2D, v15.4S, v19.4S
    adds x24, x28, x16
    umulh x14, x21, x25
    adcs x28, x1, x22
    umulh x15, x11, x19
    mul x16, x21, x25
    umlal v30.2D, v13.2S, v20.2S
    umlal v1.2D, v14.2S, v20.2S
    umlal2 v8.2D, v13.4S, v4.4S
    adc x1, x27, xzr
    adds x24, x24, x16
    str q3, [x0, #48]
    umull2 v3.2D, v12.4S, v24.4S
    umull2 v19.2D, v12.4S, v19.4S
    umlal v3.2D, v12.2S, v24.2S
    adcs x22, x28, x14
    adc x27, x1, xzr
    umulh x16, x10, x9
    mul x14, x10, x9
    mul x28, x17, x20
    adds x1, x24, x14
    adcs x14, x22, x16
    adc x24, x27, xzr
    adds x16, x1, x4
    adcs x22, x14, x26
    adc x27, x24, xzr
    adds x1, x13, x28
    sli v6.2D, v31.2D, #30
    umlal2 v3.2D, v17.4S, v4.4S
    umlal v11.2D, v16.2S, v20.2S
    usra v30.2D, v31.2D, #30
    mul x4, x6, x12
    umull2 v31.2D, v15.4S, v24.4S
    str q9, [x0, #64]
    ushr v9.2D, v30.2D, #4
    mul x14, x21, x5
    umulh x26, x6, x12
    umlal v8.2D, v13.2S, v4.2S
    usra v8.2D, v30.2D, #30
    sli v6.2D, v30.2D, #60
    umlal v10.2D, v16.2S, v24.2S
    umulh x13, x21, x5
    mul x24, x11, x9
    umlal v25.2D, v17.2S, v20.2S
    adcs x28, x15, x23
    mul x11, x10, x25
    sli v9.2D, v8.2D, #26
    adc x23, xzr, xzr
    adds x15, x1, x4
    adcs x1, x28, x26
    adc x4, x23, xzr
    umlal2 v1.2D, v13.4S, v20.4S
    umlal v1.2D, v13.2S, v21.2S
    adds x26, x15, x14
    adcs x28, x1, x13
    adc x23, x4, xzr
    adds x14, x26, x11
    umlal2 v10.2D, v15.4S, v4.4S
    umlal v31.2D, v15.2S, v24.2S
    usra v1.2D, v8.2D, #30
    umlal2 v31.2D, v14.4S, v4.4S
    umlal v5.2D, v15.2S, v20.2S
    umlal2 v5.2D, v14.4S, v20.4S
    ushr v8.2D, v1.2D, #8
    mul x15, x3, x9
    umulh x1, x10, x25
    sli v9.2D, v1.2D, #56
    umlal v31.2D, v14.2S, v4.2S
    umulh x13, x21, x12
    umlal2 v31.2D, v13.4S, v26.4S
    umlal v31.2D, v13.2S, v26.2S
    umlal v10.2D, v15.2S, v4.2S
    umlal2 v10.2D, v14.4S, v26.4S
    umulh x4, x3, x9
    usra v31.2D, v1.2D, #30
    umlal2 v11.2D, v15.4S, v20.4S
    umlal v11.2D, v15.2S, v21.2S
    mul x11, x6, x20
    umlal v5.2D, v14.2S, v21.2S
    sli v8.2D, v31.2D, #22
    adcs x26, x28, x1
    mul x9, x17, x19
    adc x1, x23, xzr
    umlal2 v5.2D, v13.4S, v21.4S
    umulh x23, x17, x19
    umlal v5.2D, v13.2S, v22.2S
    adds x28, x14, x15
    usra v5.2D, v31.2D, #30
    adcs x17, x26, x4
    adc x14, x1, xzr
    umulh x15, x6, x20
    umlal v0.2D, v17.2S, v24.2S
    adds x26, x28, x22
    sli v8.2D, v5.2D, #52
    umlal2 v0.2D, v16.4S, v4.4S
    ushr v30.2D, v5.2D, #12
    umlal v0.2D, v16.2S, v4.2S
    mul x4, x21, x12
    adcs x1, x17, x27
    umlal v10.2D, v14.2S, v26.2S
    umlal2 v10.2D, v13.4S, v27.4S
    umlal v10.2D, v13.2S, v27.2S
    adc x22, x14, xzr
    adds x28, x9, x11
    mul x17, x10, x5
    adcs x27, x23, x15
    adc x9, xzr, xzr
    usra v10.2D, v5.2D, #30
    adds x14, x28, x4
    adcs x27, x27, x13
    sli v30.2D, v10.2D, #18
    umlal2 v0.2D, v15.4S, v26.4S
    adc x23, x9, xzr
    umlal v3.2D, v17.2S, v4.2S
    umlal2 v3.2D, v16.4S, v26.4S
    adds x9, x14, x17
    umulh x28, x10, x5
    umlal2 v11.2D, v14.4S, v21.4S
    umlal v11.2D, v14.2S, v22.2S
    adcs x4, x27, x28
    adc x11, x23, xzr
    umlal2 v11.2D, v13.4S, v22.4S
    umlal v11.2D, v13.2S, v23.2S
    umulh x15, x3, x25
    umlal v3.2D, v16.2S, v26.2S
    umull2 v1.2D, v12.4S, v20.4S
    usra v11.2D, v10.2D, #30
    mul x13, x3, x25
    adds x27, x9, x13
    umull2 v31.2D, v12.4S, v4.4S
    adcs x4, x4, x15
    sli v30.2D, v11.2D, #48
    adc x14, x11, xzr
    adds x17, x27, x1
    umulh x28, x10, x12
    ushr v10.2D, v11.2D, #16
    umlal2 v3.2D, v15.4S, v27.4S
    adcs x4, x4, x22
    umlal v0.2D, v15.2S, v26.2S
    mul x27, x21, x20
    umlal2 v0.2D, v14.4S, v27.4S
    adc x9, x14, xzr
    umlal v0.2D, v14.2S, v27.2S
    umlal v3.2D, v15.2S, v27.2S
    mul x23, x6, x19
    umlal2 v0.2D, v13.4S, v28.4S
    umlal2 v3.2D, v14.4S, v28.4S
    umlal v0.2D, v13.2S, v28.2S
    umulh x25, x21, x20
    umlal2 v25.2D, v16.4S, v20.4S
    usra v0.2D, v11.2D, #30
    umlal v25.2D, v16.2S, v21.2S
    umlal2 v25.2D, v15.4S, v21.4S
    umlal v25.2D, v15.2S, v22.2S
    umlal2 v25.2D, v14.4S, v22.4S
    umlal v25.2D, v14.2S, v23.2S
    sli v10.2D, v0.2D, #14
    umlal2 v25.2D, v13.4S, v23.4S
    umlal v25.2D, v13.2S, v18.2S
    adds x13, x23, x27
    umlal v3.2D, v14.2S, v28.2S
    umlal v19.2D, v12.2S, v20.2S
    umlal2 v19.2D, v17.4S, v20.4S
    umlal v19.2D, v17.2S, v21.2S
    umlal2 v3.2D, v13.4S, v29.4S
    umlal2 v19.2D, v16.4S, v21.4S
    umlal v19.2D, v16.2S, v22.2S
    umlal2 v19.2D, v15.4S, v22.4S
    umlal v19.2D, v15.2S, v23.2S
    umlal v31.2D, v12.2S, v4.2S
    umlal2 v19.2D, v14.4S, v23.4S
    umlal v3.2D, v13.2S, v29.2S
    usra v25.2D, v0.2D, #30
    umlal2 v31.2D, v17.4S, v26.4S
    umull2 v0.2D, v12.4S, v26.4S
    umlal v1.2D, v12.2S, v21.2S
    sli v10.2D, v25.2D, #44
    umlal2 v1.2D, v17.4S, v21.4S
    umlal v19.2D, v14.2S, v18.2S
    umlal v1.2D, v17.2S, v22.2S
    ushr v11.2D, v25.2D, #20
    umlal2 v1.2D, v16.4S, v22.4S
    umlal v1.2D, v16.2S, v23.2S
    umlal2 v1.2D, v15.4S, v23.4S
    umlal v1.2D, v15.2S, v18.2S
    umlal v0.2D, v12.2S, v26.2S
    umlal2 v1.2D, v14.4S, v18.4S
    umlal2 v0.2D, v17.4S, v27.4S
    umlal v0.2D, v17.2S, v27.2S
    umlal v31.2D, v17.2S, v26.2S
    umlal2 v19.2D, v13.4S, v18.4S
    umull2 v21.2D, v12.4S, v21.4S
    usra v3.2D, v25.2D, #30
    umlal2 v0.2D, v16.4S, v28.4S
    umlal2 v31.2D, v16.4S, v27.4S
    usra v19.2D, v3.2D, #30
    umlal v31.2D, v16.2S, v27.2S
    umlal2 v31.2D, v15.4S, v28.4S
    umlal v0.2D, v16.2S, v28.2S
    umlal v31.2D, v15.2S, v28.2S
    umlal2 v31.2D, v14.4S, v29.4S
    umlal v31.2D, v14.2S, v29.2S
    umlal v21.2D, v12.2S, v22.2S
    umlal2 v0.2D, v15.4S, v29.4S
    sli v11.2D, v3.2D, #10
    umlal2 v21.2D, v17.4S, v22.4S
    umlal v21.2D, v17.2S, v23.2S
    umlal2 v21.2D, v16.4S, v23.4S
    umlal v21.2D, v16.2S, v18.2S
    umlal2 v21.2D, v15.4S, v18.4S
    usra v31.2D, v19.2D, #30
    usra v1.2D, v31.2D, #30
    umlal v0.2D, v15.2S, v29.2S
    usra v0.2D, v1.2D, #30
    umull2 v15.2D, v12.4S, v27.4S
    umlal v15.2D, v12.2S, v27.2S
    umlal2 v15.2D, v17.4S, v28.4S
    umulh x15, x6, x19
    umlal v15.2D, v17.2S, v28.2S
    umlal2 v15.2D, v16.4S, v29.4S
    usra v21.2D, v0.2D, #30
    ushr v14.2D, v1.2D, #28
    sli v14.2D, v0.2D, #2
    umull2 v20.2D, v12.4S, v22.4S
    umlal v15.2D, v16.2S, v29.2S
    usra v15.2D, v21.2D, #30
    sli v14.2D, v21.2D, #32
    ushr v13.2D, v19.2D, #24
    umlal v20.2D, v12.2S, v23.2S
    umlal2 v20.2D, v17.4S, v23.4S
    sli v11.2D, v19.2D, #40
    sli v13.2D, v31.2D, #6
    sli v14.2D, v15.2D, #62
    umlal v20.2D, v17.2S, v18.2S
    sli v13.2D, v1.2D, #36
    ushr v19.2D, v15.2D, #2
    umlal2 v20.2D, v16.4S, v18.4S
    adcs x11, x15, x25
    mul x23, x10, x12
    usra v20.2D, v15.2D, #30
    umull2 v15.2D, v12.4S, v28.4S
    adc x22, xzr, xzr
    umlal v15.2D, v12.2S, v28.2S
    adds x1, x13, x23
    mul x23, x3, x5
    sli v19.2D, v20.2D, #28
    umlal2 v15.2D, v17.4S, v29.4S
    adcs x14, x11, x28
    umlal v15.2D, v17.2S, v29.2S
    umulh x11, x3, x5
    adc x22, x22, xzr
    adds x27, x1, x23
    usra v15.2D, v20.2D, #30
    umull2 v20.2D, v12.4S, v23.4S
    adcs x5, x14, x11
    adc x11, x22, xzr
    umulh x22, x10, x20
    adds x4, x27, x4
    umlal v20.2D, v12.2S, v18.2S
    adcs x5, x5, x9
    sli v19.2D, v15.2D, #58
    umlal2 v20.2D, v17.4S, v18.4S
    adc x9, x11, xzr
    mul x11, x10, x20
    usra v20.2D, v15.2D, #30
    ushr v16.2D, v15.2D, #6
    str q2, [x0, #32]
    umull2 v15.2D, v12.4S, v29.4S
    mul x6, x21, x19
    umlal v15.2D, v12.2S, v29.2S
    umull2 v12.2D, v12.4S, v18.4S
    sli v16.2D, v20.2D, #24
    umulh x15, x21, x19
    usra v15.2D, v20.2D, #30
    adds x25, x6, x11
    adcs x6, x15, x22
    mul x22, x3, x12
    ushr v17.2D, v15.2D, #10
    usra v12.2D, v15.2D, #30
    sli v16.2D, v15.2D, #54
    umulh x12, x3, x12
    adc x11, xzr, xzr
    adds x13, x25, x22
    sli v17.2D, v12.2D, #20
    adcs x6, x6, x12
    umulh x12, x3, x20
    adc x11, x11, xzr
    adds x5, x13, x5
    adcs x6, x6, x9
    adc x9, x11, xzr
    mul x28, x10, x19
    mul x11, x3, x20
    umov x13, v30.d[0]
    umulh x1, x10, x19
    adds x10, x28, x11
    mul x23, x3, x19
    umov x14, v10.d[0]
    adc x27, x1, x12
    adds x6, x10, x6
    umov x12, v8.d[0]
    adc x21, x27, x9
    umov x10, v9.d[0]
    umov x22, v11.d[1]
    add x15, x23, x21
    umov x25, v6.d[0]
    umov x23, v13.d[1]
    subs x9, x24, x25
    umov x19, v11.d[0]
    sbcs x11, x8, x10
    umov x20, v13.d[0]
    sbcs x12, x2, x12
    umov x28, v9.d[1]
    umov x3, v7.d[0]
    str x3, [x0, #80]
    sbcs x13, x7, x13
    umov x2, v8.d[1]
    sbcs x14, x16, x14
    umov x1, v30.d[1]
    sbcs x27, x26, x19
    umov x21, v10.d[1]
    sbcs x3, x17, x20
    umov x16, v14.d[0]
    umov x24, v14.d[1]
    sbcs x4, x4, x16
    umov x16, v19.d[0]
    umov x8, v19.d[1]
    sbcs x5, x5, x16
    umov x16, v16.d[0]
    sbcs x6, x6, x16
    umov x16, v6.d[1]
    umov x26, v16.d[1]
    sbc x7, x15, xzr
    umov x19, v17.d[1]
    subs x9, x9, x16
    sbcs x11, x11, x28
    sbcs x12, x12, x2
    sbcs x13, x13, x1
    sbcs x14, x14, x21
    sbcs x15, x27, x22
    sbcs x3, x3, x23
    sbcs x4, x4, x24
    sbcs x5, x5, x8
    sbcs x6, x6, x26
    sbc x7, x7, x19
    adds x15, x16, x15
    adcs x3, x28, x3
    adcs x4, x2, x4
    umov x27, v11.d[0]
    adcs x5, x1, x5
    umov x17, v10.d[0]
    adcs x6, x21, x6
    umov x20, v30.d[0]
    adcs x7, x22, x7
    umov x22, v8.d[0]
    adcs x16, x23, xzr
    adcs x28, x24, xzr
    adcs x2, x8, xzr
    adcs x1, x26, xzr
    adc x21, x19, xzr
    mov x26, #0x11000000
    mul x23, x25, x26
    adds x9, x27, x9
    umov x24, v13.d[0]
    adcs x11, x24, x11
    umov x8, v14.d[0]
    umulh x19, x25, x26
    adcs x12, x8, x12
    umov x25, v19.d[0]
    adcs x13, x25, x13
    umov x25, v16.d[0]
    mul x27, x10, x26
    adcs x14, x25, x14
    adc x25, xzr, xzr
    umulh x10, x10, x26
    adds x8, x27, x19
    mul x24, x22, x26
    umulh x22, x22, x26
    adcs x10, x24, x10
    mul x19, x20, x26
    adcs x22, x19, x22
    umulh x27, x20, x26
    mul x24, x17, x26
    adcs x19, x24, x27
    umulh x24, x17, x26
    mul x20, x9, x26
    adcs x24, x20, x24
    umulh x9, x9, x26
    mul x27, x11, x26
    adcs x9, x27, x9
    umulh x11, x11, x26
    mul x27, x12, x26
    adcs x11, x27, x11
    umulh x12, x12, x26
    mul x17, x13, x26
    adcs x12, x17, x12
    umulh x13, x13, x26
    mul x20, x14, x26
    adcs x13, x20, x13
    umulh x14, x14, x26
    mul x25, x25, x26
    adc x14, x25, x14
    adds x15, x23, x15
    adcs x3, x8, x3
    adcs x4, x10, x4
    extr x27, x3, x15, #63
    and x17, x15, #0x7fffffffffffffff
    extr x3, x4, x3, #63
    adcs x5, x22, x5
    extr x4, x5, x4, #63
    adcs x6, x19, x6
    stp x27, x3, [x0, #88]
    adcs x7, x24, x7
    adcs x8, x9, x16
    adcs x9, x11, x28
    extr x5, x6, x5, #63
    extr x20, x8, x7, #63
    adcs x10, x12, x2
    extr x6, x7, x6, #63
    stp x4, x5, [x0, #104]
    adcs x11, x13, x1
    extr x8, x9, x8, #63
    stp x6, x20, [x0, #120]
    adc x12, x14, x21
    mov x14, #17
    umulh x13, x17, x14
    mul x16, x17, x14
    extr x13, x13, x16, #39
    lsl x15, x16, #25
    extr x26, x11, x10, #63
    extr x11, x12, x11, #63
    lsr x12, x12, #63
    extr x9, x10, x9, #63
    adds x11, x11, x15
    stp x8, x9, [x0, #136]
    adc x12, x12, x13
    stp x26, x11, [x0, #152]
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
