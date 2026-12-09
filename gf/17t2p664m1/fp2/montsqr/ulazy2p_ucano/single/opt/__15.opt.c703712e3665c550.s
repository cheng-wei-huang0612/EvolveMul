// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/issue_study/cano/queue-44-flag-head/__15.sym.s; SHA-256: b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: 03f8da89b9795c0aacc29edf6b65072c4ac22ab1687007ca87ea1f115fa0d2a6
// Architecture runtime path: /work/slothy-related/my_apple_m4_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "experimental_solver_sha256": "4efe02ef9c65379c511dd1af41c6a56e9651e9072c626a5b6f96c0373dc4b11e", "fixed_vector_regs": [], "graph_extractor_sha256": "519efd64a1f2edbe20f418fa0b725e2cb5f12ac1a94c6d75e233f56a943059ca", "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_field_buffers"]}, "mode": "out-of-order-dispatch-scheduling", "outputs": ["hint_field_buffers", "hint_frame_0", "hint_frame_16", "hint_frame_32", "hint_frame_48", "hint_frame_64", "sp", "x0", "x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "pass_scopes": {"allocation": {"kind": "existing exact seed and solver-selected windows"}, "scheduling": {"kind": "solver windows with whole-function verification"}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "reserved_regs": ["flags", "hint_field_buffers", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x18", "x29", "x30"], "schedule_profile": {"action": "schedule", "anchor": 3, "centers": [780, 900, 684, 996], "complete_hint": true, "disp": 8, "focus": "queue", "objective": "flag-head", "rename": true, "resource_mode": "groups", "seconds": 8, "seed": "/work/gf/17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__15.opt.d703348e656af9fa.s", "window": 44}, "seed": 42, "seed_artifact": "/work/gf/17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__15.opt.d703348e656af9fa.s", "seed_sha256": "d703348e656af9fa8d12da186ab097465e1da7fd0ccabc31f4d4661b6aee4f00", "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__15", "note": "Replace the sparse Montgomery multiply with the factor-17 shift formula. Use register imaginary input preparation and advance the high correction independently.", "parent": "gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__14", "tags": "fp2, montgomery, square, shift-only-sparse-cios, ulazy2p-ucano, fmov-pack"}, "timeout_seconds_per_solver_call": 8.0, "timing_model": "repository Apple M4 P-core model with separate dispatch positions", "verified_permutation_sha256": "436098a21188cc998aca60a2292f8004bd64ab9cb124f69996a8607392897972", "windows": [{"changed": true, "extra_solver_calls": 1, "hint_delay": 8, "hint_end": 14, "hint_verified": true, "objective": 1800.0, "relative_gap": 0.0, "resource_mode": "groups", "solver_end": 12, "solver_success": true, "window": [662, 706]}, {"changed": false, "extra_solver_calls": 1, "hint_delay": 17, "hint_end": 21, "hint_verified": true, "objective": 3501.0, "relative_gap": 0.0, "resource_mode": "groups", "solver_end": 21, "solver_success": true, "window": [758, 802]}, {"changed": true, "extra_solver_calls": 1, "hint_delay": 11, "hint_end": 16, "hint_verified": true, "objective": 2431.0, "relative_gap": 0.0, "resource_mode": "groups", "solver_end": 15, "solver_success": true, "window": [878, 922]}, {"changed": true, "extra_solver_calls": 1, "hint_delay": 10, "hint_end": 16, "hint_verified": true, "objective": 2166.0, "relative_gap": 0.0, "resource_mode": "groups", "solver_end": 14, "solver_success": true, "window": [974, 1018]}], "workers": 1}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__15
// @tags: fp2, montgomery, square, shift-only-sparse-cios, ulazy2p-ucano, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__14
// @note: Replace the sparse Montgomery multiply with the factor-17 shift formula. Use register imaginary input preparation and advance the high correction independently.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^704.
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
slothy_zone0_begin:
        mov x26, #0x22000000
        ldp x14, x5, [x1, #88]                                                     // @slothy:reads=["field_buffers"]
        ldp x3, x10, [x1, #0]                                                      // @slothy:reads=["field_buffers"]
        ldp x9, x6, [x1, #16]                                                      // @slothy:reads=["field_buffers"]
        ldr x12, [x1, #80]                                                         // @slothy:reads=["field_buffers"]
        ldp x7, x28, [x1, #64]                                                     // @slothy:reads=["field_buffers"]
        ldp x22, x16, [x1, #104]                                                   // @slothy:reads=["field_buffers"]
        ldp x21, x17, [x1, #136]                                                   // @slothy:reads=["field_buffers"]
        ldp x8, x27, [x1, #120]                                                    // @slothy:reads=["field_buffers"]
        ldp x24, x15, [x1, #48]                                                    // @slothy:reads=["field_buffers"]
        adds x23, x3, x14
        ldp x20, x4, [x1, #32]                                                     // @slothy:reads=["field_buffers"]
        adcs x19, x10, x5
        adcs x13, x9, x22
        ldp x11, x25, [x1, #152]                                                   // @slothy:reads=["field_buffers"]
        adcs x2, x6, x16
        fmov d3, x23
        fmov d31, x2
        adcs x2, x20, x8
        fmov d22, x2
        adcs x2, x4, x27
        fmov d6, x2
        adcs x2, x24, x21
        fmov d21, x2
        ldr x23, [x1, #168]                                                        // @slothy:reads=["field_buffers"]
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
        mul x27, x3, x17
        mul x28, x4, x17
        adds x27, x19, x27
        mul x19, x5, x17
        adcs x20, x20, x28
        adcs x28, x21, x19
        mul x21, x6, x17
        mul x19, x7, x17
        adcs x21, x22, x21
        mul x22, x8, x17
        adcs x23, x23, x19
        adcs x24, x24, x22
        add x22, x27, x27, lsl               #4
        lsl x19, x22, #24
        mul x22, x9, x17
        umulh x27, x27, x2
        adcs x25, x25, x22
        mul x22, x10, x17
        adcs x26, x26, x22
        mul x22, x11, x17
        adcs x15, x15, x22
        mul x22, x12, x17
        adcs x14, x14, x22
        mul x22, x13, x17
        adcs x16, x16, x22
        umulh x22, x3, x17
        adc x27, x27, xzr
        adds x16, x16, x19
        adc x19, x27, xzr
        umulh x27, x4, x17
        adds x20, x20, x22
        umulh x22, x5, x17
        adcs x28, x28, x27
        umulh x27, x7, x17
        adcs x22, x21, x22
        umulh x21, x6, x17
        adcs x23, x23, x21
        umulh x21, x8, x17
        adcs x24, x24, x27
        umulh x27, x9, x17
        adcs x25, x25, x21
        umulh x21, x10, x17
        adcs x26, x26, x27
        umulh x27, x11, x17
        adcs x15, x15, x21
        umulh x21, x12, x17
        umulh x17, x13, x17
        adcs x14, x14, x27
        adcs x16, x16, x21
        adc x17, x19, x17
        umov x19, v31.d[0]
        mul x27, x3, x19
        mul x21, x4, x19
        adds x20, x20, x27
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
        umulh x28, x20, x2
        add x20, x20, x20, lsl                 #4
        lsl x20, x20, #24
        adcs x17, x17, x27
        adc x28, x28, xzr
        adds x17, x17, x20
        adc x27, x28, xzr
        umulh x28, x3, x19
        umulh x20, x4, x19
        adds x21, x21, x28
        umulh x28, x5, x19
        adcs x22, x22, x20
        umulh x20, x6, x19
        adcs x23, x23, x28
        umulh x28, x7, x19
        adcs x24, x24, x20
        umulh x20, x8, x19
        adcs x25, x25, x28
        umulh x28, x9, x19
        adcs x26, x26, x20
        umulh x20, x10, x19
        adcs x15, x15, x28
        umulh x28, x11, x19
        adcs x14, x14, x20
        umov x20, v22.d[0]
        adcs x16, x16, x28
        umulh x28, x13, x19
        umulh x19, x12, x19
        adcs x17, x17, x19
        adc x19, x27, x28
        mul x27, x3, x20
        mul x28, x4, x20
        adds x27, x21, x27
        mul x21, x5, x20
        adcs x22, x22, x28
        mul x28, x6, x20
        adcs x23, x23, x21
        mul x21, x7, x20
        adcs x24, x24, x28
        mul x28, x8, x20
        adcs x25, x25, x21
        mul x21, x9, x20
        adcs x26, x26, x28
        mul x28, x10, x20
        adcs x15, x15, x21
        mul x21, x11, x20
        adcs x28, x14, x28
        mul x14, x12, x20
        adcs x16, x16, x21
        add x21, x27, x27, lsl                 #4
        umulh x27, x27, x2
        adcs x17, x17, x14
        lsl x14, x21, #24
        mul x21, x13, x20
        adcs x19, x19, x21
        adc x21, x27, xzr
        umulh x27, x4, x20
        adds x19, x19, x14
        umulh x14, x3, x20
        adc x21, x21, xzr
        adds x22, x22, x14
        umulh x14, x5, x20
        adcs x23, x23, x27
        umulh x27, x6, x20
        adcs x24, x24, x14
        umulh x14, x7, x20
        adcs x25, x25, x27
        umulh x27, x8, x20
        adcs x26, x26, x14
        umulh x14, x9, x20
        adcs x15, x15, x27
        umulh x27, x10, x20
        adcs x14, x28, x14
        umulh x28, x11, x20
        adcs x16, x16, x27
        umulh x27, x13, x20
        umulh x20, x12, x20
        adcs x17, x17, x28
        adcs x19, x19, x20
        adc x20, x21, x27
        umov x21, v6.d[0]
        mul x28, x3, x21
        mul x27, x4, x21
        adds x22, x22, x28
        mul x28, x5, x21
        adcs x23, x23, x27
        mul x27, x6, x21
        adcs x24, x24, x28
        mul x28, x7, x21
        adcs x25, x25, x27
        mul x27, x8, x21
        adcs x28, x26, x28
        mul x26, x9, x21
        adcs x15, x15, x27
        umulh x27, x22, x2
        add x22, x22, x22, lsl                 #4
        lsl x22, x22, #24
        adcs x14, x14, x26
        mul x26, x10, x21
        adcs x16, x16, x26
        mul x26, x11, x21
        adcs x17, x17, x26
        mul x26, x12, x21
        adcs x19, x19, x26
        mul x26, x13, x21
        adcs x20, x20, x26
        umulh x26, x3, x21
        adc x27, x27, xzr
        adds x20, x20, x22
        adc x22, x27, xzr
        umulh x27, x4, x21
        adds x23, x23, x26
        umulh x26, x5, x21
        adcs x24, x24, x27
        umulh x27, x6, x21
        adcs x25, x25, x26
        umulh x26, x7, x21
        adcs x28, x28, x27
        umulh x27, x9, x21
        adcs x15, x15, x26
        umulh x26, x8, x21
        adcs x14, x14, x26
        umulh x26, x10, x21
        adcs x16, x16, x27
        umulh x27, x11, x21
        adcs x17, x17, x26
        umulh x26, x12, x21
        adcs x19, x19, x27
        umulh x27, x13, x21
        adcs x20, x20, x26
        adc x21, x22, x27
        umov x22, v21.d[0]
        mul x27, x3, x22
        mul x26, x4, x22
        adds x27, x23, x27
        mul x23, x5, x22
        adcs x24, x24, x26
        mul x26, x6, x22
        adcs x25, x25, x23
        mul x23, x7, x22
        adcs x26, x28, x26
        mul x28, x8, x22
        adcs x15, x15, x23
        mul x23, x9, x22
        adcs x14, x14, x28
        adcs x16, x16, x23
        mul x23, x10, x22
        adcs x17, x17, x23
        mul x23, x11, x22
        adcs x19, x19, x23
        mul x23, x12, x22
        adcs x20, x20, x23
        mul x23, x13, x22
        adcs x21, x21, x23
        add x23, x27, x27, lsl                 #4
        lsl x28, x23, #24
        umulh x23, x3, x22
        umulh x27, x27, x2
        adc x27, x27, xzr
        adds x21, x21, x28
        umulh x28, x4, x22
        adc x27, x27, xzr
        adds x24, x24, x23
        umulh x23, x6, x22
        adcs x25, x25, x28
        umulh x28, x5, x22
        adcs x26, x26, x28
        umulh x28, x7, x22
        adcs x15, x15, x23
        umulh x23, x8, x22
        adcs x14, x14, x28
        umulh x28, x9, x22
        adcs x16, x16, x23
        adcs x17, x17, x28
        umulh x28, x11, x22
        umulh x23, x10, x22
        adcs x19, x19, x23
        umov x23, v28.d[0]
        adcs x20, x20, x28
        umulh x28, x12, x22
        umulh x22, x13, x22
        adcs x21, x21, x28
        mul x28, x3, x23
        adc x22, x27, x22
        mul x27, x4, x23
        adds x24, x24, x28
        mul x28, x6, x23
        adcs x25, x25, x27
        mul x27, x5, x23
        adcs x26, x26, x27
        mul x27, x7, x23
        adcs x15, x15, x28
        mul x28, x8, x23
        adcs x14, x14, x27
        mul x27, x9, x23
        adcs x16, x16, x28
        mul x28, x10, x23
        adcs x17, x17, x27
        mul x27, x11, x23
        adcs x19, x19, x28
        mul x28, x12, x23
        adcs x20, x20, x27
        mul x27, x13, x23
        adcs x21, x21, x28
        umulh x28, x24, x2
        add x24, x24, x24, lsl               #4
        lsl x24, x24, #24
        adcs x22, x22, x27
        adc x27, x28, xzr
        adds x22, x22, x24
        umulh x28, x3, x23
        adc x24, x27, xzr
        umulh x27, x4, x23
        adds x25, x25, x28
        umulh x28, x5, x23
        adcs x26, x26, x27
        umulh x27, x6, x23
        adcs x15, x15, x28
        umulh x28, x7, x23
        adcs x14, x14, x27
        umulh x27, x8, x23
        adcs x16, x16, x28
        umulh x28, x9, x23
        adcs x17, x17, x27
        umulh x27, x10, x23
        adcs x19, x19, x28
        umulh x28, x11, x23
        adcs x27, x20, x27
        umulh x20, x12, x23
        umulh x23, x13, x23
        adcs x21, x21, x28
        adcs x22, x22, x20
        adc x23, x24, x23
        umov x24, v7.d[0]
        mul x28, x3, x24
        mul x20, x4, x24
        adds x25, x25, x28
        mul x28, x5, x24
        adcs x26, x26, x20
        mul x20, x6, x24
        adcs x15, x15, x28
        mul x28, x7, x24
        adcs x14, x14, x20
        mul x20, x8, x24
        adcs x16, x16, x28
        mul x28, x9, x24
        adcs x17, x17, x20
        mul x20, x10, x24
        adcs x28, x19, x28
        mul x19, x11, x24
        adcs x20, x27, x20
        adcs x21, x21, x19
        umulh x27, x25, x2
        add x25, x25, x25, lsl               #4
        mul x19, x12, x24
        lsl x25, x25, #24
        adcs x22, x22, x19
        mul x19, x13, x24
        adcs x23, x23, x19
        umulh x19, x3, x24
        adc x27, x27, xzr
        adds x23, x23, x25
        adc x25, x27, xzr
        umulh x27, x4, x24
        adds x26, x26, x19
        umulh x19, x5, x24
        adcs x15, x15, x27
        adcs x14, x14, x19
        umulh x19, x7, x24
        umulh x27, x6, x24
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
        mov x2, #0x11000000
        adcs x24, x24, x28
        adcs x28, x25, x13
        adc x26, x27, xzr
        adds x13, x28, x15
        adc x15, x26, xzr
        adds x27, x14, x3
        adcs x4, x16, x4
        adcs x5, x17, x5
        and x26, x27, x4
        adcs x6, x19, x6
        and x14, x26, x5
        adcs x7, x20, x7
        and x17, x14, x6
        adcs x8, x21, x8
        and x26, x17, x7
        adcs x9, x22, x9
        and x26, x26, x8
        and x26, x26, x9
        adcs x10, x23, x10
        ldp x19, x20, [x1, #120]                                                   // @slothy:reads=["field_buffers"]
        and x26, x26, x10
        adcs x11, x24, x11
        ldp x23, x24, [x1, #152]                                                   // @slothy:reads=["field_buffers"]
        ldp x16, x17, [x1, #104]                                                   // @slothy:reads=["field_buffers"]
        and x26, x26, x11
        adcs x12, x13, x12
        ldp x21, x22, [x1, #136]                                                   // @slothy:reads=["field_buffers"]
        and x26, x26, x12
        umov x3, v4.d[0]
        adc x13, x15, xzr
        ldp x14, x15, [x1, #88]                                                    // @slothy:reads=["field_buffers"]
        adds x26, x26, #1
        adc x26, x13, xzr
        subs x26, x26, x2
        csel x13, x26, x13, cs
        mov x2, #0x11000000
        ldr x25, [x1, #168]                                                        // @slothy:reads=["field_buffers"]
        adcs x28, x27, xzr
        str x13, [x0, #80]                                                         // @slothy:writes=["field_buffers"]
        adcs x4, x4, xzr
        adcs x5, x5, xzr
        adcs x6, x6, xzr
        adcs x7, x7, xzr
        adcs x8, x8, xzr                                     // *.............................
        stp x5, x6, [x0, #16]                                // *............................. // @slothy:writes=["field_buffers"]
        mul x5, x25, x3                                      // *.............................
        umulh x26, x19, x3                                   // *.............................
        stp x7, x8, [x0, #32]                                // *............................. // @slothy:writes=["field_buffers"]
        stp x28, x4, [x0, #0]                                // *............................. // @slothy:writes=["field_buffers"]
        mul x27, x14, x3                                     // *.............................
        umulh x8, x15, x3                                    // *.............................
        mul x7, x16, x3                                      // *.............................
        mul x1, x20, x3                                      // *.............................
        umulh x13, x17, x3                                   // .*............................
        adcs x6, x9, xzr                                     // .*............................
        umulh x28, x27, x2                                   // .*............................
        mul x9, x17, x3                                      // .*............................
        adcs x4, x10, xzr                                    // .*............................
        stp x6, x4, [x0, #48]                                // .*............................ // @slothy:writes=["field_buffers"]
        add x4, x27, x27, lsl                       #4       // .*............................
        mul x27, x15, x3                                     // .*............................
        umulh x6, x14, x3                                    // .*............................
        adcs x11, x11, xzr                                   // .*............................
        adc x10, x12, xzr                                    // ..*...........................
        lsl x12, x4, #24                                     // ..*...........................
        stp x11, x10, [x0, #64]                              // ..*........................... // @slothy:writes=["field_buffers"]
        adds x4, x5, x12                                     // ..*...........................
        umulh x12, x16, x3                                   // ..*...........................
        umulh x11, x20, x3                                   // ..*...........................
        mul x10, x19, x3                                     // ..*...........................
        adc x5, x28, xzr                                     // ..*...........................
        adds x6, x27, x6                                     // ..*...........................
        adcs x7, x7, x8                                      // ..*...........................
        adcs x8, x9, x12                                     // ...*..........................
        mul x28, x21, x3                                     // ...*..........................
        mul x27, x22, x3                                     // ...*..........................
        adcs x9, x10, x13                                    // ...*..........................
        mul x13, x23, x3                                     // ...*..........................
        umulh x12, x21, x3                                   // ...*..........................
        adcs x10, x1, x26                                    // ...*..........................
        umulh x1, x22, x3                                    // ...*..........................
        mul x26, x24, x3                                     // ...*..........................
        adcs x28, x28, x11                                   // ...*..........................
        umulh x11, x23, x3                                   // ....*.........................
        adcs x12, x27, x12                                   // ....*.........................
        umulh x27, x24, x3                                   // ....*.........................
        umulh x3, x25, x3                                    // ....*.........................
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
        umulh x27, x6, x2
        add x6, x6, x6, lsl                   #4
        adcs x13, x13, x10
        mul x10, x24, x5
        adcs x26, x26, x28
        lsl x28, x6, #24
        mul x6, x25, x5
        adcs x4, x4, x10
        adcs x3, x3, x6
        adc x6, x27, xzr
        adds x3, x3, x28
        umulh x28, x15, x5
        umulh x10, x14, x5
        adc x6, x6, xzr
        adds x7, x7, x10
        umulh x10, x17, x5
        umulh x27, x16, x5
        adcs x8, x8, x28
        umulh x28, x19, x5
        adcs x27, x9, x27
        umulh x9, x20, x5
        adcs x10, x1, x10
        umulh x1, x21, x5
        adcs x11, x11, x28
        adcs x12, x12, x9
        umulh x9, x23, x5
        adcs x13, x13, x1
        umulh x28, x22, x5
        umulh x1, x24, x5
        umulh x5, x25, x5
        adcs x26, x26, x28
        adcs x4, x4, x9                                   // *.............................
        adcs x3, x3, x1                                   // *.............................
        adc x5, x6, x5                                    // *.............................
        umov x6, v1.d[0]                                  // *.............................
        mul x9, x16, x6                                   // *.............................
        mul x28, x15, x6                                  // *.............................
        mul x1, x14, x6                                   // *.............................
        adds x7, x7, x1                                   // *.............................
        mul x1, x17, x6                                   // *.............................
        adcs x8, x8, x28                                  // *.............................
        mul x28, x19, x6                                  // .*............................
        adcs x9, x27, x9                                  // .*............................
        mul x27, x22, x6                                  // .*............................
        adcs x10, x10, x1                                 // .*............................
        mul x1, x21, x6                                   // .*............................
        adcs x11, x11, x28                                // .*............................
        mul x28, x20, x6                                  // .*............................
        adcs x12, x12, x28                                // .*............................
        mul x28, x23, x6                                  // .*............................
        adcs x13, x13, x1                                 // .*............................
        adcs x26, x26, x27                                // ..*...........................
        mul x27, x25, x6                                  // ..*...........................
        adcs x4, x4, x28                                  // ..*...........................
        mul x1, x24, x6                                   // ..*...........................
        add x28, x7, x7, lsl                     #4       // ..*...........................
        umulh x7, x7, x2                                  // ..*...........................
        adcs x3, x3, x1                                   // ..*...........................
        adcs x5, x5, x27                                  // ..*...........................
        lsl x27, x28, #24                                 // ..*...........................
        adc x28, x7, xzr                                  // ..*...........................
        umulh x7, x15, x6                                 // ...*..........................
        adds x5, x5, x27                                  // ...*..........................
        umulh x1, x14, x6                                 // ...*..........................
        adc x27, x28, xzr                                 // ...*..........................
        umulh x28, x16, x6                                // ...*..........................
        adds x8, x8, x1                                   // ...*..........................
        umulh x1, x17, x6                                 // ...*..........................
        adcs x9, x9, x7                                   // ...*..........................
        umulh x7, x19, x6                                 // ...*..........................
        adcs x10, x10, x28                                // ...*..........................
        umulh x28, x20, x6                                // ....*.........................
        adcs x11, x11, x1                                 // ....*.........................
        adcs x12, x12, x7                                 // ....*.........................
        umulh x7, x21, x6                                 // ....*.........................
        adcs x13, x13, x28
        umulh x28, x23, x6
        umulh x1, x22, x6
        adcs x26, x26, x7
        umov x7, v24.d[0]
        adcs x4, x4, x1
        umulh x1, x24, x6
        adcs x3, x3, x28
        mul x28, x14, x7
        umulh x6, x25, x6
        adcs x5, x5, x1
        adc x6, x27, x6
        mul x1, x16, x7
        mul x27, x15, x7
        adds x28, x8, x28
        mul x8, x17, x7
        adcs x9, x9, x27
        mul x27, x19, x7
        adcs x10, x10, x1
        mul x1, x20, x7
        adcs x11, x11, x8
        mul x8, x21, x7
        adcs x12, x12, x27
        mul x27, x22, x7
        adcs x13, x13, x1
        mul x1, x23, x7
        adcs x26, x26, x8
        adcs x4, x4, x27
        adcs x3, x3, x1
        mul x8, x24, x7
        add x1, x28, x28, lsl                   #4
        umulh x28, x28, x2
        mul x27, x25, x7
        adcs x5, x5, x8
        lsl x8, x1, #24
        adcs x1, x6, x27
        umulh x6, x14, x7
        adc x27, x28, xzr
        adds x8, x1, x8
        umulh x1, x15, x7
        adc x27, x27, xzr
        adds x9, x9, x6
        umulh x6, x17, x7
        umulh x28, x16, x7
        adcs x10, x10, x1
        umulh x1, x19, x7
        adcs x11, x11, x28
        umulh x28, x20, x7
        adcs x12, x12, x6
        umulh x6, x21, x7
        adcs x13, x13, x1
        umulh x1, x22, x7
        adcs x26, x26, x28
        umulh x28, x23, x7
        adcs x4, x4, x6
        umulh x6, x24, x7
        adcs x3, x3, x1
        umulh x1, x25, x7
        adcs x5, x5, x28
        adcs x6, x8, x6
        umov x8, v18.d[0]
        mul x28, x15, x8
        adc x7, x27, x1
        mul x27, x16, x8
        mul x1, x14, x8
        adds x9, x9, x1
        mul x1, x17, x8
        adcs x10, x10, x28
        mul x28, x19, x8
        adcs x11, x11, x27
        adcs x12, x12, x1
        mul x27, x21, x8
        adcs x13, x13, x28
        mul x28, x20, x8
        mul x1, x22, x8
        adcs x26, x26, x28
        adcs x4, x4, x27                                   // *.............................
        mul x27, x23, x8                                   // *.............................
        adcs x28, x3, x1                                   // *.............................
        adcs x5, x5, x27                                   // *.............................
        umulh x27, x9, x2                                  // *.............................
        mul x3, x24, x8                                    // *.............................
        add x9, x9, x9, lsl                       #4       // *.............................
        mul x1, x25, x8                                    // *.............................
        adcs x6, x6, x3                                    // *.............................
        umulh x3, x14, x8                                  // *.............................
        adcs x7, x7, x1                                    // .*............................
        adc x27, x27, xzr                                  // .*............................
        umulh x1, x15, x8                                  // .*............................
        lsl x9, x9, #24                                    // .*............................
        adds x7, x7, x9                                    // .*............................
        adc x27, x27, xzr                                  // .*............................
        umulh x9, x16, x8                                  // .*............................
        adds x10, x10, x3                                  // .*............................
        umulh x3, x17, x8                                  // .*............................
        adcs x11, x11, x1                                  // .*............................
        umulh x1, x19, x8                                  // ..*...........................
        adcs x12, x12, x9                                  // ..*...........................
        umulh x9, x20, x8                                  // ..*...........................
        adcs x13, x13, x3                                  // ..*...........................
        umulh x3, x21, x8                                  // ..*...........................
        adcs x26, x26, x1                                  // ..*...........................
        umulh x1, x22, x8                                  // ..*...........................
        adcs x4, x4, x9                                    // ..*...........................
        adcs x3, x28, x3                                   // ..*...........................
        umov x9, v20.d[0]                                  // ..*...........................
        umulh x28, x24, x8                                 // ...*..........................
        adcs x5, x5, x1                                    // ...*..........................
        umulh x1, x25, x8                                  // ...*..........................
        umulh x8, x23, x8                                  // ...*..........................
        adcs x6, x6, x8                                    // ...*..........................
        adcs x7, x7, x28                                   // ...*..........................
        adc x8, x27, x1                                    // ...*..........................
        mul x1, x14, x9                                    // ...*..........................
        mul x27, x15, x9                                   // ...*..........................
        mul x28, x16, x9                                   // ...*..........................
        adds x10, x10, x1                                  // ....*.........................
        mul x1, x17, x9                                    // ....*.........................
        adcs x11, x11, x27                                 // ....*.........................
        mul x27, x19, x9                                   // ....*.........................
        adcs x28, x12, x28
        add x12, x10, x10, lsl                 #4
        adcs x13, x13, x1
        adcs x26, x26, x27
        umulh x27, x10, x2
        mul x1, x20, x9
        lsl x10, x12, #24
        mul x12, x21, x9
        adcs x4, x4, x1
        mul x1, x22, x9
        adcs x3, x3, x12
        mul x12, x23, x9
        adcs x5, x5, x1
        mul x1, x24, x9
        adcs x6, x6, x12
        mul x12, x25, x9
        adcs x7, x7, x1
        umulh x1, x14, x9
        adcs x8, x8, x12
        adc x27, x27, xzr
        umulh x12, x15, x9
        adds x8, x8, x10
        adc x10, x27, xzr
        umulh x27, x16, x9
        adds x11, x11, x1
        umulh x1, x17, x9
        adcs x12, x28, x12
        umulh x28, x19, x9
        adcs x13, x13, x27
        umulh x27, x20, x9
        adcs x26, x26, x1
        umulh x1, x21, x9
        adcs x4, x4, x28
        umulh x28, x22, x9
        adcs x3, x3, x27
        umulh x27, x23, x9
        adcs x5, x5, x1
        umulh x1, x25, x9
        umulh x9, x24, x9
        adcs x6, x6, x28
        adcs x7, x7, x27
        adcs x8, x8, x9
        adc x9, x10, x1
        umov x10, v5.d[0]
        mul x27, x14, x10
        mul x1, x15, x10
        mul x28, x16, x10
        adds x27, x11, x27
        mul x11, x17, x10
        adcs x12, x12, x1
        mul x1, x19, x10
        adcs x13, x13, x28
        adcs x26, x26, x11                                  // *.............................
        mul x11, x20, x10                                   // *.............................
        adcs x4, x4, x1                                     // *.............................
        mul x28, x21, x10                                   // *.............................
        mul x1, x22, x10                                    // *.............................
        adcs x3, x3, x11                                    // *.............................
        mul x11, x23, x10                                   // *.............................
        adcs x5, x5, x28                                    // *.............................
        umulh x28, x14, x10                                 // *.............................
        adcs x6, x6, x1                                     // *.............................
        umulh x1, x27, x2                                   // .*............................
        adcs x7, x7, x11                                    // .*............................
        mul x11, x24, x10                                   // .*............................
        adcs x8, x8, x11                                    // .*............................
        add x27, x27, x27, lsl                     #4       // .*............................
        lsl x27, x27, #24                                   // .*............................
        mul x11, x25, x10                                   // .*............................
        adcs x11, x9, x11                                   // .*............................
        umulh x9, x15, x10                                  // .*............................
        adc x1, x1, xzr                                     // .*............................
        adds x27, x11, x27                                  // ..*...........................
        umulh x11, x16, x10                                 // ..*...........................
        adc x1, x1, xzr                                     // ..*...........................
        adds x12, x12, x28                                  // ..*...........................
        umulh x28, x17, x10                                 // ..*...........................
        adcs x13, x13, x9                                   // ..*...........................
        umulh x9, x19, x10                                  // ..*...........................
        adcs x26, x26, x11                                  // ..*...........................
        umov x11, v29.d[0]                                  // ..*...........................
        adcs x4, x4, x28                                    // ..*...........................
        umulh x28, x21, x10                                 // ...*..........................
        adcs x3, x3, x9                                     // ...*..........................
        umulh x9, x20, x10                                  // ...*..........................
        adcs x5, x5, x9                                     // ...*..........................
        umulh x9, x22, x10                                  // ...*..........................
        adcs x6, x6, x28                                    // ...*..........................
        umulh x28, x23, x10                                 // ...*..........................
        adcs x7, x7, x9                                     // ...*..........................
        umulh x9, x24, x10                                  // ...*..........................
        umulh x10, x25, x10                                 // ...*..........................
        adcs x8, x8, x28                                    // ....*.........................
        mul x28, x14, x11                                   // ....*.........................
        adcs x27, x27, x9                                   // ....*.........................
        mul x9, x16, x11                                    // ....*.........................
        adc x10, x1, x10
        adds x1, x12, x28
        mul x28, x15, x11
        mul x12, x17, x11
        adcs x13, x13, x28
        mul x28, x19, x11
        adcs x26, x26, x9
        mul x9, x20, x11
        adcs x4, x4, x12
        mul x12, x21, x11
        adcs x3, x3, x28
        mul x28, x22, x11
        adcs x5, x5, x9
        mul x9, x24, x11
        adcs x6, x6, x12
        mul x12, x23, x11
        adcs x28, x7, x28
        mul x7, x25, x11
        adcs x8, x8, x12
        add x12, x1, x1, lsl                 #4
        umulh x1, x1, x2
        adcs x9, x27, x9
        umulh x27, x14, x11
        adcs x10, x10, x7
        umulh x7, x15, x11
        lsl x12, x12, #24
        adc x1, x1, xzr
        adds x10, x10, x12
        adc x12, x1, xzr
        adds x13, x13, x27
        umulh x27, x16, x11
        adcs x26, x26, x7
        umulh x7, x17, x11
        umulh x1, x19, x11
        adcs x4, x4, x27
        umulh x27, x20, x11
        adcs x3, x3, x7
        umulh x7, x21, x11
        adcs x5, x5, x1
        umulh x1, x22, x11
        adcs x6, x6, x27
        umulh x27, x23, x11
        adcs x7, x28, x7
        umulh x28, x25, x11
        umulh x11, x24, x11
        adcs x8, x8, x1
        adcs x9, x9, x27
        adcs x10, x10, x11
        adc x11, x12, x28
        umov x12, v25.d[0]
        mul x1, x14, x12
        mul x28, x15, x12
        mul x27, x16, x12
        adds x13, x13, x1
        mul x1, x17, x12
        adcs x26, x26, x28
        mul x28, x19, x12
        adcs x4, x4, x27
        adcs x3, x3, x1
        mul x1, x20, x12
        adcs x28, x5, x28
        mul x27, x21, x12
        mul x5, x22, x12
        adcs x6, x6, x1
        mul x1, x23, x12
        adcs x7, x7, x27
        mul x27, x24, x12
        adcs x8, x8, x5
        mul x5, x25, x12
        adcs x9, x9, x1
        umulh x1, x13, x2
        adcs x10, x10, x27
        adcs x11, x11, x5
        add x5, x13, x13, lsl                   #4
        lsl x13, x5, #24
        umulh x5, x14, x12
        adc x27, x1, xzr
        umulh x1, x15, x12
        adds x11, x11, x13
        adc x13, x27, xzr
        umulh x27, x16, x12
        adds x26, x26, x5
        umulh x5, x17, x12
        adcs x4, x4, x1
        umulh x1, x19, x12
        adcs x3, x3, x27
        umulh x27, x20, x12
        adcs x5, x28, x5
        umulh x28, x21, x12
        adcs x6, x6, x1
        umulh x1, x22, x12
        adcs x7, x7, x27
        umulh x27, x23, x12
        adcs x8, x8, x28
        umulh x28, x24, x12
        umulh x12, x25, x12
        adcs x9, x9, x1
        adcs x10, x10, x27
        adcs x11, x11, x28
        adc x12, x13, x12
        umov x13, v17.d[0]
        mul x27, x14, x13
        mul x1, x15, x13
        mul x28, x16, x13
        adds x26, x26, x27
        mul x27, x17, x13
        adcs x4, x4, x1
        mul x1, x19, x13
        adcs x28, x3, x28
        mul x3, x21, x13
        adcs x5, x5, x27
        umulh x27, x26, x2
        adcs x6, x6, x1
        mul x1, x20, x13
        adcs x7, x7, x1
        mul x1, x22, x13
        adcs x8, x8, x3
        mul x3, x23, x13
        adcs x9, x9, x1
        mul x1, x24, x13
        adcs x10, x10, x3
        add x3, x26, x26, lsl                     #4
        mul x26, x25, x13
        adcs x11, x11, x1
        umulh x1, x14, x13
        adcs x12, x12, x26
        lsl x26, x3, #24
        adc x27, x27, xzr
        umulh x3, x15, x13
        adds x12, x12, x26
        adc x26, x27, xzr
        adds x4, x4, x1
        umulh x1, x17, x13
        umulh x27, x16, x13
        adcs x3, x28, x3
        umulh x28, x19, x13
        adcs x5, x5, x27
        umulh x27, x20, x13
        adcs x6, x6, x1
        umulh x1, x21, x13
        adcs x7, x7, x28
        umulh x28, x22, x13
        adcs x8, x8, x27
        umulh x27, x23, x13
        adcs x9, x9, x1
        umulh x1, x25, x13
        umulh x13, x24, x13
        adcs x10, x10, x28
        adcs x11, x11, x27
        adcs x12, x12, x13
        adc x13, x26, x1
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
        stp x3, x5, [x0, #88]                                                      // @slothy:writes=["field_buffers"]
        adcs x7, x7, xzr
        stp x6, x7, [x0, #104]                                                     // @slothy:writes=["field_buffers"]
        adcs x8, x8, xzr
        adcs x9, x9, xzr
        stp x8, x9, [x0, #120]                                                     // @slothy:writes=["field_buffers"]
        adcs x10, x10, xzr
        adcs x11, x11, xzr
        stp x10, x11, [x0, #136]                                                   // @slothy:writes=["field_buffers"]
        adcs x12, x12, xzr
        adc x4, x4, xzr
        stp x12, x4, [x0, #152]                                                    // @slothy:writes=["field_buffers"]
        str x13, [x0, #168]                                                        // @slothy:writes=["field_buffers"]
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
