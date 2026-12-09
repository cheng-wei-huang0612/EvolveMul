// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: gf/17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/sym/__15.sym.s; SHA-256: b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13
// SLOTHY version: 0.1.12; revision unavailable in the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: 03f8da89b9795c0aacc29edf6b65072c4ac22ab1687007ca87ea1f115fa0d2a6
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: FCL_hydra4.
// Effective configuration: {"after": 14, "allow_spills": false, "borrow_link": true, "cascade": false, "count": 8, "delay_other": 1, "driver_sha256": "3f996c0e46cbd63d2e6778601d21eae684d03d48285a807b35772a5dd0b8b6bb", "fixed": false, "input_profile_sha256": "cf34b80645f0424c8a249e72e8bd69702215eed8179153b5a6afd5807b99a617", "kinds": "umov", "last_use": 84, "lead": 12, "link_vector": "v30", "margin": 28, "model": false, "preserve_nonselected_instruction_order_per_window": true, "relax": 7, "reverse": false, "seed": 73, "seed_archive": "gf/17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__15.opt.77c209123aa0753a.s", "seed_archive_sha256": "77c209123aa0753a79acbcbeb9f186e9e890bc9a471ff8e0331e2b549aa3bf69", "selected_windows": [{"focal": 176, "kind": "umov", "last_use": 218, "range": [131, 219], "slot": 2, "state": "UNKNOWN"}, {"focal": 120, "kind": "umov", "last_use": 167, "range": [75, 168], "slot": 1, "state": "UNKNOWN"}, {"focal": 62, "kind": "umov", "last_use": 118, "range": [17, 119], "slot": 0, "state": "UNKNOWN"}, {"focal": 329, "kind": "umov", "last_use": 371, "range": [284, 372], "slot": 5, "state": "UNKNOWN"}, {"focal": 278, "kind": "umov", "last_use": 320, "range": [233, 321], "slot": 4, "state": "UNKNOWN"}, {"advance": 28, "after": 614, "before": 642, "delayed": ["618"], "focal": 647, "kind": "umov", "last_use": 700, "range": [602, 701], "slot": 11, "state": "moved"}, {"advance": 12, "after": 412, "before": 424, "delayed": [], "focal": 429, "kind": "umov", "last_use": 473, "range": [384, 474], "slot": 7, "state": "moved"}, {"focal": 380, "kind": "umov", "last_use": 423, "range": [335, 424], "slot": 6, "state": "UNKNOWN"}], "selfcheck": true, "target": "apple-m4p", "threshold": 0.95, "timeout": 4, "workers": 2}
// Selfcheck passed. Native correctness and speed are recorded in README.md.
// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__15

.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-80]!                                                  // @slothy:writes=["frame_0"]
    stp x21, x22, [sp, #16]                                                    // @slothy:writes=["frame_16"]
    stp x23, x24, [sp, #32]                                                    // @slothy:writes=["frame_32"]
    stp x25, x26, [sp, #48]                                                    // @slothy:writes=["frame_48"]
    stp x27, x28, [sp, #64]                                                    // @slothy:writes=["frame_64"]
    dup v30.2d, x30
slothy_zone0_begin:
    mov x26, #0x22000000
    ldp x14, x5, [x1, #88]
    ldp x3, x10, [x1, #0]
    ldp x9, x6, [x1, #16]
    ldr x12, [x1, #80]
    ldp x7, x28, [x1, #64]
    ldp x22, x16, [x1, #104]
    ldp x21, x17, [x1, #136]
    ldp x8, x27, [x1, #120]
    ldp x24, x15, [x1, #48]
    adds x23, x3, x14
    ldp x20, x4, [x1, #32]
    adcs x19, x10, x5
    adcs x13, x9, x22
    ldp x11, x25, [x1, #152]
    adcs x2, x6, x16
    fmov d3, x23
    fmov d31, x2
    adcs x2, x20, x8
    fmov d22, x2
    adcs x2, x4, x27
    fmov d6, x2
    adcs x2, x24, x21
    fmov d21, x2
    ldr x23, [x1, #168]
    adcs x2, x15, x17
    fmov d23, x19
    adcs x19, x7, x11
    fmov d28, x2
    adcs x2, x28, x25
    fmov d7, x19
    adc x19, x12, x23
    subs x14, x3, x14
    fmov d19, x19
    sbcs x19, x10, x5
    fmov d27, x13
    sbcs x5, x9, x22
    sbcs x16, x6, x16
    sbcs x8, x20, x8
    sbcs x27, x4, x27
    extr x13, x7, x15, #63
    sbcs x22, x24, x21
    extr x21, x10, x3, #63
    fmov d2, x21
    sbcs x21, x15, x17
    sbcs x11, x7, x11
    fmov d25, x13
    extr x13, x28, x7, #63
    fmov d0, x2
    fmov d17, x13
    sbcs x13, x28, x25
    lsl x2, x3, #1
    extr x3, x12, x28, #63
    sbc x23, x12, x23
    fmov d16, x3
    extr x12, x4, x20, #63
    subs x3, x14, #2
    umov x14, v3.d[0]
    fmov d20, x12
    extr x12, x24, x4, #63
    sbcs x4, x19, xzr
    sbcs x5, x5, xzr
    extr x28, x20, x6, #63
    extr x19, x6, x9, #63
    fmov d18, x28
    sbcs x6, x16, xzr
    extr x28, x9, x10, #63
    sbcs x7, x8, xzr
    sbcs x8, x27, xzr
    fmov d24, x19
    fmov d5, x12
    sbcs x9, x22, xzr
    umulh x25, x4, x14
    extr x12, x15, x24, #63
    fmov d29, x12
    fmov d4, x2
    mov x2, #0x11000000
    fmov d1, x28
    sbcs x10, x21, xzr
    mul x15, x3, x14
    mul x17, x4, x14
    mul x22, x8, x14
    umulh x19, x15, x2
    mul x27, x5, x14
    add x28, x15, x15, lsl                       #4
    sbcs x11, x11, xzr
    umulh x16, x7, x14
    sbcs x12, x13, xzr
    mul x24, x6, x14
    umulh x21, x3, x14
    lsl x28, x28, #24
    umulh x20, x5, x14
    sbc x23, x23, xzr
    add x13, x23, x26
    mul x15, x13, x14
    umulh x26, x6, x14
    mul x23, x9, x14
    adds x15, x15, x28
    umulh x28, x8, x14
    adc x19, x19, xzr
    adds x17, x17, x21
    mul x21, x7, x14
    adcs x27, x27, x25
    mul x25, x11, x14
    adcs x20, x24, x20
    umulh x24, x9, x14
    adcs x21, x21, x26
    mul x26, x10, x14
    adcs x22, x22, x16
    umulh x16, x10, x14
    adcs x23, x23, x28
    umulh x28, x11, x14
    adcs x24, x26, x24
    mul x26, x12, x14
    adcs x25, x25, x16
    umov x16, v23.d[0]
    adcs x26, x26, x28
    umulh x28, x12, x14
    umulh x14, x13, x14
    adcs x15, x15, x28
    mul x28, x3, x16
    adc x14, x19, x14
    mul x19, x4, x16
    adds x17, x17, x28
    mul x28, x5, x16
    adcs x19, x27, x19
    mul x27, x6, x16
    adcs x20, x20, x28
    adcs x21, x21, x27
    mul x27, x7, x16
    mul x28, x8, x16
    adcs x22, x22, x27
    mul x27, x9, x16
    adcs x28, x23, x28
    mul x23, x10, x16
    adcs x24, x24, x27
    umulh x27, x17, x2
    adcs x25, x25, x23
    add x17, x17, x17, lsl               #4
    mul x23, x11, x16
    lsl x17, x17, #24
    adcs x26, x26, x23
    mul x23, x12, x16
    adcs x15, x15, x23
    mul x23, x13, x16
    adcs x14, x14, x23
    umulh x23, x3, x16
    adc x27, x27, xzr
    adds x14, x14, x17
    adc x17, x27, xzr
    umulh x27, x4, x16
    adds x19, x19, x23
    umulh x23, x5, x16
    adcs x20, x20, x27
    umulh x27, x6, x16
    adcs x21, x21, x23
    umulh x23, x7, x16
    adcs x22, x22, x27
    umulh x27, x8, x16
    adcs x23, x28, x23
    umulh x28, x10, x16
    adcs x24, x24, x27
    umulh x27, x9, x16
    adcs x25, x25, x27
    umulh x27, x11, x16
    adcs x26, x26, x28
    umulh x28, x12, x16
    umulh x16, x13, x16
    adcs x15, x15, x27
    adcs x14, x14, x28
    adc x16, x17, x16
    umov x17, v27.d[0]
    mul x27, x4, x17
    mul x28, x3, x17
    adds x19, x19, x28
    mul x28, x5, x17
    adcs x20, x20, x27
    mul x27, x6, x17
    adcs x21, x21, x28
    mul x28, x7, x17
    adcs x22, x22, x27
    mul x27, x8, x17
    adcs x23, x23, x28
    adcs x24, x24, x27
    mul x28, x10, x17
    mul x27, x9, x17
    adcs x25, x25, x27
    mul x27, x11, x17
    adcs x26, x26, x28
    mul x28, x12, x17
    adcs x15, x15, x27
    mul x27, x13, x17
    adcs x14, x14, x28
    add x28, x19, x19, lsl                 #4
    umulh x19, x19, x2
    lsl x28, x28, #24
    adcs x16, x16, x27
    umulh x27, x3, x17
    adc x19, x19, xzr
    adds x16, x16, x28
    umulh x28, x4, x17
    adc x19, x19, xzr
    adds x20, x20, x27
    adcs x28, x21, x28
    umulh x21, x5, x17
    umulh x27, x6, x17
    adcs x22, x22, x21
    umulh x21, x7, x17
    adcs x23, x23, x27
    umulh x27, x8, x17
    adcs x24, x24, x21
    umulh x21, x9, x17
    adcs x25, x25, x27
    umulh x27, x10, x17
    adcs x26, x26, x21
    umulh x21, x11, x17
    adcs x15, x15, x27
    umulh x27, x13, x17
    umulh x17, x12, x17
    adcs x14, x14, x21
    adcs x16, x16, x17
    adc x17, x19, x27
    umov x19, v31.d[0]
    mul x27, x3, x19
    adds x20, x20, x27
    mul x21, x4, x19
    mul x27, x5, x19
    adcs x21, x28, x21
    mul x28, x6, x19
    adcs x22, x22, x27
    mul x27, x7, x19
    adcs x23, x23, x28
    mul x28, x8, x19
    adcs x24, x24, x27
    mul x27, x9, x19
    adcs x25, x25, x28
    mul x28, x10, x19
    adcs x26, x26, x27
    mul x27, x11, x19
    adcs x15, x15, x28
    mul x28, x12, x19
    adcs x14, x14, x27
    mul x27, x13, x19
    adcs x16, x16, x28
    adcs x17, x17, x27
    umulh x27, x3, x19
    add x28, x20, x20, lsl                   #4
    umulh x20, x20, x2
    lsl x28, x28, #24
    adc x20, x20, xzr
    adds x17, x17, x28
    umulh x28, x4, x19
    adc x20, x20, xzr
    adds x21, x21, x27
    umulh x27, x5, x19
    adcs x22, x22, x28
    umulh x28, x6, x19
    adcs x23, x23, x27
    umulh x27, x7, x19
    adcs x24, x24, x28
    umulh x28, x8, x19
    adcs x25, x25, x27
    umulh x27, x9, x19
    adcs x26, x26, x28
    umulh x28, x10, x19
    adcs x15, x15, x27
    umulh x27, x11, x19
    adcs x14, x14, x28
    umulh x28, x12, x19
    adcs x16, x16, x27
    umulh x27, x13, x19
    adcs x17, x17, x28
    adc x19, x20, x27
    umov x20, v22.d[0]
    mul x27, x4, x20
    mul x28, x3, x20
    adds x21, x21, x28
    mul x28, x5, x20
    adcs x22, x22, x27
    mul x27, x6, x20
    adcs x23, x23, x28
    mul x28, x7, x20
    adcs x24, x24, x27
    mul x27, x8, x20
    adcs x25, x25, x28
    adcs x26, x26, x27
    mul x28, x9, x20
    mul x27, x10, x20
    adcs x15, x15, x28
    mul x28, x11, x20
    adcs x14, x14, x27
    mul x27, x12, x20
    adcs x16, x16, x28
    mul x28, x13, x20
    adcs x17, x17, x27
    add x27, x21, x21, lsl                   #4
    umulh x21, x21, x2
    lsl x27, x27, #24
    adcs x19, x19, x28
    umulh x28, x3, x20
    adc x21, x21, xzr
    adds x19, x19, x27
    umulh x27, x4, x20
    adc x21, x21, xzr
    adds x22, x22, x28
    adcs x23, x23, x27
    umulh x28, x5, x20
    umulh x27, x6, x20
    adcs x28, x24, x28
    umulh x24, x7, x20
    adcs x25, x25, x27
    umulh x27, x8, x20
    adcs x26, x26, x24
    umulh x24, x9, x20
    adcs x15, x15, x27
    umulh x27, x10, x20
    adcs x14, x14, x24
    umulh x24, x11, x20
    adcs x16, x16, x27
    umulh x27, x12, x20
    umulh x20, x13, x20
    adcs x17, x17, x24
    adcs x19, x19, x27
    adc x20, x21, x20
    umov x21, v6.d[0]
    mul x27, x4, x21
    mul x24, x3, x21
    adds x22, x22, x24
    mul x24, x5, x21
    adcs x23, x23, x27
    mul x27, x6, x21
    adcs x24, x28, x24
    mul x28, x7, x21
    adcs x25, x25, x27
    mul x27, x8, x21
    adcs x26, x26, x28
    mul x28, x9, x21
    adcs x15, x15, x27
    mul x27, x10, x21
    adcs x14, x14, x28
    mul x28, x11, x21
    adcs x16, x16, x27
    mul x27, x12, x21
    adcs x17, x17, x28
    mul x28, x13, x21
    adcs x19, x19, x27
    add x27, x22, x22, lsl                   #4
    umulh x22, x22, x2
    adcs x20, x20, x28
    umulh x28, x3, x21
    lsl x27, x27, #24
    adc x22, x22, xzr
    adds x20, x20, x27
    umulh x27, x4, x21
    adc x22, x22, xzr
    adds x23, x23, x28
    umulh x28, x5, x21
    adcs x24, x24, x27
    umulh x27, x6, x21
    adcs x25, x25, x28
    umulh x28, x7, x21
    adcs x26, x26, x27
    umulh x27, x8, x21
    adcs x15, x15, x28
    umulh x28, x9, x21
    adcs x14, x14, x27
    umulh x27, x10, x21
    adcs x16, x16, x28
    umulh x28, x11, x21
    adcs x17, x17, x27
    umulh x27, x13, x21
    umulh x21, x12, x21
    adcs x19, x19, x28
    adcs x20, x20, x21
    adc x21, x22, x27
    umov x22, v21.d[0]
    mul x27, x4, x22
    mul x28, x3, x22
    adds x23, x23, x28
    mul x28, x5, x22
    adcs x24, x24, x27
    mul x27, x6, x22
    adcs x25, x25, x28
    mul x28, x7, x22
    adcs x26, x26, x27
    mul x27, x8, x22
    adcs x15, x15, x28
    add x28, x23, x23, lsl                     #4
    adcs x14, x14, x27
    umulh x27, x23, x2
    lsl x23, x28, #24
    mul x28, x9, x22
    adcs x16, x16, x28
    mul x28, x10, x22
    adcs x17, x17, x28
    mul x28, x11, x22
    adcs x19, x19, x28
    mul x28, x12, x22
    adcs x20, x20, x28
    mul x28, x13, x22
    adcs x21, x21, x28
    adc x27, x27, xzr
    adds x21, x21, x23
    adc x23, x27, xzr
    umulh x27, x3, x22
    adds x24, x24, x27
    umulh x27, x4, x22
    adcs x27, x25, x27
    umulh x25, x6, x22
    umulh x28, x5, x22
    adcs x26, x26, x28
    umulh x28, x7, x22
    umov x30, v28.d[0]
    adcs x15, x15, x25
    umulh x25, x8, x22
    adcs x14, x14, x28
    umulh x28, x9, x22
    adcs x16, x16, x25
    umulh x25, x10, x22
    adcs x17, x17, x28
    umulh x28, x11, x22
    adcs x19, x19, x25
    umulh x25, x12, x22
    umulh x22, x13, x22
    adcs x20, x20, x28
    adcs x21, x21, x25
    adc x22, x23, x22
    mul x23, x3, x30
    mul x25, x4, x30
    adds x24, x24, x23
    mul x23, x5, x30
    adcs x25, x27, x25
    mul x27, x6, x30
    adcs x26, x26, x23
    mul x23, x7, x30
    adcs x15, x15, x27
    mul x27, x8, x30
    adcs x14, x14, x23
    mul x23, x9, x30
    adcs x16, x16, x27
    mul x27, x10, x30
    adcs x17, x17, x23
    mul x23, x11, x30
    adcs x19, x19, x27
    mul x27, x12, x30
    adcs x20, x20, x23
    mul x23, x13, x30
    adcs x27, x21, x27
    add x21, x24, x24, lsl                   #4
    umulh x24, x24, x2
    lsl x21, x21, #24
    adcs x22, x22, x23
    umulh x23, x3, x30
    adc x24, x24, xzr
    adds x22, x22, x21
    umulh x21, x4, x30
    adc x24, x24, xzr
    adds x25, x25, x23
    umulh x23, x5, x30
    adcs x26, x26, x21
    umulh x21, x6, x30
    adcs x15, x15, x23
    umulh x23, x7, x30
    adcs x14, x14, x21
    umulh x21, x8, x30
    adcs x16, x16, x23
    umulh x23, x9, x30
    adcs x17, x17, x21
    umulh x21, x10, x30
    adcs x19, x19, x23
    umulh x23, x12, x30
    adcs x20, x20, x21
    umulh x21, x11, x30
    umulh x28, x13, x30
    adcs x21, x27, x21
    adcs x22, x22, x23
    adc x23, x24, x28
    umov x24, v7.d[0]
    mul x28, x3, x24
    mul x27, x4, x24
    adds x25, x25, x28
    mul x28, x5, x24
    adcs x26, x26, x27
    mul x27, x6, x24
    adcs x15, x15, x28
    mul x28, x7, x24
    adcs x14, x14, x27
    mul x27, x8, x24
    adcs x16, x16, x28
    mul x28, x9, x24
    adcs x17, x17, x27
    mul x27, x10, x24
    adcs x28, x19, x28
    mul x19, x11, x24
    adcs x20, x20, x27
    mul x27, x12, x24
    adcs x21, x21, x19
    add x19, x25, x25, lsl                 #4
    adcs x22, x22, x27
    lsl x27, x19, #24
    umulh x25, x25, x2
    mul x19, x13, x24
    adcs x23, x23, x19
    umulh x19, x3, x24
    adc x25, x25, xzr
    adds x23, x23, x27
    umulh x27, x4, x24
    adc x25, x25, xzr
    adds x26, x26, x19
    umulh x19, x5, x24
    adcs x15, x15, x27
    umulh x27, x6, x24
    adcs x14, x14, x19
    umulh x19, x7, x24
    adcs x16, x16, x27
    umulh x27, x8, x24
    adcs x17, x17, x19
    umulh x19, x9, x24
    adcs x27, x28, x27
    umulh x28, x11, x24
    adcs x20, x20, x19
    umulh x19, x10, x24
    adcs x21, x21, x19
    umulh x19, x12, x24
    adcs x22, x22, x28
    umulh x28, x13, x24
    adcs x23, x23, x19
    adc x24, x25, x28
    umov x25, v0.d[0]
    mul x28, x3, x25
    mul x19, x4, x25
    adds x28, x26, x28
    mul x26, x5, x25
    adcs x15, x15, x19
    mul x19, x6, x25
    adcs x14, x14, x26
    mul x26, x7, x25
    adcs x16, x16, x19
    mul x19, x8, x25
    adcs x17, x17, x26
    mul x26, x9, x25
    adcs x19, x27, x19
    umulh x27, x28, x2
    adcs x20, x20, x26
    mul x26, x10, x25
    adcs x21, x21, x26
    mul x26, x11, x25
    adcs x22, x22, x26
    mul x26, x12, x25
    adcs x23, x23, x26
    add x26, x28, x28, lsl               #4
    lsl x28, x26, #24
    mul x26, x13, x25
    adcs x24, x24, x26
    adc x27, x27, xzr
    adds x24, x24, x28
    umulh x28, x3, x25
    adc x26, x27, xzr
    umulh x27, x4, x25
    adds x15, x15, x28
    umulh x28, x5, x25
    adcs x14, x14, x27
    umulh x27, x6, x25
    adcs x16, x16, x28
    umulh x28, x8, x25
    adcs x17, x17, x27
    umulh x27, x7, x25
    adcs x19, x19, x27
    umulh x27, x9, x25
    adcs x20, x20, x28
    umulh x28, x10, x25
    adcs x21, x21, x27
    umulh x27, x11, x25
    adcs x22, x22, x28
    umulh x28, x13, x25
    umulh x25, x12, x25
    adcs x23, x23, x27
    adcs x24, x24, x25
    adc x25, x26, x28
    umov x26, v19.d[0]
    mul x27, x4, x26
    mul x28, x3, x26
    umulh x4, x4, x26
    mul x13, x13, x26
    umulh x3, x3, x26
    adds x15, x15, x28
    adcs x14, x14, x27
    mul x27, x5, x26
    umulh x5, x5, x26
    mul x28, x6, x26
    umulh x6, x6, x26
    adcs x16, x16, x27
    umulh x27, x15, x2
    mul x2, x7, x26
    umulh x7, x7, x26
    adcs x17, x17, x28
    add x28, x15, x15, lsl                   #4
    mul x15, x8, x26
    umulh x8, x8, x26
    adcs x19, x19, x2
    mul x2, x9, x26
    umulh x9, x9, x26
    adcs x20, x20, x15
    lsl x15, x28, #24
    mul x28, x10, x26
    umulh x10, x10, x26
    adcs x21, x21, x2
    mul x2, x11, x26
    umulh x11, x11, x26
    adcs x22, x22, x28
    mul x28, x12, x26
    umulh x12, x12, x26
    adcs x23, x23, x2
    adcs x24, x24, x28
    umov x30, v4.d[0]
    mov x2, #0x11000000
    adcs x28, x25, x13
    adc x26, x27, xzr
    adds x13, x28, x15
    adc x15, x26, xzr
    adds x27, x14, x3
    adcs x4, x16, x4
    adcs x5, x17, x5
    and x26, x27, x4
    and x14, x26, x5
    adcs x6, x19, x6
    and x17, x14, x6
    adcs x7, x20, x7
    and x26, x17, x7
    adcs x8, x21, x8
    adcs x9, x22, x9
    and x26, x26, x8
    and x26, x26, x9
    adcs x10, x23, x10
    ldp x19, x20, [x1, #120]
    and x26, x26, x10
    adcs x11, x24, x11
    ldp x23, x24, [x1, #152]
    ldp x16, x17, [x1, #104]
    and x26, x26, x11
    adcs x12, x13, x12
    ldp x21, x22, [x1, #136]
    and x26, x26, x12
    adc x13, x15, xzr
    ldp x14, x15, [x1, #88]
    adds x26, x26, #1
    adc x26, x13, xzr
    subs x26, x26, x2
    csel x13, x26, x13, cs
    mov x2, #0x11000000
    ldr x25, [x1, #168]
    adcs x28, x27, xzr
    str x13, [x0, #80]
    adcs x4, x4, xzr
    adcs x5, x5, xzr
    adcs x6, x6, xzr
    adcs x7, x7, xzr
    adcs x8, x8, xzr
    stp x5, x6, [x0, #16]
    mul x27, x25, x30
    umulh x1, x19, x30
    stp x7, x8, [x0, #32]
    stp x28, x4, [x0, #0]
    mul x6, x14, x30
    umulh x8, x15, x30
    mul x7, x16, x30
    mul x26, x20, x30
    umulh x13, x17, x30
    adcs x9, x9, xzr
    umulh x5, x6, x2
    mul x28, x17, x30
    adcs x10, x10, xzr
    stp x9, x10, [x0, #48]
    add x10, x6, x6, lsl                       #4
    mul x9, x15, x30
    umulh x6, x14, x30
    adcs x11, x11, xzr
    adc x4, x12, xzr
    lsl x12, x10, #24
    stp x11, x4, [x0, #64]
    adds x4, x27, x12
    umulh x12, x16, x30
    umulh x11, x20, x30
    mul x27, x19, x30
    adc x5, x5, xzr
    adds x6, x9, x6
    adcs x7, x7, x8
    adcs x8, x28, x12
    mul x28, x21, x30
    mul x12, x22, x30
    adcs x9, x27, x13
    mul x13, x23, x30
    umulh x27, x21, x30
    adcs x10, x26, x1
    umulh x1, x22, x30
    mul x26, x24, x30
    adcs x28, x28, x11
    umulh x11, x23, x30
    adcs x12, x12, x27
    umulh x27, x24, x30
    umulh x3, x25, x30
    adcs x13, x13, x1
    adcs x26, x26, x11
    adcs x4, x4, x27
    adc x3, x5, x3
    umov x5, v2.d[0]
    mul x27, x16, x5
    mul x1, x15, x5
    mul x11, x14, x5
    adds x6, x6, x11
    mul x11, x17, x5
    adcs x7, x7, x1
    mul x1, x19, x5
    adcs x8, x8, x27
    mul x27, x21, x5
    adcs x9, x9, x11
    mul x11, x20, x5
    adcs x1, x10, x1
    mul x10, x22, x5
    adcs x11, x28, x11
    mul x28, x23, x5
    adcs x12, x12, x27
    umov x27, v1.d[0]
    adcs x13, x13, x10
    umulh x10, x6, x2
    add x6, x6, x6, lsl                     #4
    adcs x26, x26, x28
    mul x28, x24, x5
    lsl x6, x6, #24
    adcs x4, x4, x28
    mul x28, x25, x5
    adcs x3, x3, x28
    adc x28, x10, xzr
    adds x3, x3, x6
    umulh x6, x15, x5
    umulh x10, x14, x5
    adc x28, x28, xzr
    adds x7, x7, x10
    umulh x10, x17, x5
    adcs x8, x8, x6
    umulh x6, x16, x5
    adcs x9, x9, x6
    umulh x6, x19, x5
    adcs x10, x1, x10
    umulh x1, x20, x5
    adcs x11, x11, x6
    umulh x6, x21, x5
    adcs x12, x12, x1
    umulh x1, x23, x5
    adcs x13, x13, x6
    umulh x6, x22, x5
    adcs x26, x26, x6
    umulh x6, x24, x5
    umulh x5, x25, x5
    adcs x4, x4, x1
    adcs x3, x3, x6
    adc x5, x28, x5
    mul x6, x14, x27
    mul x28, x15, x27
    mul x1, x16, x27
    adds x7, x7, x6
    mul x6, x17, x27
    adcs x8, x8, x28
    mul x28, x21, x27
    adcs x9, x9, x1
    mul x1, x19, x27
    adcs x10, x10, x6
    mul x6, x20, x27
    adcs x11, x11, x1
    mul x1, x22, x27
    adcs x12, x12, x6
    mul x6, x23, x27
    adcs x13, x13, x28
    mul x28, x24, x27
    adcs x26, x26, x1
    mul x1, x25, x27
    adcs x6, x4, x6
    add x4, x7, x7, lsl                       #4
    umulh x7, x7, x2
    adcs x3, x3, x28
    umov x28, v24.d[0]
    adcs x1, x5, x1
    umulh x5, x14, x27
    lsl x4, x4, #24
    adc x7, x7, xzr
    adds x4, x1, x4
    umulh x1, x15, x27
    adc x7, x7, xzr
    adds x8, x8, x5
    umulh x5, x16, x27
    adcs x9, x9, x1
    umulh x1, x17, x27
    adcs x10, x10, x5
    umulh x5, x19, x27
    adcs x11, x11, x1
    umulh x1, x20, x27
    adcs x12, x12, x5
    umulh x5, x21, x27
    adcs x1, x13, x1
    umulh x13, x22, x27
    adcs x26, x26, x5
    umulh x5, x23, x27
    adcs x6, x6, x13
    umulh x13, x24, x27
    umulh x27, x25, x27
    adcs x3, x3, x5
    adcs x5, x4, x13
    adc x7, x7, x27
    mul x4, x15, x28
    mul x27, x14, x28
    mul x13, x16, x28
    adds x8, x8, x27
    mul x27, x17, x28
    adcs x9, x9, x4
    umov x4, v18.d[0]
    adcs x10, x10, x13
    mul x13, x19, x28
    adcs x11, x11, x27
    mul x27, x20, x28
    adcs x12, x12, x13
    mul x13, x21, x28
    adcs x27, x1, x27
    mul x1, x22, x28
    adcs x26, x26, x13
    mul x13, x23, x28
    adcs x6, x6, x1
    mul x1, x24, x28
    adcs x3, x3, x13
    mul x13, x25, x28
    adcs x5, x5, x1
    add x1, x8, x8, lsl                       #4
    umulh x8, x8, x2
    adcs x7, x7, x13
    umulh x13, x14, x28
    lsl x1, x1, #24
    adc x8, x8, xzr
    adds x7, x7, x1
    umulh x1, x15, x28
    adc x8, x8, xzr
    adds x9, x9, x13
    umulh x13, x16, x28
    adcs x10, x10, x1
    umulh x1, x17, x28
    adcs x11, x11, x13
    umulh x13, x19, x28
    adcs x12, x12, x1
    umulh x1, x20, x28
    adcs x13, x27, x13
    umulh x27, x21, x28
    adcs x26, x26, x1
    umulh x1, x22, x28
    adcs x6, x6, x27
    umulh x27, x23, x28
    adcs x3, x3, x1
    umulh x1, x25, x28
    umulh x28, x24, x28
    adcs x5, x5, x27
    mul x27, x14, x4
    adcs x7, x7, x28
    mul x28, x15, x4
    adc x8, x8, x1
    adds x9, x9, x27
    mul x1, x16, x4
    mul x27, x17, x4
    adcs x10, x10, x28
    mul x28, x19, x4
    adcs x11, x11, x1
    mul x1, x20, x4
    adcs x12, x12, x27
    mul x27, x21, x4
    adcs x13, x13, x28
    mul x28, x22, x4
    adcs x26, x26, x1
    mul x1, x23, x4
    adcs x6, x6, x27
    mul x27, x24, x4
    adcs x3, x3, x28
    mul x28, x25, x4
    adcs x5, x5, x1
    add x1, x9, x9, lsl                         #4
    umulh x9, x9, x2
    lsl x1, x1, #24
    adcs x7, x7, x27
    umov x27, v20.d[0]
    adcs x8, x8, x28
    umulh x28, x14, x4
    adc x9, x9, xzr
    adds x8, x8, x1
    umulh x1, x15, x4
    adc x9, x9, xzr
    adds x10, x10, x28
    umulh x28, x16, x4
    adcs x11, x11, x1
    umulh x1, x17, x4
    adcs x12, x12, x28
    umulh x28, x19, x4
    adcs x13, x13, x1
    umulh x1, x20, x4
    adcs x28, x26, x28
    umulh x26, x21, x4
    adcs x6, x6, x1
    umulh x1, x22, x4
    adcs x3, x3, x26
    umulh x26, x23, x4
    adcs x5, x5, x1
    umulh x1, x25, x4
    umulh x4, x24, x4
    adcs x7, x7, x26
    adcs x8, x8, x4
    adc x9, x9, x1
    mul x26, x14, x27
    mul x4, x15, x27
    mul x1, x16, x27
    adds x26, x10, x26
    mul x10, x17, x27
    adcs x11, x11, x4
    mul x4, x19, x27
    adcs x12, x12, x1
    umulh x1, x26, x2
    adcs x13, x13, x10
    add x10, x26, x26, lsl                     #4
    mul x26, x20, x27
    lsl x10, x10, #24
    adcs x28, x28, x4
    umov x4, v5.d[0]
    adcs x6, x6, x26
    mul x26, x21, x27
    adcs x3, x3, x26
    mul x26, x22, x27
    adcs x5, x5, x26
    mul x26, x23, x27
    adcs x7, x7, x26
    mul x26, x24, x27
    adcs x8, x8, x26
    mul x26, x25, x27
    adcs x9, x9, x26
    umulh x26, x15, x27
    adc x1, x1, xzr
    adds x9, x9, x10
    umulh x10, x14, x27
    adc x1, x1, xzr
    adds x11, x11, x10
    umulh x10, x19, x27
    adcs x12, x12, x26
    umulh x26, x16, x27
    adcs x13, x13, x26
    umulh x26, x17, x27
    adcs x26, x28, x26
    umulh x28, x20, x27
    adcs x6, x6, x10
    umulh x10, x21, x27
    adcs x3, x3, x28
    umulh x28, x22, x27
    adcs x5, x5, x10
    umulh x10, x23, x27
    adcs x7, x7, x28
    umulh x28, x24, x27
    adcs x8, x8, x10
    umulh x27, x25, x27
    adcs x9, x9, x28
    mul x28, x14, x4
    adc x27, x1, x27
    mul x10, x15, x4
    mul x1, x16, x4
    adds x28, x11, x28
    mul x11, x17, x4
    adcs x12, x12, x10
    mul x10, x19, x4
    adcs x13, x13, x1
    mul x1, x20, x4
    adcs x26, x26, x11
    mul x11, x21, x4
    adcs x6, x6, x10
    mul x10, x22, x4
    adcs x3, x3, x1
    mul x1, x23, x4
    adcs x5, x5, x11
    mul x11, x24, x4
    adcs x7, x7, x10
    add x10, x28, x28, lsl                       #4
    adcs x8, x8, x1
    umulh x28, x28, x2
    lsl x10, x10, #24
    umov x1, v29.d[0]
    adcs x9, x9, x11
    mul x11, x25, x4
    adcs x27, x27, x11
    umulh x11, x14, x4
    adc x28, x28, xzr
    adds x27, x27, x10
    umulh x10, x15, x4
    adc x28, x28, xzr
    adds x12, x12, x11
    umulh x11, x16, x4
    adcs x13, x13, x10
    umulh x10, x17, x4
    adcs x26, x26, x11
    umulh x11, x19, x4
    adcs x6, x6, x10
    umulh x10, x20, x4
    adcs x3, x3, x11
    umulh x11, x21, x4
    adcs x5, x5, x10
    umulh x10, x22, x4
    adcs x7, x7, x11
    umulh x11, x23, x4
    adcs x8, x8, x10
    umulh x10, x24, x4
    umulh x4, x25, x4
    adcs x9, x9, x11
    adcs x27, x27, x10
    adc x10, x28, x4
    mul x28, x14, x1
    mul x4, x15, x1
    mul x11, x16, x1
    adds x12, x12, x28
    mul x28, x17, x1
    adcs x13, x13, x4
    mul x4, x19, x1
    adcs x26, x26, x11
    umov x11, v25.d[0]
    adcs x6, x6, x28
    mul x28, x22, x1
    adcs x3, x3, x4
    mul x4, x20, x1
    adcs x5, x5, x4
    mul x4, x21, x1
    adcs x7, x7, x4
    mul x4, x23, x1
    adcs x8, x8, x28
    mul x28, x24, x1
    adcs x9, x9, x4
    mul x4, x25, x1
    adcs x28, x27, x28
    umulh x27, x12, x2
    add x12, x12, x12, lsl                     #4
    adcs x10, x10, x4
    umulh x4, x14, x1
    lsl x12, x12, #24
    adc x27, x27, xzr
    adds x10, x10, x12
    umulh x12, x15, x1
    adc x27, x27, xzr
    adds x4, x13, x4
    umulh x13, x16, x1
    adcs x26, x26, x12
    umulh x12, x17, x1
    adcs x6, x6, x13
    umulh x13, x19, x1
    adcs x3, x3, x12
    umulh x12, x20, x1
    adcs x5, x5, x13
    umulh x13, x21, x1
    adcs x7, x7, x12
    umulh x12, x22, x1
    adcs x8, x8, x13
    umulh x13, x23, x1
    adcs x9, x9, x12
    umulh x12, x24, x1
    umulh x1, x25, x1
    adcs x28, x28, x13
    mul x13, x14, x11
    adcs x12, x10, x12
    mul x10, x16, x11
    adc x1, x27, x1
    mul x27, x15, x11
    adds x13, x4, x13
    mul x4, x17, x11
    adcs x26, x26, x27
    mul x27, x19, x11
    adcs x6, x6, x10
    mul x10, x20, x11
    adcs x3, x3, x4
    mul x4, x21, x11
    adcs x5, x5, x27
    mul x27, x22, x11
    adcs x7, x7, x10
    mul x10, x23, x11
    adcs x8, x8, x4
    mul x4, x24, x11
    adcs x9, x9, x27
    mul x27, x25, x11
    adcs x28, x28, x10
    adcs x10, x12, x4
    add x4, x13, x13, lsl                       #4
    umov x12, v17.d[0]
    umulh x13, x13, x2
    adcs x27, x1, x27
    umulh x1, x14, x11
    lsl x4, x4, #24
    adc x13, x13, xzr
    adds x4, x27, x4
    umulh x27, x15, x11
    adc x13, x13, xzr
    adds x26, x26, x1
    umulh x1, x16, x11
    adcs x6, x6, x27
    umulh x27, x17, x11
    adcs x3, x3, x1
    umulh x1, x19, x11
    adcs x5, x5, x27
    umulh x27, x20, x11
    adcs x7, x7, x1
    umulh x1, x21, x11
    adcs x8, x8, x27
    umulh x27, x22, x11
    adcs x9, x9, x1
    umulh x1, x23, x11
    adcs x28, x28, x27
    umulh x27, x24, x11
    umulh x11, x25, x11
    adcs x10, x10, x1
    adcs x27, x4, x27
    adc x13, x13, x11
    mul x11, x14, x12
    mul x4, x15, x12
    mul x1, x16, x12
    adds x26, x26, x11
    mul x11, x17, x12
    adcs x4, x6, x4
    mul x6, x19, x12
    adcs x3, x3, x1
    mul x1, x21, x12
    adcs x5, x5, x11
    umulh x11, x26, x2
    adcs x6, x7, x6
    mul x7, x20, x12
    adcs x7, x8, x7
    mul x8, x22, x12
    adcs x1, x9, x1
    mul x9, x23, x12
    adcs x28, x28, x8
    mul x8, x24, x12
    adcs x10, x10, x9
    add x9, x26, x26, lsl                       #4
    mul x26, x25, x12
    adcs x27, x27, x8
    umulh x8, x14, x12
    adcs x26, x13, x26
    lsl x9, x9, #24
    adc x13, x11, xzr
    umulh x11, x15, x12
    adds x26, x26, x9
    adc x13, x13, xzr
    adds x4, x4, x8
    umulh x9, x17, x12
    umulh x8, x16, x12
    adcs x3, x3, x11
    umulh x11, x19, x12
    adcs x5, x5, x8
    umulh x8, x20, x12
    adcs x6, x6, x9
    umulh x9, x21, x12
    adcs x7, x7, x11
    umulh x11, x22, x12
    adcs x8, x1, x8
    umulh x1, x23, x12
    adcs x9, x28, x9
    umulh x28, x25, x12
    umulh x12, x24, x12
    adcs x10, x10, x11
    adcs x11, x27, x1
    adcs x12, x26, x12
    adc x13, x13, x28
    umov x26, v16.d[0]
    mul x28, x14, x26
    mul x27, x15, x26
    mul x25, x25, x26
    mul x1, x16, x26
    umulh x16, x16, x26
    umulh x14, x14, x26
    adds x4, x4, x28
    mul x28, x17, x26
    umulh x17, x17, x26
    adcs x3, x3, x27
    umulh x27, x4, x2
    mul x2, x19, x26
    adcs x5, x5, x1
    umulh x1, x19, x26
    mul x19, x20, x26
    add x4, x4, x4, lsl                     #4
    adcs x6, x6, x28
    mul x28, x21, x26
    lsl x4, x4, #24
    adcs x7, x7, x2
    mul x2, x22, x26
    umulh x20, x20, x26
    umulh x15, x15, x26
    umulh x22, x22, x26
    umulh x21, x21, x26
    adcs x8, x8, x19
    mul x19, x23, x26
    umulh x23, x23, x26
    adcs x9, x9, x28
    mul x28, x24, x26
    umulh x26, x24, x26
    adcs x10, x10, x2
    mov x2, #0x11000000
    adcs x11, x11, x19
    adcs x12, x12, x28
    adcs x13, x13, x25
    adc x25, x27, xzr
slothy_zone0_end:
        ldp x27, x28, [sp, #64]                                                    // @slothy:reads=["frame_64"]
    adds x4, x13, x4
    adc x13, x25, xzr
    adds x3, x3, x14
    adcs x5, x5, x15
    adcs x6, x6, x16
    and x24, x3, x5
    adcs x7, x7, x17
    and x24, x24, x6
    adcs x8, x8, x1
    and x24, x24, x7
    adcs x9, x9, x20
    and x14, x24, x8
    adcs x10, x10, x21
    and x14, x14, x9
    adcs x11, x11, x22
        ldp x21, x22, [sp, #16]                                                    // @slothy:reads=["frame_16"]
    and x14, x14, x10
    adcs x12, x12, x23
        ldp x23, x24, [sp, #32]                                                    // @slothy:reads=["frame_32"]
    and x14, x14, x11
    adcs x4, x4, x26
        ldp x25, x26, [sp, #48]                                                    // @slothy:reads=["frame_48"]
        ldp x19, x20, [sp], #80                                                    // @slothy:reads=["frame_0"]
    and x14, x14, x12
    adc x13, x13, xzr
    and x14, x14, x4
    adds x14, x14, #1
    adc x14, x13, xzr
    subs x14, x14, x2
    csel x13, x14, x13, cs
    adcs x3, x3, xzr
    adcs x5, x5, xzr
    adcs x6, x6, xzr
    stp x3, x5, [x0, #88]
    adcs x7, x7, xzr
    stp x6, x7, [x0, #104]
    adcs x8, x8, xzr
    adcs x9, x9, xzr
    stp x8, x9, [x0, #120]
    adcs x10, x10, xzr
    adcs x11, x11, xzr
    stp x10, x11, [x0, #136]
    adcs x12, x12, xzr
    adc x4, x4, xzr
    stp x12, x4, [x0, #152]
    str x13, [x0, #168]
    umov x30, v30.d[0]
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
