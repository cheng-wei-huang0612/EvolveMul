// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mul8192-6000/trial-000083/__36.sym.s; SHA-256: 1cb89c76016d7d6e557d6521550d3b0e1526f5a6f90399d8db34afbb5017bfd7
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// CPU timing extension: slothy-related/neon_addp.py; SHA-256: b99a2828d45b7c314ed2cea853b7261dece2af52f7d70e2814ab30009787b310
// Architecture extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// Architecture extension: slothy-related/mov_xzr_a76.py; SHA-256: 532a3a988937a7f447acca4617b7b7d5cf66730115278daee433935da01652a8
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/neon_addp.py; SHA-256: b99a2828d45b7c314ed2cea853b7261dece2af52f7d70e2814ab30009787b310
// Architecture extension: slothy-related/neon_ssra.py; SHA-256: d90c619b00749fd20e080b2cb5286035c76f31467bbfff21f753bca5b6e11483
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9"]}, "mode": "window", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}, {"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 5.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.036, "target_window_instructions": 148}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 5.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.036, "target_window_instructions": 148}}, {"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 5.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.036, "target_window_instructions": 148}}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 92, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__36", "note": "Prepare two signed carry columns in vector lanes ahead of the scalar word stream.", "parent": "mull_8192bits__35", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 7.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 5.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.036, "target_window_instructions": 148}, "workers": 4}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__36
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix
// @parent: mull_8192bits__35
// @note: Prepare two signed carry columns in vector lanes ahead of the scalar word stream.
// @wide-recipe: wide-karatsuba short9-three-degree-tiles __35.sym.s c490ed1ab8d78025ec0e0f4c66f974b558e1631a00fdf895a616497833ced247 six-rows ahead-carry 2 acc mix
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x17
// Source parent: mull/8192bits/sym/__35.sym.s; SHA-256: c490ed1ab8d78025ec0e0f4c66f974b558e1631a00fdf895a616497833ced247
// Leaf archive: mull/8192bits/opt/__20.opt.895fe440084f2fe3.s; SHA-256: 895fe440084f2fe3fb5d3f273adb01f5a6dab64ac4efcbc2460114592aa65804
// Carry archive: mull/8192bits/opt/__17.opt.928ab02c94bc0be9.s; SHA-256: 928ab02c94bc0be9d071c95a0e6da3e190ccb99fdcd7bf296b4d0ec154678252

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-48]!
    stp x26, x27, [sp, #16]
    stp x28, x29, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #2544
    mov x23, sp
    sub x25, x22, #1152
    mov x0, x22
    add x1, x23, #1152
    add x2, x22, #576
    add x3, x23, #1872
    mov x4, x20
    mov x5, x21
    str xzr, [x23, #3432]
    str xzr, [x23, #4280]
    str xzr, [x23, #5128]
    str xzr, [x23, #5976]
    str xzr, [x23, #6824]
    str xzr, [x23, #7672]
    str xzr, [x23, #8520]
    str xzr, [x23, #9368]
    bl .Lwk_pack_pair
    mov x0, x23
    mov x1, x22
    bl .Lwk_compute
    mov x0, x19
    sub x1, x25, #3456
    sub x2, x25, #1152
    mov x3, x23
    add x4, x20, #512
    add x5, x21, #512
    bl .Lwk_pack_carry
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute
    add x0, x19, #1024
    sub x1, x25, #3456
    sub x2, x25, #1152
    mov x3, x23
    mov x4, x22
    bl .Lwk_local_difference_pack
    mov x20, x1
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute
    mov x0, x19
    bl .Ldifference_prepare
    mov x14, x0
    add x0, x19, #512
    bl .Ldifference_stream_carry
    add x7, x20, x0
    add x7, x7, x1
    add x3, x19, #1536
    mov x8, #512
    bl .Lwide_fused_tail
    add sp, sp, #2544
    add sp, sp, #3, lsl #12
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x28, x29, [sp, #32]
    ldp x26, x27, [sp, #16]
    ldp x24, x25, [sp], #48
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul8192, .-mul8192
.p2align 4
.text
.p2align 5
.Ldifference_prepare:
    add x1, x0, #512
    mov x4, xzr
    mov x17, #512
.Ldifference_prepare_loop:
        slothy_zone30_begin:
                                         // Instructions:    22
                                         // Expected cycles: 5
                                         // Expected IPC:    4.40
                                         //
                                         // ----- cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|----
        cmp x4, #1                       // *.............................
        ldp x15, x16, [x1, #-512]        // *.............................
        ldp x7, x8, [x1, #0]             // *.............................
        adcs x15, x15, x7                // *.............................
        ldp x9, x10, [x1, #16]           // .*............................
        adcs x16, x16, x8                // .*............................
        stp x15, x16, [x1, #0]           // .*............................
        ldp x16, x15, [x1, #-496]        // .*............................
        adcs x16, x16, x9                // ..*...........................
        adcs x15, x15, x10               // ..*...........................
        ldp x11, x12, [x1, #32]          // ..*...........................
        stp x16, x15, [x1, #16]          // ..*...........................
        ldp x16, x15, [x1, #-480]        // ...*..........................
        adcs x16, x16, x11               // ...*..........................
        ldp x13, x14, [x1, #48]          // ...*..........................
        adcs x15, x15, x12               // ...*..........................
        stp x16, x15, [x1, #32]          // ....*.........................
        ldp x16, x15, [x1, #-464]        // ....*.........................
        adcs x16, x16, x13               // ....*.........................
        adcs x15, x15, x14               // ....*.........................
        stp x16, x15, [x1, #48]          // .....*........................
        cset x4, cs                      // .....*........................

                                          // ------ cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|-----
        // cmp x4, #1                     // *..............................
        // ldp x15, x16, [x1, #-512]      // *..............................
        // ldp x7, x8, [x1, #0]           // *..............................
        // adcs x15, x15, x7              // *..............................
        // adcs x16, x16, x8              // .*.............................
        // stp x15, x16, [x1, #0]         // .*.............................
        // ldp x16, x15, [x1, #-496]      // .*.............................
        // ldp x9, x10, [x1, #16]         // .*.............................
        // adcs x16, x16, x9              // ..*............................
        // adcs x15, x15, x10             // ..*............................
        // stp x16, x15, [x1, #16]        // ..*............................
        // ldp x16, x15, [x1, #-480]      // ...*...........................
        // ldp x11, x12, [x1, #32]        // ..*............................
        // adcs x16, x16, x11             // ...*...........................
        // adcs x15, x15, x12             // ...*...........................
        // stp x16, x15, [x1, #32]        // ....*..........................
        // ldp x16, x15, [x1, #-464]      // ....*..........................
        // ldp x13, x14, [x1, #48]        // ...*...........................
        // adcs x16, x16, x13             // ....*..........................
        // adcs x15, x15, x14             // ....*..........................
        // stp x16, x15, [x1, #48]        // .....*.........................
        // cset x4, cs                    // .....*.........................

        slothy_zone30_end:
        slothy_zone31_begin:
                                         // Instructions:    22
                                         // Expected cycles: 5
                                         // Expected IPC:    4.40
                                         //
                                         // ----- cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|----
        cmp x4, #1                       // *.............................
        ldp x15, x16, [x1, #-448]        // *.............................
        ldp x7, x8, [x1, #64]            // *.............................
        adcs x15, x15, x7                // *.............................
        ldp x9, x10, [x1, #80]           // .*............................
        adcs x16, x16, x8                // .*............................
        stp x15, x16, [x1, #64]          // .*............................
        ldp x16, x15, [x1, #-432]        // .*............................
        adcs x16, x16, x9                // ..*...........................
        adcs x15, x15, x10               // ..*...........................
        ldp x11, x12, [x1, #96]          // ..*...........................
        stp x16, x15, [x1, #80]          // ..*...........................
        ldp x16, x15, [x1, #-416]        // ...*..........................
        adcs x16, x16, x11               // ...*..........................
        ldp x13, x14, [x1, #112]         // ...*..........................
        adcs x15, x15, x12               // ...*..........................
        stp x16, x15, [x1, #96]          // ....*.........................
        ldp x16, x15, [x1, #-400]        // ....*.........................
        adcs x16, x16, x13               // ....*.........................
        adcs x15, x15, x14               // ....*.........................
        stp x16, x15, [x1, #112]         // .....*........................
        cset x4, cs                      // .....*........................

                                          // ------ cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|-----
        // cmp x4, #1                     // *..............................
        // ldp x15, x16, [x1, #-448]      // *..............................
        // ldp x7, x8, [x1, #64]          // *..............................
        // adcs x15, x15, x7              // *..............................
        // adcs x16, x16, x8              // .*.............................
        // stp x15, x16, [x1, #64]        // .*.............................
        // ldp x16, x15, [x1, #-432]      // .*.............................
        // ldp x9, x10, [x1, #80]         // .*.............................
        // adcs x16, x16, x9              // ..*............................
        // adcs x15, x15, x10             // ..*............................
        // stp x16, x15, [x1, #80]        // ..*............................
        // ldp x16, x15, [x1, #-416]      // ...*...........................
        // ldp x11, x12, [x1, #96]        // ..*............................
        // adcs x16, x16, x11             // ...*...........................
        // adcs x15, x15, x12             // ...*...........................
        // stp x16, x15, [x1, #96]        // ....*..........................
        // ldp x16, x15, [x1, #-400]      // ....*..........................
        // ldp x13, x14, [x1, #112]       // ...*...........................
        // adcs x16, x16, x13             // ....*..........................
        // adcs x15, x15, x14             // ....*..........................
        // stp x16, x15, [x1, #112]       // .....*.........................
        // cset x4, cs                    // .....*.........................

        slothy_zone31_end:
    add x1, x1, #128
    sub x17, x17, #128
    cbnz x17, .Ldifference_prepare_loop
    mov x0, x4
    ret
.Lwide_fused_tail:
    ldp x13, x14, [x3, #0]
    adds x13, x13, x7
    b .Lwide_fused_tail_nzcv_more
.Lwide_fused_tail_nzcv_loop:
    ldp x13, x14, [x3, #0]
    adcs x13, x13, xzr
.Lwide_fused_tail_nzcv_more:
    ldp x12, x16, [x3, #16]
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #0]
    stp x12, x16, [x3, #16]
    ldp x13, x14, [x3, #32]
    ldp x12, x16, [x3, #48]
    adcs x13, x13, xzr
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #32]
    stp x12, x16, [x3, #48]
    add x3, x3, #64
    sub x8, x8, #64
    cbnz x8, .Lwide_fused_tail_nzcv_loop
    cset x7, cs
    ret
.text
.p2align 6
.type .Lwide_leaf4096, %function
.p2align 5
.Lwk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    mov x22, x0
    mov x23, x1
    add x2, x23, #576
    add x0, x22, #2592
    mov x3, x25
    bl .Lwk_fused_short9
    add x1, x23, #144
    add x2, x23, #720
    add x0, x0, #848
    add x3, x25, #144
    bl .Lwk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x0, #848
    add x3, x25, #576
    bl .Lwk_fused_short9
    add x1, x23, #288
    add x2, x23, #864
    add x0, x0, #848
    add x3, x25, #288
    bl .Lwk_fused_short9
    add x1, x23, #432
    add x2, x23, #1008
    add x0, x0, #848
    add x3, x25, #432
    bl .Lwk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x0, #848
    add x3, x25, #720
    bl .Lwk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x0, #848
    add x3, x25, #864
    bl .Lwk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x0, #848
    add x3, x25, #1008
    bl .Lwk_fused_short9
    add x0, x0, #1696
    add x1, x22, #2592
    sub x2, x25, #1152
    bl .Lwk_project_joint
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_pack_pair:
    mov x9, x1
    mov x8, x2
    mov x1, x4
    mov x2, x5
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lwk_round_shifts
    ldr q31, [x12]
    ldp q12, q13, [x12, #16]
    ldp q14, q15, [x12, #48]
    ldp q22, q23, [x12, #80]
    ldp q24, q26, [x12, #112]
    ldur d16, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #0]
    str q4, [x8, #0]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #0]
    ldur q16, [x1, #127]
    ldur q17, [x2, #127]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #144]
    str q5, [x8, #144]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #144]
    ldur q16, [x10, #-1]
    ldur q17, [x11, #-1]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #288]
    str q6, [x8, #288]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #288]
    ldur q16, [x10, #127]
    ldur q17, [x11, #127]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #432]
    str q7, [x8, #432]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #432]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #0]
    str q17, [x9, #144]
    str q18, [x9, #288]
    str q19, [x9, #432]
    str q20, [x9, #576]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #0]
    str q17, [x3, #144]
    str q18, [x3, #288]
    str q19, [x3, #432]
    str q20, [x3, #576]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #576]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #720]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1008]
    ldur q16, [x1, #13]
    ldur q17, [x2, #13]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #16]
    str q4, [x8, #16]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #16]
    ldur q16, [x1, #141]
    ldur q17, [x2, #141]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #160]
    str q5, [x8, #160]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #160]
    ldur q16, [x10, #13]
    ldur q17, [x11, #13]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #304]
    str q6, [x8, #304]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #304]
    ldur q16, [x10, #142]
    ldur q17, [x11, #142]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #448]
    str q7, [x8, #448]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #448]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #16]
    str q17, [x9, #160]
    str q18, [x9, #304]
    str q19, [x9, #448]
    str q20, [x9, #592]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #16]
    str q17, [x3, #160]
    str q18, [x3, #304]
    str q19, [x3, #448]
    str q20, [x3, #592]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #592]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #736]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1024]
    ldur q16, [x1, #27]
    ldur q17, [x2, #27]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #32]
    str q4, [x8, #32]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #32]
    ldur q16, [x1, #155]
    ldur q17, [x2, #155]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #176]
    str q5, [x8, #176]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #176]
    ldur q16, [x10, #28]
    ldur q17, [x11, #28]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #320]
    str q6, [x8, #320]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #320]
    ldur q16, [x10, #156]
    ldur q17, [x11, #156]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #464]
    str q7, [x8, #464]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #464]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #32]
    str q17, [x9, #176]
    str q18, [x9, #320]
    str q19, [x9, #464]
    str q20, [x9, #608]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #32]
    str q17, [x3, #176]
    str q18, [x3, #320]
    str q19, [x3, #464]
    str q20, [x3, #608]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #608]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #752]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1040]
    ldur q16, [x1, #41]
    ldur q17, [x2, #41]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #48]
    str q4, [x8, #48]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #48]
    ldur q16, [x1, #170]
    ldur q17, [x2, #170]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #192]
    str q5, [x8, #192]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #192]
    ldur q16, [x10, #42]
    ldur q17, [x11, #42]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #336]
    str q6, [x8, #336]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #336]
    ldur q16, [x10, #170]
    ldur q17, [x11, #170]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #480]
    str q7, [x8, #480]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #480]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #48]
    str q17, [x9, #192]
    str q18, [x9, #336]
    str q19, [x9, #480]
    str q20, [x9, #624]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #48]
    str q17, [x3, #192]
    str q18, [x3, #336]
    str q19, [x3, #480]
    str q20, [x3, #624]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #624]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #768]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #912]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1056]
    ldur q16, [x1, #56]
    ldur q17, [x2, #56]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #64]
    str q4, [x8, #64]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #64]
    ldur q16, [x1, #184]
    ldur q17, [x2, #184]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #208]
    str q5, [x8, #208]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #208]
    ldur q16, [x10, #56]
    ldur q17, [x11, #56]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #352]
    str q6, [x8, #352]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #352]
    ldur q16, [x10, #184]
    ldur q17, [x11, #184]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #496]
    str q7, [x8, #496]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #496]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #64]
    str q17, [x9, #208]
    str q18, [x9, #352]
    str q19, [x9, #496]
    str q20, [x9, #640]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #64]
    str q17, [x3, #208]
    str q18, [x3, #352]
    str q19, [x3, #496]
    str q20, [x3, #640]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #640]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #784]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1072]
    ldur q16, [x1, #70]
    ldur q17, [x2, #70]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #80]
    str q4, [x8, #80]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #80]
    ldur q16, [x1, #198]
    ldur q17, [x2, #198]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #224]
    str q5, [x8, #224]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #224]
    ldur q16, [x10, #70]
    ldur q17, [x11, #70]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #368]
    str q6, [x8, #368]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #368]
    ldur q16, [x10, #199]
    ldur q17, [x11, #199]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #512]
    str q7, [x8, #512]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #512]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #80]
    str q17, [x9, #224]
    str q18, [x9, #368]
    str q19, [x9, #512]
    str q20, [x9, #656]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #80]
    str q17, [x3, #224]
    str q18, [x3, #368]
    str q19, [x3, #512]
    str q20, [x3, #656]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #656]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #800]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #944]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1088]
    ldur q16, [x1, #84]
    ldur q17, [x2, #84]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #96]
    str q4, [x8, #96]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #96]
    ldur q16, [x1, #212]
    ldur q17, [x2, #212]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #240]
    str q5, [x8, #240]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #240]
    ldur q16, [x10, #85]
    ldur q17, [x11, #85]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #384]
    str q6, [x8, #384]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #384]
    ldur q16, [x10, #213]
    ldur q17, [x11, #213]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #528]
    str q7, [x8, #528]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #528]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #96]
    str q17, [x9, #240]
    str q18, [x9, #384]
    str q19, [x9, #528]
    str q20, [x9, #672]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #96]
    str q17, [x3, #240]
    str q18, [x3, #384]
    str q19, [x3, #528]
    str q20, [x3, #672]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #672]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #816]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1104]
    ldur q16, [x1, #98]
    ldur q17, [x2, #98]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #112]
    str q4, [x8, #112]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #112]
    ldur q16, [x1, #227]
    ldur q17, [x2, #227]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #256]
    str q5, [x8, #256]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #256]
    ldur q16, [x10, #99]
    ldur q17, [x11, #99]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #400]
    str q6, [x8, #400]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #400]
    ldur q16, [x10, #227]
    ldur q17, [x11, #227]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #544]
    str q7, [x8, #544]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #544]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #112]
    str q17, [x9, #256]
    str q18, [x9, #400]
    str q19, [x9, #544]
    str q20, [x9, #688]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #112]
    str q17, [x3, #256]
    str q18, [x3, #400]
    str q19, [x3, #544]
    str q20, [x3, #688]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #688]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #832]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #976]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1120]
    ldur q16, [x1, #113]
    ldur q17, [x2, #113]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #128]
    str q4, [x8, #128]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #128]
    ldur q16, [x1, #241]
    ldur q17, [x2, #241]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #272]
    str q5, [x8, #272]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #272]
    ldur q16, [x10, #113]
    ldur q17, [x11, #113]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #416]
    str q6, [x8, #416]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #416]
    ldur d16, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    ushr v30.2d, v17.2d, #40
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #560]
    str q7, [x8, #560]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #560]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #128]
    str q17, [x9, #272]
    str q18, [x9, #416]
    str q19, [x9, #560]
    str q20, [x9, #704]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #128]
    str q17, [x3, #272]
    str q18, [x3, #416]
    str q19, [x3, #560]
    str q20, [x3, #704]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #704]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #848]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #992]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1136]
    ret
.p2align 5
.Lwk_pack_carry:
    add x0, x0, #512
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x13, x3, #1152
    add x14, x3, #576
    add x15, x3, #1872
    mov x7, x4
    mov x16, x5
    mov x21, x13
    mov x4, #0
    mov x9, #0
    mov x20, x14
    mov x10, #0
    mov x12, #0
    mov x13, x7
    sub x29, x1, #1, lsl #12
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    add x28, x29, #560
    ldp x5, x26, [x28, #0]
    mov x14, x16
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add x22, x13, #256
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x23, x14, #256
    add x6, x6, x5, lsl #29
    adr x24, .Lwk_round_shifts
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q31, [x24]
    ldp q12, q13, [x24, #16]
    ldp q14, q15, [x24, #48]
    ldp q22, q23, [x24, #80]
    ldp q24, q26, [x24, #112]
    ldp x6, x12, [x29, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur d16, [x13, #0]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #0]
    orr x27, x4, x10, lsl #57
    ubfx x4, x10, #7, #50
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x29, #32]
    ldp x5, x26, [x28, #16]
    shl v29.2d, v16.2d, #3
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v16.2d, #25
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #7]
    orr x4, x4, x10, lsl #50
    stp x27, x4, [x0, #-512]
    ubfx x4, x10, #14, #43
    ldur d30, [x14, #7]
    ldp x6, x12, [x29, #48]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    shl v29.2d, v17.2d, #2
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushr v30.2d, v17.2d, #26
    add x6, x6, x5, lsl #29
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x27, x4, x10, lsl #43
    ubfx x4, x10, #21, #36
    zip1 v0.2d, v16.2d, v17.2d
    ldp x6, x11, [x29, #64]
    ldp x5, x26, [x28, #32]
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q0, [x3, #0]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q4, [x20, #0]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #0]
    add x6, x6, x5, lsl #29
    ldur q16, [x13, #127]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    ldur q17, [x14, #127]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v29.16b, v16.16b, v16.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v14.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    ushl v17.2d, v17.2d, v14.2d
    ldp x5, x26, [x28, #48]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v15.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v15.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    trn1 v5.4s, v17.4s, v30.4s
    sub x5, x26, x6
    srshl v1.4s, v1.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v5.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    stp x27, x4, [x0, #-496]
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    str q1, [x3, #144]
    orr x27, x4, x10, lsl #29
    str q5, [x20, #144]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #144]
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    ldur q16, [x22, #-1]
    orr x4, x4, x10, lsl #22
    stp x27, x4, [x0, #-480]
    ldur q17, [x23, #-1]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    ext v29.16b, v16.16b, v16.16b, #1
    orr x27, x4, x10, lsl #15
    ext v30.16b, v17.16b, v17.16b, #1
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #128]
    ldp x5, x26, [x28, #64]
    ushl v16.2d, v16.2d, v22.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushl v17.2d, v17.2d, v22.2d
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v29.2d, v29.2d, v23.2d
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    trn1 v2.4s, v16.4s, v29.4s
    sub x5, x26, x6
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v2.4s, v2.4s, v31.4s
    add x6, x6, x5, lsl #29
    srshl v6.4s, v6.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    ldp x5, x26, [x28, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    str q2, [x3, #288]
    sub x5, x26, x6
    str q6, [x20, #288]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #288]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q16, [x22, #127]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x23, #127]
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    ext v30.16b, v17.16b, v17.16b, #1
    stp x27, x4, [x0, #-464]
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    ushl v16.2d, v16.2d, v24.2d
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    ushl v17.2d, v17.2d, v24.2d
    orr x27, x4, x10, lsl #58
    ushl v29.2d, v29.2d, v26.2d
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    ushl v30.2d, v30.2d, v26.2d
    orr x4, x4, x10, lsl #51
    stp x27, x4, [x0, #-448]
    trn1 v3.4s, v16.4s, v29.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #192]
    trn1 v7.4s, v17.4s, v30.4s
    ldp x5, x26, [x28, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v3.4s, v3.4s, v31.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v7.4s, v7.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x3, #432]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    str q7, [x20, #432]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #432]
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v17.4s, v3.4s, v2.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v2.4s, v0.4s
    add x17, x6, x9, asr #28
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x12, [x29, #240]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q16, [x21, #0]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q17, [x21, #144]
    add x24, x6, x8, asr #28
    str q18, [x21, #288]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #44
    str q19, [x21, #432]
    ubfx x4, x10, #20, #37
    str q20, [x21, #576]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v16.4s, v5.4s, v4.4s
    stp x27, x4, [x0, #-432]
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    sub v17.4s, v7.4s, v6.4s
    orr x27, x4, x10, lsl #30
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #23
    stp x27, x4, [x0, #-416]
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x29, #256]
    str q16, [x15, #0]
    ldp x5, x26, [x28, #128]
    sub x5, x5, x6
    str q17, [x15, #144]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q18, [x15, #288]
    add x6, x6, x5, lsl #29
    str q19, [x15, #432]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    str q20, [x15, #576]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #576]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #720]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1008]
    sub x5, x26, x6
    ldur q16, [x13, #13]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q17, [x14, #13]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ext v30.16b, v17.16b, v17.16b, #1
    add x28, x2, #576
    ldp x5, x26, [x28, #-432]
    sub x5, x5, x6
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v17.2d, v17.2d, v14.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v15.2d
    add x17, x6, x9, asr #28
    ushl v30.2d, v30.2d, v15.2d
    ldp x6, x12, [x1, #304]
    trn1 v0.4s, v16.4s, v29.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v4.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v0.4s, v31.4s
    add x24, x6, x8, asr #28
    srshl v4.4s, v4.4s, v31.4s
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #16
    ubfx x4, x10, #48, #9
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #9
    stp x27, x4, [x0, #-400]
    ubfx x4, x10, #55, #2
    add x10, x17, x10, asr #57
    str q0, [x3, #16]
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    str q4, [x20, #16]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #16]
    orr x27, x4, x10, lsl #59
    ldur q16, [x13, #141]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldur q17, [x14, #141]
    ldp x5, x26, [x28, #-416]
    sub x5, x5, x6
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v30.16b, v17.16b, v17.16b, #1
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v22.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    ushl v17.2d, v17.2d, v22.2d
    sub x5, x26, x6
    ushl v29.2d, v29.2d, v23.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v30.2d, v30.2d, v23.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x16, x6, x8, asr #28
    trn1 v5.4s, v17.4s, v30.4s
    ldp x6, x11, [x1, #352]
    ldp x5, x26, [x28, #-400]
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q1, [x3, #160]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    str q5, [x20, #160]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #160]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #52
    ldur q16, [x22, #13]
    stp x27, x4, [x0, #-384]
    ubfx x4, x10, #12, #45
    ldur q17, [x23, #13]
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #45
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #19, #38
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushl v16.2d, v16.2d, v24.2d
    stp x27, x4, [x0, #-368]
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v24.2d
    orr x27, x4, x10, lsl #31
    ushl v29.2d, v29.2d, v26.2d
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ushl v30.2d, v30.2d, v26.2d
    ldp x5, x26, [x28, #-384]
    sub x5, x5, x6
    trn1 v2.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v6.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x26, [x28, #-368]
    str q2, [x3, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #304]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #304]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #142]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #142]
    ldp x6, x12, [x1, #432]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v12.2d
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v12.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #24
    ushl v29.2d, v29.2d, v13.2d
    stp x27, x4, [x0, #-352]
    ubfx x4, x10, #40, #17
    ushl v30.2d, v30.2d, v13.2d
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #17
    trn1 v3.4s, v16.4s, v29.4s
    ubfx x4, x10, #47, #10
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #10
    srshl v3.4s, v3.4s, v31.4s
    stp x27, x4, [x0, #-336]
    ubfx x4, x10, #54, #3
    srshl v7.4s, v7.4s, v31.4s
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #-352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x3, #448]
    add x16, x6, x8, asr #28
    str q7, [x20, #448]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #448]
    ldp x6, x11, [x1, #480]
    ldp x5, x26, [x28, #-336]
    sub v16.4s, v1.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v17.4s, v3.4s, v2.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #496]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q16, [x21, #16]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q17, [x21, #160]
    add x6, x6, x5, lsl #29
    str q18, [x21, #304]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q19, [x21, #448]
    orr x27, x4, x10, lsl #60
    ubfx x4, x10, #4, #53
    str q20, [x21, #592]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #53
    sub v16.4s, v5.4s, v4.4s
    stp x27, x4, [x0, #-320]
    ubfx x4, x10, #11, #46
    sub v17.4s, v7.4s, v6.4s
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #46
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #18, #39
    sub v19.4s, v7.4s, v5.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v20.4s, v17.4s, v16.4s
    stp x27, x4, [x0, #-304]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q16, [x15, #16]
    ldp x6, x11, [x1, #0]
    ldp x5, x26, [x28, #-320]
    str q17, [x15, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x15, #304]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q19, [x15, #448]
    add x6, x6, x5, lsl #29
    str q20, [x15, #592]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #592]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #736]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1024]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ldur q16, [x13, #27]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldur q17, [x14, #27]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v16.2d, v16.2d, v22.2d
    ldp x5, x26, [x28, #-304]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v23.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    trn1 v0.4s, v16.4s, v29.4s
    sub x5, x26, x6
    trn1 v4.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v0.4s, v0.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v4.4s, v4.4s, v31.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #32
    ubfx x4, x10, #32, #25
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #25
    stp x27, x4, [x0, #-288]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    str q0, [x3, #32]
    orr x27, x4, x10, lsl #18
    str q4, [x20, #32]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #32]
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    ldur q16, [x13, #155]
    orr x4, x4, x10, lsl #11
    stp x27, x4, [x0, #-272]
    ldur q17, [x14, #155]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x26, [x28, #-288]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v16.2d, v16.2d, v24.2d
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v24.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    ushl v29.2d, v29.2d, v26.2d
    sub x5, x26, x6
    ushl v30.2d, v30.2d, v26.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    trn1 v1.4s, v16.4s, v29.4s
    add x6, x6, x5, lsl #29
    trn1 v5.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    srshl v1.4s, v1.4s, v31.4s
    ldp x5, x26, [x28, #-272]
    sub x5, x5, x6
    srshl v5.4s, v5.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #176]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q5, [x20, #176]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #176]
    add x24, x6, x8, asr #28
    ldur q16, [x22, #28]
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    ldur q17, [x23, #28]
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #61
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #3, #54
    add x10, x17, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x4, x4, x10, lsl #54
    stp x27, x4, [x0, #-256]
    ushl v16.2d, v16.2d, v12.2d
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v12.2d
    orr x27, x4, x10, lsl #47
    ushl v29.2d, v29.2d, v13.2d
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ushl v30.2d, v30.2d, v13.2d
    ldp x5, x26, [x28, #-256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v2.4s, v16.4s, v29.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x26, [x28, #-240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q2, [x3, #320]
    ldp x6, x12, [x1, #176]
    str q6, [x20, #320]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #320]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q16, [x22, #156]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x23, #156]
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #40
    ext v30.16b, v17.16b, v17.16b, #1
    stp x27, x4, [x0, #-240]
    ubfx x4, x10, #24, #33
    ushl v16.2d, v16.2d, v14.2d
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #33
    ushl v17.2d, v17.2d, v14.2d
    ubfx x4, x10, #31, #26
    add x10, x17, x10, asr #57
    ushl v29.2d, v29.2d, v15.2d
    orr x4, x4, x10, lsl #26
    stp x27, x4, [x0, #-224]
    ushl v30.2d, v30.2d, v15.2d
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    trn1 v3.4s, v16.4s, v29.4s
    orr x27, x4, x10, lsl #19
    trn1 v7.4s, v17.4s, v30.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    srshl v3.4s, v3.4s, v31.4s
    ldp x5, x26, [x28, #-224]
    sub x5, x5, x6
    srshl v7.4s, v7.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    str q3, [x3, #464]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q7, [x20, #464]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #464]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub v17.4s, v3.4s, v2.4s
    ldp x5, x26, [x28, #-208]
    sub x5, x5, x6
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v3.4s, v1.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v20.4s, v17.4s, v16.4s
    add x17, x6, x9, asr #28
    str q16, [x21, #32]
    ldp x6, x12, [x1, #240]
    str q17, [x21, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q18, [x21, #320]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q19, [x21, #464]
    add x24, x6, x8, asr #28
    str q20, [x21, #608]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v16.4s, v5.4s, v4.4s
    stp x27, x4, [x0, #-208]
    ubfx x4, x10, #52, #5
    sub v17.4s, v7.4s, v6.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    sub v18.4s, v6.4s, v4.4s
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #62
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #2, #55
    add x10, x24, x10, asr #57
    sub v20.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #55
    stp x27, x4, [x0, #-192]
    str q16, [x15, #32]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q17, [x15, #176]
    ldp x5, x26, [x28, #-192]
    sub x5, x5, x6
    str q18, [x15, #320]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q19, [x15, #464]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q20, [x15, #608]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #608]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #752]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1040]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ldur q16, [x13, #41]
    sub x5, x26, x6
    ldur q17, [x14, #41]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v29.16b, v16.16b, v16.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x16, x6, x8, asr #28
    ushl v16.2d, v16.2d, v24.2d
    ldp x6, x11, [x1, #288]
    ldp x5, x26, [x28, #-176]
    ushl v17.2d, v17.2d, v24.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v26.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v26.2d
    add x17, x6, x9, asr #28
    trn1 v0.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #304]
    trn1 v4.4s, v17.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    srshl v0.4s, v0.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v4.4s, v4.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #48
    ubfx x4, x10, #16, #41
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #41
    stp x27, x4, [x0, #-176]
    ubfx x4, x10, #23, #34
    str q0, [x3, #48]
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #34
    str q4, [x20, #48]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #48]
    ubfx x4, x10, #30, #27
    add x10, x24, x10, asr #57
    ldur q16, [x13, #170]
    orr x4, x4, x10, lsl #27
    stp x27, x4, [x0, #-160]
    ldur q17, [x14, #170]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ext v29.16b, v16.16b, v16.16b, #1
    ldp x5, x26, [x28, #-160]
    sub x5, x5, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v16.2d, v12.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v12.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    ushl v29.2d, v29.2d, v13.2d
    sub x5, x26, x6
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v1.4s, v16.4s, v29.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v5.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    srshl v1.4s, v1.4s, v31.4s
    ldp x6, x11, [x1, #352]
    ldp x5, x26, [x28, #-144]
    srshl v5.4s, v5.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #20
    str q1, [x3, #192]
    ubfx x4, x10, #44, #13
    str q5, [x20, #192]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #192]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    ldur q16, [x22, #42]
    stp x27, x4, [x0, #-144]
    ubfx x4, x10, #51, #6
    ldur q17, [x23, #42]
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #63
    ext v30.16b, v17.16b, v17.16b, #1
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ushl v16.2d, v16.2d, v14.2d
    ldp x5, x26, [x28, #-128]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v15.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v15.2d
    add x7, x6, x9, asr #28
    trn1 v2.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #400]
    trn1 v6.4s, v17.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v2.4s, v2.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v6.4s, v6.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x26, [x28, #-112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q2, [x3, #336]
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q6, [x20, #336]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #336]
    ldp x6, x12, [x1, #432]
    ldur q16, [x22, #170]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldur q17, [x23, #170]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushl v16.2d, v16.2d, v22.2d
    orr x4, x4, x10, lsl #56
    stp x27, x4, [x0, #-128]
    ubfx x4, x10, #8, #49
    ushl v17.2d, v17.2d, v22.2d
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #49
    ushl v29.2d, v29.2d, v23.2d
    ubfx x4, x10, #15, #42
    ushl v30.2d, v30.2d, v23.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #42
    trn1 v3.4s, v16.4s, v29.4s
    stp x27, x4, [x0, #-112]
    ubfx x4, x10, #22, #35
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #35
    srshl v3.4s, v3.4s, v31.4s
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    srshl v7.4s, v7.4s, v31.4s
    ldp x5, x26, [x28, #-96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str q3, [x3, #480]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q7, [x20, #480]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #480]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    sub v17.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #480]
    ldp x5, x26, [x28, #-80]
    sub v18.4s, v2.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v19.4s, v3.4s, v1.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    str q16, [x21, #48]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    str q17, [x21, #192]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q18, [x21, #336]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q19, [x21, #480]
    add x6, x6, x5, lsl #29
    str q20, [x21, #624]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #28
    stp x27, x4, [x0, #-96]
    sub v17.4s, v7.4s, v6.4s
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #21
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #43, #14
    sub v19.4s, v7.4s, v5.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v20.4s, v17.4s, v16.4s
    stp x27, x4, [x0, #-80]
    ubfx x4, x10, #50, #7
    str q16, [x15, #48]
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #7
    str q17, [x15, #192]
    mov x4, #0
    str q18, [x15, #336]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x26, [x28, #-64]
    str q19, [x15, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q20, [x15, #624]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #624]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #768]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #912]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1056]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q16, [x13, #56]
    add x6, x6, x5, lsl #29
    ldur q17, [x14, #56]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x26, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v12.2d
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v12.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v29.2d, v29.2d, v13.2d
    ldp x5, x26, [x28, #-48]
    sub x5, x5, x6
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v0.4s, v16.4s, v29.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v4.4s, v17.4s, v30.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    srshl v0.4s, v0.4s, v31.4s
    sub x5, x26, x6
    srshl v4.4s, v4.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #57
    stp x27, x4, [x0, #-64]
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #50
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    str q0, [x3, #64]
    orr x4, x4, x10, lsl #43
    stp x27, x4, [x0, #-48]
    str q4, [x20, #64]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #64]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldur q16, [x13, #184]
    ldp x5, x26, [x28, #-32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur q17, [x14, #184]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    ushl v16.2d, v16.2d, v14.2d
    sub x5, x26, x6
    ushl v17.2d, v17.2d, v14.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v29.2d, v29.2d, v15.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v15.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    trn1 v1.4s, v16.4s, v29.4s
    ldp x5, x26, [x28, #-16]
    sub x5, x5, x6
    trn1 v5.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v1.4s, v1.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v5.4s, v5.4s, v31.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q1, [x3, #208]
    add x24, x6, x8, asr #28
    str q5, [x20, #208]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #208]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #36
    ldur q16, [x22, #56]
    ubfx x4, x10, #28, #29
    ldur q17, [x23, #56]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    stp x27, x4, [x0, #-32]
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x27, x4, x10, lsl #22
    ushl v16.2d, v16.2d, v22.2d
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v22.2d
    orr x4, x4, x10, lsl #15
    stp x27, x4, [x0, #-16]
    ushl v29.2d, v29.2d, v23.2d
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ushl v30.2d, v30.2d, v23.2d
    ldp x5, x26, [x28, #0]
    sub x5, x5, x6
    trn1 v2.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x26, [x28, #16]
    sub x5, x5, x6
    str q2, [x3, #352]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #352]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #352]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #184]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #184]
    ldp x6, x12, [x1, #176]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v30.16b, v17.16b, v17.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v24.2d
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v24.2d
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #8
    ushl v29.2d, v29.2d, v26.2d
    ubfx x4, x10, #56, #1
    ushl v30.2d, v30.2d, v26.2d
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    trn1 v3.4s, v16.4s, v29.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    trn1 v7.4s, v17.4s, v30.4s
    stp x27, x4, [x0, #0]
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    srshl v3.4s, v3.4s, v31.4s
    orr x27, x4, x10, lsl #51
    srshl v7.4s, v7.4s, v31.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x26, [x28, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    str q3, [x3, #496]
    sub x5, x26, x6
    str q7, [x20, #496]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #496]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v16.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v17.4s, v3.4s, v2.4s
    add x16, x6, x8, asr #28
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x11, [x1, #224]
    ldp x5, x26, [x28, #48]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v20.4s, v17.4s, v16.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q16, [x21, #64]
    add x17, x6, x9, asr #28
    str q17, [x21, #208]
    ldp x6, x12, [x1, #240]
    str q18, [x21, #352]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q19, [x21, #496]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q20, [x21, #640]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    sub v16.4s, v5.4s, v4.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v17.4s, v7.4s, v6.4s
    stp x27, x4, [x0, #16]
    ubfx x4, x10, #20, #37
    sub v18.4s, v6.4s, v4.4s
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #37
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #27, #30
    sub v20.4s, v17.4s, v16.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q16, [x15, #64]
    stp x27, x4, [x0, #32]
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    str q17, [x15, #208]
    orr x27, x4, x10, lsl #23
    str q18, [x15, #352]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    str q19, [x15, #496]
    ldp x5, x26, [x28, #64]
    sub x5, x5, x6
    str q20, [x15, #640]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #640]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #784]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1072]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q16, [x13, #70]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x14, #70]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x26, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v16.2d, v16.2d, v14.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v14.2d
    add x16, x6, x8, asr #28
    ushl v29.2d, v29.2d, v15.2d
    ldp x6, x11, [x1, #288]
    ldp x5, x26, [x28, #80]
    ushl v30.2d, v30.2d, v15.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v0.4s, v16.4s, v29.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v4.4s, v17.4s, v30.4s
    add x17, x6, x9, asr #28
    srshl v0.4s, v0.4s, v31.4s
    ldp x6, x12, [x1, #304]
    srshl v4.4s, v4.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #16
    str q0, [x3, #80]
    stp x27, x4, [x0, #48]
    ubfx x4, x10, #48, #9
    str q4, [x20, #80]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #80]
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #9
    ldur q16, [x13, #198]
    ubfx x4, x10, #55, #2
    ldur q17, [x14, #198]
    add x10, x17, x10, asr #57
    bfi x4, x10, #2, #57
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #59
    ext v30.16b, v17.16b, v17.16b, #1
    stp x27, x4, [x0, #64]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ushl v16.2d, v16.2d, v22.2d
    ldp x5, x26, [x28, #96]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v23.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x7, x6, x9, asr #28
    trn1 v1.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #336]
    trn1 v5.4s, v17.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v1.4s, v1.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v5.4s, v5.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q1, [x3, #224]
    ldp x6, x12, [x1, #368]
    str q5, [x20, #224]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #224]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldur q16, [x22, #70]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur q17, [x23, #70]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x27, x4, x10, lsl #52
    ubfx x4, x10, #12, #45
    ushl v16.2d, v16.2d, v24.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    ushl v17.2d, v17.2d, v24.2d
    stp x27, x4, [x0, #80]
    ubfx x4, x10, #19, #38
    ushl v29.2d, v29.2d, v26.2d
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #38
    ushl v30.2d, v30.2d, v26.2d
    ubfx x4, x10, #26, #31
    trn1 v2.4s, v16.4s, v29.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #31
    trn1 v6.4s, v17.4s, v30.4s
    stp x27, x4, [x0, #96]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    srshl v2.4s, v2.4s, v31.4s
    ldp x5, x26, [x28, #128]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q2, [x3, #368]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q6, [x20, #368]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #368]
    add x16, x6, x8, asr #28
    ldur q16, [x22, #199]
    ldp x6, x11, [x1, #416]
    ldp x5, x26, [x28, #144]
    ldur q17, [x23, #199]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v29.16b, v16.16b, v16.16b, #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v12.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    ushl v17.2d, v17.2d, v12.2d
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ushl v29.2d, v29.2d, v13.2d
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x5, lsl #29
    trn1 v3.4s, v16.4s, v29.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    trn1 v7.4s, v17.4s, v30.4s
    orr x27, x4, x10, lsl #24
    srshl v3.4s, v3.4s, v31.4s
    ubfx x4, x10, #40, #17
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #17
    srshl v7.4s, v7.4s, v31.4s
    stp x27, x4, [x0, #112]
    ubfx x4, x10, #47, #10
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #10
    ubfx x4, x10, #54, #3
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    str q3, [x3, #512]
    ldp x6, x12, [x1, #464]
    str q7, [x20, #512]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #512]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v1.4s, v0.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x11, [x1, #480]
    ldp x5, x26, [x28, #176]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q16, [x21, #80]
    add x6, x6, x5, lsl #29
    str q17, [x21, #224]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    str q18, [x21, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q19, [x21, #512]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q20, [x21, #656]
    add x6, x6, x5, lsl #29
    sub v16.4s, v5.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v17.4s, v7.4s, v6.4s
    orr x4, x4, x10, lsl #60
    stp x27, x4, [x0, #128]
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #4, #53
    add x10, x16, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x27, x4, x10, lsl #53
    ubfx x4, x10, #11, #46
    sub v20.4s, v17.4s, v16.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q16, [x15, #80]
    stp x27, x4, [x0, #144]
    ubfx x4, x10, #18, #39
    str q17, [x15, #224]
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #39
    str q18, [x15, #368]
    ubfx x4, x10, #25, #32
    str q19, [x15, #512]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q20, [x15, #656]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #656]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #800]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #944]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1088]
    ldp x5, x26, [x28, #192]
    sub x5, x5, x6
    ldur q16, [x13, #84]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q17, [x14, #84]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ext v30.16b, v17.16b, v17.16b, #1
    sub x5, x26, x6
    ushl v16.2d, v16.2d, v22.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v17.2d, v17.2d, v22.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v23.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v30.2d, v30.2d, v23.2d
    ldp x5, x26, [x28, #208]
    sub x5, x5, x6
    trn1 v0.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v4.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v0.4s, v31.4s
    add x17, x6, x9, asr #28
    srshl v4.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #32
    str q0, [x3, #96]
    stp x27, x4, [x0, #160]
    ubfx x4, x10, #32, #25
    str q4, [x20, #96]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #96]
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #25
    ldur q16, [x13, #212]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    ldur q17, [x14, #212]
    orr x4, x4, x10, lsl #18
    stp x27, x4, [x0, #176]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x27, x4, x10, lsl #11
    ushl v16.2d, v16.2d, v24.2d
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ushl v17.2d, v17.2d, v24.2d
    ldp x5, x26, [x28, #224]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v26.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v30.2d, v30.2d, v26.2d
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    trn1 v5.4s, v17.4s, v30.4s
    sub x5, x26, x6
    srshl v1.4s, v1.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v5.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x26, [x28, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q1, [x3, #240]
    add x17, x6, x9, asr #28
    str q5, [x20, #240]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #240]
    ldp x6, x12, [x1, #112]
    ldur q16, [x22, #85]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q17, [x23, #85]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x24, x6, x8, asr #28
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    ushl v16.2d, v16.2d, v12.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    ushl v17.2d, v17.2d, v12.2d
    stp x27, x4, [x0, #192]
    ubfx x4, x10, #3, #54
    ushl v29.2d, v29.2d, v13.2d
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #54
    ushl v30.2d, v30.2d, v13.2d
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    trn1 v2.4s, v16.4s, v29.4s
    orr x4, x4, x10, lsl #47
    stp x27, x4, [x0, #208]
    trn1 v6.4s, v17.4s, v30.4s
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    srshl v2.4s, v2.4s, v31.4s
    ldp x5, x26, [x28, #256]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x26, [x28, #272]
    str q2, [x3, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #384]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #384]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #213]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #213]
    ldp x6, x12, [x1, #176]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v14.2d
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #40
    ushl v29.2d, v29.2d, v15.2d
    ubfx x4, x10, #24, #33
    ushl v30.2d, v30.2d, v15.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    trn1 v3.4s, v16.4s, v29.4s
    stp x27, x4, [x0, #224]
    ubfx x4, x10, #31, #26
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #26
    srshl v3.4s, v3.4s, v31.4s
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    srshl v7.4s, v7.4s, v31.4s
    orr x4, x4, x10, lsl #19
    stp x27, x4, [x0, #240]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x26, [x28, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x3, #528]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #528]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #528]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub v16.4s, v1.4s, v0.4s
    sub x5, x26, x6
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v18.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v19.4s, v3.4s, v1.4s
    add x16, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #224]
    ldp x5, x26, [x28, #304]
    str q16, [x21, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x21, #240]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q18, [x21, #384]
    add x17, x6, x9, asr #28
    str q19, [x21, #528]
    ldp x6, x12, [x1, #240]
    str q20, [x21, #672]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #12
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #52, #5
    sub v20.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    str q16, [x15, #96]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #62
    str q17, [x15, #240]
    stp x27, x4, [x0, #256]
    ubfx x4, x10, #2, #55
    str q18, [x15, #384]
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #55
    str q19, [x15, #528]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q20, [x15, #672]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #672]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #816]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1104]
    ldp x5, x26, [x28, #320]
    sub x5, x5, x6
    ldur q16, [x13, #98]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q17, [x14, #98]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x7, x6, x9, asr #28
    ext v30.16b, v17.16b, v17.16b, #1
    ldp x6, x12, [x1, #272]
    ushl v16.2d, v16.2d, v24.2d
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v17.2d, v17.2d, v24.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v26.2d
    add x16, x6, x8, asr #28
    ushl v30.2d, v30.2d, v26.2d
    ldp x6, x11, [x1, #288]
    ldp x5, x26, [x28, #336]
    trn1 v0.4s, v16.4s, v29.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v4.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v0.4s, v0.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    srshl v4.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q0, [x3, #112]
    orr x4, x4, x10, lsl #48
    stp x27, x4, [x0, #272]
    ubfx x4, x10, #16, #41
    str q4, [x20, #112]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #112]
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #41
    ldur q16, [x13, #227]
    ubfx x4, x10, #23, #34
    ldur q17, [x14, #227]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #34
    ext v29.16b, v16.16b, v16.16b, #1
    stp x27, x4, [x0, #288]
    ubfx x4, x10, #30, #27
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #27
    ushl v16.2d, v16.2d, v12.2d
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ushl v17.2d, v17.2d, v12.2d
    ldp x5, x26, [x28, #352]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v13.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v13.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x7, x6, x9, asr #28
    trn1 v5.4s, v17.4s, v30.4s
    ldp x6, x12, [x1, #336]
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    srshl v5.4s, v5.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x26, [x28, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q1, [x3, #256]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q5, [x20, #256]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #256]
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #99]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ldur q17, [x23, #99]
    orr x4, x4, x10, lsl #20
    stp x27, x4, [x0, #304]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #44, #13
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #13
    ext v30.16b, v17.16b, v17.16b, #1
    ubfx x4, x10, #51, #6
    ushl v16.2d, v16.2d, v14.2d
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    ushl v17.2d, v17.2d, v14.2d
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #63
    ushl v29.2d, v29.2d, v15.2d
    stp x27, x4, [x0, #320]
    ubfx x4, x10, #1, #56
    ushl v30.2d, v30.2d, v15.2d
    ldp x6, x11, [x1, #384]
    ldp x5, x26, [x28, #384]
    trn1 v2.4s, v16.4s, v29.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v6.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    srshl v6.4s, v6.4s, v31.4s
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q2, [x3, #400]
    ldp x6, x11, [x1, #416]
    ldp x5, x26, [x28, #400]
    str q6, [x20, #400]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur q16, [x22, #227]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q17, [x23, #227]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    ext v30.16b, v17.16b, v17.16b, #1
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ushl v16.2d, v16.2d, v22.2d
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v23.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushl v30.2d, v30.2d, v23.2d
    orr x27, x4, x10, lsl #56
    trn1 v3.4s, v16.4s, v29.4s
    ubfx x4, x10, #8, #49
    add x10, x16, x10, asr #57
    trn1 v7.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #49
    stp x27, x4, [x0, #336]
    ubfx x4, x10, #15, #42
    srshl v3.4s, v3.4s, v31.4s
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #42
    srshl v7.4s, v7.4s, v31.4s
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    stp x27, x4, [x0, #352]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q3, [x3, #544]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #544]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #544]
    add x7, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x1, #464]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v18.4s, v2.4s, v0.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x5, lsl #29
    sub v20.4s, v17.4s, v16.4s
    add x16, x6, x8, asr #28
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    str q16, [x21, #112]
    add x28, x29, #416
    ldp x5, x26, [x28, #0]
    sub x5, x5, x6
    str q17, [x21, #256]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q18, [x21, #400]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q19, [x21, #544]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    str q20, [x21, #688]
    sub x5, x26, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x27, x4, x10, lsl #28
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    str q16, [x15, #112]
    orr x4, x4, x10, lsl #21
    stp x27, x4, [x0, #368]
    str q17, [x15, #256]
    ubfx x4, x10, #43, #14
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #14
    str q18, [x15, #400]
    ubfx x4, x10, #50, #7
    str q19, [x15, #544]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q20, [x15, #688]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #688]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #832]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #976]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1120]
    stp x27, x4, [x0, #384]
    mov x4, #0
    ldur q16, [x13, #113]
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    ldur q17, [x14, #113]
    ldp x5, x26, [x28, #16]
    sub x5, x5, x6
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v12.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    ushl v17.2d, v17.2d, v12.2d
    sub x5, x26, x6
    ushl v29.2d, v29.2d, v13.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v30.2d, v30.2d, v13.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v0.4s, v16.4s, v29.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    trn1 v4.4s, v17.4s, v30.4s
    ldp x5, x26, [x28, #32]
    sub x5, x5, x6
    srshl v0.4s, v0.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v4.4s, v4.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #57
    str q0, [x3, #128]
    ubfx x4, x10, #7, #50
    str q4, [x20, #128]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #128]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #50
    ldur q16, [x13, #241]
    stp x27, x4, [x0, #400]
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    ldur q17, [x14, #241]
    orr x27, x4, x10, lsl #43
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x29, #96]
    ext v30.16b, v17.16b, v17.16b, #1
    ldp x5, x26, [x28, #48]
    sub x5, x5, x6
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v17.2d, v17.2d, v14.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v15.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    ushl v30.2d, v30.2d, v15.2d
    sub x5, x26, x6
    trn1 v1.4s, v16.4s, v29.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v5.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v1.4s, v1.4s, v31.4s
    add x16, x6, x8, asr #28
    srshl v5.4s, v5.4s, v31.4s
    ldp x6, x11, [x29, #128]
    ldp x5, x26, [x28, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q1, [x3, #272]
    ldp x6, x12, [x29, #144]
    str q5, [x20, #272]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #272]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldur q16, [x22, #113]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur q17, [x23, #113]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    ext v30.16b, v17.16b, v17.16b, #1
    stp x27, x4, [x0, #416]
    ubfx x4, x10, #28, #29
    ushl v16.2d, v16.2d, v22.2d
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #29
    ushl v17.2d, v17.2d, v22.2d
    ubfx x4, x10, #35, #22
    ushl v29.2d, v29.2d, v23.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    ushl v30.2d, v30.2d, v23.2d
    stp x27, x4, [x0, #432]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    trn1 v2.4s, v16.4s, v29.4s
    orr x27, x4, x10, lsl #15
    trn1 v6.4s, v17.4s, v30.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #160]
    srshl v2.4s, v2.4s, v31.4s
    ldp x5, x26, [x28, #80]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q2, [x3, #416]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q6, [x20, #416]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #416]
    add x16, x6, x8, asr #28
    ldur d16, [x22, #242]
    ldp x6, x11, [x29, #192]
    ldp x5, x26, [x28, #96]
    ldur d30, [x23, #242]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushr v29.2d, v16.2d, #3
    add x17, x6, x9, asr #28
    ushr v30.2d, v16.2d, #31
    ldp x6, x12, [x29, #208]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur d17, [x22, #248]
    add x6, x6, x5, lsl #29
    ldur d30, [x23, #248]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    zip1 v17.2d, v17.2d, v30.2d
    stp x27, x4, [x0, #448]
    ubfx x4, x10, #56, #1
    ushr v29.2d, v17.2d, #12
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    ushr v30.2d, v17.2d, #40
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #58
    ubfx x4, x10, #6, #51
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    srshl v17.4s, v17.4s, v31.4s
    stp x27, x4, [x0, #464]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #224]
    zip1 v3.2d, v16.2d, v17.2d
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x3, #560]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #560]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #560]
    add x7, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x29, #240]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v18.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v19.4s, v3.4s, v1.4s
    add x16, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x29, #256]
    ldp x5, x26, [x28, #128]
    str q16, [x21, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x21, #272]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q18, [x21, #416]
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q19, [x21, #560]
    mov x6, xzr
    mov x12, xzr
    str q20, [x21, #704]
    sub x5, x26, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v17.4s, v7.4s, v6.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #44
    ubfx x4, x10, #20, #37
    sub v20.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q16, [x15, #128]
    stp x27, x4, [x0, #480]
    ubfx x4, x10, #27, #30
    str q17, [x15, #272]
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #30
    str q18, [x15, #416]
    ubfx x4, x10, #34, #23
    str q19, [x15, #560]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q20, [x15, #704]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #704]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #848]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #992]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1136]
    stp x27, x4, [x0, #496]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_project_joint:
    sub sp, sp, #144
    sub x3, x1, #864
    ldp q0, q1, [x1, #-864]
    ldp q9, q10, [x1, #-144]
    addp v18.4s, v0.4s, v9.4s
    str q18, [sp, #0]
    addp v19.4s, v1.4s, v10.4s
    str q19, [sp, #16]
    ldp q2, q3, [x1, #-832]
    ldp q11, q12, [x1, #-112]
    addp v20.4s, v2.4s, v11.4s
    str q20, [sp, #32]
    addp v21.4s, v3.4s, v12.4s
    str q21, [sp, #48]
    ldp q4, q5, [x1, #-800]
    ldp q13, q14, [x1, #-80]
    addp v22.4s, v4.4s, v13.4s
    str q22, [sp, #64]
    addp v23.4s, v5.4s, v14.4s
    str q23, [sp, #80]
    ldp q6, q7, [x1, #-768]
    ldp q15, q16, [x1, #-48]
    addp v24.4s, v6.4s, v15.4s
    str q24, [sp, #96]
    addp v25.4s, v7.4s, v16.4s
    str q25, [sp, #112]
    ldr q8, [x3, #128]
    ldur q17, [x1, #-16]
    addp v26.4s, v8.4s, v17.4s
    str q26, [sp, #128]
    ldp w4, w5, [sp, #0]
    ldp w6, w7, [sp, #16]
    ldp w8, w9, [sp, #32]
    ldp w10, w11, [sp, #48]
    ldp w12, w13, [sp, #64]
    ldp w14, w15, [sp, #80]
    ldp w16, w17, [sp, #96]
    ldp w19, w20, [sp, #112]
    ldp w21, w22, [sp, #128]
    ldr q18, [x1, #0]
    ldr q19, [x1, #288]
    ldr q20, [x1, #848]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1136]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1696]
    ldr q24, [x1, #1984]
    smull x26, w4, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w5, w23
    str q27, [x0, #288]
    ldr q28, [x1, #2544]
    ldr q29, [x1, #2832]
    add v30.2d, v21.2d, v28.2d
    smull x28, w22, w24
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3392]
    ldr q20, [x1, #3680]
    smaddl x27, w4, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4240]
    ldr q27, [x1, #4528]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x28, w21, w23, x28
    str q18, [x0, #1728]
    ldr q29, [x1, #5088]
    ldr q19, [x1, #5376]
    sub v30.2d, v31.2d, v29.2d
    smull x29, w22, w23
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #576]
    ldr q23, [x1, #5936]
    smaddl x28, w20, w24, x28
    ldr q27, [x1, #6224]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x29, w21, w24, x29
    str q31, [x0, #1440]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x28, w19, w23, x28
    ldr q31, [x1, #32]
    ldr q25, [x1, #320]
    ldr q30, [x1, #880]
    smaddl x29, w20, w23, x29
    ldr q28, [x1, #1168]
    add v18.2d, v25.2d, v30.2d
    smlal v22.2d, v0.2s, v9.2s
    ldr q29, [x1, #1728]
    smaddl x28, w17, w24, x28
    ldr q21, [x1, #2016]
    smlal2 v27.2d, v0.4s, v17.4s
    sub v24.2d, v18.2d, v29.2d
    smaddl x29, w19, w24, x29
    sub v26.2d, v18.2d, v21.2d
    smlal v27.2d, v1.2s, v17.2s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #320]
    ldp w23, w24, [sp, #56]
    smlal2 v27.2d, v1.4s, v16.4s
    ldr q23, [x1, #2576]
    ldr q20, [x1, #2864]
    smaddl x28, w16, w23, x28
    smlal v27.2d, v2.2s, v16.2s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal2 v27.2d, v2.4s, v15.4s
    smaddl x29, w17, w23, x29
    ldr q29, [x1, #3424]
    ldr q18, [x1, #3712]
    smlal v27.2d, v3.2s, v15.2s
    smaddl x28, w15, w24, x28
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal2 v27.2d, v3.4s, v14.4s
    ldr q28, [x1, #4272]
    smaddl x29, w16, w24, x29
    ldr q23, [x1, #4560]
    smlal v27.2d, v4.2s, v14.2s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal2 v27.2d, v4.4s, v13.4s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1760]
    smaddl x28, w14, w23, x28
    smlal v27.2d, v5.2s, v13.2s
    ldr q25, [x1, #5120]
    ldr q28, [x1, #5408]
    smaddl x29, w15, w23, x29
    smlal2 v27.2d, v5.4s, v12.4s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal v27.2d, v6.2s, v12.2s
    smaddl x28, w13, w24, x28
    str q23, [x0, #608]
    ldr q18, [x1, #5968]
    smlal2 v27.2d, v6.4s, v11.4s
    smaddl x29, w14, w24, x29
    ldr q29, [x1, #6256]
    add v30.2d, v28.2d, v18.2d
    smlal v27.2d, v7.2s, v11.2s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal2 v27.2d, v7.4s, v10.4s
    str q23, [x0, #1472]
    smaddl x28, w12, w23, x28
    add v28.2d, v24.2d, v21.2d
    smlal v27.2d, v8.2s, v10.2s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x29, w13, w23, x29
    smlal2 v27.2d, v8.4s, v9.4s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x28, w11, w24, x28
    str q22, [x0, #864]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1152]
    ldr q21, [x1, #560]
    smaddl x29, w12, w24, x29
    ldr q20, [x1, #704]
    ldr q25, [x1, #1408]
    ldr q28, [x1, #1552]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal v23.2d, v0.2s, v10.2s
    ldr q18, [x1, #2256]
    ldr q26, [x1, #2400]
    smaddl x28, w10, w23, x28
    smlal2 v23.2d, v0.4s, v9.4s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x29, w11, w23, x29
    smlal v23.2d, v1.2s, v9.2s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #144]
    smlal2 v24.2d, v1.4s, v17.4s
    smaddl x28, w9, w24, x28
    ldr q30, [x1, #3104]
    ldr q27, [x1, #3248]
    smlal v24.2d, v2.2s, v17.2s
    smaddl x29, w10, w24, x29
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal2 v24.2d, v2.4s, v16.4s
    ldr q18, [x1, #3952]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4096]
    smlal v24.2d, v3.2s, v16.2s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w8, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal2 v24.2d, v3.4s, v15.4s
    ldr q28, [x1, #4800]
    ldr q30, [x1, #4944]
    smaddl x29, w9, w23, x29
    smlal v24.2d, v4.2s, v15.2s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w7, w24, x28
    smlal2 v24.2d, v4.4s, v14.4s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #864]
    smlal v24.2d, v5.2s, v14.2s
    smaddl x29, w8, w24, x29
    ldr q20, [x1, #5648]
    ldr q28, [x1, #5792]
    smlal2 v24.2d, v5.4s, v13.4s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal v24.2d, v6.2s, v13.2s
    str q30, [x2, #288]
    smaddl x28, w6, w23, x28
    ldr q31, [x1, #6496]
    smlal2 v24.2d, v6.4s, v12.4s
    ldr q18, [x1, #6640]
    smaddl x29, w7, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal v24.2d, v7.2s, v12.2s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w5, w24, x28
    smlal2 v24.2d, v7.4s, v11.4s
    str q30, [x2, #720]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w6, w24, x29
    smlal v24.2d, v8.2s, v11.2s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal2 v24.2d, v8.4s, v10.4s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #896]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1184]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #432]
    str q28, [x2, #576]
    ldr q18, [x1, #64]
    ldr q19, [x1, #352]
    ldr q20, [x1, #912]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1200]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1760]
    ldr q24, [x1, #2048]
    smull x26, w6, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w7, w23
    str q27, [x0, #352]
    ldr q28, [x1, #2608]
    ldr q29, [x1, #2896]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w5, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3456]
    ldr q20, [x1, #3744]
    smaddl x27, w6, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4304]
    ldr q27, [x1, #4592]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w4, w23, x26
    str q18, [x0, #1792]
    ldr q29, [x1, #5152]
    ldr q19, [x1, #5440]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w5, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #640]
    ldr q23, [x1, #6000]
    smull x28, w22, w24
    ldr q27, [x1, #6288]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w4, w24, x27
    str q31, [x0, #1504]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x28, w21, w23, x28
    ldr q31, [x1, #96]
    ldr q25, [x1, #384]
    ldr q30, [x1, #944]
    smull x29, w22, w23
    ldr q28, [x1, #1232]
    add v18.2d, v25.2d, v30.2d
    smlal v22.2d, v0.2s, v11.2s
    ldr q29, [x1, #1792]
    smaddl x28, w20, w24, x28
    ldr q21, [x1, #2080]
    smlal2 v22.2d, v0.4s, v10.4s
    sub v24.2d, v18.2d, v29.2d
    smaddl x29, w21, w24, x29
    sub v26.2d, v18.2d, v21.2d
    smlal v22.2d, v1.2s, v10.2s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #384]
    ldp w23, w24, [sp, #56]
    smlal2 v22.2d, v1.4s, v9.4s
    ldr q23, [x1, #2640]
    ldr q20, [x1, #2928]
    smaddl x28, w19, w23, x28
    smlal v22.2d, v2.2s, v9.2s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal2 v27.2d, v2.4s, v17.4s
    smaddl x29, w20, w23, x29
    ldr q29, [x1, #3488]
    ldr q18, [x1, #3776]
    smlal v27.2d, v3.2s, v17.2s
    smaddl x28, w17, w24, x28
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal2 v27.2d, v3.4s, v16.4s
    ldr q28, [x1, #4336]
    smaddl x29, w19, w24, x29
    ldr q23, [x1, #4624]
    smlal v27.2d, v4.2s, v16.2s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal2 v27.2d, v4.4s, v15.4s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1824]
    smaddl x28, w16, w23, x28
    smlal v27.2d, v5.2s, v15.2s
    ldr q25, [x1, #5184]
    ldr q28, [x1, #5472]
    smaddl x29, w17, w23, x29
    smlal2 v27.2d, v5.4s, v14.4s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal v27.2d, v6.2s, v14.2s
    smaddl x28, w15, w24, x28
    str q23, [x0, #672]
    ldr q18, [x1, #6032]
    smlal2 v27.2d, v6.4s, v13.4s
    smaddl x29, w16, w24, x29
    ldr q29, [x1, #6320]
    add v30.2d, v28.2d, v18.2d
    smlal v27.2d, v7.2s, v13.2s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal2 v27.2d, v7.4s, v12.4s
    str q23, [x0, #1536]
    smaddl x28, w14, w23, x28
    add v28.2d, v24.2d, v21.2d
    smlal v27.2d, v8.2s, v12.2s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x29, w15, w23, x29
    smlal2 v27.2d, v8.4s, v11.4s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x28, w13, w24, x28
    str q22, [x0, #928]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1216]
    ldr q21, [x1, #576]
    smaddl x29, w14, w24, x29
    ldr q20, [x1, #720]
    ldr q25, [x1, #1424]
    ldr q28, [x1, #1568]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal v23.2d, v0.2s, v12.2s
    ldr q18, [x1, #2272]
    ldr q26, [x1, #2416]
    smaddl x28, w12, w23, x28
    smlal2 v23.2d, v0.4s, v11.4s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x29, w13, w23, x29
    smlal v23.2d, v1.2s, v11.2s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #160]
    smlal2 v23.2d, v1.4s, v10.4s
    smaddl x28, w11, w24, x28
    ldr q30, [x1, #3120]
    ldr q27, [x1, #3264]
    smlal v23.2d, v2.2s, v10.2s
    smaddl x29, w12, w24, x29
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal2 v23.2d, v2.4s, v9.4s
    ldr q18, [x1, #3968]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4112]
    smlal v23.2d, v3.2s, v9.2s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w10, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal2 v24.2d, v3.4s, v17.4s
    ldr q28, [x1, #4816]
    ldr q30, [x1, #4960]
    smaddl x29, w11, w23, x29
    smlal v24.2d, v4.2s, v17.2s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w9, w24, x28
    smlal2 v24.2d, v4.4s, v16.4s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #880]
    smlal v24.2d, v5.2s, v16.2s
    smaddl x29, w10, w24, x29
    ldr q20, [x1, #5664]
    ldr q28, [x1, #5808]
    smlal2 v24.2d, v5.4s, v15.4s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal v24.2d, v6.2s, v15.2s
    str q30, [x2, #304]
    smaddl x28, w8, w23, x28
    ldr q31, [x1, #6512]
    smlal2 v24.2d, v6.4s, v14.4s
    ldr q18, [x1, #6656]
    smaddl x29, w9, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal v24.2d, v7.2s, v14.2s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w7, w24, x28
    smlal2 v24.2d, v7.4s, v13.4s
    str q30, [x2, #736]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w8, w24, x29
    smlal v24.2d, v8.2s, v13.2s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal2 v24.2d, v8.4s, v12.4s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #960]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1248]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #448]
    str q28, [x2, #592]
    ldr q18, [x1, #128]
    ldr q19, [x1, #416]
    ldr q20, [x1, #976]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1264]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1824]
    ldr q24, [x1, #2112]
    smull x26, w8, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w9, w23
    str q27, [x0, #416]
    ldr q28, [x1, #2672]
    ldr q29, [x1, #2960]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w7, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3520]
    ldr q20, [x1, #3808]
    smaddl x27, w8, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4368]
    ldr q27, [x1, #4656]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w6, w23, x26
    str q18, [x0, #1856]
    ldr q29, [x1, #5216]
    ldr q19, [x1, #5504]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w7, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #704]
    ldr q23, [x1, #6064]
    smaddl x26, w5, w24, x26
    ldr q27, [x1, #6352]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w6, w24, x27
    str q31, [x0, #1568]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x26, w4, w23, x26
    ldr q31, [x1, #160]
    ldr q25, [x1, #448]
    ldr q30, [x1, #1008]
    smaddl x27, w5, w23, x27
    ldr q28, [x1, #1296]
    add v18.2d, v25.2d, v30.2d
    smlal v22.2d, v0.2s, v13.2s
    ldr q29, [x1, #1856]
    smull x28, w22, w24
    ldr q21, [x1, #2144]
    smlal2 v22.2d, v0.4s, v12.4s
    sub v24.2d, v18.2d, v29.2d
    smaddl x27, w4, w24, x27
    sub v26.2d, v18.2d, v21.2d
    smlal v22.2d, v1.2s, v12.2s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #448]
    ldp w23, w24, [sp, #56]
    smlal2 v22.2d, v1.4s, v11.4s
    ldr q23, [x1, #2704]
    ldr q20, [x1, #2992]
    smaddl x28, w21, w23, x28
    smlal v22.2d, v2.2s, v11.2s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal2 v22.2d, v2.4s, v10.4s
    smull x29, w22, w23
    ldr q29, [x1, #3552]
    ldr q18, [x1, #3840]
    smlal v22.2d, v3.2s, v10.2s
    smaddl x28, w20, w24, x28
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal2 v22.2d, v3.4s, v9.4s
    ldr q28, [x1, #4400]
    smaddl x29, w21, w24, x29
    ldr q23, [x1, #4688]
    smlal v22.2d, v4.2s, v9.2s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal2 v27.2d, v4.4s, v17.4s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1888]
    smaddl x28, w19, w23, x28
    smlal v27.2d, v5.2s, v17.2s
    ldr q25, [x1, #5248]
    ldr q28, [x1, #5536]
    smaddl x29, w20, w23, x29
    smlal2 v27.2d, v5.4s, v16.4s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal v27.2d, v6.2s, v16.2s
    smaddl x28, w17, w24, x28
    str q23, [x0, #736]
    ldr q18, [x1, #6096]
    smlal2 v27.2d, v6.4s, v15.4s
    smaddl x29, w19, w24, x29
    ldr q29, [x1, #6384]
    add v30.2d, v28.2d, v18.2d
    smlal v27.2d, v7.2s, v15.2s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal2 v27.2d, v7.4s, v14.4s
    str q23, [x0, #1600]
    smaddl x28, w16, w23, x28
    add v28.2d, v24.2d, v21.2d
    smlal v27.2d, v8.2s, v14.2s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x29, w17, w23, x29
    smlal2 v27.2d, v8.4s, v13.4s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x28, w15, w24, x28
    str q22, [x0, #992]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1280]
    ldr q21, [x1, #592]
    smaddl x29, w16, w24, x29
    ldr q20, [x1, #736]
    ldr q25, [x1, #1440]
    ldr q28, [x1, #1584]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal v23.2d, v0.2s, v14.2s
    ldr q18, [x1, #2288]
    ldr q26, [x1, #2432]
    smaddl x28, w14, w23, x28
    smlal2 v23.2d, v0.4s, v13.4s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x29, w15, w23, x29
    smlal v23.2d, v1.2s, v13.2s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #176]
    smlal2 v23.2d, v1.4s, v12.4s
    smaddl x28, w13, w24, x28
    ldr q30, [x1, #3136]
    ldr q27, [x1, #3280]
    smlal v23.2d, v2.2s, v12.2s
    smaddl x29, w14, w24, x29
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal2 v23.2d, v2.4s, v11.4s
    ldr q18, [x1, #3984]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4128]
    smlal v23.2d, v3.2s, v11.2s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w12, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal2 v23.2d, v3.4s, v10.4s
    ldr q28, [x1, #4832]
    ldr q30, [x1, #4976]
    smaddl x29, w13, w23, x29
    smlal v23.2d, v4.2s, v10.2s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w11, w24, x28
    smlal2 v23.2d, v4.4s, v9.4s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #896]
    smlal v23.2d, v5.2s, v9.2s
    smaddl x29, w12, w24, x29
    ldr q20, [x1, #5680]
    ldr q28, [x1, #5824]
    smlal2 v24.2d, v5.4s, v17.4s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal v24.2d, v6.2s, v17.2s
    str q30, [x2, #320]
    smaddl x28, w10, w23, x28
    ldr q31, [x1, #6528]
    smlal2 v24.2d, v6.4s, v16.4s
    ldr q18, [x1, #6672]
    smaddl x29, w11, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal v24.2d, v7.2s, v16.2s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w9, w24, x28
    smlal2 v24.2d, v7.4s, v15.4s
    str q30, [x2, #752]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w10, w24, x29
    smlal v24.2d, v8.2s, v15.2s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal2 v24.2d, v8.4s, v14.4s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #1024]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1312]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #464]
    str q28, [x2, #608]
    ldr q18, [x1, #192]
    ldr q19, [x1, #480]
    ldr q20, [x1, #1040]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1328]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1888]
    ldr q24, [x1, #2176]
    smull x26, w10, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w11, w23
    str q27, [x0, #480]
    ldr q28, [x1, #2736]
    ldr q29, [x1, #3024]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w9, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3584]
    ldr q20, [x1, #3872]
    smaddl x27, w10, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4432]
    ldr q27, [x1, #4720]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w8, w23, x26
    str q18, [x0, #1920]
    ldr q29, [x1, #5280]
    ldr q19, [x1, #5568]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w9, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #768]
    ldr q23, [x1, #6128]
    smaddl x26, w7, w24, x26
    ldr q27, [x1, #6416]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w8, w24, x27
    str q31, [x0, #1632]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x26, w6, w23, x26
    ldr q31, [x1, #224]
    ldr q25, [x1, #512]
    ldr q30, [x1, #1072]
    smaddl x27, w7, w23, x27
    ldr q28, [x1, #1360]
    add v18.2d, v25.2d, v30.2d
    smlal v22.2d, v0.2s, v15.2s
    ldr q29, [x1, #1920]
    smaddl x26, w5, w24, x26
    ldr q21, [x1, #2208]
    smlal2 v22.2d, v0.4s, v14.4s
    sub v24.2d, v18.2d, v29.2d
    smaddl x27, w6, w24, x27
    sub v26.2d, v18.2d, v21.2d
    smlal v22.2d, v1.2s, v14.2s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #512]
    ldp w23, w24, [sp, #56]
    smlal2 v22.2d, v1.4s, v13.4s
    ldr q23, [x1, #2768]
    ldr q20, [x1, #3056]
    smaddl x26, w4, w23, x26
    smlal v22.2d, v2.2s, v13.2s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal2 v22.2d, v2.4s, v12.4s
    smaddl x27, w5, w23, x27
    ldr q29, [x1, #3616]
    ldr q18, [x1, #3904]
    smlal v22.2d, v3.2s, v12.2s
    smull x28, w22, w24
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal2 v22.2d, v3.4s, v11.4s
    ldr q28, [x1, #4464]
    smaddl x27, w4, w24, x27
    ldr q23, [x1, #4752]
    smlal v22.2d, v4.2s, v11.2s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal2 v22.2d, v4.4s, v10.4s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1952]
    smaddl x28, w21, w23, x28
    smlal v22.2d, v5.2s, v10.2s
    ldr q25, [x1, #5312]
    ldr q28, [x1, #5600]
    smull x29, w22, w23
    smlal2 v22.2d, v5.4s, v9.4s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal v22.2d, v6.2s, v9.2s
    smaddl x28, w20, w24, x28
    str q23, [x0, #800]
    ldr q18, [x1, #6160]
    smlal2 v27.2d, v6.4s, v17.4s
    smaddl x29, w21, w24, x29
    ldr q29, [x1, #6448]
    add v30.2d, v28.2d, v18.2d
    smlal v27.2d, v7.2s, v17.2s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal2 v27.2d, v7.4s, v16.4s
    str q23, [x0, #1664]
    smaddl x28, w19, w23, x28
    add v28.2d, v24.2d, v21.2d
    smlal v27.2d, v8.2s, v16.2s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x29, w20, w23, x29
    smlal2 v27.2d, v8.4s, v15.4s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x28, w17, w24, x28
    str q22, [x0, #1056]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1344]
    ldr q21, [x1, #608]
    smaddl x29, w19, w24, x29
    ldr q20, [x1, #752]
    ldr q25, [x1, #1456]
    ldr q28, [x1, #1600]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal v23.2d, v0.2s, v16.2s
    ldr q18, [x1, #2304]
    ldr q26, [x1, #2448]
    smaddl x28, w16, w23, x28
    smlal2 v23.2d, v0.4s, v15.4s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x29, w17, w23, x29
    smlal v23.2d, v1.2s, v15.2s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #192]
    smlal2 v23.2d, v1.4s, v14.4s
    smaddl x28, w15, w24, x28
    ldr q30, [x1, #3152]
    ldr q27, [x1, #3296]
    smlal v23.2d, v2.2s, v14.2s
    smaddl x29, w16, w24, x29
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal2 v23.2d, v2.4s, v13.4s
    ldr q18, [x1, #4000]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4144]
    smlal v23.2d, v3.2s, v13.2s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w14, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal2 v23.2d, v3.4s, v12.4s
    ldr q28, [x1, #4848]
    ldr q30, [x1, #4992]
    smaddl x29, w15, w23, x29
    smlal v23.2d, v4.2s, v12.2s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w13, w24, x28
    smlal2 v23.2d, v4.4s, v11.4s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #912]
    smlal v23.2d, v5.2s, v11.2s
    smaddl x29, w14, w24, x29
    ldr q20, [x1, #5696]
    ldr q28, [x1, #5840]
    smlal2 v23.2d, v5.4s, v10.4s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal v23.2d, v6.2s, v10.2s
    str q30, [x2, #336]
    smaddl x28, w12, w23, x28
    ldr q31, [x1, #6544]
    smlal2 v23.2d, v6.4s, v9.4s
    ldr q18, [x1, #6688]
    smaddl x29, w13, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal v23.2d, v7.2s, v9.2s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w11, w24, x28
    smlal2 v24.2d, v7.4s, v17.4s
    str q30, [x2, #768]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w12, w24, x29
    smlal v24.2d, v8.2s, v17.2s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal2 v24.2d, v8.4s, v16.4s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #1088]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1376]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #480]
    str q28, [x2, #624]
    ldr q18, [x1, #256]
    ldr q19, [x1, #544]
    ldr q20, [x1, #1104]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1392]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1952]
    ldr q24, [x1, #2240]
    smull x26, w12, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    str q27, [x0, #544]
    smull x27, w13, w23
    ldr q28, [x1, #2800]
    ldr q29, [x1, #3088]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w11, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3648]
    ldr q20, [x1, #3936]
    add v23.2d, v29.2d, v19.2d
    smaddl x27, w12, w24, x27
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4496]
    ldr q27, [x1, #4784]
    sub v21.2d, v23.2d, v24.2d
    ldp w23, w24, [sp, #24]
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    str q18, [x0, #1984]
    smaddl x26, w10, w23, x26
    ldr q29, [x1, #5344]
    ldr q19, [x1, #5632]
    sub v30.2d, v31.2d, v29.2d
    add v24.2d, v26.2d, v30.2d
    smaddl x27, w11, w23, x27
    str q24, [x0, #832]
    ldr q23, [x1, #6192]
    ldr q27, [x1, #6480]
    add v20.2d, v19.2d, v23.2d
    smaddl x26, w9, w24, x26
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    str q31, [x0, #1696]
    add v29.2d, v25.2d, v30.2d
    smaddl x27, w10, w24, x27
    add v24.2d, v28.2d, v18.2d
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    ldp w23, w24, [sp, #40]
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    ldr q31, [x1, #16]
    ldr q25, [x1, #304]
    smaddl x26, w8, w23, x26
    ldr q30, [x1, #864]
    ldr q28, [x1, #1152]
    add v18.2d, v25.2d, v30.2d
    smlal v22.2d, v0.2s, v17.2s
    smaddl x27, w9, w23, x27
    ldr q29, [x1, #1712]
    ldr q21, [x1, #2000]
    smlal2 v22.2d, v0.4s, v16.4s
    smaddl x26, w7, w24, x26
    ext v0.16b, v0.16b, v0.16b, #8
    sub v24.2d, v18.2d, v29.2d
    sub v26.2d, v18.2d, v21.2d
    smlal v22.2d, v1.2s, v16.2s
    smaddl x27, w8, w24, x27
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #304]
    smlal2 v22.2d, v1.4s, v15.4s
    ext v1.16b, v1.16b, v1.16b, #8
    ldp w23, w24, [sp, #56]
    ldr q23, [x1, #2560]
    ldr q20, [x1, #2848]
    smlal v22.2d, v2.2s, v15.2s
    add v25.2d, v28.2d, v23.2d
    smaddl x26, w6, w23, x26
    add v30.2d, v31.2d, v25.2d
    smlal2 v22.2d, v2.4s, v14.4s
    ext v2.16b, v2.16b, v2.16b, #8
    smaddl x27, w7, w23, x27
    ldr q29, [x1, #3408]
    ldr q18, [x1, #3696]
    smlal v22.2d, v3.2s, v14.2s
    add v21.2d, v20.2d, v29.2d
    smaddl x26, w5, w24, x26
    add v19.2d, v18.2d, v25.2d
    smlal2 v22.2d, v3.4s, v13.4s
    ext v3.16b, v3.16b, v3.16b, #8
    ldr q28, [x1, #4256]
    smaddl x27, w6, w24, x27
    ldr q23, [x1, #4544]
    smlal v22.2d, v4.2s, v13.2s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal2 v22.2d, v4.4s, v12.4s
    ext v4.16b, v4.16b, v4.16b, #8
    add v29.2d, v20.2d, v18.2d
    smaddl x26, w4, w23, x26
    str q29, [x0, #1744]
    smlal v22.2d, v5.2s, v12.2s
    ldr q25, [x1, #5104]
    ldr q28, [x1, #5392]
    smaddl x27, w5, w23, x27
    smlal2 v22.2d, v5.4s, v11.4s
    ext v5.16b, v5.16b, v5.16b, #8
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smull x28, w22, w24
    smlal v22.2d, v6.2s, v11.2s
    str q23, [x0, #592]
    ldr q18, [x1, #5952]
    smaddl x27, w4, w24, x27
    smlal2 v22.2d, v6.4s, v10.4s
    ext v6.16b, v6.16b, v6.16b, #8
    ldr q29, [x1, #6240]
    add v30.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #88]
    smlal v22.2d, v7.2s, v10.2s
    sub v25.2d, v19.2d, v29.2d
    add v23.2d, v31.2d, v25.2d
    smlal2 v22.2d, v7.4s, v9.4s
    smaddl x28, w21, w23, x28
    ext v7.16b, v7.16b, v7.16b, #8
    str q23, [x0, #1456]
    add v28.2d, v24.2d, v21.2d
    smull x29, w22, w23
    smlal v22.2d, v8.2s, v9.2s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smlal2 v27.2d, v8.4s, v17.4s
    smaddl x28, w20, w24, x28
    ext v8.16b, v8.16b, v8.16b, #8
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    str q22, [x0, #1120]
    smaddl x29, w21, w24, x29
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1408]
    ldr q21, [x1, #624]
    ldr q20, [x1, #768]
    ldp w23, w24, [sp, #104]
    ldr q25, [x1, #1472]
    ldr q28, [x1, #1616]
    add v31.2d, v20.2d, v25.2d
    smaddl x28, w19, w23, x28
    smlal2 v23.2d, v0.4s, v9.4s
    ldr q18, [x1, #2320]
    ldr q26, [x1, #2464]
    smlal v23.2d, v0.2s, v9.2s
    smaddl x29, w20, w23, x29
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smlal2 v24.2d, v1.4s, v17.4s
    add v29.2d, v19.2d, v21.2d
    smaddl x28, w17, w24, x28
    str q29, [x2, #208]
    smlal v24.2d, v1.2s, v17.2s
    ldr q30, [x1, #3168]
    smaddl x29, w19, w24, x29
    ldr q27, [x1, #3312]
    smlal2 v24.2d, v2.4s, v16.4s
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    ldp w23, w24, [sp, #120]
    smlal v24.2d, v2.2s, v16.2s
    ldr q18, [x1, #4016]
    ldr q31, [x1, #4160]
    smlal2 v24.2d, v3.4s, v15.4s
    smaddl x28, w16, w23, x28
    add v26.2d, v27.2d, v18.2d
    add v29.2d, v31.2d, v20.2d
    smlal v24.2d, v3.2s, v15.2s
    ldr q28, [x1, #4864]
    smaddl x29, w17, w23, x29
    ldr q30, [x1, #5008]
    smlal2 v24.2d, v4.4s, v14.4s
    sub v21.2d, v26.2d, v28.2d
    smaddl x28, w15, w24, x28
    sub v27.2d, v26.2d, v30.2d
    smlal v24.2d, v4.2s, v14.2s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #928]
    smaddl x29, w16, w24, x29
    smlal2 v24.2d, v5.4s, v13.4s
    ldr q20, [x1, #5712]
    ldr q28, [x1, #5856]
    smlal v24.2d, v5.2s, v13.2s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal2 v24.2d, v6.4s, v12.4s
    smaddl x28, w14, w23, x28
    str q30, [x2, #352]
    ldr q31, [x1, #6560]
    smlal v24.2d, v6.2s, v12.2s
    ldr q18, [x1, #6704]
    smaddl x29, w15, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal2 v24.2d, v7.4s, v11.4s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w13, w24, x28
    smlal v24.2d, v7.2s, v11.2s
    str q30, [x2, #784]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w14, w24, x29
    smlal2 v24.2d, v8.4s, v10.4s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal v24.2d, v8.2s, v10.2s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #880]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1168]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #496]
    str q28, [x2, #640]
    ldr q18, [x1, #48]
    ldr q19, [x1, #336]
    ldr q20, [x1, #896]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1184]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1744]
    ldr q24, [x1, #2032]
    smull x26, w14, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w15, w23
    str q27, [x0, #336]
    ldr q28, [x1, #2592]
    ldr q29, [x1, #2880]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w13, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3440]
    ldr q20, [x1, #3728]
    smaddl x27, w14, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4288]
    ldr q27, [x1, #4576]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w12, w23, x26
    str q18, [x0, #1776]
    ldr q29, [x1, #5136]
    ldr q19, [x1, #5424]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w13, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #624]
    ldr q23, [x1, #5984]
    smaddl x26, w11, w24, x26
    ldr q27, [x1, #6272]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w12, w24, x27
    str q31, [x0, #1488]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x26, w10, w23, x26
    ldr q31, [x1, #80]
    ldr q25, [x1, #368]
    ldr q30, [x1, #928]
    smaddl x27, w11, w23, x27
    ldr q28, [x1, #1216]
    add v18.2d, v25.2d, v30.2d
    smlal2 v22.2d, v0.4s, v10.4s
    ldr q29, [x1, #1776]
    smaddl x26, w9, w24, x26
    ldr q21, [x1, #2064]
    smlal v22.2d, v0.2s, v10.2s
    sub v24.2d, v18.2d, v29.2d
    smaddl x27, w10, w24, x27
    sub v26.2d, v18.2d, v21.2d
    smlal2 v22.2d, v1.4s, v9.4s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #368]
    ldp w23, w24, [sp, #56]
    smlal v22.2d, v1.2s, v9.2s
    ldr q23, [x1, #2624]
    ldr q20, [x1, #2912]
    smaddl x26, w8, w23, x26
    smlal2 v27.2d, v2.4s, v17.4s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal v27.2d, v2.2s, v17.2s
    smaddl x27, w9, w23, x27
    ldr q29, [x1, #3472]
    ldr q18, [x1, #3760]
    smlal2 v27.2d, v3.4s, v16.4s
    smaddl x26, w7, w24, x26
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal v27.2d, v3.2s, v16.2s
    ldr q28, [x1, #4320]
    smaddl x27, w8, w24, x27
    ldr q23, [x1, #4608]
    smlal2 v27.2d, v4.4s, v15.4s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal v27.2d, v4.2s, v15.2s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1808]
    smaddl x26, w6, w23, x26
    smlal2 v27.2d, v5.4s, v14.4s
    ldr q25, [x1, #5168]
    ldr q28, [x1, #5456]
    smaddl x27, w7, w23, x27
    smlal v27.2d, v5.2s, v14.2s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal2 v27.2d, v6.4s, v13.4s
    smaddl x26, w5, w24, x26
    str q23, [x0, #656]
    ldr q18, [x1, #6016]
    smlal v27.2d, v6.2s, v13.2s
    smaddl x27, w6, w24, x27
    ldr q29, [x1, #6304]
    add v30.2d, v28.2d, v18.2d
    smlal2 v27.2d, v7.4s, v12.4s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal v27.2d, v7.2s, v12.2s
    str q23, [x0, #1520]
    smaddl x26, w4, w23, x26
    add v28.2d, v24.2d, v21.2d
    smlal2 v27.2d, v8.4s, v11.4s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x27, w5, w23, x27
    smlal v27.2d, v8.2s, v11.2s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smull x28, w22, w24
    str q22, [x0, #912]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1200]
    ldr q21, [x1, #640]
    smaddl x27, w4, w24, x27
    ldr q20, [x1, #784]
    ldr q25, [x1, #1488]
    ldr q28, [x1, #1632]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal2 v23.2d, v0.4s, v11.4s
    ldr q18, [x1, #2336]
    ldr q26, [x1, #2480]
    smaddl x28, w21, w23, x28
    smlal v23.2d, v0.2s, v11.2s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smull x29, w22, w23
    smlal2 v23.2d, v1.4s, v10.4s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #224]
    smlal v23.2d, v1.2s, v10.2s
    smaddl x28, w20, w24, x28
    ldr q30, [x1, #3184]
    ldr q27, [x1, #3328]
    smlal2 v23.2d, v2.4s, v9.4s
    smaddl x29, w21, w24, x29
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal v23.2d, v2.2s, v9.2s
    ldr q18, [x1, #4032]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4176]
    smlal2 v24.2d, v3.4s, v17.4s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w19, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal v24.2d, v3.2s, v17.2s
    ldr q28, [x1, #4880]
    ldr q30, [x1, #5024]
    smaddl x29, w20, w23, x29
    smlal2 v24.2d, v4.4s, v16.4s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w17, w24, x28
    smlal v24.2d, v4.2s, v16.2s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #944]
    smlal2 v24.2d, v5.4s, v15.4s
    smaddl x29, w19, w24, x29
    ldr q20, [x1, #5728]
    ldr q28, [x1, #5872]
    smlal v24.2d, v5.2s, v15.2s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal2 v24.2d, v6.4s, v14.4s
    str q30, [x2, #368]
    smaddl x28, w16, w23, x28
    ldr q31, [x1, #6576]
    smlal v24.2d, v6.2s, v14.2s
    ldr q18, [x1, #6720]
    smaddl x29, w17, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal2 v24.2d, v7.4s, v13.4s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w15, w24, x28
    smlal v24.2d, v7.2s, v13.2s
    str q30, [x2, #800]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w16, w24, x29
    smlal2 v24.2d, v8.4s, v12.4s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal v24.2d, v8.2s, v12.2s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #944]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1232]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #512]
    str q28, [x2, #656]
    ldr q18, [x1, #112]
    ldr q19, [x1, #400]
    ldr q20, [x1, #960]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1248]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1808]
    ldr q24, [x1, #2096]
    smull x26, w16, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w17, w23
    str q27, [x0, #400]
    ldr q28, [x1, #2656]
    ldr q29, [x1, #2944]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w15, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3504]
    ldr q20, [x1, #3792]
    smaddl x27, w16, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4352]
    ldr q27, [x1, #4640]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w14, w23, x26
    str q18, [x0, #1840]
    ldr q29, [x1, #5200]
    ldr q19, [x1, #5488]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w15, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #688]
    ldr q23, [x1, #6048]
    smaddl x26, w13, w24, x26
    ldr q27, [x1, #6336]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w14, w24, x27
    str q31, [x0, #1552]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x26, w12, w23, x26
    ldr q31, [x1, #144]
    ldr q25, [x1, #432]
    ldr q30, [x1, #992]
    smaddl x27, w13, w23, x27
    ldr q28, [x1, #1280]
    add v18.2d, v25.2d, v30.2d
    smlal2 v22.2d, v0.4s, v12.4s
    ldr q29, [x1, #1840]
    smaddl x26, w11, w24, x26
    ldr q21, [x1, #2128]
    smlal v22.2d, v0.2s, v12.2s
    sub v24.2d, v18.2d, v29.2d
    smaddl x27, w12, w24, x27
    sub v26.2d, v18.2d, v21.2d
    smlal2 v22.2d, v1.4s, v11.4s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #432]
    ldp w23, w24, [sp, #56]
    smlal v22.2d, v1.2s, v11.2s
    ldr q23, [x1, #2688]
    ldr q20, [x1, #2976]
    smaddl x26, w10, w23, x26
    smlal2 v22.2d, v2.4s, v10.4s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal v22.2d, v2.2s, v10.2s
    smaddl x27, w11, w23, x27
    ldr q29, [x1, #3536]
    ldr q18, [x1, #3824]
    smlal2 v22.2d, v3.4s, v9.4s
    smaddl x26, w9, w24, x26
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal v22.2d, v3.2s, v9.2s
    ldr q28, [x1, #4384]
    smaddl x27, w10, w24, x27
    ldr q23, [x1, #4672]
    smlal2 v27.2d, v4.4s, v17.4s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal v27.2d, v4.2s, v17.2s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1872]
    smaddl x26, w8, w23, x26
    smlal2 v27.2d, v5.4s, v16.4s
    ldr q25, [x1, #5232]
    ldr q28, [x1, #5520]
    smaddl x27, w9, w23, x27
    smlal v27.2d, v5.2s, v16.2s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal2 v27.2d, v6.4s, v15.4s
    smaddl x26, w7, w24, x26
    str q23, [x0, #720]
    ldr q18, [x1, #6080]
    smlal v27.2d, v6.2s, v15.2s
    smaddl x27, w8, w24, x27
    ldr q29, [x1, #6368]
    add v30.2d, v28.2d, v18.2d
    smlal2 v27.2d, v7.4s, v14.4s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal v27.2d, v7.2s, v14.2s
    str q23, [x0, #1584]
    smaddl x26, w6, w23, x26
    add v28.2d, v24.2d, v21.2d
    smlal2 v27.2d, v8.4s, v13.4s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x27, w7, w23, x27
    smlal v27.2d, v8.2s, v13.2s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x26, w5, w24, x26
    str q22, [x0, #976]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1264]
    ldr q21, [x1, #656]
    smaddl x27, w6, w24, x27
    ldr q20, [x1, #800]
    ldr q25, [x1, #1504]
    ldr q28, [x1, #1648]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal2 v23.2d, v0.4s, v13.4s
    ldr q18, [x1, #2352]
    ldr q26, [x1, #2496]
    smaddl x26, w4, w23, x26
    smlal v23.2d, v0.2s, v13.2s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x27, w5, w23, x27
    smlal2 v23.2d, v1.4s, v12.4s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #240]
    smlal v23.2d, v1.2s, v12.2s
    smull x28, w22, w24
    ldr q30, [x1, #3200]
    ldr q27, [x1, #3344]
    smlal2 v23.2d, v2.4s, v11.4s
    smaddl x27, w4, w24, x27
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal v23.2d, v2.2s, v11.2s
    ldr q18, [x1, #4048]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4192]
    smlal2 v23.2d, v3.4s, v10.4s
    add v26.2d, v27.2d, v18.2d
    smaddl x28, w21, w23, x28
    add v29.2d, v31.2d, v20.2d
    smlal v23.2d, v3.2s, v10.2s
    ldr q28, [x1, #4896]
    ldr q30, [x1, #5040]
    smull x29, w22, w23
    smlal2 v23.2d, v4.4s, v9.4s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smaddl x28, w20, w24, x28
    smlal v23.2d, v4.2s, v9.2s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #960]
    smlal2 v24.2d, v5.4s, v17.4s
    smaddl x29, w21, w24, x29
    ldr q20, [x1, #5744]
    ldr q28, [x1, #5888]
    smlal v24.2d, v5.2s, v17.2s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal2 v24.2d, v6.4s, v16.4s
    str q30, [x2, #384]
    smaddl x28, w19, w23, x28
    ldr q31, [x1, #6592]
    smlal v24.2d, v6.2s, v16.2s
    ldr q18, [x1, #6736]
    smaddl x29, w20, w23, x29
    add v25.2d, v28.2d, v31.2d
    smlal2 v24.2d, v7.4s, v15.4s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w17, w24, x28
    smlal v24.2d, v7.2s, v15.2s
    str q30, [x2, #816]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w19, w24, x29
    smlal2 v24.2d, v8.4s, v14.4s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal v24.2d, v8.2s, v14.2s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #1008]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1296]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #528]
    str q28, [x2, #672]
    ldr q18, [x1, #176]
    ldr q19, [x1, #464]
    ldr q20, [x1, #1024]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1312]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1872]
    ldr q24, [x1, #2160]
    smull x26, w19, w23
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    add v27.2d, v25.2d, v18.2d
    smull x27, w20, w23
    str q27, [x0, #464]
    ldr q28, [x1, #2720]
    ldr q29, [x1, #3008]
    add v30.2d, v21.2d, v28.2d
    smaddl x26, w17, w24, x26
    add v31.2d, v18.2d, v30.2d
    ldr q19, [x1, #3568]
    ldr q20, [x1, #3856]
    smaddl x27, w19, w24, x27
    add v23.2d, v29.2d, v19.2d
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4416]
    ldr q27, [x1, #4704]
    ldp w23, w24, [sp, #24]
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x26, w16, w23, x26
    str q18, [x0, #1904]
    ldr q29, [x1, #5264]
    ldr q19, [x1, #5552]
    sub v30.2d, v31.2d, v29.2d
    smaddl x27, w17, w23, x27
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #752]
    ldr q23, [x1, #6112]
    smaddl x26, w15, w24, x26
    ldr q27, [x1, #6400]
    add v20.2d, v19.2d, v23.2d
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    smaddl x27, w16, w24, x27
    str q31, [x0, #1616]
    add v29.2d, v25.2d, v30.2d
    add v24.2d, v28.2d, v18.2d
    ldp w23, w24, [sp, #40]
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    smaddl x26, w14, w23, x26
    ldr q31, [x1, #208]
    ldr q25, [x1, #496]
    ldr q30, [x1, #1056]
    smaddl x27, w15, w23, x27
    ldr q28, [x1, #1344]
    add v18.2d, v25.2d, v30.2d
    smlal2 v22.2d, v0.4s, v14.4s
    ldr q29, [x1, #1904]
    smaddl x26, w13, w24, x26
    ldr q21, [x1, #2192]
    smlal v22.2d, v0.2s, v14.2s
    sub v24.2d, v18.2d, v29.2d
    smaddl x27, w14, w24, x27
    sub v26.2d, v18.2d, v21.2d
    smlal2 v22.2d, v1.4s, v13.4s
    add v19.2d, v24.2d, v31.2d
    str q19, [x0, #496]
    ldp w23, w24, [sp, #56]
    smlal v22.2d, v1.2s, v13.2s
    ldr q23, [x1, #2752]
    ldr q20, [x1, #3040]
    smaddl x26, w12, w23, x26
    smlal2 v22.2d, v2.4s, v12.4s
    add v25.2d, v28.2d, v23.2d
    add v30.2d, v31.2d, v25.2d
    smlal v22.2d, v2.2s, v12.2s
    smaddl x27, w13, w23, x27
    ldr q29, [x1, #3600]
    ldr q18, [x1, #3888]
    smlal2 v22.2d, v3.4s, v11.4s
    smaddl x26, w11, w24, x26
    add v21.2d, v20.2d, v29.2d
    add v19.2d, v18.2d, v25.2d
    smlal v22.2d, v3.2s, v11.2s
    ldr q28, [x1, #4448]
    smaddl x27, w12, w24, x27
    ldr q23, [x1, #4736]
    smlal2 v22.2d, v4.4s, v10.4s
    sub v31.2d, v21.2d, v28.2d
    ldp w23, w24, [sp, #72]
    sub v20.2d, v21.2d, v23.2d
    smlal v22.2d, v4.2s, v10.2s
    add v29.2d, v20.2d, v18.2d
    str q29, [x0, #1936]
    smaddl x26, w10, w23, x26
    smlal2 v22.2d, v5.4s, v9.4s
    ldr q25, [x1, #5296]
    ldr q28, [x1, #5584]
    smaddl x27, w11, w23, x27
    smlal v22.2d, v5.2s, v9.2s
    sub v21.2d, v30.2d, v25.2d
    add v23.2d, v26.2d, v21.2d
    smlal2 v27.2d, v6.4s, v17.4s
    smaddl x26, w9, w24, x26
    str q23, [x0, #784]
    ldr q18, [x1, #6144]
    smlal v27.2d, v6.2s, v17.2s
    smaddl x27, w10, w24, x27
    ldr q29, [x1, #6432]
    add v30.2d, v28.2d, v18.2d
    smlal2 v27.2d, v7.4s, v16.4s
    sub v25.2d, v19.2d, v29.2d
    ldp w23, w24, [sp, #88]
    add v23.2d, v31.2d, v25.2d
    smlal v27.2d, v7.2s, v16.2s
    str q23, [x0, #1648]
    smaddl x26, w8, w23, x26
    add v28.2d, v24.2d, v21.2d
    smlal2 v27.2d, v8.4s, v15.4s
    add v18.2d, v20.2d, v25.2d
    add v19.2d, v28.2d, v31.2d
    smaddl x27, w9, w23, x27
    smlal v27.2d, v8.2s, v15.2s
    add v29.2d, v18.2d, v26.2d
    sub v23.2d, v19.2d, v30.2d
    smaddl x26, w7, w24, x26
    str q22, [x0, #1040]
    sub v24.2d, v29.2d, v30.2d
    str q27, [x0, #1328]
    ldr q21, [x1, #672]
    smaddl x27, w8, w24, x27
    ldr q20, [x1, #816]
    ldr q25, [x1, #1520]
    ldr q28, [x1, #1664]
    ldp w23, w24, [sp, #104]
    add v31.2d, v20.2d, v25.2d
    smlal2 v23.2d, v0.4s, v15.4s
    ldr q18, [x1, #2368]
    ldr q26, [x1, #2512]
    smaddl x26, w6, w23, x26
    smlal v23.2d, v0.2s, v15.2s
    sub v19.2d, v31.2d, v18.2d
    sub v22.2d, v31.2d, v26.2d
    smaddl x27, w7, w23, x27
    smlal2 v23.2d, v1.4s, v14.4s
    add v29.2d, v19.2d, v21.2d
    str q29, [x2, #256]
    smlal v23.2d, v1.2s, v14.2s
    smaddl x26, w5, w24, x26
    ldr q30, [x1, #3216]
    ldr q27, [x1, #3360]
    smlal2 v23.2d, v2.4s, v13.4s
    smaddl x27, w6, w24, x27
    add v20.2d, v28.2d, v30.2d
    add v25.2d, v21.2d, v20.2d
    smlal v23.2d, v2.2s, v13.2s
    ldr q18, [x1, #4064]
    ldp w23, w24, [sp, #120]
    ldr q31, [x1, #4208]
    smlal2 v23.2d, v3.4s, v12.4s
    add v26.2d, v27.2d, v18.2d
    smaddl x26, w4, w23, x26
    add v29.2d, v31.2d, v20.2d
    smlal v23.2d, v3.2s, v12.2s
    ldr q28, [x1, #4912]
    ldr q30, [x1, #5056]
    smaddl x27, w5, w23, x27
    smlal2 v23.2d, v4.4s, v11.4s
    sub v21.2d, v26.2d, v28.2d
    sub v27.2d, v26.2d, v30.2d
    smull x28, w22, w24
    smlal v23.2d, v4.2s, v11.2s
    add v18.2d, v27.2d, v31.2d
    str q18, [x2, #976]
    smlal2 v23.2d, v5.4s, v10.4s
    smaddl x27, w4, w24, x27
    ldr q20, [x1, #5760]
    ldr q28, [x1, #5904]
    smlal v23.2d, v5.2s, v10.2s
    ldp w23, w24, [sp, #136]
    sub v26.2d, v25.2d, v20.2d
    add v30.2d, v22.2d, v26.2d
    smlal2 v23.2d, v6.4s, v9.4s
    str q30, [x2, #400]
    smaddl x28, w21, w23, x28
    ldr q31, [x1, #6608]
    smlal v23.2d, v6.2s, v9.2s
    ldr q18, [x1, #6752]
    smull x29, w22, w23
    add v25.2d, v28.2d, v31.2d
    smlal2 v24.2d, v7.4s, v17.4s
    sub v20.2d, v29.2d, v18.2d
    add v30.2d, v21.2d, v20.2d
    smaddl x28, w20, w24, x28
    smlal v24.2d, v7.2s, v17.2s
    str q30, [x2, #832]
    add v28.2d, v19.2d, v26.2d
    smaddl x29, w21, w24, x29
    smlal2 v24.2d, v8.4s, v16.4s
    add v31.2d, v27.2d, v20.2d
    add v29.2d, v28.2d, v21.2d
    smlal v24.2d, v8.2s, v16.2s
    add v18.2d, v31.2d, v22.2d
    sub v30.2d, v29.2d, v25.2d
    str q23, [x0, #1072]
    sub v19.2d, v18.2d, v25.2d
    fmov d26, x26
    str q24, [x0, #1360]
    mov v26.d[1], x27
    add v27.2d, v30.2d, v26.2d
    fmov d20, x28
    mov v20.d[1], x29
    add v28.2d, v19.2d, v20.2d
    str q27, [x2, #544]
    str q28, [x2, #688]
    ldr q18, [x1, #240]
    ldr q19, [x1, #528]
    ldr q20, [x1, #1088]
    ldp w23, w24, [sp, #8]
    ldr q21, [x1, #1376]
    add v22.2d, v19.2d, v20.2d
    ldr q23, [x1, #1936]
    smull x26, w21, w23
    ldr q24, [x1, #2224]
    sub v25.2d, v22.2d, v23.2d
    sub v26.2d, v22.2d, v24.2d
    smull x27, w22, w23
    add v27.2d, v25.2d, v18.2d
    str q27, [x0, #528]
    ldr q28, [x1, #2784]
    smaddl x26, w20, w24, x26
    ldr q29, [x1, #3072]
    add v30.2d, v21.2d, v28.2d
    add v31.2d, v18.2d, v30.2d
    smaddl x27, w21, w24, x27
    ldr q19, [x1, #3632]
    ldr q20, [x1, #3920]
    add v23.2d, v29.2d, v19.2d
    ldp w23, w24, [sp, #24]
    add v22.2d, v20.2d, v30.2d
    ldr q24, [x1, #4480]
    ldr q27, [x1, #4768]
    smaddl x26, w19, w23, x26
    sub v21.2d, v23.2d, v24.2d
    sub v28.2d, v23.2d, v27.2d
    add v18.2d, v28.2d, v20.2d
    smaddl x27, w20, w23, x27
    str q18, [x0, #1968]
    ldr q29, [x1, #5328]
    ldr q19, [x1, #5616]
    smaddl x26, w17, w24, x26
    sub v30.2d, v31.2d, v29.2d
    add v24.2d, v26.2d, v30.2d
    str q24, [x0, #816]
    smaddl x27, w19, w24, x27
    ldr q23, [x1, #6176]
    ldr q27, [x1, #6464]
    add v20.2d, v19.2d, v23.2d
    ldp w23, w24, [sp, #40]
    sub v18.2d, v22.2d, v27.2d
    add v31.2d, v21.2d, v18.2d
    str q31, [x0, #1680]
    add v29.2d, v25.2d, v30.2d
    smaddl x26, w16, w23, x26
    add v24.2d, v28.2d, v18.2d
    add v19.2d, v29.2d, v21.2d
    add v23.2d, v24.2d, v26.2d
    smaddl x27, w17, w23, x27
    sub v22.2d, v19.2d, v20.2d
    sub v27.2d, v23.2d, v20.2d
    ldr q31, [x1, #272]
    smaddl x26, w15, w24, x26
    ldr q25, [x1, #1120]
    ldr q30, [x1, #1968]
    sub v28.2d, v25.2d, v30.2d
    smaddl x27, w16, w24, x27
    add v18.2d, v28.2d, v31.2d
    smlal2 v22.2d, v0.4s, v16.4s
    str q18, [x0, #560]
    ldp w23, w24, [sp, #56]
    ldr q29, [x1, #2816]
    smlal v22.2d, v0.2s, v16.2s
    add v21.2d, v31.2d, v29.2d
    smaddl x26, w14, w23, x26
    ldr q24, [x1, #3664]
    smlal2 v22.2d, v1.4s, v15.4s
    ldr q26, [x1, #4512]
    smaddl x27, w15, w23, x27
    sub v19.2d, v24.2d, v26.2d
    smlal v22.2d, v1.2s, v15.2s
    str q24, [x0, #2000]
    smaddl x26, w13, w24, x26
    ldr q23, [x1, #5360]
    smlal2 v22.2d, v2.4s, v14.4s
    sub v20.2d, v21.2d, v23.2d
    smaddl x27, w14, w24, x27
    add v30.2d, v25.2d, v20.2d
    smlal v22.2d, v2.2s, v14.2s
    str q30, [x0, #848]
    ldp w23, w24, [sp, #72]
    ldr q18, [x1, #6208]
    smlal2 v22.2d, v3.4s, v13.4s
    add v31.2d, v19.2d, v29.2d
    smaddl x26, w12, w23, x26
    str q31, [x0, #1712]
    smlal v22.2d, v3.2s, v13.2s
    add v26.2d, v28.2d, v20.2d
    smaddl x27, w13, w23, x27
    add v21.2d, v24.2d, v29.2d
    smlal2 v22.2d, v4.4s, v12.4s
    add v23.2d, v26.2d, v19.2d
    add v30.2d, v21.2d, v25.2d
    smaddl x26, w11, w24, x26
    smlal v22.2d, v4.2s, v12.2s
    sub v31.2d, v23.2d, v18.2d
    sub v28.2d, v30.2d, v18.2d
    smaddl x27, w12, w24, x27
    smlal2 v22.2d, v5.4s, v11.4s
    smlal v22.2d, v5.2s, v11.2s
    smlal2 v22.2d, v6.4s, v10.4s
    ldp w23, w24, [sp, #88]
    smlal v22.2d, v6.2s, v10.2s
    smlal2 v22.2d, v7.4s, v9.4s
    smlal v22.2d, v7.2s, v9.2s
    smaddl x26, w10, w23, x26
    smlal2 v27.2d, v8.4s, v17.4s
    smlal v27.2d, v8.2s, v17.2s
    str q22, [x0, #1104]
    smaddl x27, w11, w23, x27
    str q27, [x0, #1392]
    ldr q20, [x1, #688]
    ldr q24, [x1, #832]
    smaddl x26, w9, w24, x26
    ldr q29, [x1, #1536]
    ldr q26, [x1, #1680]
    add v19.2d, v24.2d, v29.2d
    smaddl x27, w10, w24, x27
    smlal2 v31.2d, v0.4s, v17.4s
    ldr q21, [x1, #2384]
    ldr q25, [x1, #2528]
    ldp w23, w24, [sp, #104]
    smlal v31.2d, v0.2s, v17.2s
    sub v23.2d, v19.2d, v21.2d
    sub v30.2d, v19.2d, v25.2d
    smaddl x26, w8, w23, x26
    smlal2 v31.2d, v1.4s, v16.4s
    add v18.2d, v23.2d, v20.2d
    str q18, [x2, #272]
    smaddl x27, w9, w23, x27
    smlal v31.2d, v1.2s, v16.2s
    ldr q22, [x1, #3232]
    ldr q27, [x1, #3376]
    smaddl x26, w7, w24, x26
    smlal2 v31.2d, v2.4s, v15.4s
    add v24.2d, v26.2d, v22.2d
    add v29.2d, v20.2d, v24.2d
    smlal v31.2d, v2.2s, v15.2s
    smaddl x27, w8, w24, x27
    ldr q21, [x1, #4080]
    ldr q19, [x1, #4224]
    smlal2 v31.2d, v3.4s, v14.4s
    ldp w23, w24, [sp, #120]
    add v25.2d, v27.2d, v21.2d
    add v18.2d, v19.2d, v24.2d
    smlal v31.2d, v3.2s, v14.2s
    smaddl x26, w6, w23, x26
    ldr q26, [x1, #4928]
    ldr q22, [x1, #5072]
    smlal2 v31.2d, v4.4s, v13.4s
    smaddl x27, w7, w23, x27
    sub v20.2d, v25.2d, v26.2d
    sub v27.2d, v25.2d, v22.2d
    smlal v31.2d, v4.2s, v13.2s
    smaddl x26, w5, w24, x26
    add v21.2d, v27.2d, v19.2d
    str q21, [x2, #992]
    smlal2 v31.2d, v5.4s, v12.4s
    smaddl x27, w6, w24, x27
    ldr q24, [x1, #5776]
    ldr q26, [x1, #5920]
    smlal v31.2d, v5.2s, v12.2s
    ldp w23, w24, [sp, #136]
    sub v25.2d, v29.2d, v24.2d
    add v22.2d, v30.2d, v25.2d
    smlal2 v31.2d, v6.4s, v11.4s
    smaddl x26, w4, w23, x26
    str q22, [x2, #416]
    ldr q19, [x1, #6624]
    smlal v31.2d, v6.2s, v11.2s
    smaddl x27, w5, w23, x27
    ldr q21, [x1, #6768]
    add v29.2d, v26.2d, v19.2d
    smlal2 v31.2d, v7.4s, v10.4s
    smull x28, w22, w24
    sub v24.2d, v18.2d, v21.2d
    add v22.2d, v20.2d, v24.2d
    smlal v31.2d, v7.2s, v10.2s
    smaddl x27, w4, w24, x27
    str q22, [x2, #848]
    add v26.2d, v23.2d, v25.2d
    smlal2 v31.2d, v8.4s, v9.4s
    mov x29, xzr
    add v19.2d, v27.2d, v24.2d
    add v18.2d, v26.2d, v20.2d
    smlal v31.2d, v8.2s, v9.2s
    add v21.2d, v19.2d, v30.2d
    sub v22.2d, v18.2d, v29.2d
    str q31, [x0, #1136]
    sub v23.2d, v21.2d, v29.2d
    fmov d25, x26
    str q28, [x0, #1424]
    mov v25.d[1], x27
    add v27.2d, v22.2d, v25.2d
    fmov d24, x28
    mov v24.d[1], x29
    add v26.2d, v23.2d, v24.2d
    str q27, [x2, #560]
    str q26, [x2, #704]
    add sp, sp, #144
    ret
.text
.p2align 5
.Ldifference_stream_carry:
    movi v31.2d, #0
    adds xzr, xzr, xzr
    add x16, x0, #512
    ldp x13, x15, [x0, #0]
    mov x4, #0
    mov x10, #0
    ldr q14, [sp, #2592]
    ldr q15, [sp, #2608]
    ldr q16, [sp, #3152]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v31.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    ldr q22, [sp, #2624]
    ldr q23, [sp, #2640]
    ldr q24, [sp, #3168]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    shl v27.2d, v25.2d, #36
    shl v8.2d, v26.2d, #1
    ssra v8.2d, v25.2d, #28
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    ldr q14, [sp, #2656]
    ldr q15, [sp, #2672]
    ldr q16, [sp, #3184]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v9.2d, v18.2d, #1
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    umov x22, v0.d[1]
    fmov x23, d1
    ldr q22, [sp, #2688]
    umov x29, v1.d[1]
    ldr q23, [sp, #2704]
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q24, [sp, #3200]
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #57
    uzp1 v3.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    uzp2 v26.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x0, #0]
    shl v10.2d, v26.2d, #1
    ldp x13, x15, [x0, #16]
    ssra v10.2d, v25.2d, #28
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    usra v3.2d, v27.2d, #7
    orr x4, x4, x10, lsl #43
    ext v28.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    add v3.2d, v3.2d, v28.2d
    ubfx x4, x10, #21, #36
    ldr q14, [sp, #2720]
    ldr q15, [sp, #2736]
    ldr q16, [sp, #3216]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d2
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v11.2d, v18.2d, #1
    ssra v11.2d, v17.2d, #28
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    fmov x23, d3
    ldr q22, [sp, #2752]
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #2768]
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    ldr q24, [sp, #3232]
    stp x13, x15, [x0, #16]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    uzp1 v5.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    shl v12.2d, v26.2d, #1
    stp x13, x15, [x0, #32]
    ssra v12.2d, v25.2d, #28
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    usra v5.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    ext v28.16b, v11.16b, v12.16b, #8
    adcs x13, x13, x4
    add v5.2d, v5.2d, v28.2d
    ubfx x4, x10, #49, #8
    ldr q14, [sp, #2784]
    ldr q15, [sp, #2800]
    ldr q16, [sp, #3248]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d4
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v13.2d, v18.2d, #1
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    umov x22, v4.d[1]
    fmov x23, d5
    ldr q22, [sp, #2816]
    umov x29, v5.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #2832]
    orr x4, x4, x10, lsl #8
    ldr q24, [sp, #3264]
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #64]
    uzp1 v0.2d, v22.2d, v23.2d
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    bfi x4, x10, #1, #57
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v7.2d, v26.2d, #1
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    ssra v7.2d, v25.2d, #28
    orr x4, x4, x10, lsl #51
    usra v0.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    ext v28.16b, v13.16b, v7.16b, #8
    ldp x13, x15, [x0, #80]
    add v0.2d, v0.2d, v28.2d
    ubfx x4, x10, #13, #44
    ldr q14, [sp, #2848]
    ldr q15, [sp, #2864]
    ldr q16, [sp, #3280]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d6
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v8.2d, v18.2d, #1
    ssra v8.2d, v17.2d, #28
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    umov x22, v6.d[1]
    fmov x23, d0
    ldr q22, [sp, #10512]
    umov x29, v0.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10528]
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ldr q24, [sp, #12672]
    ubfx x4, x10, #20, #37
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    uzp1 v2.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #96]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    shl v9.2d, v26.2d, #1
    ubfx x4, x10, #34, #23
    ssra v9.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    usra v2.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    ext v28.16b, v8.16b, v9.16b, #8
    ldp x13, x15, [x0, #112]
    add v2.2d, v2.2d, v28.2d
    ubfx x4, x10, #41, #16
    ldr q14, [sp, #10544]
    ldr q15, [sp, #10560]
    ldr q16, [sp, #12688]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d1
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v10.2d, v18.2d, #1
    ssra v10.2d, v17.2d, #28
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    fmov x23, d2
    ldr q22, [sp, #10576]
    umov x29, v2.d[1]
    ldr q23, [sp, #10592]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    ldr q24, [sp, #12704]
    adcs x13, x13, x4
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #48, #9
    uzp1 v4.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    sub v25.2d, v24.2d, v25.2d
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    shl v27.2d, v25.2d, #36
    ubfx x4, x10, #55, #2
    shl v11.2d, v26.2d, #1
    add x10, x23, x10, asr #57
    ssra v11.2d, v25.2d, #28
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    usra v4.2d, v27.2d, #7
    orr x4, x4, x10, lsl #59
    ext v28.16b, v10.16b, v11.16b, #8
    adcs x13, x13, x4
    add v4.2d, v4.2d, v28.2d
    ubfx x4, x10, #5, #52
    ldr q14, [sp, #10608]
    ldr q15, [sp, #10624]
    ldr q16, [sp, #12720]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d3
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v12.2d, v18.2d, #1
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    fmov x23, d4
    ldr q22, [sp, #10640]
    umov x29, v4.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10656]
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    ldr q24, [sp, #12736]
    stp x13, x15, [x0, #128]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    uzp1 v6.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    shl v13.2d, v26.2d, #1
    stp x13, x15, [x0, #144]
    ssra v13.2d, v25.2d, #28
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    usra v6.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    ext v28.16b, v12.16b, v13.16b, #8
    adcs x13, x13, x4
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #33, #24
    ldr q14, [sp, #10672]
    ldr q15, [sp, #10688]
    ldr q16, [sp, #12752]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d5
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    fmov x23, d6
    ldr q22, [sp, #10704]
    umov x29, v6.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10720]
    orr x4, x4, x10, lsl #24
    ldr q24, [sp, #12768]
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #176]
    uzp1 v1.2d, v22.2d, v23.2d
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #17
    sub v25.2d, v24.2d, v25.2d
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    shl v27.2d, v25.2d, #36
    add x10, x23, x10, asr #57
    shl v8.2d, v26.2d, #1
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    ssra v8.2d, v25.2d, #28
    stp x13, x15, [x0, #176]
    usra v1.2d, v27.2d, #7
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    ext v28.16b, v7.16b, v8.16b, #8
    add x10, x29, x10, asr #57
    add v1.2d, v1.2d, v28.2d
    bfi x4, x10, #3, #57
    ldr q14, [sp, #10736]
    ldr q15, [sp, #10752]
    ldr q16, [sp, #12784]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v9.2d, v18.2d, #1
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    umov x22, v0.d[1]
    fmov x23, d1
    ldr q22, [sp, #10768]
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10784]
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    ldr q24, [sp, #12800]
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #53
    uzp1 v3.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #192]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v10.2d, v26.2d, #1
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    ssra v10.2d, v25.2d, #28
    orr x4, x4, x10, lsl #39
    adcs x15, x15, x4
    usra v3.2d, v27.2d, #7
    stp x13, x15, [x0, #208]
    ldp x13, x15, [x0, #224]
    ext v28.16b, v9.16b, v10.16b, #8
    ubfx x4, x10, #25, #32
    add v3.2d, v3.2d, v28.2d
    ldr q14, [sp, #10800]
    ldr q15, [sp, #10816]
    ldr q16, [sp, #12816]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d2
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v11.2d, v18.2d, #1
    ssra v11.2d, v17.2d, #28
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    fmov x23, d3
    ldr q22, [sp, #10832]
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10848]
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ldr q24, [sp, #12832]
    ubfx x4, x10, #32, #25
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    uzp1 v5.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #240]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    shl v12.2d, v26.2d, #1
    ubfx x4, x10, #46, #11
    ssra v12.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    usra v5.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    ext v28.16b, v11.16b, v12.16b, #8
    ldp x13, x15, [x0, #256]
    add v5.2d, v5.2d, v28.2d
    ubfx x4, x10, #53, #4
    ldr q14, [sp, #10864]
    ldr q15, [sp, #10880]
    ldr q16, [sp, #12848]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d4
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v13.2d, v18.2d, #1
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    umov x22, v4.d[1]
    fmov x23, d5
    ldr q22, [sp, #10896]
    umov x29, v5.d[1]
    ldr q23, [sp, #10912]
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    ldr q24, [sp, #12864]
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #61
    uzp1 v0.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    uzp2 v26.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x0, #256]
    shl v7.2d, v26.2d, #1
    ldp x13, x15, [x0, #272]
    ssra v7.2d, v25.2d, #28
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    usra v0.2d, v27.2d, #7
    orr x4, x4, x10, lsl #47
    ext v28.16b, v13.16b, v7.16b, #8
    adcs x13, x13, x4
    add v0.2d, v0.2d, v28.2d
    ubfx x4, x10, #17, #40
    ldr q14, [sp, #10928]
    ldr q15, [sp, #10944]
    ldr q16, [sp, #12880]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d6
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v8.2d, v18.2d, #1
    ssra v8.2d, v17.2d, #28
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    umov x22, v6.d[1]
    fmov x23, d0
    ldr q22, [sp, #10960]
    umov x29, v0.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #10976]
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    ldr q24, [sp, #12896]
    stp x13, x15, [x0, #272]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    uzp1 v2.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    shl v9.2d, v26.2d, #1
    stp x13, x15, [x0, #288]
    ssra v9.2d, v25.2d, #28
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    usra v2.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #19
    ext v28.16b, v8.16b, v9.16b, #8
    adcs x13, x13, x4
    add v2.2d, v2.2d, v28.2d
    ubfx x4, x10, #45, #12
    ldr q14, [sp, #10992]
    ldr q15, [sp, #11008]
    ldr q16, [sp, #12912]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d1
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v10.2d, v18.2d, #1
    ssra v10.2d, v17.2d, #28
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    fmov x23, d2
    ldr q22, [sp, #11024]
    umov x29, v2.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11040]
    orr x4, x4, x10, lsl #12
    ldr q24, [sp, #12928]
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #320]
    uzp1 v4.2d, v22.2d, v23.2d
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    bfi x4, x10, #5, #57
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #62
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v11.2d, v26.2d, #1
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    ssra v11.2d, v25.2d, #28
    orr x4, x4, x10, lsl #55
    usra v4.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    ext v28.16b, v10.16b, v11.16b, #8
    ldp x13, x15, [x0, #336]
    add v4.2d, v4.2d, v28.2d
    ubfx x4, x10, #9, #48
    ldr q14, [sp, #11056]
    ldr q15, [sp, #11072]
    ldr q16, [sp, #12944]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d3
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v12.2d, v18.2d, #1
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    fmov x23, d4
    ldr q22, [sp, #11088]
    umov x29, v4.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11104]
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ldr q24, [sp, #12960]
    ubfx x4, x10, #16, #41
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    uzp1 v6.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #352]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    shl v13.2d, v26.2d, #1
    ubfx x4, x10, #30, #27
    ssra v13.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    usra v6.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    ext v28.16b, v12.16b, v13.16b, #8
    ldp x13, x15, [x0, #368]
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #37, #20
    ldr q14, [sp, #11120]
    ldr q15, [sp, #11136]
    ldr q16, [sp, #12976]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d5
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    fmov x23, d6
    ldr q22, [sp, #11152]
    umov x29, v6.d[1]
    ldr q23, [sp, #11168]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    ldr q24, [sp, #12992]
    adcs x13, x13, x4
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #44, #13
    uzp1 v1.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #13
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    sub v25.2d, v24.2d, v25.2d
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    shl v27.2d, v25.2d, #36
    ubfx x4, x10, #51, #6
    shl v8.2d, v26.2d, #1
    add x10, x23, x10, asr #57
    ssra v8.2d, v25.2d, #28
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    usra v1.2d, v27.2d, #7
    orr x4, x4, x10, lsl #63
    ext v28.16b, v7.16b, v8.16b, #8
    adcs x13, x13, x4
    add v1.2d, v1.2d, v28.2d
    ubfx x4, x10, #1, #56
    ldr q14, [sp, #11184]
    ldr q15, [sp, #11200]
    ldr q16, [sp, #13008]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v9.2d, v18.2d, #1
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    umov x22, v0.d[1]
    fmov x23, d1
    ldr q22, [sp, #11216]
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11232]
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    ldr q24, [sp, #13024]
    stp x13, x15, [x0, #384]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    uzp1 v3.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    shl v10.2d, v26.2d, #1
    stp x13, x15, [x0, #400]
    ssra v10.2d, v25.2d, #28
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    usra v3.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    ext v28.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    add v3.2d, v3.2d, v28.2d
    ubfx x4, x10, #29, #28
    ldr q14, [sp, #11248]
    ldr q15, [sp, #11264]
    ldr q16, [sp, #13040]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d2
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v11.2d, v18.2d, #1
    ssra v11.2d, v17.2d, #28
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    fmov x23, d3
    ldr q22, [sp, #11280]
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11296]
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    ldr q24, [sp, #13056]
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #36, #21
    uzp1 v5.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #21
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    shl v27.2d, v25.2d, #36
    adcs x15, x15, x4
    shl v12.2d, v26.2d, #1
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ssra v12.2d, v25.2d, #28
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    usra v5.2d, v27.2d, #7
    orr x4, x4, x10, lsl #7
    adcs x13, x13, x4
    ext v28.16b, v11.16b, v12.16b, #8
    mov x4, #0
    add v5.2d, v5.2d, v28.2d
    ldr q14, [sp, #11312]
    ldr q15, [sp, #11328]
    ldr q16, [sp, #13072]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    fmov x21, d4
    shl v13.2d, v18.2d, #1
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    umov x22, v4.d[1]
    fmov x23, d5
    ldr q22, [sp, #11344]
    umov x29, v5.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11360]
    bfi x4, x10, #0, #57
    ldr q24, [sp, #13088]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    addp v25.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    uzp1 v0.2d, v22.2d, v23.2d
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    uzp2 v26.2d, v22.2d, v23.2d
    ubfx x4, x10, #7, #50
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v7.2d, v26.2d, #1
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    ssra v7.2d, v25.2d, #28
    orr x4, x4, x10, lsl #43
    usra v0.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #464]
    ext v28.16b, v13.16b, v7.16b, #8
    ldp x13, x15, [x0, #480]
    add v0.2d, v0.2d, v28.2d
    ubfx x4, x10, #21, #36
    ldr q14, [sp, #11376]
    ldr q15, [sp, #11392]
    ldr q16, [sp, #13104]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d6
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v8.2d, v18.2d, #1
    ssra v8.2d, v17.2d, #28
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    umov x22, v6.d[1]
    fmov x23, d0
    ldr q22, [sp, #11408]
    umov x29, v0.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11424]
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    ldr q24, [sp, #13120]
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #29
    uzp1 v2.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v9.2d, v26.2d, #1
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    ssra v9.2d, v25.2d, #28
    add x10, x10, x14, lsl #49
    orr x4, x4, x10, lsl #15
    usra v2.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x0, #496]
    ext v28.16b, v8.16b, v9.16b, #8
    ldp x13, x15, [x16, #0]
    add v2.2d, v2.2d, v28.2d
    ubfx x4, x10, #49, #8
    ldr q14, [sp, #11440]
    ldr q15, [sp, #11456]
    ldr q16, [sp, #13136]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d1
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v10.2d, v18.2d, #1
    ssra v10.2d, v17.2d, #28
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    fmov x23, d2
    ldr q22, [sp, #11472]
    umov x29, v2.d[1]
    ldr q23, [sp, #11488]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    ldr q24, [sp, #13152]
    adcs x13, x13, x4
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #56, #1
    uzp1 v4.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    uzp2 v26.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x16, #0]
    shl v11.2d, v26.2d, #1
    ldp x13, x15, [x16, #16]
    ssra v11.2d, v25.2d, #28
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    usra v4.2d, v27.2d, #7
    orr x4, x4, x10, lsl #51
    ext v28.16b, v10.16b, v11.16b, #8
    adcs x13, x13, x4
    add v4.2d, v4.2d, v28.2d
    ubfx x4, x10, #13, #44
    ldr q14, [sp, #11504]
    ldr q15, [sp, #11520]
    ldr q16, [sp, #13168]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d3
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v12.2d, v18.2d, #1
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    fmov x23, d4
    ldr q22, [sp, #11536]
    umov x29, v4.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11552]
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    ldr q24, [sp, #13184]
    stp x13, x15, [x16, #16]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #32]
    ubfx x4, x10, #20, #37
    uzp1 v6.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    shl v13.2d, v26.2d, #1
    stp x13, x15, [x16, #32]
    ssra v13.2d, v25.2d, #28
    ldp x13, x15, [x16, #48]
    ubfx x4, x10, #34, #23
    usra v6.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    ext v28.16b, v12.16b, v13.16b, #8
    adcs x13, x13, x4
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #41, #16
    ldr q14, [sp, #11568]
    ldr q15, [sp, #11584]
    ldr q16, [sp, #13200]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d5
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    fmov x23, d6
    ldr q22, [sp, #11600]
    umov x29, v6.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11616]
    orr x4, x4, x10, lsl #16
    ldr q24, [sp, #13216]
    adcs x15, x15, x4
    stp x13, x15, [x16, #48]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #64]
    uzp1 v1.2d, v22.2d, v23.2d
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #9
    sub v25.2d, v24.2d, v25.2d
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    shl v27.2d, v25.2d, #36
    add x10, x23, x10, asr #57
    shl v8.2d, v26.2d, #1
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    ssra v8.2d, v25.2d, #28
    orr x4, x4, x10, lsl #59
    usra v1.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #64]
    ext v28.16b, v7.16b, v8.16b, #8
    ldp x13, x15, [x16, #80]
    add v1.2d, v1.2d, v28.2d
    ubfx x4, x10, #5, #52
    ldr q14, [sp, #11632]
    ldr q15, [sp, #11648]
    ldr q16, [sp, #13232]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v9.2d, v18.2d, #1
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    umov x22, v0.d[1]
    fmov x23, d1
    ldr q22, [sp, #11664]
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11680]
    orr x4, x4, x10, lsl #52
    adcs x13, x13, x4
    ldr q24, [sp, #13248]
    ubfx x4, x10, #12, #45
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    uzp1 v3.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #80]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #96]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #38
    adcs x13, x13, x4
    shl v10.2d, v26.2d, #1
    ubfx x4, x10, #26, #31
    ssra v10.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    usra v3.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #96]
    ext v28.16b, v9.16b, v10.16b, #8
    ldp x13, x15, [x16, #112]
    add v3.2d, v3.2d, v28.2d
    ubfx x4, x10, #33, #24
    ldr q14, [sp, #11696]
    ldr q15, [sp, #11712]
    ldr q16, [sp, #13264]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d2
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v11.2d, v18.2d, #1
    ssra v11.2d, v17.2d, #28
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    fmov x23, d3
    ldr q22, [sp, #11728]
    umov x29, v3.d[1]
    ldr q23, [sp, #11744]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    ldr q24, [sp, #13280]
    adcs x13, x13, x4
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #40, #17
    uzp1 v5.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #17
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    sub v25.2d, v24.2d, v25.2d
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    shl v27.2d, v25.2d, #36
    ubfx x4, x10, #47, #10
    shl v12.2d, v26.2d, #1
    add x10, x23, x10, asr #57
    ssra v12.2d, v25.2d, #28
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    usra v5.2d, v27.2d, #7
    ubfx x4, x10, #54, #3
    ext v28.16b, v11.16b, v12.16b, #8
    add x10, x29, x10, asr #57
    add v5.2d, v5.2d, v28.2d
    bfi x4, x10, #3, #57
    ldr q14, [sp, #11760]
    ldr q15, [sp, #11776]
    ldr q16, [sp, #13296]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d4
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v13.2d, v18.2d, #1
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    umov x22, v4.d[1]
    fmov x23, d5
    ldr q22, [sp, #11792]
    umov x29, v5.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11808]
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    ldr q24, [sp, #13312]
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #4, #53
    uzp1 v0.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #53
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    shl v27.2d, v25.2d, #36
    adcs x15, x15, x4
    shl v7.2d, v26.2d, #1
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    ssra v7.2d, v25.2d, #28
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    usra v0.2d, v27.2d, #7
    orr x4, x4, x10, lsl #39
    adcs x13, x13, x4
    ext v28.16b, v13.16b, v7.16b, #8
    ubfx x4, x10, #25, #32
    add v0.2d, v0.2d, v28.2d
    ldr q14, [sp, #11824]
    ldr q15, [sp, #11840]
    ldr q16, [sp, #13328]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d6
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v8.2d, v18.2d, #1
    ssra v8.2d, v17.2d, #28
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    umov x22, v6.d[1]
    fmov x23, d0
    ldr q22, [sp, #11856]
    umov x29, v0.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11872]
    orr x4, x4, x10, lsl #32
    adcs x15, x15, x4
    ldr q24, [sp, #13344]
    stp x13, x15, [x16, #160]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    uzp1 v2.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    shl v9.2d, v26.2d, #1
    stp x13, x15, [x16, #176]
    ssra v9.2d, v25.2d, #28
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    usra v2.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    ext v28.16b, v8.16b, v9.16b, #8
    adcs x13, x13, x4
    add v2.2d, v2.2d, v28.2d
    ubfx x4, x10, #53, #4
    ldr q14, [sp, #11888]
    ldr q15, [sp, #11904]
    ldr q16, [sp, #13360]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d1
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v10.2d, v18.2d, #1
    ssra v10.2d, v17.2d, #28
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    fmov x23, d2
    ldr q22, [sp, #11920]
    umov x29, v2.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #11936]
    bfi x4, x10, #4, #57
    ldr q24, [sp, #13376]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #61
    addp v25.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    uzp1 v4.2d, v22.2d, v23.2d
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    uzp2 v26.2d, v22.2d, v23.2d
    ubfx x4, x10, #3, #54
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #54
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v11.2d, v26.2d, #1
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    ssra v11.2d, v25.2d, #28
    orr x4, x4, x10, lsl #47
    usra v4.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #208]
    ext v28.16b, v10.16b, v11.16b, #8
    ldp x13, x15, [x16, #224]
    add v4.2d, v4.2d, v28.2d
    ubfx x4, x10, #17, #40
    ldr q14, [sp, #11952]
    ldr q15, [sp, #11968]
    ldr q16, [sp, #13392]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d3
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v12.2d, v18.2d, #1
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    fmov x23, d4
    ldr q22, [sp, #11984]
    umov x29, v4.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #12000]
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    ldr q24, [sp, #13408]
    ubfx x4, x10, #24, #33
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    uzp1 v6.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #240]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    shl v13.2d, v26.2d, #1
    ubfx x4, x10, #38, #19
    ssra v13.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #19
    usra v6.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #240]
    ext v28.16b, v12.16b, v13.16b, #8
    ldp x13, x15, [x16, #256]
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #45, #12
    ldr q14, [sp, #12016]
    ldr q15, [sp, #12032]
    ldr q16, [sp, #13424]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d5
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    fmov x23, d6
    ldr q22, [sp, #12048]
    umov x29, v6.d[1]
    ldr q23, [sp, #12064]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    ldr q24, [sp, #13440]
    adcs x13, x13, x4
    addp v25.2d, v22.2d, v23.2d
    ubfx x4, x10, #52, #5
    uzp1 v1.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    bfi x4, x10, #5, #57
    uzp2 v26.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    orr x4, x4, x10, lsl #62
    adcs x15, x15, x4
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x16, #256]
    shl v8.2d, v26.2d, #1
    ldp x13, x15, [x16, #272]
    ssra v8.2d, v25.2d, #28
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    usra v1.2d, v27.2d, #7
    orr x4, x4, x10, lsl #55
    ext v28.16b, v7.16b, v8.16b, #8
    adcs x13, x13, x4
    add v1.2d, v1.2d, v28.2d
    ubfx x4, x10, #9, #48
    ldr q14, [sp, #12080]
    ldr q15, [sp, #12096]
    ldr q16, [sp, #13456]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v9.2d, v18.2d, #1
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    umov x22, v0.d[1]
    fmov x23, d1
    ldr q22, [sp, #12112]
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #12128]
    orr x4, x4, x10, lsl #48
    adcs x15, x15, x4
    ldr q24, [sp, #13472]
    stp x13, x15, [x16, #272]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    uzp1 v3.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #34
    adcs x15, x15, x4
    shl v10.2d, v26.2d, #1
    stp x13, x15, [x16, #288]
    ssra v10.2d, v25.2d, #28
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    usra v3.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    ext v28.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    add v3.2d, v3.2d, v28.2d
    ubfx x4, x10, #37, #20
    ldr q14, [sp, #12144]
    ldr q15, [sp, #12160]
    ldr q16, [sp, #13488]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d2
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v11.2d, v18.2d, #1
    ssra v11.2d, v17.2d, #28
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    fmov x23, d3
    ldr q22, [sp, #12176]
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #12192]
    orr x4, x4, x10, lsl #20
    ldr q24, [sp, #13504]
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #320]
    uzp1 v5.2d, v22.2d, v23.2d
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #13
    sub v25.2d, v24.2d, v25.2d
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    shl v27.2d, v25.2d, #36
    add x10, x23, x10, asr #57
    shl v12.2d, v26.2d, #1
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    ssra v12.2d, v25.2d, #28
    orr x4, x4, x10, lsl #63
    usra v5.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #320]
    ext v28.16b, v11.16b, v12.16b, #8
    ldp x13, x15, [x16, #336]
    add v5.2d, v5.2d, v28.2d
    ubfx x4, x10, #1, #56
    ldr q14, [sp, #12208]
    ldr q15, [sp, #12224]
    ldr q16, [sp, #13520]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d4
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v13.2d, v18.2d, #1
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    umov x22, v4.d[1]
    fmov x23, d5
    ldr q22, [sp, #6272]
    umov x29, v5.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #6288]
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    ldr q24, [sp, #6688]
    ubfx x4, x10, #8, #49
    addp v25.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    uzp1 v0.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #352]
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    shl v7.2d, v26.2d, #1
    ubfx x4, x10, #22, #35
    ssra v7.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    usra v0.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #352]
    ext v28.16b, v13.16b, v7.16b, #8
    ldp x13, x15, [x16, #368]
    add v0.2d, v0.2d, v28.2d
    ubfx x4, x10, #29, #28
    ldr q14, [sp, #6304]
    ldr q15, [sp, #6320]
    ldr q16, [sp, #6704]
    fmov x21, d6
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    umov x22, v6.d[1]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v8.2d, v18.2d, #1
    ssra v8.2d, v17.2d, #28
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    fmov x23, d0
    ldr q22, [sp, #6336]
    umov x29, v0.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #6352]
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    ldr q24, [sp, #6720]
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #21
    uzp1 v2.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    uzp2 v26.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    sub v25.2d, v24.2d, v25.2d
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    shl v9.2d, v26.2d, #1
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    ssra v9.2d, v25.2d, #28
    orr x4, x4, x10, lsl #7
    adcs x15, x15, x4
    usra v2.2d, v27.2d, #7
    stp x13, x15, [x16, #384]
    ldp x13, x15, [x16, #400]
    ext v28.16b, v8.16b, v9.16b, #8
    mov x4, #0
    add v2.2d, v2.2d, v28.2d
    ldr q14, [sp, #6368]
    ldr q15, [sp, #6384]
    ldr q16, [sp, #6736]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    fmov x21, d1
    shl v10.2d, v18.2d, #1
    ssra v10.2d, v17.2d, #28
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    fmov x23, d2
    ldr q22, [sp, #6400]
    umov x29, v2.d[1]
    ldr q23, [sp, #6416]
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q24, [sp, #6752]
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    orr x4, x4, x10, lsl #57
    uzp1 v4.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    uzp2 v26.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x16, #400]
    shl v11.2d, v26.2d, #1
    ldp x13, x15, [x16, #416]
    ssra v11.2d, v25.2d, #28
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    usra v4.2d, v27.2d, #7
    orr x4, x4, x10, lsl #43
    ext v28.16b, v10.16b, v11.16b, #8
    adcs x13, x13, x4
    add v4.2d, v4.2d, v28.2d
    ubfx x4, x10, #21, #36
    ldr q14, [sp, #6432]
    ldr q15, [sp, #6448]
    ldr q16, [sp, #6768]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d3
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v12.2d, v18.2d, #1
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    fmov x23, d4
    ldr q22, [sp, #6464]
    umov x29, v4.d[1]
    add x10, x21, x10, asr #57
    ldr q23, [sp, #6480]
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    ldr q24, [sp, #6784]
    stp x13, x15, [x16, #416]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    uzp1 v6.2d, v22.2d, v23.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    uzp2 v26.2d, v22.2d, v23.2d
    adcs x13, x13, x4
    sub v25.2d, v24.2d, v25.2d
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    shl v13.2d, v26.2d, #1
    stp x13, x15, [x16, #432]
    ssra v13.2d, v25.2d, #28
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    usra v6.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    ext v28.16b, v12.16b, v13.16b, #8
    adcs x13, x13, x4
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #49, #8
    ldr q14, [sp, #6496]
    ldr q15, [sp, #6512]
    ldr q16, [sp, #6800]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    fmov x21, d5
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    shl v7.2d, v18.2d, #1
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    fmov x23, d6
    ldr q22, [sp, #6528]
    umov x29, v6.d[1]
    add x10, x21, x10, asr #57
    ldr q24, [sp, #6816]
    orr x4, x4, x10, lsl #8
    addp v25.2d, v22.2d, v31.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    uzp1 v1.2d, v22.2d, v31.2d
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    uzp2 v26.2d, v22.2d, v31.2d
    add x10, x22, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    shl v27.2d, v25.2d, #36
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    shl v8.2d, v26.2d, #1
    ubfx x4, x10, #6, #51
    ssra v8.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    usra v1.2d, v27.2d, #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ext v28.16b, v7.16b, v8.16b, #8
    ldp x13, x15, [x16, #480]
    add v1.2d, v1.2d, v28.2d
    ubfx x4, x10, #13, #44
    fmov x21, d0
    umov x22, v0.d[1]
    fmov x23, d1
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x16, #496]
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #2
    ret
.section .rodata
.p2align 4
.Lwk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.Lwk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_fused_short9, %function
.Lwk_fused_short9:
        slothy_zone40_begin:
                                                 // Instructions:    720
                                                 // Expected cycles: 180
                                                 // Expected IPC:    4.00
                                                 //
                                                 // -------------------------------------------------------------------------------- cycle (expected) --------------------------------------------------------------------------------->
                                                 // 0                        25                       50                       75                       100                      125                      150                      175
                                                 // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|----
        ldp q2, q6, [x1, #32]                    // *...................................................................................................................................................................................
        ldp q5, q9, [x2, #32]                    // *...................................................................................................................................................................................
        ldp q0, q1, [x1, #0]                     // *...................................................................................................................................................................................
        add x5, x0, #560                         // *...................................................................................................................................................................................
        ldp w4, w29, [x3, #16]                   // .*..................................................................................................................................................................................
        ldp w10, w11, [x3, #24]                  // .*..................................................................................................................................................................................
        ext v20.16B, v2.16B, v2.16B, #8          // .*..................................................................................................................................................................................
        ldp q3, q4, [x2, #0]                     // .*..................................................................................................................................................................................
        ldr q17, [x2, #128]                      // ..*.................................................................................................................................................................................
        ldp w12, w13, [x3, #40]                  // ..*.................................................................................................................................................................................
        smull2 v31.2D, v2.4S, v5.4S              // ..*.................................................................................................................................................................................
        ldr q14, [x1, #128]                      // ..*.................................................................................................................................................................................
        smull2 v30.2D, v20.4S, v5.4S             // ...*................................................................................................................................................................................
        ldp w6, w7, [x3, #32]                    // ...*................................................................................................................................................................................
        smull x24, w4, w10                       // ...*................................................................................................................................................................................
        ldp q7, q8, [x1, #64]                    // ...*................................................................................................................................................................................
        smull2 v29.2D, v1.4S, v5.4S              // ....*...............................................................................................................................................................................
        ldp q15, q16, [x2, #96]                  // ....*...............................................................................................................................................................................
        smull v21.2D, v0.2S, v3.2S               // ....*...............................................................................................................................................................................
        ext v18.16B, v0.16B, v0.16B, #8          // ....*...............................................................................................................................................................................
        ext v19.16B, v1.16B, v1.16B, #8          // .....*..............................................................................................................................................................................
        smull v28.2D, v1.2S, v4.2S               // .....*..............................................................................................................................................................................
        ldp q10, q11, [x2, #64]                  // .....*..............................................................................................................................................................................
        smaddl x24, w29, w12, x24                // .....*..............................................................................................................................................................................
        smaddl x24, w6, w11, x24                 // ......*.............................................................................................................................................................................
        smlal v30.2D, v20.2S, v5.2S              // ......*.............................................................................................................................................................................
        ldp q12, q13, [x1, #96]                  // ......*.............................................................................................................................................................................
        smull x26, w29, w13                      // ......*.............................................................................................................................................................................
        smull2 v22.2D, v18.4S, v3.4S             // .......*............................................................................................................................................................................
        ext v26.16B, v4.16B, v4.16B, #8          // .......*............................................................................................................................................................................
        ldp w1, w2, [x3, #0]                     // .......*............................................................................................................................................................................
        ldp w8, w9, [x3, #8]                     // .......*............................................................................................................................................................................
        smlal v29.2D, v2.2S, v5.2S               // ........*...........................................................................................................................................................................
        smull x28, w7, w13                       // ........*...........................................................................................................................................................................
        smlal v28.2D, v19.2S, v5.2S              // ........*...........................................................................................................................................................................
        smaddl x26, w6, w12, x26                 // ........*...........................................................................................................................................................................
        sub v26.4S, v26.4S, v5.4S                // .........*..........................................................................................................................................................................
        smaddl x26, w7, w11, x26                 // .........*..........................................................................................................................................................................
        smlal v30.2D, v6.2S, v9.2S               // .........*..........................................................................................................................................................................
        smlal v22.2D, v18.2S, v3.2S              // .........*..........................................................................................................................................................................
        smull x27, w6, w13                       // ..........*.........................................................................................................................................................................
        smull x21, w2, w10                       // ..........*.........................................................................................................................................................................
        smull v27.2D, v18.2S, v4.2S              // ..........*.........................................................................................................................................................................
        ext v18.16B, v6.16B, v6.16B, #8          // ..........*.........................................................................................................................................................................
        smull x15, w1, w9                        // ...........*........................................................................................................................................................................
        smlal2 v28.2D, v20.4S, v4.4S             // ...........*........................................................................................................................................................................
        ext v20.16B, v4.16B, v5.16B, #8          // ...........*........................................................................................................................................................................
        smull x16, w1, w10                       // ...........*........................................................................................................................................................................
        smlal2 v31.2D, v18.4S, v9.4S             // ............*.......................................................................................................................................................................
        sub w10, w10, w13                        // ............*.......................................................................................................................................................................
        smull x14, w1, w8                        // ............*.......................................................................................................................................................................
        sub w1, w1, w29                          // ............*.......................................................................................................................................................................
        stp q21, q22, [x0, #0]                   // .............*...................................................................................................................................................................... // @slothy:writes=["raw0_0", "raw0_1"]
        smlal v31.2D, v18.2S, v9.2S              // .............*......................................................................................................................................................................
        smaddl x16, w2, w9, x16                  // .............*......................................................................................................................................................................
        add v25.2D, v22.2D, v28.2D               // .............*......................................................................................................................................................................
        smlal2 v27.2D, v19.4S, v3.4S             // ..............*.....................................................................................................................................................................
        sub v19.4S, v19.4S, v2.4S                // ..............*.....................................................................................................................................................................
        smaddl x15, w2, w8, x15                  // ..............*.....................................................................................................................................................................
        sub w2, w2, w6                           // ..............*.....................................................................................................................................................................
        smlal2 v27.2D, v1.4S, v4.4S              // ...............*....................................................................................................................................................................
        smaddl x16, w4, w8, x16                  // ...............*....................................................................................................................................................................
        sub w8, w8, w11                          // ...............*....................................................................................................................................................................
        sub v20.4S, v3.4S, v20.4S                // ...............*....................................................................................................................................................................
        smlsl2 v28.2D, v19.4S, v26.4S            // ................*...................................................................................................................................................................
        smaddl x21, w4, w9, x21                  // ................*...................................................................................................................................................................
        sub w4, w4, w7                           // ................*...................................................................................................................................................................
        add x19, x15, x24                        // ................*...................................................................................................................................................................
        smull v23.2D, v0.2S, v4.2S               // .................*..................................................................................................................................................................
        smsubl x24, w4, w10, x24                 // .................*..................................................................................................................................................................
        add x20, x16, x26                        // .................*..................................................................................................................................................................
        sub w9, w9, w12                          // .................*..................................................................................................................................................................
        smull v22.2D, v18.2S, v10.2S             // ..................*.................................................................................................................................................................
        ext v18.16B, v1.16B, v2.16B, #8          // ..................*.................................................................................................................................................................
        smaddl x21, w29, w11, x21                // ..................*.................................................................................................................................................................
        stp x14, x15, [x5, #0]                   // ..................*................................................................................................................................................................. // @slothy:writes=["raw5_0", "raw5_1"]
        add v24.2D, v21.2D, v27.2D               // ...................*................................................................................................................................................................
        smull v21.2D, v6.2S, v10.2S              // ...................*................................................................................................................................................................
        smsubl x20, w1, w10, x20                 // ...................*................................................................................................................................................................
        sub v18.4S, v0.4S, v18.4S                // ...................*................................................................................................................................................................
        smlal2 v29.2D, v2.4S, v4.4S              // ....................*...............................................................................................................................................................
        add x17, x14, x21                        // ....................*...............................................................................................................................................................
        smsubl x20, w4, w8, x20                  // ....................*...............................................................................................................................................................
        smlal2 v23.2D, v0.4S, v3.4S              // ....................*...............................................................................................................................................................
        add v28.2D, v28.2D, v31.2D               // .....................*..............................................................................................................................................................
        smaddl x27, w7, w12, x27                 // .....................*..............................................................................................................................................................
        smlsl2 v27.2D, v18.4S, v26.4S            // .....................*..............................................................................................................................................................
        ldp w12, w13, [x3, #88]                  // .....................*..............................................................................................................................................................
        smlsl2 v27.2D, v19.4S, v20.4S            // ......................*.............................................................................................................................................................
        ext v19.16B, v19.16B, v18.16B, #8        // ......................*.............................................................................................................................................................
        smsubl x19, w1, w9, x19                  // ......................*.............................................................................................................................................................
        smlal2 v21.2D, v6.4S, v9.4S              // ......................*.............................................................................................................................................................
        smsubl x17, w1, w8, x17                  // .......................*............................................................................................................................................................
        smull2 v26.2D, v19.4S, v26.4S            // .......................*............................................................................................................................................................
        ldp w6, w7, [x3, #80]                    // .......................*............................................................................................................................................................
        smsubl x19, w2, w8, x19                  // .......................*............................................................................................................................................................
        stp x16, x17, [x5, #16]                  // ........................*........................................................................................................................................................... // @slothy:writes=["raw5_2", "raw5_3"]
        smlsl v24.2D, v18.2S, v20.2S             // ........................*...........................................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ........................*...........................................................................................................................................................
        smsubl x20, w2, w9, x20                  // ........................*...........................................................................................................................................................
        smsubl x21, w2, w10, x21                 // .........................*..........................................................................................................................................................
        ldp w10, w11, [x3, #72]                  // .........................*..........................................................................................................................................................
        smlal v23.2D, v1.2S, v3.2S               // .........................*..........................................................................................................................................................
        ldp w1, w2, [x3, #48]                    // .........................*..........................................................................................................................................................
        smsubl x21, w4, w9, x21                  // ..........................*.........................................................................................................................................................
        sub v26.2D, v29.2D, v26.2D               // ..........................*.........................................................................................................................................................
        smlsl v25.2D, v18.2S, v20.2S             // ..........................*.........................................................................................................................................................
        ldp w8, w9, [x3, #56]                    // ..........................*.........................................................................................................................................................
        stp x19, x20, [x5, #32]                  // ...........................*........................................................................................................................................................ // @slothy:writes=["raw5_4", "raw5_5"]
        smull x19, w6, w13                       // ...........................*........................................................................................................................................................
        ldp w4, w29, [x3, #64]                   // ...........................*........................................................................................................................................................
        smlsl2 v25.2D, v18.4S, v20.4S            // ...........................*........................................................................................................................................................
        smull x20, w7, w13                       // ............................*.......................................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ............................*.......................................................................................................................................................
        add v26.2D, v23.2D, v26.2D               // ............................*.......................................................................................................................................................
        stp q23, q24, [x0, #32]                  // ............................*....................................................................................................................................................... // @slothy:writes=["raw0_2", "raw0_3"]
        smull x15, w2, w10                       // .............................*......................................................................................................................................................
        add v27.2D, v27.2D, v30.2D               // .............................*......................................................................................................................................................
        smull v23.2D, v7.2S, v10.2S              // .............................*......................................................................................................................................................
        smaddl x28, w1, w9, x28                  // .............................*......................................................................................................................................................
        smlsl v26.2D, v19.2S, v20.2S             // ..............................*.....................................................................................................................................................
        ext v19.16B, v7.16B, v7.16B, #8          // ..............................*.....................................................................................................................................................
        stp q27, q28, [x0, #96]                  // ..............................*..................................................................................................................................................... // @slothy:writes=["raw0_6", "raw0_7"]
        smlsl2 v26.2D, v18.4S, v20.4S            // ..............................*.....................................................................................................................................................
        smull x16, w4, w10                       // ...............................*....................................................................................................................................................
        ext v20.16B, v8.16B, v8.16B, #8          // ...............................*....................................................................................................................................................
        smull2 v24.2D, v7.4S, v11.4S             // ...............................*....................................................................................................................................................
        smull x14, w1, w10                       // ...............................*....................................................................................................................................................
        sub w10, w10, w13                        // ................................*...................................................................................................................................................
        smull x17, w29, w13                      // ................................*...................................................................................................................................................
        smlal v23.2D, v19.2S, v11.2S             // ................................*...................................................................................................................................................
        ext v18.16B, v7.16B, v8.16B, #8          // ................................*...................................................................................................................................................
        smaddl x16, w29, w12, x16                // .................................*..................................................................................................................................................
        stp q25, q26, [x0, #64]                  // .................................*.................................................................................................................................................. // @slothy:writes=["raw0_4", "raw0_5"]
        smlal2 v23.2D, v20.4S, v10.4S            // .................................*..................................................................................................................................................
        smaddl x15, w4, w9, x15                  // .................................*..................................................................................................................................................
        smull2 v25.2D, v20.4S, v11.4S            // ..................................*.................................................................................................................................................
        smaddl x28, w2, w8, x28                  // ..................................*.................................................................................................................................................
        sub v18.4S, v6.4S, v18.4S                // ..................................*.................................................................................................................................................
        smlal v24.2D, v8.2S, v11.2S              // ..................................*.................................................................................................................................................
        smaddl x27, w1, w8, x27                  // ...................................*................................................................................................................................................
        sub w1, w1, w29                          // ...................................*................................................................................................................................................
        smlal2 v22.2D, v19.4S, v9.4S             // ...................................*................................................................................................................................................
        sub v19.4S, v19.4S, v8.4S                // ...................................*................................................................................................................................................
        smaddl x16, w6, w11, x16                 // ....................................*...............................................................................................................................................
        add x24, x24, x28                        // ....................................*...............................................................................................................................................
        smlal2 v22.2D, v7.4S, v10.4S             // ....................................*...............................................................................................................................................
        add v31.2D, v31.2D, v23.2D               // ....................................*...............................................................................................................................................
        add x21, x21, x27                        // .....................................*..............................................................................................................................................
        smaddl x17, w6, w12, x17                 // .....................................*..............................................................................................................................................
        smlal v25.2D, v20.2S, v11.2S             // .....................................*..............................................................................................................................................
        ext v20.16B, v10.16B, v11.16B, #8        // .....................................*..............................................................................................................................................
        smaddl x15, w29, w11, x15                // ......................................*.............................................................................................................................................
        add x28, x28, x16                        // ......................................*.............................................................................................................................................
        smlal v21.2D, v7.2S, v9.2S               // ......................................*.............................................................................................................................................
        stp x21, x24, [x5, #48]                  // ......................................*............................................................................................................................................. // @slothy:writes=["raw5_6", "raw5_7"]
        smaddl x17, w7, w11, x17                 // .......................................*............................................................................................................................................
        sub v20.4S, v9.4S, v20.4S                // .......................................*............................................................................................................................................
        smlal2 v24.2D, v8.4S, v10.4S             // .......................................*............................................................................................................................................
        add x27, x27, x15                        // .......................................*............................................................................................................................................
        smaddl x19, w7, w12, x19                 // ........................................*...........................................................................................................................................
        smull v27.2D, v12.2S, v16.2S             // ........................................*...........................................................................................................................................
        add v30.2D, v30.2D, v22.2D               // ........................................*...........................................................................................................................................
        smaddl x14, w2, w9, x14                  // ........................................*...........................................................................................................................................
        smlsl2 v22.2D, v19.4S, v20.4S            // .........................................*..........................................................................................................................................
        sub w9, w9, w12                          // .........................................*..........................................................................................................................................
        sub w2, w2, w6                           // .........................................*..........................................................................................................................................
        add v29.2D, v29.2D, v21.2D               // .........................................*..........................................................................................................................................
        smull2 v26.2D, v8.4S, v11.4S             // ..........................................*.........................................................................................................................................
        smaddl x14, w4, w8, x14                  // ..........................................*.........................................................................................................................................
        sub w8, w8, w11                          // ..........................................*.........................................................................................................................................
        add v21.2D, v21.2D, v24.2D               // ..........................................*.........................................................................................................................................
        smlsl v30.2D, v18.2S, v20.2S             // ...........................................*........................................................................................................................................
        sub w4, w4, w7                           // ...........................................*........................................................................................................................................
        add x26, x26, x14                        // ...........................................*........................................................................................................................................
        ext v19.16B, v19.16B, v18.16B, #8        // ...........................................*........................................................................................................................................
        smlal2 v27.2D, v12.4S, v15.4S            // ............................................*.......................................................................................................................................
        add x14, x14, x17                        // ............................................*.......................................................................................................................................
        smsubl x16, w4, w10, x16                 // ............................................*.......................................................................................................................................
        smlsl2 v21.2D, v18.4S, v20.4S            // ............................................*.......................................................................................................................................
        ldp w6, w7, [x3, #128]                   // .............................................*......................................................................................................................................
        ldp w12, w13, [x3, #136]                 // .............................................*......................................................................................................................................
        smlsl v21.2D, v19.2S, v20.2S             // .............................................*......................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // .............................................*......................................................................................................................................
        smsubl x15, w4, w9, x15                  // ..............................................*.....................................................................................................................................
        smsubl x15, w2, w10, x15                 // ..............................................*.....................................................................................................................................
        smlal v27.2D, v13.2S, v15.2S             // ..............................................*.....................................................................................................................................
        stp q29, q30, [x0, #128]                 // ..............................................*..................................................................................................................................... // @slothy:writes=["raw0_8", "raw0_9"]
        sub v0.4S, v0.4S, v6.4S                  // ...............................................*....................................................................................................................................
        smull2 v30.2D, v13.4S, v17.4S            // ...............................................*....................................................................................................................................
        smsubl x27, w1, w8, x27                  // ...............................................*....................................................................................................................................
        smlsl v31.2D, v18.2S, v20.2S             // ...............................................*....................................................................................................................................
        smsubl x28, w1, w9, x28                  // ................................................*...................................................................................................................................
        smsubl x28, w2, w8, x28                  // ................................................*...................................................................................................................................
        stp x26, x27, [x5, #64]                  // ................................................*................................................................................................................................... // @slothy:writes=["raw5_8", "raw5_9"]
        smlsl2 v31.2D, v18.4S, v20.4S            // ................................................*...................................................................................................................................
        ext v20.16B, v10.16B, v10.16B, #8        // .................................................*..................................................................................................................................
        smsubl x14, w2, w9, x14                  // .................................................*..................................................................................................................................
        smull v29.2D, v13.2S, v16.2S             // .................................................*..................................................................................................................................
        add v24.2D, v24.2D, v27.2D               // .................................................*..................................................................................................................................
        smsubl x14, w4, w8, x14                  // ..................................................*.................................................................................................................................
        ldp w4, w29, [x3, #112]                  // ..................................................*.................................................................................................................................
        sub v20.4S, v20.4S, v11.4S               // ..................................................*.................................................................................................................................
        smlal v30.2D, v14.2S, v17.2S             // ..................................................*.................................................................................................................................
        smsubl x14, w1, w10, x14                 // ...................................................*................................................................................................................................
        ldp w10, w11, [x3, #120]                 // ...................................................*................................................................................................................................
        smlal2 v30.2D, v14.4S, v16.4S            // ...................................................*................................................................................................................................
        ldp w8, w9, [x3, #104]                   // ...................................................*................................................................................................................................
        smlsl2 v22.2D, v18.4S, v20.4S            // ....................................................*...............................................................................................................................
        ldp w1, w2, [x3, #96]                    // ....................................................*...............................................................................................................................
        smull x27, w29, w13                      // ....................................................*...............................................................................................................................
        smlsl2 v21.2D, v19.4S, v20.4S            // ....................................................*...............................................................................................................................
        stp x28, x14, [x5, #80]                  // .....................................................*.............................................................................................................................. // @slothy:writes=["raw5_10", "raw5_11"]
        ext v20.16B, v20.16B, v20.16B, #8        // .....................................................*..............................................................................................................................
        smull x28, w6, w13                       // .....................................................*..............................................................................................................................
        smull x26, w4, w10                       // .....................................................*..............................................................................................................................
        ext v18.16B, v12.16B, v12.16B, #8        // ......................................................*.............................................................................................................................
        smlal v25.2D, v12.2S, v15.2S             // ......................................................*.............................................................................................................................
        smaddl x27, w6, w12, x27                 // ......................................................*.............................................................................................................................
        smlsl v23.2D, v19.2S, v20.2S             // ......................................................*.............................................................................................................................
        ext v20.16B, v14.16B, v14.16B, #8        // .......................................................*............................................................................................................................
        smull v28.2D, v18.2S, v16.2S             // .......................................................*............................................................................................................................
        add v27.2D, v27.2D, v30.2D               // .......................................................*............................................................................................................................
        smaddl x19, w1, w8, x19                  // .......................................................*............................................................................................................................
        stp q31, q21, [x0, #160]                 // ........................................................*........................................................................................................................... // @slothy:writes=["raw0_10", "raw0_11"]
        ext v19.16B, v13.16B, v13.16B, #8        // ........................................................*...........................................................................................................................
        smlal2 v26.2D, v18.4S, v15.4S            // ........................................................*...........................................................................................................................
        smull x21, w1, w10                       // ........................................................*...........................................................................................................................
        smull2 v31.2D, v20.4S, v17.4S            // .........................................................*..........................................................................................................................
        smull x24, w2, w10                       // .........................................................*..........................................................................................................................
        add x15, x15, x19                        // .........................................................*..........................................................................................................................
        smlal v26.2D, v18.2S, v15.2S             // .........................................................*..........................................................................................................................
        ext v18.16B, v13.16B, v14.16B, #8        // ..........................................................*.........................................................................................................................
        smaddl x21, w2, w9, x21                  // ..........................................................*.........................................................................................................................
        sub w10, w10, w13                        // ..........................................................*.........................................................................................................................
        smlal2 v28.2D, v19.4S, v15.4S            // ..........................................................*.........................................................................................................................
        sub v5.4S, v5.4S, v11.4S                 // ...........................................................*........................................................................................................................
        sub v18.4S, v12.4S, v18.4S               // ...........................................................*........................................................................................................................
        smlal2 v28.2D, v13.4S, v16.4S            // ...........................................................*........................................................................................................................
        smaddl x21, w4, w8, x21                  // ...........................................................*........................................................................................................................
        smlal v31.2D, v20.2S, v17.2S             // ............................................................*.......................................................................................................................
        smaddl x24, w4, w9, x24                  // ............................................................*.......................................................................................................................
        add v22.2D, v22.2D, v25.2D               // ............................................................*.......................................................................................................................
        smlal v29.2D, v19.2S, v17.2S             // ............................................................*.......................................................................................................................
        add x17, x17, x21                        // .............................................................*......................................................................................................................
        sub v19.4S, v19.4S, v14.4S               // .............................................................*......................................................................................................................
        smaddl x24, w29, w11, x24                // .............................................................*......................................................................................................................
        smaddl x20, w1, w9, x20                  // .............................................................*......................................................................................................................
        smlal2 v29.2D, v20.4S, v16.4S            // ..............................................................*.....................................................................................................................
        sub w1, w1, w29                          // ..............................................................*.....................................................................................................................
        ext v20.16B, v16.16B, v17.16B, #8        // ..............................................................*.....................................................................................................................
        add v25.2D, v25.2D, v28.2D               // ..............................................................*.....................................................................................................................
        sub w9, w9, w12                          // ...............................................................*....................................................................................................................
        smaddl x27, w7, w11, x27                 // ...............................................................*....................................................................................................................
        add x19, x19, x24                        // ...............................................................*....................................................................................................................
        add v28.2D, v28.2D, v31.2D               // ...............................................................*....................................................................................................................
        smaddl x20, w2, w8, x20                  // ................................................................*...................................................................................................................
        sub v20.4S, v15.4S, v20.4S               // ................................................................*...................................................................................................................
        sub w2, w2, w6                           // ................................................................*...................................................................................................................
        sub w8, w8, w11                          // ................................................................*...................................................................................................................
        add v23.2D, v23.2D, v26.2D               // .................................................................*..................................................................................................................
        add x21, x21, x27                        // .................................................................*..................................................................................................................
        smaddl x28, w7, w12, x28                 // .................................................................*..................................................................................................................
        smsubl x19, w1, w8, x19                  // .................................................................*..................................................................................................................
        add v26.2D, v26.2D, v29.2D               // ..................................................................*.................................................................................................................
        smlsl2 v28.2D, v19.4S, v20.4S            // ..................................................................*.................................................................................................................
        add x16, x16, x20                        // ..................................................................*.................................................................................................................
        stp x27, x28, [x5, #256]                 // ..................................................................*................................................................................................................. // @slothy:writes=["raw5_32", "raw5_33"]
        smlsl v25.2D, v18.2S, v20.2S             // ...................................................................*................................................................................................................
        smull x14, w7, w13                       // ...................................................................*................................................................................................................
        add x24, x24, x28                        // ...................................................................*................................................................................................................
        stp x17, x19, [x5, #112]                 // ...................................................................*................................................................................................................ // @slothy:writes=["raw5_14", "raw5_15"]
        add x17, x17, x27                        // ....................................................................*...............................................................................................................
        add x19, x19, x28                        // ....................................................................*...............................................................................................................
        ldp w27, w28, [x3, #80]                  // ....................................................................*...............................................................................................................
        stp q30, q31, [x0, #512]                 // ....................................................................*............................................................................................................... // @slothy:writes=["raw0_32", "raw0_33"]
        smsubl x21, w2, w9, x21                  // .....................................................................*..............................................................................................................
        ext v19.16B, v19.16B, v18.16B, #8        // .....................................................................*..............................................................................................................
        smull2 v21.2D, v14.4S, v17.4S            // .....................................................................*..............................................................................................................
        smaddl x26, w29, w12, x26                // .....................................................................*..............................................................................................................
        smlsl2 v27.2D, v18.4S, v20.4S            // ......................................................................*.............................................................................................................
        sub w4, w4, w7                           // ......................................................................*.............................................................................................................
        sub v1.4S, v1.4S, v7.4S                  // ......................................................................*.............................................................................................................
        smlsl v27.2D, v19.2S, v20.2S             // ......................................................................*.............................................................................................................
        smsubl x21, w4, w8, x21                  // .......................................................................*............................................................................................................
        smaddl x26, w6, w11, x26                 // .......................................................................*............................................................................................................
        sub w6, w27, w6                          // .......................................................................*............................................................................................................
        sub w7, w28, w7                          // .......................................................................*............................................................................................................
        ldp w27, w28, [x3, #88]                  // ........................................................................*...........................................................................................................
        smsubl x24, w4, w9, x24                  // ........................................................................*...........................................................................................................
        stp x15, x16, [x5, #96]                  // ........................................................................*........................................................................................................... // @slothy:writes=["raw5_12", "raw5_13"]
        stp q24, q25, [x0, #224]                 // ........................................................................*........................................................................................................... // @slothy:writes=["raw0_14", "raw0_15"]
        ext v20.16B, v20.16B, v20.16B, #8        // .........................................................................*..........................................................................................................
        add v24.2D, v24.2D, v30.2D               // .........................................................................*..........................................................................................................
        add x20, x20, x26                        // .........................................................................*..........................................................................................................
        add x26, x26, x14                        // .........................................................................*..........................................................................................................
        smsubl x24, w2, w10, x24                 // ..........................................................................*.........................................................................................................
        add v25.2D, v25.2D, v31.2D               // ..........................................................................*.........................................................................................................
        smsubl x26, w4, w10, x26                 // ..........................................................................*.........................................................................................................
        smlsl v26.2D, v18.2S, v20.2S             // ..........................................................................*.........................................................................................................
        ldp q30, q31, [x0, #128]                 // ...........................................................................*........................................................................................................ // @slothy:reads=["raw0_8", "raw0_9"]
        sub w12, w27, w12                        // ...........................................................................*........................................................................................................
        sub w13, w28, w13                        // ...........................................................................*........................................................................................................
        ldp w27, w28, [x3, #64]                  // ...........................................................................*........................................................................................................
        ldp w4, w29, [x3, #112]                  // ............................................................................*.......................................................................................................
        smsubl x20, w1, w9, x20                  // ............................................................................*.......................................................................................................
        add x16, x16, x26                        // ............................................................................*.......................................................................................................
        smlsl2 v26.2D, v18.4S, v20.4S            // ............................................................................*.......................................................................................................
        ext v20.16B, v16.16B, v16.16B, #8        // .............................................................................*......................................................................................................
        smsubl x21, w1, w10, x21                 // .............................................................................*......................................................................................................
        ldr x1, [x5, #88]                        // .............................................................................*...................................................................................................... // @slothy:reads=["raw5_11"]
        sub v16.4S, v10.4S, v16.4S               // .............................................................................*......................................................................................................
        add v29.2D, v29.2D, v21.2D               // ..............................................................................*.....................................................................................................
        smsubl x20, w2, w8, x20                  // ..............................................................................*.....................................................................................................
        ldp w10, w11, [x3, #120]                 // ..............................................................................*.....................................................................................................
        add x15, x15, x24                        // ..............................................................................*.....................................................................................................
        sub v20.4S, v20.4S, v17.4S               // ...............................................................................*....................................................................................................
        str x21, [x5, #232]                      // ...............................................................................*.................................................................................................... // @slothy:writes=["raw5_29"]
        sub w4, w27, w4                          // ...............................................................................*....................................................................................................
        sub w29, w28, w29                        // ...............................................................................*....................................................................................................
        ldp w27, w28, [x3, #72]                  // ................................................................................*...................................................................................................
        stp x20, x21, [x5, #128]                 // ................................................................................*................................................................................................... // @slothy:writes=["raw5_16", "raw5_17"]
        sub v12.4S, v6.4S, v12.4S                // ................................................................................*...................................................................................................
        smlsl2 v28.2D, v18.4S, v20.4S            // ................................................................................*...................................................................................................
        add x21, x21, x1                         // .................................................................................*..................................................................................................
        stp x24, x26, [x5, #240]                 // .................................................................................*.................................................................................................. // @slothy:writes=["raw5_30", "raw5_31"]
        ldp x24, x26, [x5, #48]                  // .................................................................................*.................................................................................................. // @slothy:reads=["raw5_6", "raw5_7"]
        ldr q18, [x0, #176]                      // .................................................................................*.................................................................................................. // @slothy:reads=["raw0_11"]
        smlsl2 v27.2D, v19.4S, v20.4S            // ..................................................................................*.................................................................................................
        ldp w1, w2, [x3, #96]                    // ..................................................................................*.................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ..................................................................................*.................................................................................................
        str x14, [x5, #272]                      // ..................................................................................*................................................................................................. // @slothy:writes=["raw5_34"]
        add v30.2D, v30.2D, v24.2D               // ...................................................................................*................................................................................................
        add x20, x20, x14                        // ...................................................................................*................................................................................................
        sub v15.4S, v9.4S, v15.4S                // ...................................................................................*................................................................................................
        sub w10, w27, w10                        // ...................................................................................*................................................................................................
        sub w11, w28, w11                        // ....................................................................................*...............................................................................................
        ldp w27, w28, [x3, #48]                  // ....................................................................................*...............................................................................................
        ldr x14, [x5, #80]                       // ....................................................................................*............................................................................................... // @slothy:reads=["raw5_10"]
        add x26, x26, x16                        // ....................................................................................*...............................................................................................
        smsubl x16, w4, w13, x16                 // .....................................................................................*..............................................................................................
        sub v13.4S, v7.4S, v13.4S                // .....................................................................................*..............................................................................................
        smsubl x16, w29, w12, x16                // .....................................................................................*..............................................................................................
        stp q22, q23, [x0, #192]                 // .....................................................................................*.............................................................................................. // @slothy:writes=["raw0_12", "raw0_13"]
        sub v17.4S, v11.4S, v17.4S               // ......................................................................................*.............................................................................................
        smlsl v29.2D, v19.2S, v20.2S             // ......................................................................................*.............................................................................................
        sub v14.4S, v8.4S, v14.4S                // ......................................................................................*.............................................................................................
        stp q26, q27, [x0, #256]                 // ......................................................................................*............................................................................................. // @slothy:writes=["raw0_16", "raw0_17"]
        smsubl x16, w6, w11, x16                 // .......................................................................................*............................................................................................
        smlsl2 v24.2D, v13.4S, v17.4S            // .......................................................................................*............................................................................................
        add x24, x24, x15                        // .......................................................................................*............................................................................................
        add v22.2D, v22.2D, v28.2D               // .......................................................................................*............................................................................................
        smsubl x16, w7, w10, x16                 // ........................................................................................*...........................................................................................
        add x14, x14, x20                        // ........................................................................................*...........................................................................................
        smsubl x20, w7, w13, x20                 // ........................................................................................*...........................................................................................
        smlsl v24.2D, v14.2S, v17.2S             // ........................................................................................*...........................................................................................
        sub w2, w28, w2                          // .........................................................................................*..........................................................................................
        smsubl x15, w2, w13, x15                 // .........................................................................................*..........................................................................................
        sub w1, w27, w1                          // .........................................................................................*..........................................................................................
        str q27, [x0, #464]                      // .........................................................................................*.......................................................................................... // @slothy:writes=["raw0_29"]
        add v27.2D, v27.2D, v18.2D               // ..........................................................................................*.........................................................................................
        ldp w8, w9, [x3, #104]                   // ..........................................................................................*.........................................................................................
        smlsl2 v24.2D, v14.4S, v16.4S            // ..........................................................................................*.........................................................................................
        ext v18.16B, v12.16B, v12.16B, #8        // ..........................................................................................*.........................................................................................
        smsubl x21, w1, w13, x21                 // ...........................................................................................*........................................................................................
        smlsl v30.2D, v12.2S, v16.2S             // ...........................................................................................*........................................................................................
        ldp w27, w28, [x3, #56]                  // ...........................................................................................*........................................................................................
        add v23.2D, v23.2D, v29.2D               // ...........................................................................................*........................................................................................
        smsubl x14, w1, w12, x14                 // ............................................................................................*.......................................................................................
        stp q28, q29, [x0, #480]                 // ............................................................................................*....................................................................................... // @slothy:writes=["raw0_30", "raw0_31"]
        smlsl2 v30.2D, v12.4S, v15.4S            // ............................................................................................*.......................................................................................
        ldp q28, q29, [x0, #96]                  // ............................................................................................*....................................................................................... // @slothy:reads=["raw0_6", "raw0_7"]
        smlsl2 v27.2D, v18.4S, v17.4S            // .............................................................................................*......................................................................................
        smsubl x14, w2, w11, x14                 // .............................................................................................*......................................................................................
        add v31.2D, v31.2D, v25.2D               // .............................................................................................*......................................................................................
        ext v19.16B, v13.16B, v13.16B, #8        // .............................................................................................*......................................................................................
        str q21, [x0, #544]                      // ..............................................................................................*..................................................................................... // @slothy:writes=["raw0_34"]
        smlsl v27.2D, v18.2S, v17.2S             // ..............................................................................................*.....................................................................................
        smsubl x21, w2, w12, x21                 // ..............................................................................................*.....................................................................................
        sub w8, w27, w8                          // ..............................................................................................*.....................................................................................
        sub w9, w28, w9                          // ...............................................................................................*....................................................................................
        ldp x27, x28, [x5, #64]                  // ...............................................................................................*.................................................................................... // @slothy:reads=["raw5_8", "raw5_9"]
        smsubl x15, w4, w12, x15                 // ...............................................................................................*....................................................................................
        smlsl2 v31.2D, v18.4S, v16.4S            // ...............................................................................................*....................................................................................
        smsubl x24, w1, w8, x24                  // ................................................................................................*...................................................................................
        sub v4.4S, v4.4S, v10.4S                 // ................................................................................................*...................................................................................
        smlsl v31.2D, v18.2S, v16.2S             // ................................................................................................*...................................................................................
        add v29.2D, v29.2D, v23.2D               // ................................................................................................*...................................................................................
        smsubl x26, w1, w9, x26                  // .................................................................................................*..................................................................................
        smlsl2 v23.2D, v19.4S, v17.4S            // .................................................................................................*..................................................................................
        add v28.2D, v28.2D, v22.2D               // .................................................................................................*..................................................................................
        smsubl x26, w2, w8, x26                  // .................................................................................................*..................................................................................
        add x28, x28, x19                        // ..................................................................................................*.................................................................................
        ext v20.16B, v14.16B, v14.16B, #8        // ..................................................................................................*.................................................................................
        smsubl x19, w6, w13, x19                 // ..................................................................................................*.................................................................................
        smlsl2 v31.2D, v19.4S, v15.4S            // ..................................................................................................*.................................................................................
        add x27, x27, x17                        // ...................................................................................................*................................................................................
        smlsl2 v29.2D, v18.4S, v15.4S            // ...................................................................................................*................................................................................
        smsubl x19, w7, w12, x19                 // ...................................................................................................*................................................................................
        add v26.2D, v26.2D, v21.2D               // ...................................................................................................*................................................................................
        ldr q21, [x0, #160]                      // ....................................................................................................*............................................................................... // @slothy:reads=["raw0_10"]
        smsubl x17, w29, w13, x17                // ....................................................................................................*...............................................................................
        smlsl v29.2D, v18.2S, v15.2S             // ....................................................................................................*...............................................................................
        sub v2.4S, v2.4S, v8.4S                  // ....................................................................................................*...............................................................................
        smlsl v23.2D, v19.2S, v17.2S             // .....................................................................................................*..............................................................................
        stp x19, x20, [x5, #216]                 // .....................................................................................................*.............................................................................. // @slothy:writes=["raw5_27", "raw5_28"]
        smsubl x27, w1, w10, x27                 // .....................................................................................................*..............................................................................
        ldp w19, w20, [x3, #136]                 // .....................................................................................................*..............................................................................
        smlsl2 v23.2D, v20.4S, v16.4S            // ......................................................................................................*.............................................................................
        add v6.4S, v0.4S, v12.4S                 // ......................................................................................................*.............................................................................
        smsubl x17, w6, w12, x17                 // ......................................................................................................*.............................................................................
        ldp w12, w13, [x3, #40]                  // ......................................................................................................*.............................................................................
        smsubl x28, w1, w11, x28                 // .......................................................................................................*............................................................................
        add v11.4S, v5.4S, v17.4S                // .......................................................................................................*............................................................................
        smlsl v23.2D, v20.2S, v16.2S             // .......................................................................................................*............................................................................
        sub v3.4S, v3.4S, v9.4S                  // .......................................................................................................*............................................................................
        smsubl x28, w2, w10, x28                 // ........................................................................................................*...........................................................................
        smlsl2 v27.2D, v19.4S, v16.4S            // ........................................................................................................*...........................................................................
        sub w13, w13, w20                        // ........................................................................................................*...........................................................................
        smlsl2 v25.2D, v20.4S, v17.4S            // ........................................................................................................*...........................................................................
        smsubl x27, w2, w9, x27                  // .........................................................................................................*..........................................................................
        ldp w1, w2, [x3, #0]                     // .........................................................................................................*..........................................................................
        add v7.4S, v1.4S, v13.4S                 // .........................................................................................................*..........................................................................
        sub w12, w12, w19                        // .........................................................................................................*..........................................................................
        ldp w19, w20, [x3, #96]                  // ..........................................................................................................*.........................................................................
        smlsl2 v22.2D, v12.4S, v17.4S            // ..........................................................................................................*.........................................................................
        smsubl x21, w4, w11, x21                 // ..........................................................................................................*.........................................................................
        add v8.4S, v2.4S, v14.4S                 // ..........................................................................................................*.........................................................................
        smlsl v27.2D, v19.2S, v16.2S             // ...........................................................................................................*........................................................................
        stp q23, q24, [x0, #400]                 // ...........................................................................................................*........................................................................ // @slothy:writes=["raw0_25", "raw0_26"]
        smsubl x21, w29, w10, x21                // ...........................................................................................................*........................................................................
        add v9.4S, v3.4S, v15.4S                 // ...........................................................................................................*........................................................................
        ldp q23, q24, [x0, #224]                 // ............................................................................................................*....................................................................... // @slothy:reads=["raw0_14", "raw0_15"]
        smlsl v31.2D, v19.2S, v15.2S             // ............................................................................................................*.......................................................................
        smsubl x15, w29, w11, x15                // ............................................................................................................*.......................................................................
        add v21.2D, v21.2D, v26.2D               // ............................................................................................................*.......................................................................
        smlsl2 v26.2D, v14.4S, v17.4S            // .............................................................................................................*......................................................................
        smsubl x15, w6, w10, x15                 // .............................................................................................................*......................................................................
        sub w1, w1, w19                          // .............................................................................................................*......................................................................
        sub w2, w2, w20                          // .............................................................................................................*......................................................................
        smlsl2 v27.2D, v20.4S, v15.4S            // ..............................................................................................................*.....................................................................
        ldp w19, w20, [x3, #120]                 // ..............................................................................................................*.....................................................................
        smsubl x17, w7, w11, x17                 // ..............................................................................................................*.....................................................................
        add v10.4S, v4.4S, v16.4S                // ..............................................................................................................*.....................................................................
        smlsl v27.2D, v20.2S, v15.2S             // ...............................................................................................................*....................................................................
        smsubl x14, w4, w10, x14                 // ...............................................................................................................*....................................................................
        ldp w10, w11, [x3, #24]                  // ...............................................................................................................*....................................................................
        smlsl v22.2D, v13.2S, v17.2S             // ...............................................................................................................*....................................................................
        ext v18.16B, v6.16B, v6.16B, #8          // ................................................................................................................*...................................................................
        smsubl x21, w6, w9, x21                  // ................................................................................................................*...................................................................
        smlsl2 v22.2D, v13.4S, v16.4S            // ................................................................................................................*...................................................................
        smsubl x14, w29, w9, x14                 // ................................................................................................................*...................................................................
        smlsl v22.2D, v14.2S, v16.2S             // .................................................................................................................*..................................................................
        ext v19.16B, v7.16B, v7.16B, #8          // .................................................................................................................*..................................................................
        smlsl2 v22.2D, v14.4S, v15.4S            // .................................................................................................................*..................................................................
        smsubl x28, w4, w9, x28                  // .................................................................................................................*..................................................................
        stp x16, x17, [x5, #200]                 // ..................................................................................................................*................................................................. // @slothy:writes=["raw5_25", "raw5_26"]
        smlsl v25.2D, v20.2S, v17.2S             // ..................................................................................................................*.................................................................
        sub w10, w10, w19                        // ..................................................................................................................*.................................................................
        smsubl x15, w7, w9, x15                  // ..................................................................................................................*.................................................................
        ldp x16, x17, [x5, #112]                 // ...................................................................................................................*................................................................ // @slothy:reads=["raw5_14", "raw5_15"]
        smlsl v21.2D, v12.2S, v17.2S             // ...................................................................................................................*................................................................
        ext v20.16B, v8.16B, v8.16B, #8          // ...................................................................................................................*................................................................
        sub w11, w11, w20                        // ...................................................................................................................*................................................................
        smsubl x27, w4, w8, x27                  // ....................................................................................................................*...............................................................
        ldp w19, w20, [x3, #112]                 // ....................................................................................................................*...............................................................
        smlsl v30.2D, v13.2S, v15.2S             // ....................................................................................................................*...............................................................
        smsubl x28, w29, w8, x28                 // ....................................................................................................................*...............................................................
        stp q27, q22, [x0, #368]                 // .....................................................................................................................*.............................................................. // @slothy:writes=["raw0_23", "raw0_24"]
        ldp w4, w29, [x3, #16]                   // .....................................................................................................................*..............................................................
        smlsl2 v24.2D, v18.4S, v10.4S            // .....................................................................................................................*..............................................................
        smsubl x14, w6, w8, x14                  // .....................................................................................................................*..............................................................
        smlsl v24.2D, v18.2S, v10.2S             // ......................................................................................................................*.............................................................
        ldp q27, q22, [x0, #192]                 // ......................................................................................................................*............................................................. // @slothy:reads=["raw0_12", "raw0_13"]
        stp q25, q26, [x0, #432]                 // ......................................................................................................................*............................................................. // @slothy:writes=["raw0_27", "raw0_28"]
        smsubl x21, w7, w8, x21                  // ......................................................................................................................*.............................................................
        ldp w8, w9, [x3, #8]                     // .......................................................................................................................*............................................................
        smlsl2 v31.2D, v20.4S, v11.4S            // .......................................................................................................................*............................................................
        ldp w6, w7, [x3, #32]                    // .......................................................................................................................*............................................................
        smsubl x17, w1, w11, x17                 // .......................................................................................................................*............................................................
        smlsl v28.2D, v12.2S, v15.2S             // ........................................................................................................................*...........................................................
        ldp q25, q26, [x0, #256]                 // ........................................................................................................................*........................................................... // @slothy:reads=["raw0_16", "raw0_17"]
        stp x21, x15, [x5, #184]                 // ........................................................................................................................*........................................................... // @slothy:writes=["raw5_23", "raw5_24"]
        smsubl x16, w1, w10, x16                 // ........................................................................................................................*...........................................................
        smlsl v23.2D, v6.2S, v10.2S              // .........................................................................................................................*..........................................................
        ldp x21, x15, [x5, #96]                  // .........................................................................................................................*.......................................................... // @slothy:reads=["raw5_12", "raw5_13"]
        smsubl x17, w2, w10, x17                 // .........................................................................................................................*..........................................................
        sub w29, w29, w20                        // .........................................................................................................................*..........................................................
        smlsl2 v21.2D, v12.4S, v16.4S            // ..........................................................................................................................*.........................................................
        sub w4, w4, w19                          // ..........................................................................................................................*.........................................................
        smsubl x24, w2, w13, x24                 // ..........................................................................................................................*.........................................................
        ldp w19, w20, [x3, #128]                 // ..........................................................................................................................*.........................................................
        smlsl2 v30.2D, v7.4S, v11.4S             // ...........................................................................................................................*........................................................
        smsubl x27, w29, w13, x27                // ...........................................................................................................................*........................................................
        sub w7, w7, w20                          // ...........................................................................................................................*........................................................
        smlsl2 v29.2D, v19.4S, v11.4S            // ...........................................................................................................................*........................................................
        smsubl x26, w4, w13, x26                 // ............................................................................................................................*.......................................................
        sub w6, w6, w19                          // ............................................................................................................................*.......................................................
        smlsl2 v28.2D, v6.4S, v11.4S             // ............................................................................................................................*.......................................................
        smsubl x24, w4, w12, x24                 // ............................................................................................................................*.......................................................
        smsubl x26, w29, w12, x26                // .............................................................................................................................*......................................................
        ldp w19, w20, [x3, #104]                 // .............................................................................................................................*......................................................
        smlsl v29.2D, v19.2S, v11.2S             // .............................................................................................................................*......................................................
        smsubl x28, w6, w13, x28                 // .............................................................................................................................*......................................................
        smlsl v28.2D, v7.2S, v11.2S              // ..............................................................................................................................*.....................................................
        smsubl x26, w6, w11, x26                 // ..............................................................................................................................*.....................................................
        smlsl2 v29.2D, v20.4S, v10.4S            // ..............................................................................................................................*.....................................................
        smsubl x24, w29, w11, x24                // ..............................................................................................................................*.....................................................
        smlsl v30.2D, v8.2S, v11.2S              // ...............................................................................................................................*....................................................
        smsubl x24, w6, w10, x24                 // ...............................................................................................................................*....................................................
        sub w8, w8, w19                          // ...............................................................................................................................*....................................................
        smlsl2 v30.2D, v8.4S, v10.4S             // ...............................................................................................................................*....................................................
        sub w9, w9, w20                          // ................................................................................................................................*...................................................
        ldp x19, x20, [x5, #128]                 // ................................................................................................................................*................................................... // @slothy:reads=["raw5_16", "raw5_17"]
        smlsl v31.2D, v20.2S, v11.2S             // ................................................................................................................................*...................................................
        smsubl x14, w7, w13, x14                 // ................................................................................................................................*...................................................
        smsubl x28, w7, w12, x28                 // .................................................................................................................................*..................................................
        smlsl v21.2D, v13.2S, v16.2S             // .................................................................................................................................*..................................................
        smlsl2 v26.2D, v18.4S, v11.4S            // .................................................................................................................................*..................................................
        stp q30, q31, [x0, #320]                 // .................................................................................................................................*.................................................. // @slothy:writes=["raw0_20", "raw0_21"]
        str x14, [x5, #176]                      // ..................................................................................................................................*................................................. // @slothy:writes=["raw5_22"]
        smsubl x19, w1, w12, x19                 // ..................................................................................................................................*.................................................
        smsubl x19, w2, w11, x19                 // ..................................................................................................................................*.................................................
        smlsl v26.2D, v18.2S, v11.2S             // ..................................................................................................................................*.................................................
        smsubl x27, w6, w12, x27                 // ...................................................................................................................................*................................................
        smlsl2 v26.2D, v19.4S, v10.4S            // ...................................................................................................................................*................................................
        smlsl v26.2D, v19.2S, v10.2S             // ...................................................................................................................................*................................................
        smsubl x27, w7, w11, x27                 // ...................................................................................................................................*................................................
        smlsl v25.2D, v6.2S, v11.2S              // ....................................................................................................................................*...............................................
        smsubl x19, w4, w10, x19                 // ....................................................................................................................................*...............................................
        stp x27, x28, [x5, #160]                 // ....................................................................................................................................*............................................... // @slothy:writes=["raw5_20", "raw5_21"]
        ldp x28, x14, [x5, #32]                  // ....................................................................................................................................*............................................... // @slothy:reads=["raw5_4", "raw5_5"]
        smlsl2 v25.2D, v6.4S, v10.4S             // .....................................................................................................................................*..............................................
        smsubl x19, w29, w9, x19                 // .....................................................................................................................................*..............................................
        smsubl x19, w6, w8, x19                  // .....................................................................................................................................*..............................................
        smlsl v25.2D, v7.2S, v10.2S              // .....................................................................................................................................*..............................................
        smsubl x24, w7, w9, x24                  // ......................................................................................................................................*.............................................
        smlsl2 v28.2D, v7.4S, v10.4S             // ......................................................................................................................................*.............................................
        smsubl x26, w7, w10, x26                 // ......................................................................................................................................*.............................................
        smlsl v28.2D, v8.2S, v10.2S              // ......................................................................................................................................*.............................................
        smlsl2 v21.2D, v13.4S, v15.4S            // .......................................................................................................................................*............................................
        smsubl x20, w1, w13, x20                 // .......................................................................................................................................*............................................
        smsubl x20, w2, w12, x20                 // .......................................................................................................................................*............................................
        stp x24, x26, [x5, #144]                 // .......................................................................................................................................*............................................ // @slothy:writes=["raw5_18", "raw5_19"]
        smlsl v21.2D, v14.2S, v15.2S             // ........................................................................................................................................*...........................................
        ldp x26, x27, [x5, #16]                  // ........................................................................................................................................*........................................... // @slothy:reads=["raw5_2", "raw5_3"]
        smsubl x20, w4, w11, x20                 // ........................................................................................................................................*...........................................
        smlsl2 v21.2D, v8.4S, v11.4S             // ........................................................................................................................................*...........................................
        ldp w12, w13, [x3, #72]                  // .........................................................................................................................................*..........................................
        smsubl x20, w29, w10, x20                // .........................................................................................................................................*..........................................
        ldp w10, w11, [x3, #24]                  // .........................................................................................................................................*..........................................
        smlsl v29.2D, v20.2S, v10.2S             // .........................................................................................................................................*..........................................
        ldp q10, q11, [x0, #160]                 // ..........................................................................................................................................*......................................... // @slothy:reads=["raw0_10", "raw0_11"]
        smsubl x20, w6, w9, x20                  // ..........................................................................................................................................*.........................................
        smlsl2 v26.2D, v20.4S, v9.4S             // ..........................................................................................................................................*.........................................
        smsubl x20, w7, w8, x20                  // ..........................................................................................................................................*.........................................
        ldp x6, x7, [x5, #80]                    // ...........................................................................................................................................*........................................ // @slothy:reads=["raw5_10", "raw5_11"]
        smlsl v26.2D, v20.2S, v9.2S              // ...........................................................................................................................................*........................................
        ext v20.16B, v2.16B, v2.16B, #8          // ...........................................................................................................................................*........................................
        smsubl x21, w1, w8, x21                  // ...........................................................................................................................................*........................................
        str q21, [x0, #352]                      // ............................................................................................................................................*....................................... // @slothy:writes=["raw0_22"]
        smsubl x15, w1, w9, x15                  // ............................................................................................................................................*.......................................
        ldp q31, q21, [x0, #64]                  // ............................................................................................................................................*....................................... // @slothy:reads=["raw0_4", "raw0_5"]
        smlsl2 v28.2D, v8.4S, v9.4S              // ............................................................................................................................................*.......................................
        sub w10, w10, w12                        // .............................................................................................................................................*......................................
        smsubl x16, w2, w9, x16                  // .............................................................................................................................................*......................................
        sub w11, w11, w13                        // .............................................................................................................................................*......................................
        ldp w12, w13, [x3, #80]                  // .............................................................................................................................................*......................................
        add x28, x28, x6                         // ..............................................................................................................................................*.....................................
        add x14, x14, x7                         // ..............................................................................................................................................*.....................................
        ldp w6, w7, [x3, #32]                    // ..............................................................................................................................................*.....................................
        smsubl x15, w2, w8, x15                  // ..............................................................................................................................................*.....................................
        add x20, x20, x14                        // ...............................................................................................................................................*....................................
        smlsl2 v25.2D, v7.4S, v9.4S              // ...............................................................................................................................................*....................................
        smsubl x16, w4, w8, x16                  // ...............................................................................................................................................*....................................
        ldp x1, x2, [x5, #48]                    // ...............................................................................................................................................*.................................... // @slothy:reads=["raw5_6", "raw5_7"]
        str x20, [x5, #136]                      // ................................................................................................................................................*................................... // @slothy:writes=["raw5_17"]
        add v21.2D, v21.2D, v11.2D               // ................................................................................................................................................*...................................
        smsubl x17, w4, w9, x17                  // ................................................................................................................................................*...................................
        ldp x20, x24, [x5, #0]                   // ................................................................................................................................................*................................... // @slothy:reads=["raw5_0", "raw5_1"]
        smlsl2 v24.2D, v19.4S, v9.4S             // .................................................................................................................................................*..................................
        stp q28, q29, [x0, #288]                 // .................................................................................................................................................*.................................. // @slothy:writes=["raw0_18", "raw0_19"]
        smsubl x17, w29, w8, x17                 // .................................................................................................................................................*..................................
        ldp w8, w9, [x3, #8]                     // .................................................................................................................................................*..................................
        add v26.2D, v26.2D, v21.2D               // ..................................................................................................................................................*.................................
        smlsl2 v23.2D, v6.4S, v9.4S              // ..................................................................................................................................................*.................................
        sub w7, w7, w13                          // ..................................................................................................................................................*.................................
        sub w6, w6, w12                          // ..................................................................................................................................................*.................................
        ldp w12, w13, [x3, #56]                  // ...................................................................................................................................................*................................
        add x19, x19, x28                        // ...................................................................................................................................................*................................
        ldp x4, x29, [x5, #64]                   // ...................................................................................................................................................*................................ // @slothy:reads=["raw5_8", "raw5_9"]
        smlsl v27.2D, v6.2S, v9.2S               // ...................................................................................................................................................*................................
        str q26, [x0, #272]                      // ....................................................................................................................................................*............................... // @slothy:writes=["raw0_17"]
        add v31.2D, v31.2D, v10.2D               // ....................................................................................................................................................*...............................
        ldp q26, q28, [x0, #0]                   // ....................................................................................................................................................*............................... // @slothy:reads=["raw0_0", "raw0_1"]
        add x20, x20, x1                         // ....................................................................................................................................................*...............................
        add x24, x24, x2                         // .....................................................................................................................................................*..............................
        smlsl v23.2D, v7.2S, v9.2S               // .....................................................................................................................................................*..............................
        ldp q6, q7, [x0, #96]                    // .....................................................................................................................................................*.............................. // @slothy:reads=["raw0_6", "raw0_7"]
        add x21, x21, x20                        // .....................................................................................................................................................*..............................
        smlsl2 v22.2D, v18.4S, v9.4S             // ......................................................................................................................................................*.............................
        add x15, x15, x24                        // ......................................................................................................................................................*.............................
        ldp w1, w2, [x3, #0]                     // ......................................................................................................................................................*.............................
        sub w8, w8, w12                          // ......................................................................................................................................................*.............................
        sub w9, w9, w13                          // .......................................................................................................................................................*............................
        ldp w12, w13, [x3, #48]                  // .......................................................................................................................................................*............................
        add x26, x26, x4                         // .......................................................................................................................................................*............................
        smlsl v22.2D, v18.2S, v9.2S              // .......................................................................................................................................................*............................
        add x27, x27, x29                        // ........................................................................................................................................................*...........................
        ldp w4, w29, [x3, #16]                   // ........................................................................................................................................................*...........................
        ext v18.16B, v0.16B, v0.16B, #8          // ........................................................................................................................................................*...........................
        smlsl v24.2D, v19.2S, v9.2S              // ........................................................................................................................................................*...........................
        add x16, x16, x26                        // .........................................................................................................................................................*..........................
        add x17, x17, x27                        // .........................................................................................................................................................*..........................
        add v26.2D, v26.2D, v6.2D                // .........................................................................................................................................................*..........................
        smlsl v25.2D, v8.2S, v9.2S               // .........................................................................................................................................................*..........................
        ldp q29, q30, [x0, #32]                  // ..........................................................................................................................................................*......................... // @slothy:reads=["raw0_2", "raw0_3"]
        smlsl2 v21.2D, v18.4S, v5.4S             // ..........................................................................................................................................................*.........................
        add v28.2D, v28.2D, v7.2D                // ..........................................................................................................................................................*.........................
        sub w1, w1, w12                          // ..........................................................................................................................................................*.........................
        sub w2, w2, w13                          // ...........................................................................................................................................................*........................
        ldp w12, w13, [x3, #64]                  // ...........................................................................................................................................................*........................
        smlsl v21.2D, v18.2S, v5.2S              // ...........................................................................................................................................................*........................
        add v27.2D, v27.2D, v26.2D               // ...........................................................................................................................................................*........................
        smsubl x24, w1, w9, x24                  // ............................................................................................................................................................*.......................
        smlsl v26.2D, v0.2S, v3.2S               // ............................................................................................................................................................*.......................
        ldp q8, q9, [x0, #128]                   // ............................................................................................................................................................*....................... // @slothy:reads=["raw0_8", "raw0_9"]
        smsubl x20, w1, w8, x20                  // ............................................................................................................................................................*.......................
        add v25.2D, v25.2D, v31.2D               // .............................................................................................................................................................*......................
        smlsl v31.2D, v0.2S, v5.2S               // .............................................................................................................................................................*......................
        smsubl x24, w2, w8, x24                  // .............................................................................................................................................................*......................
        smlsl2 v27.2D, v0.4S, v5.4S              // .............................................................................................................................................................*......................
        add v22.2D, v22.2D, v28.2D               // ..............................................................................................................................................................*.....................
        smlsl v27.2D, v1.2S, v5.2S               // ..............................................................................................................................................................*.....................
        sub w29, w29, w13                        // ..............................................................................................................................................................*.....................
        smsubl x26, w1, w10, x26                 // ..............................................................................................................................................................*.....................
        sub w4, w4, w12                          // ...............................................................................................................................................................*....................
        smsubl x26, w2, w9, x26                  // ...............................................................................................................................................................*....................
        stp x20, x24, [x5, #48]                  // ...............................................................................................................................................................*.................... // @slothy:writes=["raw5_6", "raw5_7"]
        ldp w20, w24, [x3, #88]                  // ...............................................................................................................................................................*....................
        smlsl2 v27.2D, v1.4S, v4.4S              // ................................................................................................................................................................*...................
        smsubl x27, w1, w11, x27                 // ................................................................................................................................................................*...................
        ldp w12, w13, [x3, #40]                  // ................................................................................................................................................................*...................
        smlsl2 v31.2D, v0.4S, v4.4S              // ................................................................................................................................................................*...................
        add v30.2D, v30.2D, v9.2D                // .................................................................................................................................................................*..................
        smsubl x27, w2, w10, x27                 // .................................................................................................................................................................*..................
        add v29.2D, v29.2D, v8.2D                // .................................................................................................................................................................*..................
        smlsl2 v28.2D, v18.4S, v3.4S             // .................................................................................................................................................................*..................
        smsubl x27, w4, w9, x27                  // ..................................................................................................................................................................*.................
        add v24.2D, v24.2D, v30.2D               // ..................................................................................................................................................................*.................
        smlsl2 v30.2D, v18.4S, v4.4S             // ..................................................................................................................................................................*.................
        smsubl x26, w4, w8, x26                  // ..................................................................................................................................................................*.................
        add v23.2D, v23.2D, v29.2D               // ...................................................................................................................................................................*................
        smlsl v30.2D, v18.2S, v4.2S              // ...................................................................................................................................................................*................
        sub w13, w13, w24                        // ...................................................................................................................................................................*................
        smsubl x27, w29, w8, x27                 // ...................................................................................................................................................................*................
        sub w12, w12, w20                        // ....................................................................................................................................................................*...............
        smlsl v28.2D, v18.2S, v3.2S              // ....................................................................................................................................................................*...............
        smsubl x14, w1, w13, x14                 // ....................................................................................................................................................................*...............
        ext v19.16B, v1.16B, v1.16B, #8          // ....................................................................................................................................................................*...............
        smlsl v29.2D, v0.2S, v4.2S               // .....................................................................................................................................................................*..............
        smsubl x21, w2, w13, x21                 // .....................................................................................................................................................................*..............
        stp x26, x27, [x5, #64]                  // .....................................................................................................................................................................*.............. // @slothy:writes=["raw5_8", "raw5_9"]
        smlsl2 v29.2D, v0.4S, v3.4S              // .....................................................................................................................................................................*..............
        smsubl x14, w2, w12, x14                 // ......................................................................................................................................................................*.............
        smlsl2 v30.2D, v19.4S, v3.4S             // ......................................................................................................................................................................*.............
        smsubl x28, w1, w12, x28                 // ......................................................................................................................................................................*.............
        stp q26, q28, [x0, #96]                  // ......................................................................................................................................................................*............. // @slothy:writes=["raw0_6", "raw0_7"]
        smlsl2 v21.2D, v19.4S, v4.4S             // .......................................................................................................................................................................*............
        smsubl x28, w2, w11, x28                 // .......................................................................................................................................................................*............
        smlsl v29.2D, v1.2S, v3.2S               // .......................................................................................................................................................................*............
        smsubl x14, w4, w11, x14                 // .......................................................................................................................................................................*............
        smlsl v31.2D, v1.2S, v4.2S               // ........................................................................................................................................................................*...........
        smsubl x21, w4, w12, x21                 // ........................................................................................................................................................................*...........
        smlsl2 v22.2D, v19.4S, v5.4S             // ........................................................................................................................................................................*...........
        smsubl x15, w4, w13, x15                 // ........................................................................................................................................................................*...........
        smlsl2 v31.2D, v1.4S, v3.4S              // .........................................................................................................................................................................*..........
        smsubl x28, w4, w10, x28                 // .........................................................................................................................................................................*..........
        smlsl v21.2D, v19.2S, v4.2S              // .........................................................................................................................................................................*..........
        smsubl x28, w29, w9, x28                 // .........................................................................................................................................................................*..........
        smlsl v30.2D, v19.2S, v3.2S              // ..........................................................................................................................................................................*.........
        smsubl x28, w6, w8, x28                  // ..........................................................................................................................................................................*.........
        smlsl v22.2D, v19.2S, v5.2S              // ..........................................................................................................................................................................*.........
        smsubl x14, w29, w10, x14                // ..........................................................................................................................................................................*.........
        smlsl2 v23.2D, v1.4S, v5.4S              // ...........................................................................................................................................................................*........
        smsubl x21, w29, w11, x21                // ...........................................................................................................................................................................*........
        smlsl v31.2D, v2.2S, v3.2S               // ...........................................................................................................................................................................*........
        smsubl x15, w29, w12, x15                // ...........................................................................................................................................................................*........
        smlsl2 v21.2D, v20.4S, v3.4S             // ............................................................................................................................................................................*.......
        stp q29, q30, [x0, #128]                 // ............................................................................................................................................................................*....... // @slothy:writes=["raw0_8", "raw0_9"]
        smsubl x16, w29, w13, x16                // ............................................................................................................................................................................*.......
        smlsl v27.2D, v2.2S, v4.2S               // ............................................................................................................................................................................*.......
        smsubl x14, w6, w9, x14                  // .............................................................................................................................................................................*......
        smlsl2 v22.2D, v20.4S, v4.4S             // .............................................................................................................................................................................*......
        smsubl x21, w6, w10, x21                 // .............................................................................................................................................................................*......
        smlsl v23.2D, v2.2S, v5.2S               // .............................................................................................................................................................................*......
        smsubl x15, w6, w11, x15                 // ..............................................................................................................................................................................*.....
        smlsl2 v24.2D, v20.4S, v5.4S             // ..............................................................................................................................................................................*.....
        smsubl x16, w6, w12, x16                 // ..............................................................................................................................................................................*.....
        smlsl v21.2D, v20.2S, v3.2S              // ..............................................................................................................................................................................*.....
        smsubl x17, w6, w13, x17                 // ...............................................................................................................................................................................*....
        smlsl2 v27.2D, v2.4S, v3.4S              // ...............................................................................................................................................................................*....
        smsubl x14, w7, w8, x14                  // ...............................................................................................................................................................................*....
        smlsl v22.2D, v20.2S, v4.2S              // ...............................................................................................................................................................................*....
        smsubl x21, w7, w9, x21                  // ................................................................................................................................................................................*...
        smlsl2 v23.2D, v2.4S, v4.4S              // ................................................................................................................................................................................*...
        smsubl x15, w7, w10, x15                 // ................................................................................................................................................................................*...
        stp x28, x14, [x5, #80]                  // ................................................................................................................................................................................*... // @slothy:writes=["raw5_10", "raw5_11"]
        smlsl v24.2D, v20.2S, v5.2S              // .................................................................................................................................................................................*..
        stp q31, q21, [x0, #160]                 // .................................................................................................................................................................................*.. // @slothy:writes=["raw0_10", "raw0_11"]
        smsubl x16, w7, w11, x16                 // .................................................................................................................................................................................*..
        smlsl2 v25.2D, v2.4S, v5.4S              // .................................................................................................................................................................................*..
        smsubl x17, w7, w12, x17                 // ..................................................................................................................................................................................*.
        stp q27, q22, [x0, #192]                 // ..................................................................................................................................................................................*. // @slothy:writes=["raw0_12", "raw0_13"]
        stp x21, x15, [x5, #96]                  // ..................................................................................................................................................................................*. // @slothy:writes=["raw5_12", "raw5_13"]
        smsubl x19, w7, w13, x19                 // ..................................................................................................................................................................................*.
        stp q23, q24, [x0, #224]                 // ...................................................................................................................................................................................* // @slothy:writes=["raw0_14", "raw0_15"]
        stp x16, x17, [x5, #112]                 // ...................................................................................................................................................................................* // @slothy:writes=["raw5_14", "raw5_15"]
        str q25, [x0, #256]                      // ...................................................................................................................................................................................* // @slothy:writes=["raw0_16"]
        str x19, [x5, #128]                      // ...................................................................................................................................................................................* // @slothy:writes=["raw5_16"]

                                                  // -------------------------------------------------------------------------------- cycle (expected) --------------------------------------------------------------------------------->
                                                  // 0                        25                       50                       75                       100                      125                      150                      175
                                                  // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|----
        // ldp q0, q1, [x1, #0]                   // *...................................................................................................................................................................................
        // ldp q2, q6, [x1, #32]                  // *...................................................................................................................................................................................
        // ldp q7, q8, [x1, #64]                  // ...*................................................................................................................................................................................
        // ldp q12, q13, [x1, #96]                // ......*.............................................................................................................................................................................
        // ldr q14, [x1, #128]                    // ..*.................................................................................................................................................................................
        // ldp q3, q4, [x2, #0]                   // .*..................................................................................................................................................................................
        // ldp q5, q9, [x2, #32]                  // *...................................................................................................................................................................................
        // ldp q10, q11, [x2, #64]                // .....*..............................................................................................................................................................................
        // ldp q15, q16, [x2, #96]                // ....*...............................................................................................................................................................................
        // ldr q17, [x2, #128]                    // ..*.................................................................................................................................................................................
        // add x5, x0, #560                       // *...................................................................................................................................................................................
        // ldp w1, w2, [x3, #0]                   // .......*............................................................................................................................................................................
        // ldp w8, w9, [x3, #8]                   // .......*............................................................................................................................................................................
        // ldp w4, w29, [x3, #16]                 // .*..................................................................................................................................................................................
        // ldp w10, w11, [x3, #24]                // .*..................................................................................................................................................................................
        // ldp w6, w7, [x3, #32]                  // ...*................................................................................................................................................................................
        // ldp w12, w13, [x3, #40]                // ..*.................................................................................................................................................................................
        // ext v18.16b, v0.16b, v0.16b, #8        // ....*...............................................................................................................................................................................
        // ext v19.16b, v1.16b, v1.16b, #8        // .....*..............................................................................................................................................................................
        // ext v20.16b, v2.16b, v2.16b, #8        // .*..................................................................................................................................................................................
        // smull v21.2d, v0.2s, v3.2s             // ....*...............................................................................................................................................................................
        // smull x14, w1, w8                      // ............*.......................................................................................................................................................................
        // smull2 v22.2d, v18.4s, v3.4s           // .......*............................................................................................................................................................................
        // smull x15, w1, w9                      // ...........*........................................................................................................................................................................
        // smull v23.2d, v0.2s, v4.2s             // .................*..................................................................................................................................................................
        // smull x16, w1, w10                     // ...........*........................................................................................................................................................................
        // smlal v22.2d, v18.2s, v3.2s            // .........*..........................................................................................................................................................................
        // smaddl x15, w2, w8, x15                // ..............*.....................................................................................................................................................................
        // smlal2 v23.2d, v0.4s, v3.4s            // ....................*...............................................................................................................................................................
        // smaddl x16, w2, w9, x16                // .............*......................................................................................................................................................................
        // smull v27.2d, v18.2s, v4.2s            // ..........*.........................................................................................................................................................................
        // smull x21, w2, w10                     // ..........*.........................................................................................................................................................................
        // smlal v23.2d, v1.2s, v3.2s             // .........................*..........................................................................................................................................................
        // smaddl x16, w4, w8, x16                // ...............*....................................................................................................................................................................
        // smlal2 v27.2d, v19.4s, v3.4s           // ..............*.....................................................................................................................................................................
        // smaddl x21, w4, w9, x21                // ................*...................................................................................................................................................................
        // smull v28.2d, v1.2s, v4.2s             // .....*..............................................................................................................................................................................
        // smull x24, w4, w10                     // ...*................................................................................................................................................................................
        // smlal2 v27.2d, v1.4s, v4.4s            // ...............*....................................................................................................................................................................
        // smaddl x21, w29, w11, x21              // ..................*.................................................................................................................................................................
        // smlal v28.2d, v19.2s, v5.2s            // ........*...........................................................................................................................................................................
        // smaddl x24, w29, w12, x24              // .....*..............................................................................................................................................................................
        // smull2 v29.2d, v1.4s, v5.4s            // ....*...............................................................................................................................................................................
        // smull x26, w29, w13                    // ......*.............................................................................................................................................................................
        // smlal2 v28.2d, v20.4s, v4.4s           // ...........*........................................................................................................................................................................
        // smaddl x24, w6, w11, x24               // ......*.............................................................................................................................................................................
        // smlal v29.2d, v2.2s, v5.2s             // ........*...........................................................................................................................................................................
        // smaddl x26, w6, w12, x26               // ........*...........................................................................................................................................................................
        // smull2 v30.2d, v20.4s, v5.4s           // ...*................................................................................................................................................................................
        // smull x27, w6, w13                     // ..........*.........................................................................................................................................................................
        // smlal2 v29.2d, v2.4s, v4.4s            // ....................*...............................................................................................................................................................
        // smaddl x26, w7, w11, x26               // .........*..........................................................................................................................................................................
        // smlal v30.2d, v20.2s, v5.2s            // ......*.............................................................................................................................................................................
        // smaddl x27, w7, w12, x27               // .....................*..............................................................................................................................................................
        // smull2 v31.2d, v2.4s, v5.4s            // ..*.................................................................................................................................................................................
        // smull x28, w7, w13                     // ........*...........................................................................................................................................................................
        // ext v18.16b, v1.16b, v2.16b, #8        // ..................*.................................................................................................................................................................
        // ext v20.16b, v4.16b, v5.16b, #8        // ...........*........................................................................................................................................................................
        // sub v18.4s, v0.4s, v18.4s              // ...................*................................................................................................................................................................
        // sub v20.4s, v3.4s, v20.4s              // ...............*....................................................................................................................................................................
        // sub v19.4s, v19.4s, v2.4s              // ..............*.....................................................................................................................................................................
        // ext v26.16b, v4.16b, v4.16b, #8        // .......*............................................................................................................................................................................
        // sub v26.4s, v26.4s, v5.4s              // .........*..........................................................................................................................................................................
        // sub w1, w1, w29                        // ............*.......................................................................................................................................................................
        // sub w2, w2, w6                         // ..............*.....................................................................................................................................................................
        // sub w4, w4, w7                         // ................*...................................................................................................................................................................
        // sub w8, w8, w11                        // ...............*....................................................................................................................................................................
        // sub w9, w9, w12                        // .................*..................................................................................................................................................................
        // sub w10, w10, w13                      // ............*.......................................................................................................................................................................
        // add v25.2d, v22.2d, v28.2d             // .............*......................................................................................................................................................................
        // add x19, x15, x24                      // ................*...................................................................................................................................................................
        // add v24.2d, v21.2d, v27.2d             // ...................*................................................................................................................................................................
        // add x17, x14, x21                      // ....................*...............................................................................................................................................................
        // smlsl2 v28.2d, v19.4s, v26.4s          // ................*...................................................................................................................................................................
        // smsubl x24, w4, w10, x24               // .................*..................................................................................................................................................................
        // smlsl2 v27.2d, v18.4s, v26.4s          // .....................*..............................................................................................................................................................
        // smsubl x21, w2, w10, x21               // .........................*..........................................................................................................................................................
        // smlsl2 v27.2d, v19.4s, v20.4s          // ......................*.............................................................................................................................................................
        // smsubl x21, w4, w9, x21                // ..........................*.........................................................................................................................................................
        // ext v19.16b, v19.16b, v18.16b, #8      // ......................*.............................................................................................................................................................
        // smlsl v24.2d, v18.2s, v20.2s           // ........................*...........................................................................................................................................................
        // smsubl x17, w1, w8, x17                // .......................*............................................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ........................*...........................................................................................................................................................
        // smlsl v25.2d, v18.2s, v20.2s           // ..........................*.........................................................................................................................................................
        // smsubl x19, w1, w9, x19                // ......................*.............................................................................................................................................................
        // smlsl2 v25.2d, v18.4s, v20.4s          // ...........................*........................................................................................................................................................
        // smsubl x19, w2, w8, x19                // .......................*............................................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ............................*.......................................................................................................................................................
        // smull2 v26.2d, v19.4s, v26.4s          // .......................*............................................................................................................................................................
        // add x20, x16, x26                      // .................*..................................................................................................................................................................
        // sub v26.2d, v29.2d, v26.2d             // ..........................*.........................................................................................................................................................
        // smsubl x20, w1, w10, x20               // ...................*................................................................................................................................................................
        // add v26.2d, v23.2d, v26.2d             // ............................*.......................................................................................................................................................
        // smlsl v26.2d, v19.2s, v20.2s           // ..............................*.....................................................................................................................................................
        // smsubl x20, w4, w8, x20                // ....................*...............................................................................................................................................................
        // smlsl2 v26.2d, v18.4s, v20.4s          // ..............................*.....................................................................................................................................................
        // smsubl x20, w2, w9, x20                // ........................*...........................................................................................................................................................
        // stp q21, q22, [x0, #0]                 // .............*......................................................................................................................................................................
        // stp x14, x15, [x5, #0]                 // ..................*.................................................................................................................................................................
        // stp q23, q24, [x0, #32]                // ............................*.......................................................................................................................................................
        // stp x16, x17, [x5, #16]                // ........................*...........................................................................................................................................................
        // stp q25, q26, [x0, #64]                // .................................*..................................................................................................................................................
        // stp x19, x20, [x5, #32]                // ...........................*........................................................................................................................................................
        // ldp w1, w2, [x3, #48]                  // .........................*..........................................................................................................................................................
        // ldp w8, w9, [x3, #56]                  // ..........................*.........................................................................................................................................................
        // ldp w4, w29, [x3, #64]                 // ...........................*........................................................................................................................................................
        // ldp w10, w11, [x3, #72]                // .........................*..........................................................................................................................................................
        // ldp w6, w7, [x3, #80]                  // .......................*............................................................................................................................................................
        // ldp w12, w13, [x3, #88]                // .....................*..............................................................................................................................................................
        // ext v18.16b, v6.16b, v6.16b, #8        // ..........*.........................................................................................................................................................................
        // ext v19.16b, v7.16b, v7.16b, #8        // ..............................*.....................................................................................................................................................
        // ext v20.16b, v8.16b, v8.16b, #8        // ...............................*....................................................................................................................................................
        // smlal v30.2d, v6.2s, v9.2s             // .........*..........................................................................................................................................................................
        // smaddl x27, w1, w8, x27                // ...................................*................................................................................................................................................
        // add v27.2d, v27.2d, v30.2d             // .............................*......................................................................................................................................................
        // add x21, x21, x27                      // .....................................*..............................................................................................................................................
        // smlal2 v31.2d, v18.4s, v9.4s           // ............*.......................................................................................................................................................................
        // smaddl x28, w1, w9, x28                // .............................*......................................................................................................................................................
        // smlal v31.2d, v18.2s, v9.2s            // .............*......................................................................................................................................................................
        // smaddl x28, w2, w8, x28                // ..................................*.................................................................................................................................................
        // add v28.2d, v28.2d, v31.2d             // .....................*..............................................................................................................................................................
        // add x24, x24, x28                      // ....................................*...............................................................................................................................................
        // smull v21.2d, v6.2s, v10.2s            // ...................*................................................................................................................................................................
        // smull x14, w1, w10                     // ...............................*....................................................................................................................................................
        // smlal2 v21.2d, v6.4s, v9.4s            // ......................*.............................................................................................................................................................
        // smaddl x14, w2, w9, x14                // ........................................*...........................................................................................................................................
        // smlal v21.2d, v7.2s, v9.2s             // ......................................*.............................................................................................................................................
        // smaddl x14, w4, w8, x14                // ..........................................*.........................................................................................................................................
        // add v29.2d, v29.2d, v21.2d             // .........................................*..........................................................................................................................................
        // add x26, x26, x14                      // ...........................................*........................................................................................................................................
        // smull v22.2d, v18.2s, v10.2s           // ..................*.................................................................................................................................................................
        // smull x15, w2, w10                     // .............................*......................................................................................................................................................
        // smlal2 v22.2d, v19.4s, v9.4s           // ...................................*................................................................................................................................................
        // smaddl x15, w4, w9, x15                // .................................*..................................................................................................................................................
        // smlal2 v22.2d, v7.4s, v10.4s           // ....................................*...............................................................................................................................................
        // smaddl x15, w29, w11, x15              // ......................................*.............................................................................................................................................
        // add v30.2d, v30.2d, v22.2d             // ........................................*...........................................................................................................................................
        // add x27, x27, x15                      // .......................................*............................................................................................................................................
        // smull v23.2d, v7.2s, v10.2s            // .............................*......................................................................................................................................................
        // smull x16, w4, w10                     // ...............................*....................................................................................................................................................
        // smlal v23.2d, v19.2s, v11.2s           // ................................*...................................................................................................................................................
        // smaddl x16, w29, w12, x16              // .................................*..................................................................................................................................................
        // smlal2 v23.2d, v20.4s, v10.4s          // .................................*..................................................................................................................................................
        // smaddl x16, w6, w11, x16               // ....................................*...............................................................................................................................................
        // add v31.2d, v31.2d, v23.2d             // ....................................*...............................................................................................................................................
        // add x28, x28, x16                      // ......................................*.............................................................................................................................................
        // smull2 v24.2d, v7.4s, v11.4s           // ...............................*....................................................................................................................................................
        // smull x17, w29, w13                    // ................................*...................................................................................................................................................
        // smlal v24.2d, v8.2s, v11.2s            // ..................................*.................................................................................................................................................
        // smaddl x17, w6, w12, x17               // .....................................*..............................................................................................................................................
        // smlal2 v24.2d, v8.4s, v10.4s           // .......................................*............................................................................................................................................
        // smaddl x17, w7, w11, x17               // .......................................*............................................................................................................................................
        // add v21.2d, v21.2d, v24.2d             // ..........................................*.........................................................................................................................................
        // add x14, x14, x17                      // ............................................*.......................................................................................................................................
        // smull2 v25.2d, v20.4s, v11.4s          // ..................................*.................................................................................................................................................
        // smull x19, w6, w13                     // ...........................*........................................................................................................................................................
        // smlal v25.2d, v20.2s, v11.2s           // .....................................*..............................................................................................................................................
        // smaddl x19, w7, w12, x19               // ........................................*...........................................................................................................................................
        // smull2 v26.2d, v8.4s, v11.4s           // ..........................................*.........................................................................................................................................
        // smull x20, w7, w13                     // ............................*.......................................................................................................................................................
        // ext v18.16b, v7.16b, v8.16b, #8        // ................................*...................................................................................................................................................
        // ext v20.16b, v10.16b, v11.16b, #8      // .....................................*..............................................................................................................................................
        // sub v18.4s, v6.4s, v18.4s              // ..................................*.................................................................................................................................................
        // sub v20.4s, v9.4s, v20.4s              // .......................................*............................................................................................................................................
        // sub v19.4s, v19.4s, v8.4s              // ...................................*................................................................................................................................................
        // sub w1, w1, w29                        // ...................................*................................................................................................................................................
        // sub w2, w2, w6                         // .........................................*..........................................................................................................................................
        // sub w4, w4, w7                         // ...........................................*........................................................................................................................................
        // sub w8, w8, w11                        // ..........................................*.........................................................................................................................................
        // sub w9, w9, w12                        // .........................................*..........................................................................................................................................
        // sub w10, w10, w13                      // ................................*...................................................................................................................................................
        // smlsl v30.2d, v18.2s, v20.2s           // ...........................................*........................................................................................................................................
        // smsubl x27, w1, w8, x27                // ...............................................*....................................................................................................................................
        // smlsl2 v21.2d, v18.4s, v20.4s          // ............................................*.......................................................................................................................................
        // smsubl x14, w2, w9, x14                // .................................................*..................................................................................................................................
        // smlsl2 v22.2d, v19.4s, v20.4s          // .........................................*..........................................................................................................................................
        // smsubl x15, w4, w9, x15                // ..............................................*.....................................................................................................................................
        // ext v19.16b, v19.16b, v18.16b, #8      // ...........................................*........................................................................................................................................
        // smlsl v21.2d, v19.2s, v20.2s           // .............................................*......................................................................................................................................
        // smsubl x14, w4, w8, x14                // ..................................................*.................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // .............................................*......................................................................................................................................
        // smlsl v31.2d, v18.2s, v20.2s           // ...............................................*....................................................................................................................................
        // smsubl x28, w1, w9, x28                // ................................................*...................................................................................................................................
        // smlsl2 v31.2d, v18.4s, v20.4s          // ................................................*...................................................................................................................................
        // smsubl x28, w2, w8, x28                // ................................................*...................................................................................................................................
        // ext v20.16b, v10.16b, v10.16b, #8      // .................................................*..................................................................................................................................
        // sub v20.4s, v20.4s, v11.4s             // ..................................................*.................................................................................................................................
        // smlsl2 v21.2d, v19.4s, v20.4s          // ....................................................*...............................................................................................................................
        // smsubl x14, w1, w10, x14               // ...................................................*................................................................................................................................
        // smlsl2 v22.2d, v18.4s, v20.4s          // ....................................................*...............................................................................................................................
        // smsubl x15, w2, w10, x15               // ..............................................*.....................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // .....................................................*..............................................................................................................................
        // smlsl v23.2d, v19.2s, v20.2s           // ......................................................*.............................................................................................................................
        // smsubl x16, w4, w10, x16               // ............................................*.......................................................................................................................................
        // stp q27, q28, [x0, #96]                // ..............................*.....................................................................................................................................................
        // stp x21, x24, [x5, #48]                // ......................................*.............................................................................................................................................
        // stp q29, q30, [x0, #128]               // ..............................................*.....................................................................................................................................
        // stp x26, x27, [x5, #64]                // ................................................*...................................................................................................................................
        // stp q31, q21, [x0, #160]               // ........................................................*...........................................................................................................................
        // stp x28, x14, [x5, #80]                // .....................................................*..............................................................................................................................
        // ldp w1, w2, [x3, #96]                  // ....................................................*...............................................................................................................................
        // ldp w8, w9, [x3, #104]                 // ...................................................*................................................................................................................................
        // ldp w4, w29, [x3, #112]                // ..................................................*.................................................................................................................................
        // ldp w10, w11, [x3, #120]               // ...................................................*................................................................................................................................
        // ldp w6, w7, [x3, #128]                 // .............................................*......................................................................................................................................
        // ldp w12, w13, [x3, #136]               // .............................................*......................................................................................................................................
        // ext v18.16b, v12.16b, v12.16b, #8      // ......................................................*.............................................................................................................................
        // ext v19.16b, v13.16b, v13.16b, #8      // ........................................................*...........................................................................................................................
        // ext v20.16b, v14.16b, v14.16b, #8      // .......................................................*............................................................................................................................
        // smlal v25.2d, v12.2s, v15.2s           // ......................................................*.............................................................................................................................
        // smaddl x19, w1, w8, x19                // .......................................................*............................................................................................................................
        // add v22.2d, v22.2d, v25.2d             // ............................................................*.......................................................................................................................
        // add x15, x15, x19                      // .........................................................*..........................................................................................................................
        // smlal2 v26.2d, v18.4s, v15.4s          // ........................................................*...........................................................................................................................
        // smaddl x20, w1, w9, x20                // .............................................................*......................................................................................................................
        // smlal v26.2d, v18.2s, v15.2s           // .........................................................*..........................................................................................................................
        // smaddl x20, w2, w8, x20                // ................................................................*...................................................................................................................
        // add v23.2d, v23.2d, v26.2d             // .................................................................*..................................................................................................................
        // add x16, x16, x20                      // ..................................................................*.................................................................................................................
        // smull v27.2d, v12.2s, v16.2s           // ........................................*...........................................................................................................................................
        // smull x21, w1, w10                     // ........................................................*...........................................................................................................................
        // smlal2 v27.2d, v12.4s, v15.4s          // ............................................*.......................................................................................................................................
        // smaddl x21, w2, w9, x21                // ..........................................................*.........................................................................................................................
        // smlal v27.2d, v13.2s, v15.2s           // ..............................................*.....................................................................................................................................
        // smaddl x21, w4, w8, x21                // ...........................................................*........................................................................................................................
        // add v24.2d, v24.2d, v27.2d             // .................................................*..................................................................................................................................
        // add x17, x17, x21                      // .............................................................*......................................................................................................................
        // smull v28.2d, v18.2s, v16.2s           // .......................................................*............................................................................................................................
        // smull x24, w2, w10                     // .........................................................*..........................................................................................................................
        // smlal2 v28.2d, v19.4s, v15.4s          // ..........................................................*.........................................................................................................................
        // smaddl x24, w4, w9, x24                // ............................................................*.......................................................................................................................
        // smlal2 v28.2d, v13.4s, v16.4s          // ...........................................................*........................................................................................................................
        // smaddl x24, w29, w11, x24              // .............................................................*......................................................................................................................
        // add v25.2d, v25.2d, v28.2d             // ..............................................................*.....................................................................................................................
        // add x19, x19, x24                      // ...............................................................*....................................................................................................................
        // smull v29.2d, v13.2s, v16.2s           // .................................................*..................................................................................................................................
        // smull x26, w4, w10                     // .....................................................*..............................................................................................................................
        // smlal v29.2d, v19.2s, v17.2s           // ............................................................*.......................................................................................................................
        // smaddl x26, w29, w12, x26              // .....................................................................*..............................................................................................................
        // smlal2 v29.2d, v20.4s, v16.4s          // ..............................................................*.....................................................................................................................
        // smaddl x26, w6, w11, x26               // .......................................................................*............................................................................................................
        // add v26.2d, v26.2d, v29.2d             // ..................................................................*.................................................................................................................
        // add x20, x20, x26                      // .........................................................................*..........................................................................................................
        // smull2 v30.2d, v13.4s, v17.4s          // ...............................................*....................................................................................................................................
        // smull x27, w29, w13                    // ....................................................*...............................................................................................................................
        // smlal v30.2d, v14.2s, v17.2s           // ..................................................*.................................................................................................................................
        // smaddl x27, w6, w12, x27               // ......................................................*.............................................................................................................................
        // smlal2 v30.2d, v14.4s, v16.4s          // ...................................................*................................................................................................................................
        // smaddl x27, w7, w11, x27               // ...............................................................*....................................................................................................................
        // add v27.2d, v27.2d, v30.2d             // .......................................................*............................................................................................................................
        // add x21, x21, x27                      // .................................................................*..................................................................................................................
        // smull2 v31.2d, v20.4s, v17.4s          // .........................................................*..........................................................................................................................
        // smull x28, w6, w13                     // .....................................................*..............................................................................................................................
        // smlal v31.2d, v20.2s, v17.2s           // ............................................................*.......................................................................................................................
        // smaddl x28, w7, w12, x28               // .................................................................*..................................................................................................................
        // add v28.2d, v28.2d, v31.2d             // ...............................................................*....................................................................................................................
        // add x24, x24, x28                      // ...................................................................*................................................................................................................
        // smull2 v21.2d, v14.4s, v17.4s          // .....................................................................*..............................................................................................................
        // smull x14, w7, w13                     // ...................................................................*................................................................................................................
        // add v29.2d, v29.2d, v21.2d             // ..............................................................................*.....................................................................................................
        // add x26, x26, x14                      // .........................................................................*..........................................................................................................
        // ext v18.16b, v13.16b, v14.16b, #8      // ..........................................................*.........................................................................................................................
        // ext v20.16b, v16.16b, v17.16b, #8      // ..............................................................*.....................................................................................................................
        // sub v18.4s, v12.4s, v18.4s             // ...........................................................*........................................................................................................................
        // sub v20.4s, v15.4s, v20.4s             // ................................................................*...................................................................................................................
        // sub v19.4s, v19.4s, v14.4s             // .............................................................*......................................................................................................................
        // sub w1, w1, w29                        // ..............................................................*.....................................................................................................................
        // sub w2, w2, w6                         // ................................................................*...................................................................................................................
        // sub w4, w4, w7                         // ......................................................................*.............................................................................................................
        // sub w8, w8, w11                        // ................................................................*...................................................................................................................
        // sub w9, w9, w12                        // ...............................................................*....................................................................................................................
        // sub w10, w10, w13                      // ..........................................................*.........................................................................................................................
        // smlsl v25.2d, v18.2s, v20.2s           // ...................................................................*................................................................................................................
        // smsubl x19, w1, w8, x19                // .................................................................*..................................................................................................................
        // smlsl2 v27.2d, v18.4s, v20.4s          // ......................................................................*.............................................................................................................
        // smsubl x21, w2, w9, x21                // .....................................................................*..............................................................................................................
        // smlsl2 v28.2d, v19.4s, v20.4s          // ..................................................................*.................................................................................................................
        // smsubl x24, w4, w9, x24                // ........................................................................*...........................................................................................................
        // ext v19.16b, v19.16b, v18.16b, #8      // .....................................................................*..............................................................................................................
        // smlsl v27.2d, v19.2s, v20.2s           // ......................................................................*.............................................................................................................
        // smsubl x21, w4, w8, x21                // .......................................................................*............................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // .........................................................................*..........................................................................................................
        // smlsl v26.2d, v18.2s, v20.2s           // ..........................................................................*.........................................................................................................
        // smsubl x20, w1, w9, x20                // ............................................................................*.......................................................................................................
        // smlsl2 v26.2d, v18.4s, v20.4s          // ............................................................................*.......................................................................................................
        // smsubl x20, w2, w8, x20                // ..............................................................................*.....................................................................................................
        // ext v20.16b, v16.16b, v16.16b, #8      // .............................................................................*......................................................................................................
        // sub v20.4s, v20.4s, v17.4s             // ...............................................................................*....................................................................................................
        // smlsl2 v27.2d, v19.4s, v20.4s          // ..................................................................................*.................................................................................................
        // smsubl x21, w1, w10, x21               // .............................................................................*......................................................................................................
        // smlsl2 v28.2d, v18.4s, v20.4s          // ................................................................................*...................................................................................................
        // smsubl x24, w2, w10, x24               // ..........................................................................*.........................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ..................................................................................*.................................................................................................
        // smlsl v29.2d, v19.2s, v20.2s           // ......................................................................................*.............................................................................................
        // smsubl x26, w4, w10, x26               // ..........................................................................*.........................................................................................................
        // stp q28, q29, [x0, #480]               // ............................................................................................*.......................................................................................
        // stp x24, x26, [x5, #240]               // .................................................................................*..................................................................................................
        // stp q30, q31, [x0, #512]               // ....................................................................*...............................................................................................................
        // stp x27, x28, [x5, #256]               // ..................................................................*.................................................................................................................
        // str q21, [x0, #544]                    // ..............................................................................................*.....................................................................................
        // str x14, [x5, #272]                    // ..................................................................................*.................................................................................................
        // stp q22, q23, [x0, #192]               // .....................................................................................*..............................................................................................
        // stp x15, x16, [x5, #96]                // ........................................................................*...........................................................................................................
        // stp q24, q25, [x0, #224]               // ........................................................................*...........................................................................................................
        // stp x17, x19, [x5, #112]               // ...................................................................*................................................................................................................
        // stp q26, q27, [x0, #256]               // ......................................................................................*.............................................................................................
        // stp x20, x21, [x5, #128]               // ................................................................................*...................................................................................................
        // add v22.2d, v22.2d, v28.2d             // .......................................................................................*............................................................................................
        // add x15, x15, x24                      // ..............................................................................*.....................................................................................................
        // add v23.2d, v23.2d, v29.2d             // ...........................................................................................*........................................................................................
        // add x16, x16, x26                      // ............................................................................*.......................................................................................................
        // add v24.2d, v24.2d, v30.2d             // .........................................................................*..........................................................................................................
        // add x17, x17, x27                      // ....................................................................*...............................................................................................................
        // add v25.2d, v25.2d, v31.2d             // ..........................................................................*.........................................................................................................
        // add x19, x19, x28                      // ....................................................................*...............................................................................................................
        // add v26.2d, v26.2d, v21.2d             // ...................................................................................................*................................................................................
        // add x20, x20, x14                      // ...................................................................................*................................................................................................
        // str q27, [x0, #464]                    // .........................................................................................*..........................................................................................
        // str x21, [x5, #232]                    // ...............................................................................*....................................................................................................
        // ldr q18, [x0, #176]                    // .................................................................................*..................................................................................................
        // ldr x1, [x5, #88]                      // .............................................................................*......................................................................................................
        // add v27.2d, v27.2d, v18.2d             // ..........................................................................................*.........................................................................................
        // add x21, x21, x1                       // .................................................................................*..................................................................................................
        // sub v0.4s, v0.4s, v6.4s                // ...............................................*....................................................................................................................................
        // sub v12.4s, v6.4s, v12.4s              // ................................................................................*...................................................................................................
        // sub v1.4s, v1.4s, v7.4s                // ......................................................................*.............................................................................................................
        // sub v13.4s, v7.4s, v13.4s              // .....................................................................................*..............................................................................................
        // sub v2.4s, v2.4s, v8.4s                // ....................................................................................................*...............................................................................
        // sub v14.4s, v8.4s, v14.4s              // ......................................................................................*.............................................................................................
        // sub v3.4s, v3.4s, v9.4s                // .......................................................................................................*............................................................................
        // sub v15.4s, v9.4s, v15.4s              // ...................................................................................*................................................................................................
        // sub v4.4s, v4.4s, v10.4s               // ................................................................................................*...................................................................................
        // sub v16.4s, v10.4s, v16.4s             // .............................................................................*......................................................................................................
        // sub v5.4s, v5.4s, v11.4s               // ...........................................................*........................................................................................................................
        // sub v17.4s, v11.4s, v17.4s             // ......................................................................................*.............................................................................................
        // ldp w1, w2, [x3, #96]                  // ..................................................................................*.................................................................................................
        // ldp w27, w28, [x3, #48]                // ....................................................................................*...............................................................................................
        // sub w1, w27, w1                        // .........................................................................................*..........................................................................................
        // sub w2, w28, w2                        // .........................................................................................*..........................................................................................
        // ldp w8, w9, [x3, #104]                 // ..........................................................................................*.........................................................................................
        // ldp w27, w28, [x3, #56]                // ...........................................................................................*........................................................................................
        // sub w8, w27, w8                        // ..............................................................................................*.....................................................................................
        // sub w9, w28, w9                        // ...............................................................................................*....................................................................................
        // ldp w4, w29, [x3, #112]                // ............................................................................*.......................................................................................................
        // ldp w27, w28, [x3, #64]                // ...........................................................................*........................................................................................................
        // sub w4, w27, w4                        // ...............................................................................*....................................................................................................
        // sub w29, w28, w29                      // ...............................................................................*....................................................................................................
        // ldp w10, w11, [x3, #120]               // ..............................................................................*.....................................................................................................
        // ldp w27, w28, [x3, #72]                // ................................................................................*...................................................................................................
        // sub w10, w27, w10                      // ...................................................................................*................................................................................................
        // sub w11, w28, w11                      // ....................................................................................*...............................................................................................
        // ldp w27, w28, [x3, #80]                // ....................................................................*...............................................................................................................
        // sub w6, w27, w6                        // .......................................................................*............................................................................................................
        // sub w7, w28, w7                        // .......................................................................*............................................................................................................
        // ldp w27, w28, [x3, #88]                // ........................................................................*...........................................................................................................
        // sub w12, w27, w12                      // ...........................................................................*........................................................................................................
        // sub w13, w28, w13                      // ...........................................................................*........................................................................................................
        // ldp q28, q29, [x0, #96]                // ............................................................................................*.......................................................................................
        // ldp x24, x26, [x5, #48]                // .................................................................................*..................................................................................................
        // ldp q30, q31, [x0, #128]               // ...........................................................................*........................................................................................................
        // ldp x27, x28, [x5, #64]                // ...............................................................................................*....................................................................................
        // ldr q21, [x0, #160]                    // ....................................................................................................*...............................................................................
        // ldr x14, [x5, #80]                     // ....................................................................................*...............................................................................................
        // add v28.2d, v28.2d, v22.2d             // .................................................................................................*..................................................................................
        // add x24, x24, x15                      // .......................................................................................*............................................................................................
        // add v29.2d, v29.2d, v23.2d             // ................................................................................................*...................................................................................
        // add x26, x26, x16                      // ....................................................................................*...............................................................................................
        // add v30.2d, v30.2d, v24.2d             // ...................................................................................*................................................................................................
        // add x27, x27, x17                      // ...................................................................................................*................................................................................
        // add v31.2d, v31.2d, v25.2d             // .............................................................................................*......................................................................................
        // add x28, x28, x19                      // ..................................................................................................*.................................................................................
        // add v21.2d, v21.2d, v26.2d             // ............................................................................................................*.......................................................................
        // add x14, x14, x20                      // ........................................................................................*...........................................................................................
        // ext v18.16b, v12.16b, v12.16b, #8      // ..........................................................................................*.........................................................................................
        // ext v19.16b, v13.16b, v13.16b, #8      // .............................................................................................*......................................................................................
        // ext v20.16b, v14.16b, v14.16b, #8      // ..................................................................................................*.................................................................................
        // smlsl v28.2d, v12.2s, v15.2s           // ........................................................................................................................*...........................................................
        // smsubl x24, w1, w8, x24                // ................................................................................................*...................................................................................
        // smlsl2 v29.2d, v18.4s, v15.4s          // ...................................................................................................*................................................................................
        // smsubl x26, w1, w9, x26                // .................................................................................................*..................................................................................
        // smlsl v30.2d, v12.2s, v16.2s           // ...........................................................................................*........................................................................................
        // smsubl x27, w1, w10, x27               // .....................................................................................................*..............................................................................
        // smlsl2 v31.2d, v18.4s, v16.4s          // ...............................................................................................*....................................................................................
        // smsubl x28, w1, w11, x28               // .......................................................................................................*............................................................................
        // smlsl v21.2d, v12.2s, v17.2s           // ...................................................................................................................*................................................................
        // smsubl x14, w1, w12, x14               // ............................................................................................*.......................................................................................
        // smlsl2 v27.2d, v18.4s, v17.4s          // .............................................................................................*......................................................................................
        // smsubl x21, w1, w13, x21               // ...........................................................................................*........................................................................................
        // smlsl v29.2d, v18.2s, v15.2s           // ....................................................................................................*...............................................................................
        // smsubl x26, w2, w8, x26                // .................................................................................................*..................................................................................
        // smlsl2 v30.2d, v12.4s, v15.4s          // ............................................................................................*.......................................................................................
        // smsubl x27, w2, w9, x27                // .........................................................................................................*..........................................................................
        // smlsl v31.2d, v18.2s, v16.2s           // ................................................................................................*...................................................................................
        // smsubl x28, w2, w10, x28               // ........................................................................................................*...........................................................................
        // smlsl2 v21.2d, v12.4s, v16.4s          // ..........................................................................................................................*.........................................................
        // smsubl x14, w2, w11, x14               // .............................................................................................*......................................................................................
        // smlsl v27.2d, v18.2s, v17.2s           // ..............................................................................................*.....................................................................................
        // smsubl x21, w2, w12, x21               // ..............................................................................................*.....................................................................................
        // smlsl2 v22.2d, v12.4s, v17.4s          // ..........................................................................................................*.........................................................................
        // smsubl x15, w2, w13, x15               // .........................................................................................*..........................................................................................
        // smlsl v30.2d, v13.2s, v15.2s           // ....................................................................................................................*...............................................................
        // smsubl x27, w4, w8, x27                // ....................................................................................................................*...............................................................
        // smlsl2 v31.2d, v19.4s, v15.4s          // ..................................................................................................*.................................................................................
        // smsubl x28, w4, w9, x28                // .................................................................................................................*..................................................................
        // smlsl v21.2d, v13.2s, v16.2s           // .................................................................................................................................*..................................................
        // smsubl x14, w4, w10, x14               // ...............................................................................................................*....................................................................
        // smlsl2 v27.2d, v19.4s, v16.4s          // ........................................................................................................*...........................................................................
        // smsubl x21, w4, w11, x21               // ..........................................................................................................*.........................................................................
        // smlsl v22.2d, v13.2s, v17.2s           // ...............................................................................................................*....................................................................
        // smsubl x15, w4, w12, x15               // ...............................................................................................*....................................................................................
        // smlsl2 v23.2d, v19.4s, v17.4s          // .................................................................................................*..................................................................................
        // smsubl x16, w4, w13, x16               // .....................................................................................*..............................................................................................
        // smlsl v31.2d, v19.2s, v15.2s           // ............................................................................................................*.......................................................................
        // smsubl x28, w29, w8, x28               // ....................................................................................................................*...............................................................
        // smlsl2 v21.2d, v13.4s, v15.4s          // .......................................................................................................................................*............................................
        // smsubl x14, w29, w9, x14               // ................................................................................................................*...................................................................
        // smlsl v27.2d, v19.2s, v16.2s           // ...........................................................................................................*........................................................................
        // smsubl x21, w29, w10, x21              // ...........................................................................................................*........................................................................
        // smlsl2 v22.2d, v13.4s, v16.4s          // ................................................................................................................*...................................................................
        // smsubl x15, w29, w11, x15              // ............................................................................................................*.......................................................................
        // smlsl v23.2d, v19.2s, v17.2s           // .....................................................................................................*..............................................................................
        // smsubl x16, w29, w12, x16              // .....................................................................................*..............................................................................................
        // smlsl2 v24.2d, v13.4s, v17.4s          // .......................................................................................*............................................................................................
        // smsubl x17, w29, w13, x17              // ....................................................................................................*...............................................................................
        // smlsl v21.2d, v14.2s, v15.2s           // ........................................................................................................................................*...........................................
        // smsubl x14, w6, w8, x14                // .....................................................................................................................*..............................................................
        // smlsl2 v27.2d, v20.4s, v15.4s          // ..............................................................................................................*.....................................................................
        // smsubl x21, w6, w9, x21                // ................................................................................................................*...................................................................
        // smlsl v22.2d, v14.2s, v16.2s           // .................................................................................................................*..................................................................
        // smsubl x15, w6, w10, x15               // .............................................................................................................*......................................................................
        // smlsl2 v23.2d, v20.4s, v16.4s          // ......................................................................................................*.............................................................................
        // smsubl x16, w6, w11, x16               // .......................................................................................*............................................................................................
        // smlsl v24.2d, v14.2s, v17.2s           // ........................................................................................*...........................................................................................
        // smsubl x17, w6, w12, x17               // ......................................................................................................*.............................................................................
        // smlsl2 v25.2d, v20.4s, v17.4s          // ........................................................................................................*...........................................................................
        // smsubl x19, w6, w13, x19               // ..................................................................................................*.................................................................................
        // smlsl v27.2d, v20.2s, v15.2s           // ...............................................................................................................*....................................................................
        // smsubl x21, w7, w8, x21                // ......................................................................................................................*.............................................................
        // smlsl2 v22.2d, v14.4s, v15.4s          // .................................................................................................................*..................................................................
        // smsubl x15, w7, w9, x15                // ..................................................................................................................*.................................................................
        // smlsl v23.2d, v20.2s, v16.2s           // .......................................................................................................*............................................................................
        // smsubl x16, w7, w10, x16               // ........................................................................................*...........................................................................................
        // smlsl2 v24.2d, v14.4s, v16.4s          // ..........................................................................................*.........................................................................................
        // smsubl x17, w7, w11, x17               // ..............................................................................................................*.....................................................................
        // smlsl v25.2d, v20.2s, v17.2s           // ..................................................................................................................*.................................................................
        // smsubl x19, w7, w12, x19               // ...................................................................................................*................................................................................
        // smlsl2 v26.2d, v14.4s, v17.4s          // .............................................................................................................*......................................................................
        // smsubl x20, w7, w13, x20               // ........................................................................................*...........................................................................................
        // stp q27, q22, [x0, #368]               // .....................................................................................................................*..............................................................
        // stp x21, x15, [x5, #184]               // ........................................................................................................................*...........................................................
        // stp q23, q24, [x0, #400]               // ...........................................................................................................*........................................................................
        // stp x16, x17, [x5, #200]               // ..................................................................................................................*.................................................................
        // stp q25, q26, [x0, #432]               // ......................................................................................................................*.............................................................
        // stp x19, x20, [x5, #216]               // .....................................................................................................*..............................................................................
        // add v6.4s, v0.4s, v12.4s               // ......................................................................................................*.............................................................................
        // add v7.4s, v1.4s, v13.4s               // .........................................................................................................*..........................................................................
        // add v8.4s, v2.4s, v14.4s               // ..........................................................................................................*.........................................................................
        // add v9.4s, v3.4s, v15.4s               // ...........................................................................................................*........................................................................
        // add v10.4s, v4.4s, v16.4s              // ..............................................................................................................*.....................................................................
        // add v11.4s, v5.4s, v17.4s              // .......................................................................................................*............................................................................
        // ldp q27, q22, [x0, #192]               // ......................................................................................................................*.............................................................
        // ldp x21, x15, [x5, #96]                // .........................................................................................................................*..........................................................
        // ldp q23, q24, [x0, #224]               // ............................................................................................................*.......................................................................
        // ldp x16, x17, [x5, #112]               // ...................................................................................................................*................................................................
        // ldp w1, w2, [x3, #0]                   // .........................................................................................................*..........................................................................
        // ldp w19, w20, [x3, #96]                // ..........................................................................................................*.........................................................................
        // sub w1, w1, w19                        // .............................................................................................................*......................................................................
        // sub w2, w2, w20                        // .............................................................................................................*......................................................................
        // ldp w8, w9, [x3, #8]                   // .......................................................................................................................*............................................................
        // ldp w19, w20, [x3, #104]               // .............................................................................................................................*......................................................
        // sub w8, w8, w19                        // ...............................................................................................................................*....................................................
        // sub w9, w9, w20                        // ................................................................................................................................*...................................................
        // ldp w4, w29, [x3, #16]                 // .....................................................................................................................*..............................................................
        // ldp w19, w20, [x3, #112]               // ....................................................................................................................*...............................................................
        // sub w4, w4, w19                        // ..........................................................................................................................*.........................................................
        // sub w29, w29, w20                      // .........................................................................................................................*..........................................................
        // ldp w10, w11, [x3, #24]                // ...............................................................................................................*....................................................................
        // ldp w19, w20, [x3, #120]               // ..............................................................................................................*.....................................................................
        // sub w10, w10, w19                      // ..................................................................................................................*.................................................................
        // sub w11, w11, w20                      // ...................................................................................................................*................................................................
        // ldp w6, w7, [x3, #32]                  // .......................................................................................................................*............................................................
        // ldp w19, w20, [x3, #128]               // ..........................................................................................................................*.........................................................
        // sub w6, w6, w19                        // ............................................................................................................................*.......................................................
        // sub w7, w7, w20                        // ...........................................................................................................................*........................................................
        // ldp w12, w13, [x3, #40]                // ......................................................................................................*.............................................................................
        // ldp w19, w20, [x3, #136]               // .....................................................................................................*..............................................................................
        // sub w12, w12, w19                      // .........................................................................................................*..........................................................................
        // sub w13, w13, w20                      // ........................................................................................................*...........................................................................
        // ldp q25, q26, [x0, #256]               // ........................................................................................................................*...........................................................
        // ldp x19, x20, [x5, #128]               // ................................................................................................................................*...................................................
        // ext v18.16b, v6.16b, v6.16b, #8        // ................................................................................................................*...................................................................
        // ext v19.16b, v7.16b, v7.16b, #8        // .................................................................................................................*..................................................................
        // ext v20.16b, v8.16b, v8.16b, #8        // ...................................................................................................................*................................................................
        // smlsl v27.2d, v6.2s, v9.2s             // ...................................................................................................................................................*................................
        // smsubl x21, w1, w8, x21                // ...........................................................................................................................................*........................................
        // smlsl2 v22.2d, v18.4s, v9.4s           // ......................................................................................................................................................*.............................
        // smsubl x15, w1, w9, x15                // ............................................................................................................................................*.......................................
        // smlsl v23.2d, v6.2s, v10.2s            // .........................................................................................................................*..........................................................
        // smsubl x16, w1, w10, x16               // ........................................................................................................................*...........................................................
        // smlsl2 v24.2d, v18.4s, v10.4s          // .....................................................................................................................*..............................................................
        // smsubl x17, w1, w11, x17               // .......................................................................................................................*............................................................
        // smlsl v25.2d, v6.2s, v11.2s            // ....................................................................................................................................*...............................................
        // smsubl x19, w1, w12, x19               // ..................................................................................................................................*.................................................
        // smlsl2 v26.2d, v18.4s, v11.4s          // .................................................................................................................................*..................................................
        // smsubl x20, w1, w13, x20               // .......................................................................................................................................*............................................
        // smlsl v22.2d, v18.2s, v9.2s            // .......................................................................................................................................................*............................
        // smsubl x15, w2, w8, x15                // ..............................................................................................................................................*.....................................
        // smlsl2 v23.2d, v6.4s, v9.4s            // ..................................................................................................................................................*.................................
        // smsubl x16, w2, w9, x16                // .............................................................................................................................................*......................................
        // smlsl v24.2d, v18.2s, v10.2s           // ......................................................................................................................*.............................................................
        // smsubl x17, w2, w10, x17               // .........................................................................................................................*..........................................................
        // smlsl2 v25.2d, v6.4s, v10.4s           // .....................................................................................................................................*..............................................
        // smsubl x19, w2, w11, x19               // ..................................................................................................................................*.................................................
        // smlsl v26.2d, v18.2s, v11.2s           // ..................................................................................................................................*.................................................
        // smsubl x20, w2, w12, x20               // .......................................................................................................................................*............................................
        // smlsl2 v28.2d, v6.4s, v11.4s           // ............................................................................................................................*.......................................................
        // smsubl x24, w2, w13, x24               // ..........................................................................................................................*.........................................................
        // smlsl v23.2d, v7.2s, v9.2s             // .....................................................................................................................................................*..............................
        // smsubl x16, w4, w8, x16                // ...............................................................................................................................................*....................................
        // smlsl2 v24.2d, v19.4s, v9.4s           // .................................................................................................................................................*..................................
        // smsubl x17, w4, w9, x17                // ................................................................................................................................................*...................................
        // smlsl v25.2d, v7.2s, v10.2s            // .....................................................................................................................................*..............................................
        // smsubl x19, w4, w10, x19               // ....................................................................................................................................*...............................................
        // smlsl2 v26.2d, v19.4s, v10.4s          // ...................................................................................................................................*................................................
        // smsubl x20, w4, w11, x20               // ........................................................................................................................................*...........................................
        // smlsl v28.2d, v7.2s, v11.2s            // ..............................................................................................................................*.....................................................
        // smsubl x24, w4, w12, x24               // ............................................................................................................................*.......................................................
        // smlsl2 v29.2d, v19.4s, v11.4s          // ...........................................................................................................................*........................................................
        // smsubl x26, w4, w13, x26               // ............................................................................................................................*.......................................................
        // smlsl v24.2d, v19.2s, v9.2s            // ........................................................................................................................................................*...........................
        // smsubl x17, w29, w8, x17               // .................................................................................................................................................*..................................
        // smlsl2 v25.2d, v7.4s, v9.4s            // ...............................................................................................................................................*....................................
        // smsubl x19, w29, w9, x19               // .....................................................................................................................................*..............................................
        // smlsl v26.2d, v19.2s, v10.2s           // ...................................................................................................................................*................................................
        // smsubl x20, w29, w10, x20              // .........................................................................................................................................*..........................................
        // smlsl2 v28.2d, v7.4s, v10.4s           // ......................................................................................................................................*.............................................
        // smsubl x24, w29, w11, x24              // ..............................................................................................................................*.....................................................
        // smlsl v29.2d, v19.2s, v11.2s           // .............................................................................................................................*......................................................
        // smsubl x26, w29, w12, x26              // .............................................................................................................................*......................................................
        // smlsl2 v30.2d, v7.4s, v11.4s           // ...........................................................................................................................*........................................................
        // smsubl x27, w29, w13, x27              // ...........................................................................................................................*........................................................
        // smlsl v25.2d, v8.2s, v9.2s             // .........................................................................................................................................................*..........................
        // smsubl x19, w6, w8, x19                // .....................................................................................................................................*..............................................
        // smlsl2 v26.2d, v20.4s, v9.4s           // ..........................................................................................................................................*.........................................
        // smsubl x20, w6, w9, x20                // ..........................................................................................................................................*.........................................
        // smlsl v28.2d, v8.2s, v10.2s            // ......................................................................................................................................*.............................................
        // smsubl x24, w6, w10, x24               // ...............................................................................................................................*....................................................
        // smlsl2 v29.2d, v20.4s, v10.4s          // ..............................................................................................................................*.....................................................
        // smsubl x26, w6, w11, x26               // ..............................................................................................................................*.....................................................
        // smlsl v30.2d, v8.2s, v11.2s            // ...............................................................................................................................*....................................................
        // smsubl x27, w6, w12, x27               // ...................................................................................................................................*................................................
        // smlsl2 v31.2d, v20.4s, v11.4s          // .......................................................................................................................*............................................................
        // smsubl x28, w6, w13, x28               // .............................................................................................................................*......................................................
        // smlsl v26.2d, v20.2s, v9.2s            // ...........................................................................................................................................*........................................
        // smsubl x20, w7, w8, x20                // ..........................................................................................................................................*.........................................
        // smlsl2 v28.2d, v8.4s, v9.4s            // ............................................................................................................................................*.......................................
        // smsubl x24, w7, w9, x24                // ......................................................................................................................................*.............................................
        // smlsl v29.2d, v20.2s, v10.2s           // .........................................................................................................................................*..........................................
        // smsubl x26, w7, w10, x26               // ......................................................................................................................................*.............................................
        // smlsl2 v30.2d, v8.4s, v10.4s           // ...............................................................................................................................*....................................................
        // smsubl x27, w7, w11, x27               // ...................................................................................................................................*................................................
        // smlsl v31.2d, v20.2s, v11.2s           // ................................................................................................................................*...................................................
        // smsubl x28, w7, w12, x28               // .................................................................................................................................*..................................................
        // smlsl2 v21.2d, v8.4s, v11.4s           // ........................................................................................................................................*...........................................
        // smsubl x14, w7, w13, x14               // ................................................................................................................................*...................................................
        // ldp q6, q7, [x0, #96]                  // .....................................................................................................................................................*..............................
        // ldp x1, x2, [x5, #48]                  // ...............................................................................................................................................*....................................
        // ldp q8, q9, [x0, #128]                 // ............................................................................................................................................................*.......................
        // ldp x4, x29, [x5, #64]                 // ...................................................................................................................................................*................................
        // ldp q10, q11, [x0, #160]               // ..........................................................................................................................................*.........................................
        // ldp x6, x7, [x5, #80]                  // ...........................................................................................................................................*........................................
        // stp q28, q29, [x0, #288]               // .................................................................................................................................................*..................................
        // stp x24, x26, [x5, #144]               // .......................................................................................................................................*............................................
        // stp q30, q31, [x0, #320]               // .................................................................................................................................*..................................................
        // stp x27, x28, [x5, #160]               // ....................................................................................................................................*...............................................
        // str q21, [x0, #352]                    // ............................................................................................................................................*.......................................
        // str x14, [x5, #176]                    // ..................................................................................................................................*.................................................
        // ldp q31, q21, [x0, #64]                // ............................................................................................................................................*.......................................
        // ldp x28, x14, [x5, #32]                // ....................................................................................................................................*...............................................
        // add v31.2d, v31.2d, v10.2d             // ....................................................................................................................................................*...............................
        // add x28, x28, x6                       // ..............................................................................................................................................*.....................................
        // add v21.2d, v21.2d, v11.2d             // ................................................................................................................................................*...................................
        // add x14, x14, x7                       // ..............................................................................................................................................*.....................................
        // add v26.2d, v26.2d, v21.2d             // ..................................................................................................................................................*.................................
        // add x20, x20, x14                      // ...............................................................................................................................................*....................................
        // str q26, [x0, #272]                    // ....................................................................................................................................................*...............................
        // str x20, [x5, #136]                    // ................................................................................................................................................*...................................
        // ldp q26, q28, [x0, #0]                 // ....................................................................................................................................................*...............................
        // ldp x20, x24, [x5, #0]                 // ................................................................................................................................................*...................................
        // ldp q29, q30, [x0, #32]                // ..........................................................................................................................................................*.........................
        // ldp x26, x27, [x5, #16]                // ........................................................................................................................................*...........................................
        // add v26.2d, v26.2d, v6.2d              // .........................................................................................................................................................*..........................
        // add x20, x20, x1                       // ....................................................................................................................................................*...............................
        // add v28.2d, v28.2d, v7.2d              // ..........................................................................................................................................................*.........................
        // add x24, x24, x2                       // .....................................................................................................................................................*..............................
        // add v29.2d, v29.2d, v8.2d              // .................................................................................................................................................................*..................
        // add x26, x26, x4                       // .......................................................................................................................................................*............................
        // add v30.2d, v30.2d, v9.2d              // .................................................................................................................................................................*..................
        // add x27, x27, x29                      // ........................................................................................................................................................*...........................
        // add v27.2d, v27.2d, v26.2d             // ...........................................................................................................................................................*........................
        // add x21, x21, x20                      // .....................................................................................................................................................*..............................
        // add v22.2d, v22.2d, v28.2d             // ..............................................................................................................................................................*.....................
        // add x15, x15, x24                      // ......................................................................................................................................................*.............................
        // add v23.2d, v23.2d, v29.2d             // ...................................................................................................................................................................*................
        // add x16, x16, x26                      // .........................................................................................................................................................*..........................
        // add v24.2d, v24.2d, v30.2d             // ..................................................................................................................................................................*.................
        // add x17, x17, x27                      // .........................................................................................................................................................*..........................
        // add v25.2d, v25.2d, v31.2d             // .............................................................................................................................................................*......................
        // add x19, x19, x28                      // ...................................................................................................................................................*................................
        // ldp w1, w2, [x3, #0]                   // ......................................................................................................................................................*.............................
        // ldp w12, w13, [x3, #48]                // .......................................................................................................................................................*............................
        // sub w1, w1, w12                        // ..........................................................................................................................................................*.........................
        // sub w2, w2, w13                        // ...........................................................................................................................................................*........................
        // ldp w8, w9, [x3, #8]                   // .................................................................................................................................................*..................................
        // ldp w12, w13, [x3, #56]                // ...................................................................................................................................................*................................
        // sub w8, w8, w12                        // ......................................................................................................................................................*.............................
        // sub w9, w9, w13                        // .......................................................................................................................................................*............................
        // ldp w4, w29, [x3, #16]                 // ........................................................................................................................................................*...........................
        // ldp w12, w13, [x3, #64]                // ...........................................................................................................................................................*........................
        // sub w4, w4, w12                        // ...............................................................................................................................................................*....................
        // sub w29, w29, w13                      // ..............................................................................................................................................................*.....................
        // ldp w10, w11, [x3, #24]                // .........................................................................................................................................*..........................................
        // ldp w12, w13, [x3, #72]                // .........................................................................................................................................*..........................................
        // sub w10, w10, w12                      // .............................................................................................................................................*......................................
        // sub w11, w11, w13                      // .............................................................................................................................................*......................................
        // ldp w6, w7, [x3, #32]                  // ..............................................................................................................................................*.....................................
        // ldp w12, w13, [x3, #80]                // .............................................................................................................................................*......................................
        // sub w6, w6, w12                        // ..................................................................................................................................................*.................................
        // sub w7, w7, w13                        // ..................................................................................................................................................*.................................
        // ext v18.16b, v0.16b, v0.16b, #8        // ........................................................................................................................................................*...........................
        // ext v19.16b, v1.16b, v1.16b, #8        // ....................................................................................................................................................................*...............
        // ext v20.16b, v2.16b, v2.16b, #8        // ...........................................................................................................................................*........................................
        // smlsl v26.2d, v0.2s, v3.2s             // ............................................................................................................................................................*.......................
        // smsubl x20, w1, w8, x20                // ............................................................................................................................................................*.......................
        // smlsl2 v28.2d, v18.4s, v3.4s           // .................................................................................................................................................................*..................
        // smsubl x24, w1, w9, x24                // ............................................................................................................................................................*.......................
        // smlsl v28.2d, v18.2s, v3.2s            // ....................................................................................................................................................................*...............
        // smsubl x24, w2, w8, x24                // .............................................................................................................................................................*......................
        // stp q26, q28, [x0, #96]                // ......................................................................................................................................................................*.............
        // stp x20, x24, [x5, #48]                // ...............................................................................................................................................................*....................
        // ldp w12, w13, [x3, #40]                // ................................................................................................................................................................*...................
        // ldp w20, w24, [x3, #88]                // ...............................................................................................................................................................*....................
        // sub w12, w12, w20                      // ....................................................................................................................................................................*...............
        // sub w13, w13, w24                      // ...................................................................................................................................................................*................
        // smlsl v29.2d, v0.2s, v4.2s             // .....................................................................................................................................................................*..............
        // smsubl x26, w1, w10, x26               // ..............................................................................................................................................................*.....................
        // smlsl2 v30.2d, v18.4s, v4.4s           // ..................................................................................................................................................................*.................
        // smsubl x27, w1, w11, x27               // ................................................................................................................................................................*...................
        // smlsl v31.2d, v0.2s, v5.2s             // .............................................................................................................................................................*......................
        // smsubl x28, w1, w12, x28               // ......................................................................................................................................................................*.............
        // smlsl2 v21.2d, v18.4s, v5.4s           // ..........................................................................................................................................................*.........................
        // smsubl x14, w1, w13, x14               // ....................................................................................................................................................................*...............
        // smlsl2 v29.2d, v0.4s, v3.4s            // .....................................................................................................................................................................*..............
        // smsubl x26, w2, w9, x26                // ...............................................................................................................................................................*....................
        // smlsl v30.2d, v18.2s, v4.2s            // ...................................................................................................................................................................*................
        // smsubl x27, w2, w10, x27               // .................................................................................................................................................................*..................
        // smlsl2 v31.2d, v0.4s, v4.4s            // ................................................................................................................................................................*...................
        // smsubl x28, w2, w11, x28               // .......................................................................................................................................................................*............
        // smlsl v21.2d, v18.2s, v5.2s            // ...........................................................................................................................................................*........................
        // smsubl x14, w2, w12, x14               // ......................................................................................................................................................................*.............
        // smlsl2 v27.2d, v0.4s, v5.4s            // .............................................................................................................................................................*......................
        // smsubl x21, w2, w13, x21               // .....................................................................................................................................................................*..............
        // smlsl v29.2d, v1.2s, v3.2s             // .......................................................................................................................................................................*............
        // smsubl x26, w4, w8, x26                // ..................................................................................................................................................................*.................
        // smlsl2 v30.2d, v19.4s, v3.4s           // ......................................................................................................................................................................*.............
        // smsubl x27, w4, w9, x27                // ..................................................................................................................................................................*.................
        // smlsl v31.2d, v1.2s, v4.2s             // ........................................................................................................................................................................*...........
        // smsubl x28, w4, w10, x28               // .........................................................................................................................................................................*..........
        // smlsl2 v21.2d, v19.4s, v4.4s           // .......................................................................................................................................................................*............
        // smsubl x14, w4, w11, x14               // .......................................................................................................................................................................*............
        // smlsl v27.2d, v1.2s, v5.2s             // ..............................................................................................................................................................*.....................
        // smsubl x21, w4, w12, x21               // ........................................................................................................................................................................*...........
        // smlsl2 v22.2d, v19.4s, v5.4s           // ........................................................................................................................................................................*...........
        // smsubl x15, w4, w13, x15               // ........................................................................................................................................................................*...........
        // smlsl v30.2d, v19.2s, v3.2s            // ..........................................................................................................................................................................*.........
        // smsubl x27, w29, w8, x27               // ...................................................................................................................................................................*................
        // smlsl2 v31.2d, v1.4s, v3.4s            // .........................................................................................................................................................................*..........
        // smsubl x28, w29, w9, x28               // .........................................................................................................................................................................*..........
        // smlsl v21.2d, v19.2s, v4.2s            // .........................................................................................................................................................................*..........
        // smsubl x14, w29, w10, x14              // ..........................................................................................................................................................................*.........
        // smlsl2 v27.2d, v1.4s, v4.4s            // ................................................................................................................................................................*...................
        // smsubl x21, w29, w11, x21              // ...........................................................................................................................................................................*........
        // smlsl v22.2d, v19.2s, v5.2s            // ..........................................................................................................................................................................*.........
        // smsubl x15, w29, w12, x15              // ...........................................................................................................................................................................*........
        // smlsl2 v23.2d, v1.4s, v5.4s            // ...........................................................................................................................................................................*........
        // smsubl x16, w29, w13, x16              // ............................................................................................................................................................................*.......
        // smlsl v31.2d, v2.2s, v3.2s             // ...........................................................................................................................................................................*........
        // smsubl x28, w6, w8, x28                // ..........................................................................................................................................................................*.........
        // smlsl2 v21.2d, v20.4s, v3.4s           // ............................................................................................................................................................................*.......
        // smsubl x14, w6, w9, x14                // .............................................................................................................................................................................*......
        // smlsl v27.2d, v2.2s, v4.2s             // ............................................................................................................................................................................*.......
        // smsubl x21, w6, w10, x21               // .............................................................................................................................................................................*......
        // smlsl2 v22.2d, v20.4s, v4.4s           // .............................................................................................................................................................................*......
        // smsubl x15, w6, w11, x15               // ..............................................................................................................................................................................*.....
        // smlsl v23.2d, v2.2s, v5.2s             // .............................................................................................................................................................................*......
        // smsubl x16, w6, w12, x16               // ..............................................................................................................................................................................*.....
        // smlsl2 v24.2d, v20.4s, v5.4s           // ..............................................................................................................................................................................*.....
        // smsubl x17, w6, w13, x17               // ...............................................................................................................................................................................*....
        // smlsl v21.2d, v20.2s, v3.2s            // ..............................................................................................................................................................................*.....
        // smsubl x14, w7, w8, x14                // ...............................................................................................................................................................................*....
        // smlsl2 v27.2d, v2.4s, v3.4s            // ...............................................................................................................................................................................*....
        // smsubl x21, w7, w9, x21                // ................................................................................................................................................................................*...
        // smlsl v22.2d, v20.2s, v4.2s            // ...............................................................................................................................................................................*....
        // smsubl x15, w7, w10, x15               // ................................................................................................................................................................................*...
        // smlsl2 v23.2d, v2.4s, v4.4s            // ................................................................................................................................................................................*...
        // smsubl x16, w7, w11, x16               // .................................................................................................................................................................................*..
        // smlsl v24.2d, v20.2s, v5.2s            // .................................................................................................................................................................................*..
        // smsubl x17, w7, w12, x17               // ..................................................................................................................................................................................*.
        // smlsl2 v25.2d, v2.4s, v5.4s            // .................................................................................................................................................................................*..
        // smsubl x19, w7, w13, x19               // ..................................................................................................................................................................................*.
        // stp q29, q30, [x0, #128]               // ............................................................................................................................................................................*.......
        // stp x26, x27, [x5, #64]                // .....................................................................................................................................................................*..............
        // stp q31, q21, [x0, #160]               // .................................................................................................................................................................................*..
        // stp x28, x14, [x5, #80]                // ................................................................................................................................................................................*...
        // stp q27, q22, [x0, #192]               // ..................................................................................................................................................................................*.
        // stp x21, x15, [x5, #96]                // ..................................................................................................................................................................................*.
        // stp q23, q24, [x0, #224]               // ...................................................................................................................................................................................*
        // stp x16, x17, [x5, #112]               // ...................................................................................................................................................................................*
        // str q25, [x0, #256]                    // ...................................................................................................................................................................................*
        // str x19, [x5, #128]                    // ...................................................................................................................................................................................*

        slothy_zone40_end:
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
.text
.p2align 5
.Lwk_local_difference_pack:
    stp x19, x20, [sp, #-32]!
    str x21, [sp, #16]
    mov x19, x4
    mov x20, x3
    sub x3, x0, #512
    adr x21, .Lwk_difference_radix
    mov x4, #0
    ldp q30, q31, [x21]
    mov x9, #0
    mov x10, #0
    movi v0.4s, #0
    mov x12, #0
    ldr q16, [x20, #128]
    sub x29, x1, #1, lsl #12
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    add x28, x29, #560
    ldp x5, x26, [x28, #0]
    ldr q17, [x19, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v17.4s
    sub x8, x5, x11
    srshl v1.4s, v16.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q16, [x20, #272]
    ldr q17, [x19, #272]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    sub v16.4s, v16.4s, v17.4s
    sub x5, x26, x6
    srshl v2.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ldr q16, [x20, #416]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q17, [x19, #416]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v17.4s
    add x14, x6, x8, asr #28
    srshl v3.4s, v16.4s, v30.4s
    ldp x6, x11, [x29, #32]
    ldp x5, x26, [x28, #16]
    movi v4.4s, #0
    sub x5, x5, x6
    ldr q16, [x19, #704]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q17, [x20, #704]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v17.4s
    srshl v5.4s, v16.4s, v30.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    ldr q16, [x19, #848]
    ldr q17, [x20, #848]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v16.4s, v17.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v6.4s, v16.4s, v30.4s
    add x6, x6, x5, lsl #29
    ldr q16, [x19, #992]
    add x16, x6, x8, asr #28
    ldr q17, [x20, #992]
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    sub v16.4s, v16.4s, v17.4s
    add x10, x14, x10, asr #57
    srshl v7.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #57
    ldp x7, x17, [x3, #0]
    adds x7, x7, x4
    ldr q16, [x20, #0]
    ubfx x4, x10, #7, #50
    ldr q24, [x19, #0]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #50
    sub v16.4s, v16.4s, v24.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #0]
    ubfx x4, x10, #14, #43
    srshl v8.4s, v16.4s, v30.4s
    add x10, x16, x10, asr #57
    ext v25.16b, v0.16b, v8.16b, #12
    orr x4, x4, x10, lsl #43
    ldp x7, x17, [x3, #16]
    adcs x7, x7, x4
    add v0.4s, v16.4s, v25.4s
    ubfx x4, x10, #21, #36
    mls v0.4s, v8.4s, v31.4s
    ldp x6, x11, [x29, #64]
    ldp x5, x26, [x28, #32]
    str q0, [x20, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q17, [x20, #144]
    sub x8, x5, x11
    ldr q24, [x19, #144]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v17.4s, v17.4s, v24.4s
    add x13, x6, x9, asr #28
    srshl v9.4s, v17.4s, v30.4s
    ldp x6, x12, [x29, #80]
    ext v25.16b, v1.16b, v9.16b, #12
    sub x5, x26, x6
    add v1.4s, v17.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v1.4s, v9.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q1, [x20, #144]
    add x6, x6, x5, lsl #29
    ldr q18, [x20, #288]
    add x14, x6, x8, asr #28
    ldr q24, [x19, #288]
    ldp x6, x11, [x29, #96]
    ldp x5, x26, [x28, #48]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    str q2, [x20, #288]
    sub x5, x26, x6
    ldr q19, [x20, #432]
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #432]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v11.4s, v19.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    add v3.4s, v19.4s, v25.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #16]
    mls v3.4s, v11.4s, v31.4s
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    str q3, [x20, #432]
    orr x4, x4, x10, lsl #29
    sub v21.4s, v1.4s, v0.4s
    ldp x7, x17, [x3, #32]
    adcs x7, x7, x4
    ubfx x4, x10, #35, #22
    sub v22.4s, v3.4s, v2.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    sub v23.4s, v2.4s, v0.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #32]
    sub v24.4s, v3.4s, v1.4s
    ubfx x4, x10, #42, #15
    add x10, x16, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #15
    ldp x7, x17, [x3, #48]
    adcs x7, x7, x4
    str q21, [x20, #1152]
    ubfx x4, x10, #49, #8
    str q22, [x20, #1296]
    ldp x6, x11, [x29, #128]
    ldp x5, x26, [x28, #64]
    str q23, [x20, #1440]
    sub x5, x5, x6
    str q24, [x20, #1584]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q25, [x20, #1728]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q16, [x19, #576]
    ldr q24, [x20, #576]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    sub v16.4s, v16.4s, v24.4s
    srshl v12.4s, v16.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v4.16b, v12.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v16.4s, v12.4s, v31.4s
    add x14, x6, x8, asr #28
    str q16, [x20, #576]
    ldp x6, x11, [x29, #160]
    ldp x5, x26, [x28, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    addp v0.4s, v0.4s, v16.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    str q0, [x25, #0]
    ldr q17, [x19, #720]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #720]
    sub x9, x5, x12
    sub v17.4s, v17.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    add x10, x13, x10, asr #57
    add v17.4s, v17.4s, v25.4s
    orr x4, x4, x10, lsl #8
    adcs x17, x17, x4
    stp x7, x17, [x3, #48]
    mls v17.4s, v13.4s, v31.4s
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    str q17, [x20, #720]
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    ldp x7, x17, [x3, #64]
    adcs x7, x7, x4
    addp v1.4s, v1.4s, v17.4s
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x17, x17, x4
    stp x7, x17, [x3, #64]
    ubfx x4, x10, #13, #44
    str q1, [x25, #144]
    ldp x6, x11, [x29, #192]
    ldp x5, x26, [x28, #96]
    ldr q18, [x19, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #864]
    sub x8, x5, x11
    sub v18.4s, v18.4s, v24.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    add v18.4s, v18.4s, v25.4s
    sub x5, x26, x6
    mls v18.4s, v14.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q18, [x20, #864]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x29, #224]
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x25, #288]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q19, [x19, #1008]
    ldr q24, [x20, #1008]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    sub v19.4s, v19.4s, v24.4s
    srshl v15.4s, v19.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v7.16b, v15.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v19.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v19.4s, v15.4s, v31.4s
    add x16, x6, x8, asr #28
    str q19, [x20, #1008]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #44
    ldp x7, x17, [x3, #80]
    adcs x7, x7, x4
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    addp v3.4s, v3.4s, v19.4s
    orr x4, x4, x10, lsl #37
    adcs x17, x17, x4
    stp x7, x17, [x3, #80]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q3, [x25, #432]
    ldp x7, x17, [x3, #96]
    adcs x7, x7, x4
    sub v21.4s, v17.4s, v16.4s
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #23
    sub v23.4s, v18.4s, v16.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #96]
    ubfx x4, x10, #41, #16
    sub v24.4s, v19.4s, v17.4s
    ldp x6, x11, [x29, #256]
    ldp x5, x26, [x28, #128]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x20, #1872]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q22, [x20, #2016]
    and x5, x8, #0xfffffff
    str q23, [x20, #2160]
    add x6, x6, x5, lsl #29
    str q24, [x20, #2304]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    str q25, [x20, #2448]
    sub v21.4s, v1.4s, v0.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #576]
    add x14, x6, x8, asr #28
    sub v21.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #288]
    add x28, x2, #576
    ldp x5, x26, [x28, #-432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q21, [x25, #720]
    and x5, x8, #0xfffffff
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    str q21, [x25, #864]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q21, [x25, #1008]
    add x10, x13, x10, asr #57
    ldr q16, [x20, #16]
    orr x4, x4, x10, lsl #16
    ldp x7, x17, [x3, #112]
    adcs x7, x7, x4
    ldr q24, [x19, #16]
    ubfx x4, x10, #48, #9
    sub v16.4s, v16.4s, v24.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #9
    srshl v0.4s, v16.4s, v30.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #112]
    ubfx x4, x10, #55, #2
    ext v25.16b, v8.16b, v0.16b, #12
    add x10, x15, x10, asr #57
    add v8.4s, v16.4s, v25.4s
    bfi x4, x10, #2, #57
    add x10, x16, x10, asr #57
    mls v8.4s, v0.4s, v31.4s
    orr x4, x4, x10, lsl #59
    str q8, [x20, #16]
    ldp x7, x17, [x3, #128]
    adcs x7, x7, x4
    ubfx x4, x10, #5, #52
    ldr q17, [x20, #160]
    ldp x6, x11, [x1, #320]
    ldp x5, x26, [x28, #-416]
    ldr q24, [x19, #160]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v1.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v25.16b, v9.16b, v1.16b, #12
    add v9.4s, v17.4s, v25.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    mls v9.4s, v1.4s, v31.4s
    str q9, [x20, #160]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q18, [x20, #304]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q24, [x19, #304]
    add x6, x6, x5, lsl #29
    sub v18.4s, v18.4s, v24.4s
    add x14, x6, x8, asr #28
    srshl v2.4s, v18.4s, v30.4s
    ldp x6, x11, [x1, #352]
    ext v25.16b, v10.16b, v2.16b, #12
    ldp x5, x26, [x28, #-400]
    sub x5, x5, x6
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    mls v10.4s, v2.4s, v31.4s
    and x5, x8, #0xfffffff
    str q10, [x20, #304]
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #448]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    ldr q24, [x19, #448]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    srshl v3.4s, v19.4s, v30.4s
    sub x9, x5, x12
    ext v25.16b, v11.16b, v3.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v11.4s, v19.4s, v25.4s
    add x16, x6, x8, asr #28
    mls v11.4s, v3.4s, v31.4s
    add x10, x13, x10, asr #57
    str q11, [x20, #448]
    orr x4, x4, x10, lsl #52
    adcs x17, x17, x4
    stp x7, x17, [x3, #128]
    sub v21.4s, v9.4s, v8.4s
    ubfx x4, x10, #12, #45
    add x10, x14, x10, asr #57
    sub v22.4s, v11.4s, v10.4s
    orr x4, x4, x10, lsl #45
    sub v23.4s, v10.4s, v8.4s
    ldp x7, x17, [x3, #144]
    adcs x7, x7, x4
    ubfx x4, x10, #19, #38
    sub v24.4s, v11.4s, v9.4s
    add x10, x15, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #38
    adcs x17, x17, x4
    stp x7, x17, [x3, #144]
    str q21, [x20, #1168]
    ubfx x4, x10, #26, #31
    add x10, x16, x10, asr #57
    str q22, [x20, #1312]
    orr x4, x4, x10, lsl #31
    str q23, [x20, #1456]
    ldp x7, x17, [x3, #160]
    adcs x7, x7, x4
    ubfx x4, x10, #33, #24
    str q24, [x20, #1600]
    ldp x6, x11, [x1, #384]
    str q25, [x20, #1744]
    ldp x5, x26, [x28, #-384]
    sub x5, x5, x6
    ldr q16, [x19, #592]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #592]
    and x5, x8, #0xfffffff
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v4.4s, v16.4s, v30.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    ext v25.16b, v12.16b, v4.16b, #12
    add v16.4s, v16.4s, v25.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mls v16.4s, v4.4s, v31.4s
    sub x9, x5, x12
    str q16, [x20, #592]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    addp v8.4s, v8.4s, v16.4s
    ldp x5, x26, [x28, #-368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q8, [x25, #16]
    add x6, x6, x5, lsl #29
    ldr q17, [x19, #736]
    add x15, x6, x9, asr #28
    ldr q24, [x20, #736]
    ldp x6, x12, [x1, #432]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x9, x5, x12
    ext v25.16b, v13.16b, v5.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v5.4s, v31.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q17, [x20, #736]
    orr x4, x4, x10, lsl #24
    adcs x17, x17, x4
    stp x7, x17, [x3, #160]
    ubfx x4, x10, #40, #17
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v9.4s, v9.4s, v17.4s
    ldp x7, x17, [x3, #176]
    adcs x7, x7, x4
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x17, x17, x4
    stp x7, x17, [x3, #176]
    str q9, [x25, #160]
    ubfx x4, x10, #54, #3
    ldr q18, [x19, #880]
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    ldr q24, [x20, #880]
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #-352]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v6.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v14.16b, v6.16b, #12
    and x5, x8, #0xfffffff
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v18.4s, v6.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str q18, [x20, #880]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v10.4s, v10.4s, v18.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    str q10, [x25, #304]
    ldp x5, x26, [x28, #-336]
    sub x5, x5, x6
    ldr q19, [x19, #1024]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #1024]
    and x5, x8, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    add x15, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    ldp x6, x12, [x1, #496]
    add v19.4s, v19.4s, v25.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mls v19.4s, v7.4s, v31.4s
    sub x9, x5, x12
    str q19, [x20, #1024]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    addp v11.4s, v11.4s, v19.4s
    orr x4, x4, x10, lsl #60
    ldp x7, x17, [x3, #192]
    adcs x7, x7, x4
    ubfx x4, x10, #4, #53
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q11, [x25, #448]
    adcs x17, x17, x4
    stp x7, x17, [x3, #192]
    ubfx x4, x10, #11, #46
    sub v21.4s, v17.4s, v16.4s
    add x10, x15, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #46
    ldp x7, x17, [x3, #208]
    adcs x7, x7, x4
    sub v23.4s, v18.4s, v16.4s
    ubfx x4, x10, #18, #39
    sub v24.4s, v19.4s, v17.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v25.4s, v22.4s, v21.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #208]
    ubfx x4, x10, #25, #32
    str q21, [x20, #1888]
    add x1, x1, #512
    str q22, [x20, #2032]
    ldp x6, x11, [x1, #0]
    ldp x5, x26, [x28, #-320]
    str q23, [x20, #2176]
    sub x5, x5, x6
    str q24, [x20, #2320]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q25, [x20, #2464]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v9.4s, v8.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x26, x6
    str q21, [x25, #592]
    add x6, x6, x11, lsl #1
    sub v21.4s, v11.4s, v10.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    str q21, [x25, #736]
    ldp x6, x11, [x1, #32]
    ldp x5, x26, [x28, #-304]
    sub v21.4s, v10.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    str q21, [x25, #1024]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q16, [x20, #32]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #32]
    add x16, x6, x8, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x13, x10, asr #57
    srshl v8.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #32
    ldp x7, x17, [x3, #224]
    adcs x7, x7, x4
    ext v25.16b, v0.16b, v8.16b, #12
    ubfx x4, x10, #32, #25
    add x10, x14, x10, asr #57
    add v0.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #25
    mls v0.4s, v8.4s, v31.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #224]
    ubfx x4, x10, #39, #18
    str q0, [x20, #32]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #18
    ldr q17, [x20, #176]
    ldp x7, x17, [x3, #240]
    adcs x7, x7, x4
    ldr q24, [x19, #176]
    ubfx x4, x10, #46, #11
    add x10, x16, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #11
    srshl v9.4s, v17.4s, v30.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #240]
    ubfx x4, x10, #53, #4
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #64]
    ldp x5, x26, [x28, #-288]
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x20, #176]
    and x5, x8, #0xfffffff
    ldr q18, [x20, #320]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #320]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v18.4s, v18.4s, v24.4s
    srshl v10.4s, v18.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v2.16b, v10.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v2.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v2.4s, v10.4s, v31.4s
    add x14, x6, x8, asr #28
    str q2, [x20, #320]
    ldp x6, x11, [x1, #96]
    ldr q19, [x20, #464]
    ldp x5, x26, [x28, #-272]
    sub x5, x5, x6
    ldr q24, [x19, #464]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v19.4s, v24.4s
    and x5, x8, #0xfffffff
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v3.16b, v11.16b, #12
    add x15, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    ldp x6, x12, [x1, #112]
    mls v3.4s, v11.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q3, [x20, #464]
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x16, x6, x8, asr #28
    sub v23.4s, v2.4s, v0.4s
    add x10, x13, x10, asr #57
    sub v24.4s, v3.4s, v1.4s
    bfi x4, x10, #4, #57
    add x10, x14, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #61
    str q21, [x20, #1184]
    ldp x7, x17, [x3, #256]
    adcs x7, x7, x4
    ubfx x4, x10, #3, #54
    str q22, [x20, #1328]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #54
    str q23, [x20, #1472]
    adcs x17, x17, x4
    stp x7, x17, [x3, #256]
    str q24, [x20, #1616]
    ubfx x4, x10, #10, #47
    add x10, x16, x10, asr #57
    str q25, [x20, #1760]
    orr x4, x4, x10, lsl #47
    ldr q16, [x19, #608]
    ldp x7, x17, [x3, #272]
    adcs x7, x7, x4
    ubfx x4, x10, #17, #40
    ldr q24, [x20, #608]
    ldp x6, x11, [x1, #128]
    ldp x5, x26, [x28, #-256]
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x6
    srshl v12.4s, v16.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v4.16b, v12.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v16.4s, v16.4s, v25.4s
    mls v16.4s, v12.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    str q16, [x20, #608]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    addp v0.4s, v0.4s, v16.4s
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    str q0, [x25, #32]
    ldp x5, x26, [x28, #-240]
    sub x5, x5, x6
    ldr q17, [x19, #752]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #752]
    and x5, x8, #0xfffffff
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    ext v25.16b, v5.16b, v13.16b, #12
    add v17.4s, v17.4s, v25.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mls v17.4s, v13.4s, v31.4s
    sub x9, x5, x12
    str q17, [x20, #752]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    addp v1.4s, v1.4s, v17.4s
    orr x4, x4, x10, lsl #40
    adcs x17, x17, x4
    stp x7, x17, [x3, #272]
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    str q1, [x25, #176]
    ldp x7, x17, [x3, #288]
    adcs x7, x7, x4
    ubfx x4, x10, #31, #26
    ldr q18, [x19, #896]
    add x10, x15, x10, asr #57
    ldr q24, [x20, #896]
    orr x4, x4, x10, lsl #26
    adcs x17, x17, x4
    stp x7, x17, [x3, #288]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #38, #19
    add x10, x16, x10, asr #57
    srshl v14.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #19
    ext v25.16b, v6.16b, v14.16b, #12
    ldp x7, x17, [x3, #304]
    adcs x7, x7, x4
    ubfx x4, x10, #45, #12
    add v18.4s, v18.4s, v25.4s
    ldp x6, x11, [x1, #192]
    mls v18.4s, v14.4s, v31.4s
    ldp x5, x26, [x28, #-224]
    sub x5, x5, x6
    str q18, [x20, #896]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    addp v2.4s, v2.4s, v18.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q2, [x25, #320]
    sub x9, x5, x12
    ldr q19, [x19, #1040]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #1040]
    add x14, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    ldp x6, x11, [x1, #224]
    srshl v15.4s, v19.4s, v30.4s
    ldp x5, x26, [x28, #-208]
    sub x5, x5, x6
    ext v25.16b, v7.16b, v15.16b, #12
    add x6, x6, x12, lsl #1
    add v19.4s, v19.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q19, [x20, #1040]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x25, #464]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v21.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #12
    adcs x17, x17, x4
    stp x7, x17, [x3, #304]
    sub v22.4s, v19.4s, v18.4s
    ubfx x4, x10, #52, #5
    sub v23.4s, v18.4s, v16.4s
    add x10, x14, x10, asr #57
    bfi x4, x10, #5, #57
    sub v24.4s, v19.4s, v17.4s
    add x10, x15, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #62
    ldp x7, x17, [x3, #320]
    adcs x7, x7, x4
    str q21, [x20, #1904]
    ubfx x4, x10, #2, #55
    add x10, x16, x10, asr #57
    str q22, [x20, #2048]
    orr x4, x4, x10, lsl #55
    str q23, [x20, #2192]
    adcs x17, x17, x4
    stp x7, x17, [x3, #320]
    ubfx x4, x10, #9, #48
    str q24, [x20, #2336]
    ldp x6, x11, [x1, #256]
    ldp x5, x26, [x28, #-192]
    str q25, [x20, #2480]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #608]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub v21.4s, v3.4s, v2.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x25, #752]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v2.4s, v0.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x26, [x28, #-176]
    sub x5, x5, x6
    str q21, [x25, #896]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v21.4s, v3.4s, v1.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1040]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    ldr q16, [x20, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #48]
    sub x9, x5, x12
    sub v16.4s, v16.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    add v8.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #48
    ldp x7, x17, [x3, #336]
    adcs x7, x7, x4
    mls v8.4s, v0.4s, v31.4s
    ubfx x4, x10, #16, #41
    str q8, [x20, #48]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q17, [x20, #192]
    adcs x17, x17, x4
    stp x7, x17, [x3, #336]
    ubfx x4, x10, #23, #34
    ldr q24, [x19, #192]
    add x10, x15, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #34
    ldp x7, x17, [x3, #352]
    adcs x7, x7, x4
    srshl v1.4s, v17.4s, v30.4s
    ubfx x4, x10, #30, #27
    ext v25.16b, v9.16b, v1.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #27
    add v9.4s, v17.4s, v25.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #352]
    ubfx x4, x10, #37, #20
    mls v9.4s, v1.4s, v31.4s
    ldp x6, x11, [x1, #320]
    str q9, [x20, #192]
    ldp x5, x26, [x28, #-160]
    sub x5, x5, x6
    ldr q18, [x20, #336]
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #336]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v18.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v10.16b, v2.16b, #12
    ldp x6, x12, [x1, #336]
    add v10.4s, v18.4s, v25.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mls v10.4s, v2.4s, v31.4s
    sub x9, x5, x12
    str q10, [x20, #336]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #480]
    ldr q24, [x19, #480]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub v19.4s, v19.4s, v24.4s
    ldp x5, x26, [x28, #-144]
    sub x5, x5, x6
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x12, lsl #1
    ext v25.16b, v11.16b, v3.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v11.4s, v3.4s, v31.4s
    add x15, x6, x9, asr #28
    str q11, [x20, #480]
    ldp x6, x12, [x1, #368]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x26, x6
    sub v22.4s, v11.4s, v10.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v10.4s, v8.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v24.4s, v11.4s, v9.4s
    sub v25.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x20, #1200]
    orr x4, x4, x10, lsl #20
    str q22, [x20, #1344]
    ldp x7, x17, [x3, #368]
    adcs x7, x7, x4
    ubfx x4, x10, #44, #13
    str q23, [x20, #1488]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    str q24, [x20, #1632]
    adcs x17, x17, x4
    stp x7, x17, [x3, #368]
    str q25, [x20, #1776]
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    ldr q16, [x19, #624]
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    ldr q24, [x20, #624]
    orr x4, x4, x10, lsl #63
    sub v16.4s, v16.4s, v24.4s
    ldp x7, x17, [x3, #384]
    adcs x7, x7, x4
    ubfx x4, x10, #1, #56
    srshl v4.4s, v16.4s, v30.4s
    ldp x6, x11, [x1, #384]
    ext v25.16b, v12.16b, v4.16b, #12
    ldp x5, x26, [x28, #-128]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    mls v16.4s, v4.4s, v31.4s
    and x5, x8, #0xfffffff
    str q16, [x20, #624]
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    addp v8.4s, v8.4s, v16.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q8, [x25, #48]
    add x14, x6, x8, asr #28
    ldr q17, [x19, #768]
    ldp x6, x11, [x1, #416]
    ldr q24, [x20, #768]
    ldp x5, x26, [x28, #-112]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v25.16b, v13.16b, v5.16b, #12
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    add x15, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    ldp x6, x12, [x1, #432]
    str q17, [x20, #768]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    addp v9.4s, v9.4s, v17.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x17, x17, x4
    stp x7, x17, [x3, #384]
    str q9, [x25, #192]
    ubfx x4, x10, #8, #49
    ldr q18, [x19, #912]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldr q24, [x20, #912]
    ldp x7, x17, [x3, #400]
    adcs x7, x7, x4
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #15, #42
    add x10, x15, x10, asr #57
    srshl v6.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #42
    adcs x17, x17, x4
    stp x7, x17, [x3, #400]
    ext v25.16b, v14.16b, v6.16b, #12
    ubfx x4, x10, #22, #35
    add v18.4s, v18.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #35
    mls v18.4s, v6.4s, v31.4s
    ldp x7, x17, [x3, #416]
    adcs x7, x7, x4
    str q18, [x20, #912]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #-96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v10.4s, v10.4s, v18.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q10, [x25, #336]
    ldp x6, x12, [x1, #464]
    ldr q19, [x19, #1056]
    sub x5, x26, x6
    ldr q24, [x20, #1056]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v19.4s, v19.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    add v19.4s, v19.4s, v25.4s
    ldp x5, x26, [x28, #-80]
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1056]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    ldp x6, x12, [x1, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q11, [x25, #480]
    and x5, x9, #0xfffffff
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v19.4s, v18.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v23.4s, v18.4s, v16.4s
    orr x4, x4, x10, lsl #28
    sub v24.4s, v19.4s, v17.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #416]
    ubfx x4, x10, #36, #21
    sub v25.4s, v22.4s, v21.4s
    add x10, x14, x10, asr #57
    str q21, [x20, #1920]
    orr x4, x4, x10, lsl #21
    ldp x7, x17, [x3, #432]
    adcs x7, x7, x4
    str q22, [x20, #2064]
    ubfx x4, x10, #43, #14
    add x10, x15, x10, asr #57
    str q23, [x20, #2208]
    orr x4, x4, x10, lsl #14
    str q24, [x20, #2352]
    adcs x17, x17, x4
    stp x7, x17, [x3, #432]
    ubfx x4, x10, #50, #7
    str q25, [x20, #2496]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #7
    sub v21.4s, v9.4s, v8.4s
    ldp x7, x17, [x3, #448]
    adcs x7, x7, x4
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q21, [x25, #624]
    ldp x5, x26, [x28, #-64]
    sub x5, x5, x6
    sub v21.4s, v11.4s, v10.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #768]
    add x13, x6, x9, asr #28
    sub v21.4s, v10.4s, v8.4s
    ldp x6, x12, [x1, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x25, #912]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v11.4s, v9.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    str q21, [x25, #1056]
    ldp x5, x26, [x28, #-48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #64]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x19, #64]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    ldp x6, x12, [x1, #48]
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    add v0.4s, v16.4s, v25.4s
    sub x9, x5, x12
    mls v0.4s, v8.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q0, [x20, #64]
    ldr q17, [x20, #208]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q24, [x19, #208]
    bfi x4, x10, #0, #57
    add x10, x14, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #57
    srshl v9.4s, v17.4s, v30.4s
    adcs x17, x17, x4
    stp x7, x17, [x3, #448]
    ubfx x4, x10, #7, #50
    ext v25.16b, v1.16b, v9.16b, #12
    add x10, x15, x10, asr #57
    add v1.4s, v17.4s, v25.4s
    orr x4, x4, x10, lsl #50
    ldp x7, x17, [x3, #464]
    adcs x7, x7, x4
    mls v1.4s, v9.4s, v31.4s
    ubfx x4, x10, #14, #43
    add x10, x16, x10, asr #57
    str q1, [x20, #208]
    orr x4, x4, x10, lsl #43
    ldr q18, [x20, #352]
    adcs x17, x17, x4
    stp x7, x17, [x3, #464]
    ubfx x4, x10, #21, #36
    ldr q24, [x19, #352]
    ldp x6, x11, [x1, #64]
    ldp x5, x26, [x28, #-32]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    and x5, x8, #0xfffffff
    add v2.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v2.4s, v10.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    str q2, [x20, #352]
    ldr q19, [x20, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #496]
    sub x9, x5, x12
    sub v19.4s, v19.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v11.4s, v19.4s, v30.4s
    add x14, x6, x8, asr #28
    ext v25.16b, v3.16b, v11.16b, #12
    ldp x6, x11, [x1, #96]
    add v3.4s, v19.4s, v25.4s
    ldp x5, x26, [x28, #-16]
    sub x5, x5, x6
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x20, #496]
    and x5, x8, #0xfffffff
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x15, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    ldp x6, x12, [x1, #112]
    sub v24.4s, v3.4s, v1.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x9, x5, x12
    str q21, [x20, #1216]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q22, [x20, #1360]
    str q23, [x20, #1504]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q24, [x20, #1648]
    orr x4, x4, x10, lsl #36
    ldp x7, x17, [x3, #480]
    adcs x7, x7, x4
    str q25, [x20, #1792]
    ubfx x4, x10, #28, #29
    ldr q16, [x19, #640]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldr q24, [x20, #640]
    adcs x17, x17, x4
    stp x7, x17, [x3, #480]
    ubfx x4, x10, #35, #22
    sub v16.4s, v16.4s, v24.4s
    add x10, x15, x10, asr #57
    srshl v12.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #22
    ldp x7, x17, [x3, #496]
    adcs x7, x7, x4
    ext v25.16b, v4.16b, v12.16b, #12
    ubfx x4, x10, #42, #15
    add v16.4s, v16.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    mls v16.4s, v12.4s, v31.4s
    adcs x17, x17, x4
    cset x24, cs
    stp x7, x17, [x3, #496]
    ubfx x4, x10, #49, #8
    str q16, [x20, #640]
    ldp x6, x11, [x1, #128]
    ldp x5, x26, [x28, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v0.4s, v0.4s, v16.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q0, [x25, #64]
    ldp x6, x12, [x1, #144]
    ldr q17, [x19, #784]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #784]
    sub x9, x5, x12
    sub v17.4s, v17.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    ext v25.16b, v5.16b, v13.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    add v17.4s, v17.4s, v25.4s
    ldp x5, x26, [x28, #16]
    sub x5, x5, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q17, [x20, #784]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    ldp x6, x12, [x1, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x25, #208]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q18, [x19, #928]
    ldr q24, [x20, #928]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v18.4s, v18.4s, v24.4s
    orr x4, x4, x10, lsl #8
    srshl v14.4s, v18.4s, v30.4s
    ldp x7, x17, [x3, #0]
    str x4, [x0, #512]
    adcs x7, x7, x4
    ubfx x4, x10, #56, #1
    ext v25.16b, v6.16b, v14.16b, #12
    add x10, x14, x10, asr #57
    bfi x4, x10, #1, #57
    add v18.4s, v18.4s, v25.4s
    add x10, x15, x10, asr #57
    mls v18.4s, v14.4s, v31.4s
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    adcs x17, x17, x4
    stp x7, x17, [x0, #0]
    str q18, [x20, #928]
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    ldp x7, x17, [x3, #16]
    str x4, [x0, #528]
    adcs x7, x7, x4
    ubfx x4, x10, #13, #44
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x1, #192]
    ldp x5, x26, [x28, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x25, #352]
    and x5, x8, #0xfffffff
    ldr q19, [x19, #1072]
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #1072]
    add x13, x6, x9, asr #28
    sub v19.4s, v19.4s, v24.4s
    ldp x6, x12, [x1, #208]
    srshl v15.4s, v19.4s, v30.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v7.16b, v15.16b, #12
    sub x9, x5, x12
    add v19.4s, v19.4s, v25.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    mls v19.4s, v15.4s, v31.4s
    str q19, [x20, #1072]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x26, [x28, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    str q3, [x25, #496]
    ldp x6, x12, [x1, #240]
    sub v21.4s, v17.4s, v16.4s
    sub x5, x26, x6
    sub v22.4s, v19.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v18.4s, v16.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x20, #1936]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    adcs x17, x17, x4
    stp x7, x17, [x0, #16]
    str q22, [x20, #2080]
    ubfx x4, x10, #20, #37
    str q23, [x20, #2224]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q24, [x20, #2368]
    ldp x7, x17, [x3, #32]
    str x4, [x0, #544]
    adcs x7, x7, x4
    str q25, [x20, #2512]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    sub v21.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    adcs x17, x17, x4
    stp x7, x17, [x0, #32]
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q21, [x25, #640]
    ldp x7, x17, [x3, #48]
    str x4, [x0, #560]
    adcs x7, x7, x4
    sub v21.4s, v3.4s, v2.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x26, [x28, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x25, #784]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    str q21, [x25, #928]
    sub x5, x26, x6
    sub v21.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1072]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldr q16, [x20, #80]
    ldp x5, x26, [x28, #80]
    ldr q24, [x19, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v8.16b, v0.16b, #12
    add x15, x6, x9, asr #28
    add v8.4s, v16.4s, v25.4s
    ldp x6, x12, [x1, #304]
    mls v8.4s, v0.4s, v31.4s
    sub x5, x26, x6
    str q8, [x20, #80]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q17, [x20, #224]
    and x5, x9, #0xfffffff
    ldr q24, [x19, #224]
    add x6, x6, x5, lsl #29
    sub v17.4s, v17.4s, v24.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    srshl v1.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #16
    ext v25.16b, v9.16b, v1.16b, #12
    str x4, [x0, #568]
    adcs x17, x17, x4
    stp x7, x17, [x0, #48]
    ubfx x4, x10, #48, #9
    add v9.4s, v17.4s, v25.4s
    add x10, x14, x10, asr #57
    mls v9.4s, v1.4s, v31.4s
    orr x4, x4, x10, lsl #9
    ldp x7, x17, [x3, #64]
    str x4, [x0, #576]
    adcs x7, x7, x4
    str q9, [x20, #224]
    ubfx x4, x10, #55, #2
    add x10, x15, x10, asr #57
    ldr q18, [x20, #368]
    bfi x4, x10, #2, #57
    ldr q24, [x19, #368]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #59
    sub v18.4s, v18.4s, v24.4s
    str x4, [x0, #584]
    adcs x17, x17, x4
    stp x7, x17, [x0, #64]
    ubfx x4, x10, #5, #52
    srshl v2.4s, v18.4s, v30.4s
    ldp x6, x11, [x1, #320]
    ext v25.16b, v10.16b, v2.16b, #12
    ldp x5, x26, [x28, #96]
    sub x5, x5, x6
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x12, lsl #1
    mls v10.4s, v2.4s, v31.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q10, [x20, #368]
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #512]
    add x13, x6, x9, asr #28
    ldr q24, [x19, #512]
    ldp x6, x12, [x1, #336]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x26, x6
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v11.16b, v3.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    str q11, [x20, #512]
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v11.4s, v10.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v23.4s, v10.4s, v8.4s
    add x6, x6, x5, lsl #29
    sub v24.4s, v11.4s, v9.4s
    add x15, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #368]
    str q21, [x20, #1232]
    sub x5, x26, x6
    str q22, [x20, #1376]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q23, [x20, #1520]
    and x5, x9, #0xfffffff
    str q24, [x20, #1664]
    add x6, x6, x5, lsl #29
    str q25, [x20, #1808]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q16, [x19, #656]
    orr x4, x4, x10, lsl #52
    ldr q24, [x20, #656]
    ldp x7, x17, [x3, #80]
    str x4, [x0, #592]
    adcs x7, x7, x4
    ubfx x4, x10, #12, #45
    sub v16.4s, v16.4s, v24.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #45
    srshl v4.4s, v16.4s, v30.4s
    str x4, [x0, #600]
    adcs x17, x17, x4
    stp x7, x17, [x0, #80]
    ext v25.16b, v12.16b, v4.16b, #12
    ubfx x4, x10, #19, #38
    add x10, x15, x10, asr #57
    add v16.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #38
    mls v16.4s, v4.4s, v31.4s
    ldp x7, x17, [x3, #96]
    str x4, [x0, #608]
    adcs x7, x7, x4
    ubfx x4, x10, #26, #31
    str q16, [x20, #656]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    adcs x17, x17, x4
    stp x7, x17, [x0, #96]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    addp v8.4s, v8.4s, v16.4s
    ldp x5, x26, [x28, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q8, [x25, #80]
    add x6, x6, x5, lsl #29
    ldr q17, [x19, #800]
    add x13, x6, x9, asr #28
    ldr q24, [x20, #800]
    ldp x6, x12, [x1, #400]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x26, x6
    srshl v5.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v13.16b, v5.16b, #12
    and x5, x9, #0xfffffff
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v17.4s, v5.4s, v31.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    str q17, [x20, #800]
    ldp x5, x26, [x28, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    str q9, [x25, #224]
    sub x5, x26, x6
    ldr q18, [x19, #944]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x20, #944]
    and x5, x9, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v6.4s, v18.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v14.16b, v6.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #24
    add v18.4s, v18.4s, v25.4s
    ldp x7, x17, [x3, #112]
    str x4, [x0, #624]
    adcs x7, x7, x4
    ubfx x4, x10, #40, #17
    mls v18.4s, v6.4s, v31.4s
    add x10, x14, x10, asr #57
    str q18, [x20, #944]
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    adcs x17, x17, x4
    stp x7, x17, [x0, #112]
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    addp v10.4s, v10.4s, v18.4s
    ldp x7, x17, [x3, #128]
    str x4, [x0, #640]
    adcs x7, x7, x4
    ubfx x4, x10, #54, #3
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    str q10, [x25, #368]
    ldp x5, x26, [x28, #160]
    sub x5, x5, x6
    ldr q19, [x19, #1088]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #1088]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    ldp x6, x12, [x1, #464]
    add v19.4s, v19.4s, v25.4s
    sub x5, x26, x6
    mls v19.4s, v7.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q19, [x20, #1088]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    addp v11.4s, v11.4s, v19.4s
    ldp x5, x26, [x28, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q11, [x25, #512]
    add x6, x6, x5, lsl #29
    sub v21.4s, v17.4s, v16.4s
    add x15, x6, x9, asr #28
    sub v22.4s, v19.4s, v18.4s
    ldp x6, x12, [x1, #496]
    sub v23.4s, v18.4s, v16.4s
    sub x5, x26, x6
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v25.4s, v22.4s, v21.4s
    and x5, x9, #0xfffffff
    str q21, [x20, #1952]
    add x6, x6, x5, lsl #29
    str q22, [x20, #2096]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q23, [x20, #2240]
    orr x4, x4, x10, lsl #60
    str q24, [x20, #2384]
    str x4, [x0, #648]
    adcs x17, x17, x4
    stp x7, x17, [x0, #128]
    ubfx x4, x10, #4, #53
    str q25, [x20, #2528]
    add x10, x14, x10, asr #57
    sub v21.4s, v9.4s, v8.4s
    orr x4, x4, x10, lsl #53
    ldp x7, x17, [x3, #144]
    str x4, [x0, #656]
    adcs x7, x7, x4
    ubfx x4, x10, #11, #46
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q21, [x25, #656]
    str x4, [x0, #664]
    adcs x17, x17, x4
    stp x7, x17, [x0, #144]
    ubfx x4, x10, #18, #39
    sub v21.4s, v11.4s, v10.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    ldp x7, x17, [x3, #160]
    str x4, [x0, #672]
    adcs x7, x7, x4
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q21, [x25, #800]
    ldp x6, x11, [x1, #0]
    sub v21.4s, v10.4s, v8.4s
    ldp x5, x26, [x28, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q21, [x25, #944]
    add x6, x6, x5, lsl #29
    sub v21.4s, v11.4s, v9.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    str q21, [x25, #1088]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q16, [x20, #96]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #96]
    sub v16.4s, v16.4s, v24.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    srshl v8.4s, v16.4s, v30.4s
    ldp x5, x26, [x28, #208]
    sub x5, x5, x6
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x12, lsl #1
    add v0.4s, v16.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q0, [x20, #96]
    add x15, x6, x9, asr #28
    ldr q17, [x20, #240]
    ldp x6, x12, [x1, #48]
    ldr q24, [x19, #240]
    sub x5, x26, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v9.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v25.16b, v1.16b, v9.16b, #12
    add v1.4s, v17.4s, v25.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    mls v1.4s, v9.4s, v31.4s
    orr x4, x4, x10, lsl #32
    str q1, [x20, #240]
    str x4, [x0, #680]
    adcs x17, x17, x4
    stp x7, x17, [x0, #160]
    ubfx x4, x10, #32, #25
    ldr q18, [x20, #384]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #25
    ldr q24, [x19, #384]
    ldp x7, x17, [x3, #176]
    str x4, [x0, #688]
    adcs x7, x7, x4
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #39, #18
    add x10, x15, x10, asr #57
    srshl v10.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    adcs x17, x17, x4
    stp x7, x17, [x0, #176]
    ext v25.16b, v2.16b, v10.16b, #12
    ubfx x4, x10, #46, #11
    add v2.4s, v18.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #11
    mls v2.4s, v10.4s, v31.4s
    ldp x7, x17, [x3, #192]
    str x4, [x0, #704]
    adcs x7, x7, x4
    str q2, [x20, #384]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr q19, [x20, #528]
    ldp x5, x26, [x28, #224]
    sub x5, x5, x6
    ldr q24, [x19, #528]
    add x6, x6, x12, lsl #1
    sub v19.4s, v19.4s, v24.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v3.16b, v11.16b, #12
    add x13, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    ldp x6, x12, [x1, #80]
    mls v3.4s, v11.4s, v31.4s
    sub x5, x26, x6
    str q3, [x20, #528]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    sub v23.4s, v2.4s, v0.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v24.4s, v3.4s, v1.4s
    ldp x5, x26, [x28, #240]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x20, #1248]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q22, [x20, #1392]
    add x6, x6, x5, lsl #29
    str q23, [x20, #1536]
    add x15, x6, x9, asr #28
    str q24, [x20, #1680]
    ldp x6, x12, [x1, #112]
    str q25, [x20, #1824]
    sub x5, x26, x6
    ldr q16, [x19, #672]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x20, #672]
    and x5, x9, #0xfffffff
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v12.4s, v16.4s, v30.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ext v25.16b, v4.16b, v12.16b, #12
    bfi x4, x10, #4, #57
    add v16.4s, v16.4s, v25.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #61
    mls v16.4s, v12.4s, v31.4s
    str x4, [x0, #712]
    adcs x17, x17, x4
    stp x7, x17, [x0, #192]
    str q16, [x20, #672]
    ubfx x4, x10, #3, #54
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #54
    ldp x7, x17, [x3, #208]
    str x4, [x0, #720]
    adcs x7, x7, x4
    ubfx x4, x10, #10, #47
    addp v0.4s, v0.4s, v16.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    adcs x17, x17, x4
    stp x7, x17, [x0, #208]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    str q0, [x25, #96]
    ldp x5, x26, [x28, #256]
    sub x5, x5, x6
    ldr q17, [x19, #816]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #816]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    ldp x6, x12, [x1, #144]
    add v17.4s, v17.4s, v25.4s
    sub x5, x26, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q17, [x20, #816]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    addp v1.4s, v1.4s, v17.4s
    ldp x5, x26, [x28, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q1, [x25, #240]
    add x6, x6, x5, lsl #29
    ldr q18, [x19, #960]
    add x15, x6, x9, asr #28
    ldr q24, [x20, #960]
    ldp x6, x12, [x1, #176]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x26, x6
    srshl v14.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v6.16b, v14.16b, #12
    and x5, x9, #0xfffffff
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v18.4s, v14.4s, v31.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q18, [x20, #960]
    orr x4, x4, x10, lsl #40
    ldp x7, x17, [x3, #224]
    str x4, [x0, #736]
    adcs x7, x7, x4
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    addp v2.4s, v2.4s, v18.4s
    str x4, [x0, #744]
    adcs x17, x17, x4
    stp x7, x17, [x0, #224]
    ubfx x4, x10, #31, #26
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #26
    str q2, [x25, #384]
    ldp x7, x17, [x3, #240]
    str x4, [x0, #752]
    adcs x7, x7, x4
    ubfx x4, x10, #38, #19
    ldr q19, [x19, #1104]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #19
    ldr q24, [x20, #1104]
    str x4, [x0, #760]
    adcs x17, x17, x4
    stp x7, x17, [x0, #240]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    srshl v15.4s, v19.4s, v30.4s
    ldp x5, x26, [x28, #288]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v19.4s, v19.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q19, [x20, #1104]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    addp v3.4s, v3.4s, v19.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x25, #528]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub v21.4s, v17.4s, v16.4s
    ldp x5, x26, [x28, #304]
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v23.4s, v18.4s, v16.4s
    sub x8, x5, x11
    sub v24.4s, v19.4s, v17.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x15, x6, x9, asr #28
    str q21, [x20, #1968]
    ldp x6, x12, [x1, #240]
    str q22, [x20, #2112]
    sub x5, x26, x6
    str q23, [x20, #2256]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q24, [x20, #2400]
    and x5, x9, #0xfffffff
    str q25, [x20, #2544]
    add x6, x6, x5, lsl #29
    sub v21.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #12
    ldp x7, x17, [x3, #256]
    str x4, [x0, #768]
    adcs x7, x7, x4
    ubfx x4, x10, #52, #5
    str q21, [x25, #672]
    add x10, x14, x10, asr #57
    sub v21.4s, v3.4s, v2.4s
    bfi x4, x10, #5, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    adcs x17, x17, x4
    stp x7, x17, [x0, #256]
    ubfx x4, x10, #2, #55
    str q21, [x25, #816]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v21.4s, v2.4s, v0.4s
    ldp x7, x17, [x3, #272]
    str x4, [x0, #784]
    adcs x7, x7, x4
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x26, [x28, #320]
    sub x5, x5, x6
    str q21, [x25, #960]
    add x6, x6, x12, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1104]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ldr q16, [x20, #112]
    sub x5, x26, x6
    ldr q24, [x19, #112]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v16.4s, v16.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    add v8.4s, v16.4s, v25.4s
    ldp x5, x26, [x28, #336]
    mls v8.4s, v0.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q8, [x20, #112]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q17, [x20, #256]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #256]
    add x15, x6, x9, asr #28
    sub v17.4s, v17.4s, v24.4s
    ldp x6, x12, [x1, #304]
    srshl v1.4s, v17.4s, v30.4s
    sub x5, x26, x6
    ext v25.16b, v9.16b, v1.16b, #12
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v9.4s, v17.4s, v25.4s
    and x5, x9, #0xfffffff
    mls v9.4s, v1.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q9, [x20, #256]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q18, [x20, #400]
    orr x4, x4, x10, lsl #48
    ldr q24, [x19, #400]
    str x4, [x0, #792]
    adcs x17, x17, x4
    stp x7, x17, [x0, #272]
    ubfx x4, x10, #16, #41
    sub v18.4s, v18.4s, v24.4s
    add x10, x14, x10, asr #57
    srshl v2.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #41
    ldp x7, x17, [x3, #288]
    str x4, [x0, #800]
    adcs x7, x7, x4
    ext v25.16b, v10.16b, v2.16b, #12
    ubfx x4, x10, #23, #34
    add x10, x15, x10, asr #57
    add v10.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #34
    mls v10.4s, v2.4s, v31.4s
    str x4, [x0, #808]
    adcs x17, x17, x4
    stp x7, x17, [x0, #288]
    ubfx x4, x10, #30, #27
    str q10, [x20, #400]
    add x10, x16, x10, asr #57
    ldr q19, [x20, #544]
    orr x4, x4, x10, lsl #27
    ldp x7, x17, [x3, #304]
    str x4, [x0, #816]
    adcs x7, x7, x4
    ldr q24, [x19, #544]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    sub v19.4s, v19.4s, v24.4s
    ldp x5, x26, [x28, #352]
    srshl v3.4s, v19.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v11.16b, v3.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v11.4s, v3.4s, v31.4s
    add x13, x6, x9, asr #28
    str q11, [x20, #544]
    ldp x6, x12, [x1, #336]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x26, x6
    sub v22.4s, v11.4s, v10.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v10.4s, v8.4s
    and x5, x9, #0xfffffff
    sub v24.4s, v11.4s, v9.4s
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x14, x6, x8, asr #28
    str q21, [x20, #1264]
    ldp x6, x11, [x1, #352]
    ldp x5, x26, [x28, #368]
    str q22, [x20, #1408]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x20, #1552]
    sub x8, x5, x11
    str q24, [x20, #1696]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q25, [x20, #1840]
    add x15, x6, x9, asr #28
    ldr q16, [x19, #688]
    ldp x6, x12, [x1, #368]
    ldr q24, [x20, #688]
    sub x5, x26, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x11, lsl #1
    srshl v4.4s, v16.4s, v30.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v25.16b, v12.16b, v4.16b, #12
    add x6, x6, x5, lsl #29
    add v16.4s, v16.4s, v25.4s
    add x16, x6, x8, asr #28
    mls v16.4s, v4.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #20
    str q16, [x20, #688]
    str x4, [x0, #824]
    adcs x17, x17, x4
    stp x7, x17, [x0, #304]
    ubfx x4, x10, #44, #13
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    ldp x7, x17, [x3, #320]
    str x4, [x0, #832]
    adcs x7, x7, x4
    addp v8.4s, v8.4s, v16.4s
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #63
    str q8, [x25, #112]
    str x4, [x0, #840]
    adcs x17, x17, x4
    stp x7, x17, [x0, #320]
    ldr q17, [x19, #832]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr q24, [x20, #832]
    ldp x5, x26, [x28, #384]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v25.16b, v13.16b, v5.16b, #12
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    add x13, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    ldp x6, x12, [x1, #400]
    str q17, [x20, #832]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x26, [x28, #400]
    str q9, [x25, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q18, [x19, #976]
    sub x8, x5, x11
    ldr q24, [x20, #976]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v18.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v6.4s, v18.4s, v30.4s
    ldp x6, x12, [x1, #432]
    ext v25.16b, v14.16b, v6.16b, #12
    sub x5, x26, x6
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v18.4s, v6.4s, v31.4s
    and x5, x9, #0xfffffff
    str q18, [x20, #976]
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    addp v10.4s, v10.4s, v18.4s
    ldp x7, x17, [x3, #336]
    str x4, [x0, #848]
    adcs x7, x7, x4
    ubfx x4, x10, #8, #49
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    adcs x17, x17, x4
    stp x7, x17, [x0, #336]
    str q10, [x25, #400]
    ubfx x4, x10, #15, #42
    ldr q19, [x19, #1120]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #42
    ldr q24, [x20, #1120]
    ldp x7, x17, [x3, #352]
    str x4, [x0, #864]
    adcs x7, x7, x4
    ubfx x4, x10, #22, #35
    sub v19.4s, v19.4s, v24.4s
    add x10, x16, x10, asr #57
    srshl v7.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    adcs x17, x17, x4
    stp x7, x17, [x0, #352]
    ext v25.16b, v15.16b, v7.16b, #12
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    add v19.4s, v19.4s, v25.4s
    ldp x5, x26, [x28, #416]
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1120]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q11, [x25, #544]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v19.4s, v18.4s
    add x14, x6, x8, asr #28
    sub v23.4s, v18.4s, v16.4s
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    sub v24.4s, v19.4s, v17.4s
    add x28, x29, #416
    ldp x5, x26, [x28, #0]
    sub x5, x5, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x12, lsl #1
    str q21, [x20, #1984]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q22, [x20, #2128]
    add x6, x6, x5, lsl #29
    str q23, [x20, #2272]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    str q24, [x20, #2416]
    sub x5, x26, x6
    str q25, [x20, #2560]
    add x6, x6, x11, lsl #1
    sub v21.4s, v9.4s, v8.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q21, [x25, #688]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v21.4s, v11.4s, v10.4s
    ldp x7, x17, [x3, #368]
    str x4, [x0, #880]
    adcs x7, x7, x4
    ubfx x4, x10, #36, #21
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    adcs x17, x17, x4
    stp x7, x17, [x0, #368]
    str q21, [x25, #832]
    ubfx x4, x10, #43, #14
    sub v21.4s, v10.4s, v8.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #14
    ldp x7, x17, [x3, #384]
    str x4, [x0, #896]
    adcs x7, x7, x4
    ubfx x4, x10, #50, #7
    add x10, x16, x10, asr #57
    str q21, [x25, #976]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    adcs x17, x17, x4
    stp x7, x17, [x0, #384]
    sub v21.4s, v11.4s, v9.4s
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    str q21, [x25, #1120]
    ldp x5, x26, [x28, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #128]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x19, #128]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x13, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    ldp x6, x12, [x29, #48]
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x26, x6
    add v0.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v0.4s, v8.4s, v31.4s
    and x5, x9, #0xfffffff
    str q0, [x20, #128]
    add x6, x6, x5, lsl #29
    ldr q17, [x20, #272]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    ldr q24, [x19, #272]
    ldp x5, x26, [x28, #32]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v9.4s, v17.4s, v30.4s
    sub x8, x5, x11
    ext v25.16b, v1.16b, v9.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v1.4s, v17.4s, v25.4s
    add x15, x6, x9, asr #28
    mls v1.4s, v9.4s, v31.4s
    ldp x6, x12, [x29, #80]
    str q1, [x20, #272]
    sub x5, x26, x6
    ldr q18, [x20, #416]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x19, #416]
    and x5, x9, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v10.4s, v18.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v2.16b, v10.16b, #12
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    add v2.4s, v18.4s, v25.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #57
    mls v2.4s, v10.4s, v31.4s
    ldp x7, x17, [x3, #400]
    str x4, [x0, #912]
    adcs x7, x7, x4
    str q2, [x20, #416]
    ubfx x4, x10, #7, #50
    add x10, x15, x10, asr #57
    ldr q19, [x20, #560]
    orr x4, x4, x10, lsl #50
    ldr q24, [x19, #560]
    str x4, [x0, #920]
    adcs x17, x17, x4
    stp x7, x17, [x0, #400]
    ubfx x4, x10, #14, #43
    sub v19.4s, v19.4s, v24.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    srshl v11.4s, v19.4s, v30.4s
    ldp x7, x17, [x3, #416]
    str x4, [x0, #928]
    adcs x7, x7, x4
    ext v25.16b, v3.16b, v11.16b, #12
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x29, #96]
    add v3.4s, v19.4s, v25.4s
    ldp x5, x26, [x28, #48]
    sub x5, x5, x6
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q3, [x20, #560]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x13, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    ldp x6, x12, [x29, #112]
    sub v24.4s, v3.4s, v1.4s
    sub x5, x26, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x20, #1280]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q22, [x20, #1424]
    str q23, [x20, #1568]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    str q24, [x20, #1712]
    ldp x5, x26, [x28, #64]
    str q25, [x20, #1856]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x19, #704]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x20, #704]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v12.4s, v16.4s, v30.4s
    ldp x6, x12, [x29, #144]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x26, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v16.4s, v12.4s, v31.4s
    and x5, x9, #0xfffffff
    str q16, [x20, #704]
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    addp v0.4s, v0.4s, v16.4s
    str x4, [x0, #936]
    adcs x17, x17, x4
    stp x7, x17, [x0, #416]
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldp x7, x17, [x3, #432]
    str x4, [x0, #944]
    adcs x7, x7, x4
    str q0, [x25, #128]
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    ldr q17, [x19, #848]
    orr x4, x4, x10, lsl #22
    ldr q24, [x20, #848]
    str x4, [x0, #952]
    adcs x17, x17, x4
    stp x7, x17, [x0, #432]
    ubfx x4, x10, #42, #15
    sub v17.4s, v17.4s, v24.4s
    add x10, x16, x10, asr #57
    srshl v13.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #15
    ldp x7, x17, [x3, #448]
    str x4, [x0, #960]
    adcs x7, x7, x4
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #160]
    add v17.4s, v17.4s, v25.4s
    ldp x5, x26, [x28, #80]
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x20, #848]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    ldp x6, x12, [x29, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x25, #272]
    and x5, x9, #0xfffffff
    ldr q18, [x19, #992]
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #992]
    add x14, x6, x8, asr #28
    sub v18.4s, v18.4s, v24.4s
    ldp x6, x11, [x29, #192]
    ldp x5, x26, [x28, #96]
    srshl v14.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v6.16b, v14.16b, #12
    sub x8, x5, x11
    add v18.4s, v18.4s, v25.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    mls v18.4s, v14.4s, v31.4s
    add x15, x6, x9, asr #28
    str q18, [x20, #992]
    ldp x6, x12, [x29, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v2.4s, v2.4s, v18.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q2, [x25, #416]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #8
    ldr q19, [x19, #1136]
    str x4, [x0, #968]
    adcs x17, x17, x4
    stp x7, x17, [x0, #448]
    ldr q24, [x20, #1136]
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    srshl v15.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #58
    ext v25.16b, v7.16b, v15.16b, #12
    ldp x7, x17, [x3, #464]
    str x4, [x0, #976]
    adcs x7, x7, x4
    ubfx x4, x10, #6, #51
    add v19.4s, v19.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    mls v19.4s, v15.4s, v31.4s
    str x4, [x0, #984]
    adcs x17, x17, x4
    stp x7, x17, [x0, #464]
    str q19, [x20, #1136]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #224]
    ldp x5, x26, [x28, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q3, [x25, #560]
    ldp x6, x12, [x29, #240]
    sub v21.4s, v17.4s, v16.4s
    sub x5, x26, x6
    sub v22.4s, v19.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v18.4s, v16.4s
    and x5, x9, #0xfffffff
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    str q21, [x20, #2000]
    ldp x5, x26, [x28, #128]
    str q22, [x20, #2144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x20, #2288]
    sub x8, x5, x11
    str q24, [x20, #2432]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q25, [x20, #2576]
    add x15, x6, x9, asr #28
    sub v21.4s, v1.4s, v0.4s
    mov x6, xzr
    mov x12, xzr
    sub x5, x26, x6
    str q21, [x25, #704]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v3.4s, v2.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x25, #848]
    orr x4, x4, x10, lsl #44
    ldp x7, x17, [x3, #480]
    str x4, [x0, #992]
    adcs x7, x7, x4
    ubfx x4, x10, #20, #37
    sub v21.4s, v2.4s, v0.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    adcs x17, x17, x4
    stp x7, x17, [x0, #480]
    ubfx x4, x10, #27, #30
    str q21, [x25, #992]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v21.4s, v3.4s, v1.4s
    ldp x7, x17, [x3, #496]
    str x4, [x0, #1008]
    adcs x7, x7, x4
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    str q21, [x25, #1136]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    adcs x17, x17, x4
    stp x7, x17, [x0, #496]
    adc x1, x24, xzr
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
