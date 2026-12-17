// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mul8192-6000/trial-000121/__41.sym.s; SHA-256: 685a2d9327bf26e1f3667cac7a5822a42473acc6dd33a27756509d1462193f28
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
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9"]}, "mode": "window", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}, "reuse": {"kind": "regions", "regions": [{"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 2, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 44.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.46, "target_window_instructions": 16}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 44.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.46, "target_window_instructions": 16}}, {"allocation": null, "mode": "reused", "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": null}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "reuse_unchanged_regions": {"archive": "mull/8192bits/opt/__40.opt.0f000ce3e1e82323.s", "archive_sha256": "0f000ce3e1e82323dbbd678b40b6196cd23d7a59884dd8885bf4f59e22a1d670", "regions": [["slothy_zone40_begin", "slothy_zone40_end"]], "slothy_tree_sha256": "a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44", "symbolic_parent": "mull/8192bits/sym/__40.sym.s", "symbolic_parent_sha256": "86166a7b82eb267400aa8e7d771e630cb75b503b1c5a01c21dd2e863b8abf1c7"}, "seed": 50, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__41", "note": "Deposit the complete low block into the signed difference and pass the upper correction along paired limb groups.", "parent": "mull_8192bits__40", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 5.0, "variable_size": true, "window_stage": {"allow_renaming": true, "estimate_performance": false, "factor": 44.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.46, "target_window_instructions": 16}, "workers": 6}
// Solved regions passed SLOTHY selfcheck. Reused regions retain the archive's selfcheck. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__41
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit
// @parent: mull_8192bits__40
// @note: Deposit the complete low block into the signed difference and pass the upper correction along paired limb groups.
// @wide-recipe: wide-karatsuba short9-three-degree-tiles __40.sym.s 86166a7b82eb267400aa8e7d771e630cb75b503b1c5a01c21dd2e863b8abf1c7 six-rows biased-leaf deposit 2 8 52 -40 12 2 18 -12 2 -12 30 -40 0 -4 10 4 0 8 1 64 36 37 16 8
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x17
// Source parent: mull/8192bits/sym/__40.sym.s; SHA-256: 86166a7b82eb267400aa8e7d771e630cb75b503b1c5a01c21dd2e863b8abf1c7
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
    bl .Lwk_compute_p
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
.Lwide_fused_tail:
.Lwide_fused_tail_nzcv_loop:
        slothy_zone30_begin:
                                        // Instructions:    33
                                        // Expected cycles: 8
                                        // Expected IPC:    4.12
                                        //
                                        // ----- cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|----
        ldp x16, x15, [x3, #0]          // *.............................
        adds x16, x16, x7               // *.............................
        adcs x15, x15, xzr              // *.............................
        stp x16, x15, [x3, #0]          // *.............................
        ldp x16, x15, [x3, #16]         // .*............................
        adcs x16, x16, xzr              // .*............................
        adcs x15, x15, xzr              // .*............................
        stp x16, x15, [x3, #16]         // .*............................
        ldp x16, x15, [x3, #32]         // ..*...........................
        adcs x16, x16, xzr              // ..*...........................
        adcs x15, x15, xzr              // ..*...........................
        stp x16, x15, [x3, #32]         // ..*...........................
        ldp x15, x16, [x3, #48]         // ...*..........................
        adcs x15, x15, xzr              // ...*..........................
        adcs x16, x16, xzr              // ...*..........................
        stp x15, x16, [x3, #48]         // ...*..........................
        ldp x16, x15, [x3, #64]         // ....*.........................
        adcs x16, x16, xzr              // ....*.........................
        adcs x15, x15, xzr              // ....*.........................
        stp x16, x15, [x3, #64]         // ....*.........................
        ldp x15, x16, [x3, #80]         // .....*........................
        adcs x15, x15, xzr              // .....*........................
        adcs x16, x16, xzr              // .....*........................
        stp x15, x16, [x3, #80]         // .....*........................
        ldp x15, x16, [x3, #96]         // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        stp x15, x16, [x3, #96]         // ......*.......................
        ldp x15, x16, [x3, #112]        // .......*......................
        adcs x15, x15, xzr              // .......*......................
        adcs x16, x16, xzr              // .......*......................
        stp x15, x16, [x3, #112]        // .......*......................
        adc x7, xzr, xzr                // ........*.....................

                                         // ------ cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|-----
        // ldp x16, x15, [x3, #0]        // *..............................
        // adds x16, x16, x7             // *..............................
        // adcs x15, x15, xzr            // *..............................
        // stp x16, x15, [x3, #0]        // *..............................
        // ldp x16, x15, [x3, #16]       // .*.............................
        // adcs x16, x16, xzr            // .*.............................
        // adcs x15, x15, xzr            // .*.............................
        // stp x16, x15, [x3, #16]       // .*.............................
        // ldp x16, x15, [x3, #32]       // ..*............................
        // adcs x16, x16, xzr            // ..*............................
        // adcs x15, x15, xzr            // ..*............................
        // stp x16, x15, [x3, #32]       // ..*............................
        // ldp x15, x16, [x3, #48]       // ...*...........................
        // adcs x15, x15, xzr            // ...*...........................
        // adcs x16, x16, xzr            // ...*...........................
        // stp x15, x16, [x3, #48]       // ...*...........................
        // ldp x16, x15, [x3, #64]       // ....*..........................
        // adcs x16, x16, xzr            // ....*..........................
        // adcs x15, x15, xzr            // ....*..........................
        // stp x16, x15, [x3, #64]       // ....*..........................
        // ldp x15, x16, [x3, #80]       // .....*.........................
        // adcs x15, x15, xzr            // .....*.........................
        // adcs x16, x16, xzr            // .....*.........................
        // stp x15, x16, [x3, #80]       // .....*.........................
        // ldp x15, x16, [x3, #96]       // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // stp x15, x16, [x3, #96]       // ......*........................
        // ldp x15, x16, [x3, #112]      // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // stp x15, x16, [x3, #112]      // .......*.......................
        // adc x7, xzr, xzr              // ........*......................

        slothy_zone30_end:
        slothy_zone31_begin:
                                        // Instructions:    33
                                        // Expected cycles: 8
                                        // Expected IPC:    4.12
                                        //
                                        // ----- cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|----
        ldp x16, x15, [x3, #128]        // *.............................
        adds x16, x16, x7               // *.............................
        adcs x15, x15, xzr              // *.............................
        stp x16, x15, [x3, #128]        // *.............................
        ldp x16, x15, [x3, #144]        // .*............................
        adcs x16, x16, xzr              // .*............................
        adcs x15, x15, xzr              // .*............................
        stp x16, x15, [x3, #144]        // .*............................
        ldp x16, x15, [x3, #160]        // ..*...........................
        adcs x16, x16, xzr              // ..*...........................
        adcs x15, x15, xzr              // ..*...........................
        stp x16, x15, [x3, #160]        // ..*...........................
        ldp x15, x16, [x3, #176]        // ...*..........................
        adcs x15, x15, xzr              // ...*..........................
        adcs x16, x16, xzr              // ...*..........................
        stp x15, x16, [x3, #176]        // ...*..........................
        ldp x16, x15, [x3, #192]        // ....*.........................
        adcs x16, x16, xzr              // ....*.........................
        adcs x15, x15, xzr              // ....*.........................
        stp x16, x15, [x3, #192]        // ....*.........................
        ldp x15, x16, [x3, #208]        // .....*........................
        adcs x15, x15, xzr              // .....*........................
        adcs x16, x16, xzr              // .....*........................
        stp x15, x16, [x3, #208]        // .....*........................
        ldp x15, x16, [x3, #224]        // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        stp x15, x16, [x3, #224]        // ......*.......................
        ldp x15, x16, [x3, #240]        // .......*......................
        adcs x15, x15, xzr              // .......*......................
        adcs x16, x16, xzr              // .......*......................
        stp x15, x16, [x3, #240]        // .......*......................
        adc x7, xzr, xzr                // ........*.....................

                                         // ------ cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|-----
        // ldp x16, x15, [x3, #128]      // *..............................
        // adds x16, x16, x7             // *..............................
        // adcs x15, x15, xzr            // *..............................
        // stp x16, x15, [x3, #128]      // *..............................
        // ldp x16, x15, [x3, #144]      // .*.............................
        // adcs x16, x16, xzr            // .*.............................
        // adcs x15, x15, xzr            // .*.............................
        // stp x16, x15, [x3, #144]      // .*.............................
        // ldp x16, x15, [x3, #160]      // ..*............................
        // adcs x16, x16, xzr            // ..*............................
        // adcs x15, x15, xzr            // ..*............................
        // stp x16, x15, [x3, #160]      // ..*............................
        // ldp x15, x16, [x3, #176]      // ...*...........................
        // adcs x15, x15, xzr            // ...*...........................
        // adcs x16, x16, xzr            // ...*...........................
        // stp x15, x16, [x3, #176]      // ...*...........................
        // ldp x16, x15, [x3, #192]      // ....*..........................
        // adcs x16, x16, xzr            // ....*..........................
        // adcs x15, x15, xzr            // ....*..........................
        // stp x16, x15, [x3, #192]      // ....*..........................
        // ldp x15, x16, [x3, #208]      // .....*.........................
        // adcs x15, x15, xzr            // .....*.........................
        // adcs x16, x16, xzr            // .....*.........................
        // stp x15, x16, [x3, #208]      // .....*.........................
        // ldp x15, x16, [x3, #224]      // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // stp x15, x16, [x3, #224]      // ......*........................
        // ldp x15, x16, [x3, #240]      // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // stp x15, x16, [x3, #240]      // .......*.......................
        // adc x7, xzr, xzr              // ........*......................

        slothy_zone31_end:
    add x3, x3, #256
    sub x8, x8, #256
    cbnz x8, .Lwide_fused_tail_nzcv_loop
    ret
.text
.p2align 6
.type .Lwide_leaf4096, %function
.p2align 5
.Lwk_compute_p:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    add x2, x1, #576
    add x0, x0, #2912
    mov x3, x25
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #432
    add x1, sp, #1200
    add x2, sp, #1920
    add x0, x0, #848
    bl .Lwk_fused_short9
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lwk_fused_short9
    b .Lwk_shared_cursors
.Lwk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    add x2, x1, #576
    add x0, x0, #2912
    mov x3, x25
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #192
    add x2, sp, #768
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #432
    add x1, sp, #1200
    add x2, sp, #1920
    add x0, x0, #848
    bl .Lwk_fused_short9
    sub x3, x3, #288
    add x1, sp, #336
    add x2, sp, #912
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #480
    add x2, sp, #1056
    add x0, x0, #848
    bl .Lwk_fused_short9
.Lwk_shared_cursors:
    add x3, x3, #288
    add x1, sp, #1344
    add x2, sp, #2064
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1488
    add x2, sp, #2208
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1632
    add x2, sp, #2352
    add x0, x0, #848
    bl .Lwk_fused_short9
    sub x25, x3, #1008
    add x0, x0, #1376
    add x1, sp, #2640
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
    ldur d0, [x1, #0]
    ldur d1, [x2, #0]
    ldur d2, [x1, #7]
    ldur d3, [x2, #7]
    ldur q4, [x1, #127]
    ldur q5, [x2, #127]
    ldur q6, [x1, #128]
    ldur q7, [x2, #128]
    ldur q8, [x10, #-1]
    ldur q9, [x11, #-1]
    ldur q10, [x10, #0]
    ldur q11, [x11, #0]
    zip1 v16.2d, v0.2d, v1.2d
    ldur q17, [x10, #127]
    ldur q18, [x11, #127]
    ldur q19, [x10, #128]
    shl v20.2d, v16.2d, #3
    ldur q21, [x11, #128]
    ushr v25.2d, v16.2d, #25
    trn1 v27.4s, v20.4s, v25.4s
    zip1 v28.2d, v2.2d, v3.2d
    shl v29.2d, v28.2d, #2
    ushr v30.2d, v28.2d, #26
    srshl v0.4s, v27.4s, v31.4s
    trn1 v1.4s, v29.4s, v30.4s
    srshl v16.4s, v1.4s, v31.4s
    ushl v20.2d, v4.2d, v14.2d
    ushl v25.2d, v5.2d, v14.2d
    ushl v2.2d, v6.2d, v15.2d
    ushl v3.2d, v7.2d, v15.2d
    zip1 v28.2d, v0.2d, v16.2d
    zip2 v27.2d, v0.2d, v16.2d
    addp v29.4s, v28.4s, v27.4s
    trn1 v30.4s, v20.4s, v2.4s
    trn1 v1.4s, v25.4s, v3.4s
    srshl v4.4s, v30.4s, v31.4s
    ushl v5.2d, v8.2d, v22.2d
    srshl v6.4s, v1.4s, v31.4s
    ushl v7.2d, v9.2d, v22.2d
    ushl v0.2d, v10.2d, v23.2d
    ushl v16.2d, v11.2d, v23.2d
    ldur q20, [x1, #13]
    ldur q2, [x2, #13]
    ldur q25, [x1, #14]
    ldur q3, [x2, #14]
    addp v30.4s, v4.4s, v6.4s
    trn1 v8.4s, v5.4s, v0.4s
    trn1 v1.4s, v7.4s, v16.4s
    srshl v9.4s, v8.4s, v31.4s
    ushl v10.2d, v17.2d, v24.2d
    srshl v11.4s, v1.4s, v31.4s
    ushl v5.2d, v18.2d, v24.2d
    ushl v0.2d, v19.2d, v26.2d
    ushl v7.2d, v21.2d, v26.2d
    str q28, [x0, #0]
    str q27, [x8, #0]
    ldur q16, [x1, #141]
    str q29, [x25, #0]
    ldur q8, [x2, #141]
    ldur q17, [x1, #142]
    ldur q1, [x2, #142]
    addp v18.4s, v9.4s, v11.4s
    trn1 v19.4s, v10.4s, v0.4s
    trn1 v21.4s, v5.4s, v7.4s
    srshl v10.4s, v19.4s, v31.4s
    srshl v0.4s, v21.4s, v31.4s
    str q4, [x0, #144]
    str q6, [x8, #144]
    ldur q5, [x10, #13]
    str q30, [x25, #144]
    ldur q7, [x11, #13]
    ldur q19, [x10, #14]
    ldur q21, [x11, #14]
    str q9, [x0, #288]
    str q11, [x8, #288]
    str q18, [x25, #288]
    ushl v20.2d, v20.2d, v14.2d
    ushl v2.2d, v2.2d, v14.2d
    ushl v25.2d, v25.2d, v15.2d
    ushl v3.2d, v3.2d, v15.2d
    str q10, [x0, #432]
    str q0, [x8, #432]
    trn1 v20.4s, v20.4s, v25.4s
    addp v25.4s, v10.4s, v0.4s
    str q25, [x25, #432]
    trn1 v2.4s, v2.4s, v3.4s
    sub v3.4s, v4.4s, v28.4s
    sub v28.4s, v9.4s, v28.4s
    sub v9.4s, v10.4s, v9.4s
    sub v4.4s, v10.4s, v4.4s
    sub v10.4s, v9.4s, v3.4s
    srshl v20.4s, v20.4s, v31.4s
    ushl v16.2d, v16.2d, v22.2d
    str q3, [x9, #0]
    sub v3.4s, v6.4s, v27.4s
    sub v27.4s, v11.4s, v27.4s
    sub v11.4s, v0.4s, v11.4s
    sub v6.4s, v0.4s, v6.4s
    ldur q0, [x10, #142]
    srshl v2.4s, v2.4s, v31.4s
    ushl v8.2d, v8.2d, v22.2d
    str q9, [x9, #144]
    ldur q9, [x11, #142]
    ushl v17.2d, v17.2d, v23.2d
    str q28, [x9, #288]
    ldur q28, [x10, #143]
    ushl v1.2d, v1.2d, v23.2d
    str q4, [x9, #432]
    ldur q4, [x11, #143]
    str q10, [x9, #576]
    sub v10.4s, v11.4s, v3.4s
    trn1 v16.4s, v16.4s, v17.4s
    sub v17.4s, v30.4s, v29.4s
    sub v29.4s, v18.4s, v29.4s
    sub v18.4s, v25.4s, v18.4s
    sub v30.4s, v25.4s, v30.4s
    addp v25.4s, v20.4s, v2.4s
    str q3, [x3, #0]
    trn1 v3.4s, v8.4s, v1.4s
    str q11, [x3, #144]
    str q27, [x3, #288]
    str q6, [x3, #432]
    str q10, [x3, #576]
    srshl v8.4s, v16.4s, v31.4s
    ushl v1.2d, v5.2d, v24.2d
    str q17, [x25, #576]
    srshl v11.4s, v3.4s, v31.4s
    ushl v27.2d, v7.2d, v24.2d
    ushl v6.2d, v19.2d, v26.2d
    str q18, [x25, #720]
    ushl v10.2d, v21.2d, v26.2d
    str q29, [x25, #864]
    ldur q16, [x1, #27]
    str q30, [x25, #1008]
    ldur q5, [x2, #27]
    ldur q17, [x1, #28]
    ldur q3, [x2, #28]
    addp v7.4s, v8.4s, v11.4s
    trn1 v19.4s, v1.4s, v6.4s
    trn1 v18.4s, v27.4s, v10.4s
    srshl v21.4s, v19.4s, v31.4s
    ushl v29.2d, v0.2d, v12.2d
    srshl v30.4s, v18.4s, v31.4s
    ushl v1.2d, v9.2d, v12.2d
    ushl v6.2d, v28.2d, v13.2d
    ushl v27.2d, v4.2d, v13.2d
    str q20, [x0, #16]
    str q2, [x8, #16]
    ldur q10, [x1, #155]
    str q25, [x25, #16]
    ldur q19, [x2, #155]
    ldur q0, [x1, #156]
    ldur q18, [x2, #156]
    addp v9.4s, v21.4s, v30.4s
    trn1 v28.4s, v29.4s, v6.4s
    trn1 v4.4s, v1.4s, v27.4s
    srshl v29.4s, v28.4s, v31.4s
    srshl v6.4s, v4.4s, v31.4s
    str q8, [x0, #160]
    str q11, [x8, #160]
    ldur q1, [x10, #28]
    str q7, [x25, #160]
    ldur q27, [x11, #28]
    ldur q28, [x10, #29]
    ldur q4, [x11, #29]
    str q21, [x0, #304]
    str q30, [x8, #304]
    str q9, [x25, #304]
    ushl v16.2d, v16.2d, v22.2d
    ushl v5.2d, v5.2d, v22.2d
    ushl v17.2d, v17.2d, v23.2d
    ushl v3.2d, v3.2d, v23.2d
    str q29, [x0, #448]
    str q6, [x8, #448]
    trn1 v16.4s, v16.4s, v17.4s
    addp v17.4s, v29.4s, v6.4s
    str q17, [x25, #448]
    trn1 v5.4s, v5.4s, v3.4s
    sub v3.4s, v8.4s, v20.4s
    sub v20.4s, v21.4s, v20.4s
    sub v21.4s, v29.4s, v21.4s
    sub v8.4s, v29.4s, v8.4s
    sub v29.4s, v21.4s, v3.4s
    srshl v16.4s, v16.4s, v31.4s
    ushl v10.2d, v10.2d, v24.2d
    str q3, [x9, #16]
    sub v3.4s, v11.4s, v2.4s
    sub v2.4s, v30.4s, v2.4s
    sub v30.4s, v6.4s, v30.4s
    sub v11.4s, v6.4s, v11.4s
    ldur q6, [x10, #156]
    srshl v5.4s, v5.4s, v31.4s
    ushl v19.2d, v19.2d, v24.2d
    str q21, [x9, #160]
    ldur q21, [x11, #156]
    ushl v0.2d, v0.2d, v26.2d
    str q20, [x9, #304]
    ldur q20, [x10, #157]
    ushl v18.2d, v18.2d, v26.2d
    str q8, [x9, #448]
    ldur q8, [x11, #157]
    str q29, [x9, #592]
    sub v29.4s, v30.4s, v3.4s
    trn1 v10.4s, v10.4s, v0.4s
    sub v0.4s, v7.4s, v25.4s
    sub v25.4s, v9.4s, v25.4s
    sub v9.4s, v17.4s, v9.4s
    sub v7.4s, v17.4s, v7.4s
    addp v17.4s, v16.4s, v5.4s
    str q3, [x3, #16]
    trn1 v3.4s, v19.4s, v18.4s
    str q30, [x3, #160]
    str q2, [x3, #304]
    str q11, [x3, #448]
    str q29, [x3, #592]
    srshl v19.4s, v10.4s, v31.4s
    ushl v18.2d, v1.2d, v12.2d
    str q0, [x25, #592]
    srshl v30.4s, v3.4s, v31.4s
    ushl v2.2d, v27.2d, v12.2d
    ushl v11.2d, v28.2d, v13.2d
    str q9, [x25, #736]
    ushl v29.2d, v4.2d, v13.2d
    str q25, [x25, #880]
    ldur q10, [x1, #41]
    str q7, [x25, #1024]
    ldur q1, [x2, #41]
    ldur q0, [x1, #42]
    ldur q3, [x2, #42]
    addp v27.4s, v19.4s, v30.4s
    trn1 v28.4s, v18.4s, v11.4s
    trn1 v9.4s, v2.4s, v29.4s
    srshl v4.4s, v28.4s, v31.4s
    ushl v25.2d, v6.2d, v14.2d
    srshl v7.4s, v9.4s, v31.4s
    ushl v18.2d, v21.2d, v14.2d
    ushl v11.2d, v20.2d, v15.2d
    ushl v2.2d, v8.2d, v15.2d
    str q16, [x0, #32]
    str q5, [x8, #32]
    ldur q29, [x1, #170]
    str q17, [x25, #32]
    ldur q28, [x2, #170]
    ldur q6, [x1, #171]
    ldur q9, [x2, #171]
    addp v21.4s, v4.4s, v7.4s
    trn1 v20.4s, v25.4s, v11.4s
    trn1 v8.4s, v18.4s, v2.4s
    srshl v25.4s, v20.4s, v31.4s
    srshl v11.4s, v8.4s, v31.4s
    str q19, [x0, #176]
    str q30, [x8, #176]
    ldur q18, [x10, #42]
    str q27, [x25, #176]
    ldur q2, [x11, #42]
    ldur q20, [x10, #43]
    ldur q8, [x11, #43]
    str q4, [x0, #320]
    str q7, [x8, #320]
    str q21, [x25, #320]
    ushl v10.2d, v10.2d, v24.2d
    ushl v1.2d, v1.2d, v24.2d
    ushl v0.2d, v0.2d, v26.2d
    ushl v3.2d, v3.2d, v26.2d
    str q25, [x0, #464]
    str q11, [x8, #464]
    trn1 v10.4s, v10.4s, v0.4s
    addp v0.4s, v25.4s, v11.4s
    str q0, [x25, #464]
    trn1 v1.4s, v1.4s, v3.4s
    sub v3.4s, v19.4s, v16.4s
    sub v16.4s, v4.4s, v16.4s
    sub v4.4s, v25.4s, v4.4s
    sub v19.4s, v25.4s, v19.4s
    sub v25.4s, v4.4s, v3.4s
    srshl v10.4s, v10.4s, v31.4s
    ushl v29.2d, v29.2d, v12.2d
    str q3, [x9, #32]
    sub v3.4s, v30.4s, v5.4s
    sub v5.4s, v7.4s, v5.4s
    sub v7.4s, v11.4s, v7.4s
    sub v30.4s, v11.4s, v30.4s
    ldur q11, [x10, #170]
    srshl v1.4s, v1.4s, v31.4s
    ushl v28.2d, v28.2d, v12.2d
    str q4, [x9, #176]
    ldur q4, [x11, #170]
    ushl v6.2d, v6.2d, v13.2d
    str q16, [x9, #320]
    ldur q16, [x10, #171]
    ushl v9.2d, v9.2d, v13.2d
    str q19, [x9, #464]
    ldur q19, [x11, #171]
    str q25, [x9, #608]
    sub v25.4s, v7.4s, v3.4s
    trn1 v29.4s, v29.4s, v6.4s
    sub v6.4s, v27.4s, v17.4s
    sub v17.4s, v21.4s, v17.4s
    sub v21.4s, v0.4s, v21.4s
    sub v27.4s, v0.4s, v27.4s
    addp v0.4s, v10.4s, v1.4s
    str q3, [x3, #32]
    trn1 v3.4s, v28.4s, v9.4s
    str q7, [x3, #176]
    str q5, [x3, #320]
    str q30, [x3, #464]
    str q25, [x3, #608]
    srshl v28.4s, v29.4s, v31.4s
    ushl v9.2d, v18.2d, v14.2d
    str q6, [x25, #608]
    srshl v7.4s, v3.4s, v31.4s
    ushl v5.2d, v2.2d, v14.2d
    ushl v30.2d, v20.2d, v15.2d
    str q21, [x25, #752]
    ushl v25.2d, v8.2d, v15.2d
    str q17, [x25, #896]
    ldur q29, [x1, #56]
    str q27, [x25, #1040]
    ldur q18, [x2, #56]
    ldur q6, [x1, #57]
    ldur q3, [x2, #57]
    addp v2.4s, v28.4s, v7.4s
    trn1 v20.4s, v9.4s, v30.4s
    trn1 v21.4s, v5.4s, v25.4s
    srshl v8.4s, v20.4s, v31.4s
    ushl v17.2d, v11.2d, v22.2d
    srshl v27.4s, v21.4s, v31.4s
    ushl v9.2d, v4.2d, v22.2d
    ushl v30.2d, v16.2d, v23.2d
    ushl v5.2d, v19.2d, v23.2d
    str q10, [x0, #48]
    str q1, [x8, #48]
    ldur q25, [x1, #184]
    str q0, [x25, #48]
    ldur q20, [x2, #184]
    ldur q11, [x1, #185]
    ldur q21, [x2, #185]
    addp v4.4s, v8.4s, v27.4s
    trn1 v16.4s, v17.4s, v30.4s
    trn1 v19.4s, v9.4s, v5.4s
    srshl v17.4s, v16.4s, v31.4s
    srshl v30.4s, v19.4s, v31.4s
    str q28, [x0, #192]
    str q7, [x8, #192]
    ldur q9, [x10, #56]
    str q2, [x25, #192]
    ldur q5, [x11, #56]
    ldur q16, [x10, #57]
    ldur q19, [x11, #57]
    str q8, [x0, #336]
    str q27, [x8, #336]
    str q4, [x25, #336]
    ushl v29.2d, v29.2d, v12.2d
    ushl v18.2d, v18.2d, v12.2d
    ushl v6.2d, v6.2d, v13.2d
    ushl v3.2d, v3.2d, v13.2d
    str q17, [x0, #480]
    str q30, [x8, #480]
    trn1 v29.4s, v29.4s, v6.4s
    addp v6.4s, v17.4s, v30.4s
    str q6, [x25, #480]
    trn1 v18.4s, v18.4s, v3.4s
    sub v3.4s, v28.4s, v10.4s
    sub v10.4s, v8.4s, v10.4s
    sub v8.4s, v17.4s, v8.4s
    sub v28.4s, v17.4s, v28.4s
    sub v17.4s, v8.4s, v3.4s
    srshl v29.4s, v29.4s, v31.4s
    ushl v25.2d, v25.2d, v14.2d
    str q3, [x9, #48]
    sub v3.4s, v7.4s, v1.4s
    sub v1.4s, v27.4s, v1.4s
    sub v27.4s, v30.4s, v27.4s
    sub v7.4s, v30.4s, v7.4s
    ldur q30, [x10, #184]
    srshl v18.4s, v18.4s, v31.4s
    ushl v20.2d, v20.2d, v14.2d
    str q8, [x9, #192]
    ldur q8, [x11, #184]
    ushl v11.2d, v11.2d, v15.2d
    str q10, [x9, #336]
    ldur q10, [x10, #185]
    ushl v21.2d, v21.2d, v15.2d
    str q28, [x9, #480]
    ldur q28, [x11, #185]
    str q17, [x9, #624]
    sub v17.4s, v27.4s, v3.4s
    trn1 v25.4s, v25.4s, v11.4s
    sub v11.4s, v2.4s, v0.4s
    sub v0.4s, v4.4s, v0.4s
    sub v4.4s, v6.4s, v4.4s
    sub v2.4s, v6.4s, v2.4s
    addp v6.4s, v29.4s, v18.4s
    str q3, [x3, #48]
    trn1 v3.4s, v20.4s, v21.4s
    str q27, [x3, #192]
    str q1, [x3, #336]
    str q7, [x3, #480]
    str q17, [x3, #624]
    srshl v20.4s, v25.4s, v31.4s
    ushl v21.2d, v9.2d, v22.2d
    str q11, [x25, #624]
    srshl v27.4s, v3.4s, v31.4s
    ushl v1.2d, v5.2d, v22.2d
    ushl v7.2d, v16.2d, v23.2d
    str q4, [x25, #768]
    ushl v17.2d, v19.2d, v23.2d
    str q0, [x25, #912]
    ldur q25, [x1, #70]
    str q2, [x25, #1056]
    ldur q9, [x2, #70]
    ldur q11, [x1, #71]
    ldur q3, [x2, #71]
    addp v5.4s, v20.4s, v27.4s
    trn1 v16.4s, v21.4s, v7.4s
    trn1 v4.4s, v1.4s, v17.4s
    srshl v19.4s, v16.4s, v31.4s
    ushl v0.2d, v30.2d, v24.2d
    srshl v2.4s, v4.4s, v31.4s
    ushl v21.2d, v8.2d, v24.2d
    ushl v7.2d, v10.2d, v26.2d
    ushl v1.2d, v28.2d, v26.2d
    str q29, [x0, #64]
    str q18, [x8, #64]
    ldur q17, [x1, #198]
    str q6, [x25, #64]
    ldur q16, [x2, #198]
    ldur q30, [x1, #199]
    ldur q4, [x2, #199]
    addp v8.4s, v19.4s, v2.4s
    trn1 v10.4s, v0.4s, v7.4s
    trn1 v28.4s, v21.4s, v1.4s
    srshl v0.4s, v10.4s, v31.4s
    srshl v7.4s, v28.4s, v31.4s
    str q20, [x0, #208]
    str q27, [x8, #208]
    ldur q21, [x10, #70]
    str q5, [x25, #208]
    ldur q1, [x11, #70]
    ldur q10, [x10, #71]
    ldur q28, [x11, #71]
    str q19, [x0, #352]
    str q2, [x8, #352]
    str q8, [x25, #352]
    ushl v25.2d, v25.2d, v14.2d
    ushl v9.2d, v9.2d, v14.2d
    ushl v11.2d, v11.2d, v15.2d
    ushl v3.2d, v3.2d, v15.2d
    str q0, [x0, #496]
    str q7, [x8, #496]
    trn1 v25.4s, v25.4s, v11.4s
    addp v11.4s, v0.4s, v7.4s
    str q11, [x25, #496]
    trn1 v9.4s, v9.4s, v3.4s
    sub v3.4s, v20.4s, v29.4s
    sub v29.4s, v19.4s, v29.4s
    sub v19.4s, v0.4s, v19.4s
    sub v20.4s, v0.4s, v20.4s
    sub v0.4s, v19.4s, v3.4s
    srshl v25.4s, v25.4s, v31.4s
    ushl v17.2d, v17.2d, v22.2d
    str q3, [x9, #64]
    sub v3.4s, v27.4s, v18.4s
    sub v18.4s, v2.4s, v18.4s
    sub v2.4s, v7.4s, v2.4s
    sub v27.4s, v7.4s, v27.4s
    ldur q7, [x10, #199]
    srshl v9.4s, v9.4s, v31.4s
    ushl v16.2d, v16.2d, v22.2d
    str q19, [x9, #208]
    ldur q19, [x11, #199]
    ushl v30.2d, v30.2d, v23.2d
    str q29, [x9, #352]
    ldur q29, [x10, #200]
    ushl v4.2d, v4.2d, v23.2d
    str q20, [x9, #496]
    ldur q20, [x11, #200]
    str q0, [x9, #640]
    sub v0.4s, v2.4s, v3.4s
    trn1 v17.4s, v17.4s, v30.4s
    sub v30.4s, v5.4s, v6.4s
    sub v6.4s, v8.4s, v6.4s
    sub v8.4s, v11.4s, v8.4s
    sub v5.4s, v11.4s, v5.4s
    addp v11.4s, v25.4s, v9.4s
    str q3, [x3, #64]
    trn1 v3.4s, v16.4s, v4.4s
    str q2, [x3, #208]
    str q18, [x3, #352]
    str q27, [x3, #496]
    str q0, [x3, #640]
    srshl v16.4s, v17.4s, v31.4s
    ushl v4.2d, v21.2d, v24.2d
    str q30, [x25, #640]
    srshl v2.4s, v3.4s, v31.4s
    ushl v18.2d, v1.2d, v24.2d
    ushl v27.2d, v10.2d, v26.2d
    str q8, [x25, #784]
    ushl v0.2d, v28.2d, v26.2d
    str q6, [x25, #928]
    ldur q17, [x1, #84]
    str q5, [x25, #1072]
    ldur q21, [x2, #84]
    ldur q30, [x1, #85]
    ldur q3, [x2, #85]
    addp v1.4s, v16.4s, v2.4s
    trn1 v10.4s, v4.4s, v27.4s
    trn1 v8.4s, v18.4s, v0.4s
    srshl v28.4s, v10.4s, v31.4s
    ushl v6.2d, v7.2d, v12.2d
    srshl v5.4s, v8.4s, v31.4s
    ushl v4.2d, v19.2d, v12.2d
    ushl v27.2d, v29.2d, v13.2d
    ushl v18.2d, v20.2d, v13.2d
    str q25, [x0, #80]
    str q9, [x8, #80]
    ldur q0, [x1, #212]
    str q11, [x25, #80]
    ldur q10, [x2, #212]
    ldur q7, [x1, #213]
    ldur q8, [x2, #213]
    addp v19.4s, v28.4s, v5.4s
    trn1 v29.4s, v6.4s, v27.4s
    trn1 v20.4s, v4.4s, v18.4s
    srshl v6.4s, v29.4s, v31.4s
    srshl v27.4s, v20.4s, v31.4s
    str q16, [x0, #224]
    str q2, [x8, #224]
    ldur q4, [x10, #85]
    str q1, [x25, #224]
    ldur q18, [x11, #85]
    ldur q29, [x10, #86]
    ldur q20, [x11, #86]
    str q28, [x0, #368]
    str q5, [x8, #368]
    str q19, [x25, #368]
    ushl v17.2d, v17.2d, v22.2d
    ushl v21.2d, v21.2d, v22.2d
    ushl v30.2d, v30.2d, v23.2d
    ushl v3.2d, v3.2d, v23.2d
    str q6, [x0, #512]
    str q27, [x8, #512]
    trn1 v17.4s, v17.4s, v30.4s
    addp v30.4s, v6.4s, v27.4s
    str q30, [x25, #512]
    trn1 v21.4s, v21.4s, v3.4s
    sub v3.4s, v16.4s, v25.4s
    sub v25.4s, v28.4s, v25.4s
    sub v28.4s, v6.4s, v28.4s
    sub v16.4s, v6.4s, v16.4s
    sub v6.4s, v28.4s, v3.4s
    srshl v17.4s, v17.4s, v31.4s
    ushl v0.2d, v0.2d, v24.2d
    str q3, [x9, #80]
    sub v3.4s, v2.4s, v9.4s
    sub v9.4s, v5.4s, v9.4s
    sub v5.4s, v27.4s, v5.4s
    sub v2.4s, v27.4s, v2.4s
    ldur q27, [x10, #213]
    srshl v21.4s, v21.4s, v31.4s
    ushl v10.2d, v10.2d, v24.2d
    str q28, [x9, #224]
    ldur q28, [x11, #213]
    ushl v7.2d, v7.2d, v26.2d
    str q25, [x9, #368]
    ldur q25, [x10, #214]
    ushl v8.2d, v8.2d, v26.2d
    str q16, [x9, #512]
    ldur q16, [x11, #214]
    str q6, [x9, #656]
    sub v6.4s, v5.4s, v3.4s
    trn1 v0.4s, v0.4s, v7.4s
    sub v7.4s, v1.4s, v11.4s
    sub v11.4s, v19.4s, v11.4s
    sub v19.4s, v30.4s, v19.4s
    sub v1.4s, v30.4s, v1.4s
    addp v30.4s, v17.4s, v21.4s
    str q3, [x3, #80]
    trn1 v3.4s, v10.4s, v8.4s
    str q5, [x3, #224]
    str q9, [x3, #368]
    str q2, [x3, #512]
    str q6, [x3, #656]
    srshl v10.4s, v0.4s, v31.4s
    ushl v8.2d, v4.2d, v12.2d
    str q7, [x25, #656]
    srshl v5.4s, v3.4s, v31.4s
    ushl v9.2d, v18.2d, v12.2d
    ushl v2.2d, v29.2d, v13.2d
    str q19, [x25, #800]
    ushl v6.2d, v20.2d, v13.2d
    str q11, [x25, #944]
    ldur q0, [x1, #98]
    str q1, [x25, #1088]
    ldur q4, [x2, #98]
    ldur q7, [x1, #99]
    ldur q3, [x2, #99]
    addp v18.4s, v10.4s, v5.4s
    trn1 v29.4s, v8.4s, v2.4s
    trn1 v19.4s, v9.4s, v6.4s
    srshl v20.4s, v29.4s, v31.4s
    ushl v11.2d, v27.2d, v14.2d
    srshl v1.4s, v19.4s, v31.4s
    ushl v8.2d, v28.2d, v14.2d
    ushl v2.2d, v25.2d, v15.2d
    ushl v9.2d, v16.2d, v15.2d
    str q17, [x0, #96]
    str q21, [x8, #96]
    ldur q6, [x1, #227]
    str q30, [x25, #96]
    ldur q29, [x2, #227]
    ldur q27, [x1, #228]
    ldur q19, [x2, #228]
    addp v28.4s, v20.4s, v1.4s
    trn1 v25.4s, v11.4s, v2.4s
    trn1 v16.4s, v8.4s, v9.4s
    srshl v11.4s, v25.4s, v31.4s
    srshl v2.4s, v16.4s, v31.4s
    str q10, [x0, #240]
    str q5, [x8, #240]
    ldur q8, [x10, #99]
    str q18, [x25, #240]
    ldur q9, [x11, #99]
    ldur q25, [x10, #100]
    ldur q16, [x11, #100]
    str q20, [x0, #384]
    str q1, [x8, #384]
    str q28, [x25, #384]
    ushl v0.2d, v0.2d, v24.2d
    ushl v4.2d, v4.2d, v24.2d
    ushl v7.2d, v7.2d, v26.2d
    ushl v3.2d, v3.2d, v26.2d
    str q11, [x0, #528]
    str q2, [x8, #528]
    trn1 v0.4s, v0.4s, v7.4s
    addp v7.4s, v11.4s, v2.4s
    str q7, [x25, #528]
    trn1 v4.4s, v4.4s, v3.4s
    sub v3.4s, v10.4s, v17.4s
    sub v17.4s, v20.4s, v17.4s
    sub v20.4s, v11.4s, v20.4s
    sub v10.4s, v11.4s, v10.4s
    sub v11.4s, v20.4s, v3.4s
    srshl v0.4s, v0.4s, v31.4s
    ushl v6.2d, v6.2d, v12.2d
    str q3, [x9, #96]
    sub v3.4s, v5.4s, v21.4s
    sub v21.4s, v1.4s, v21.4s
    sub v1.4s, v2.4s, v1.4s
    sub v5.4s, v2.4s, v5.4s
    ldur q2, [x10, #227]
    srshl v4.4s, v4.4s, v31.4s
    ushl v29.2d, v29.2d, v12.2d
    str q20, [x9, #240]
    ldur q20, [x11, #227]
    ushl v27.2d, v27.2d, v13.2d
    str q17, [x9, #384]
    ldur q17, [x10, #228]
    ushl v19.2d, v19.2d, v13.2d
    str q10, [x9, #528]
    ldur q10, [x11, #228]
    str q11, [x9, #672]
    sub v11.4s, v1.4s, v3.4s
    trn1 v6.4s, v6.4s, v27.4s
    sub v27.4s, v18.4s, v30.4s
    sub v30.4s, v28.4s, v30.4s
    sub v28.4s, v7.4s, v28.4s
    sub v18.4s, v7.4s, v18.4s
    addp v7.4s, v0.4s, v4.4s
    str q3, [x3, #96]
    trn1 v3.4s, v29.4s, v19.4s
    str q1, [x3, #240]
    str q21, [x3, #384]
    str q5, [x3, #528]
    str q11, [x3, #672]
    srshl v29.4s, v6.4s, v31.4s
    ushl v19.2d, v8.2d, v14.2d
    str q27, [x25, #672]
    srshl v1.4s, v3.4s, v31.4s
    ushl v21.2d, v9.2d, v14.2d
    ushl v5.2d, v25.2d, v15.2d
    str q28, [x25, #816]
    ushl v11.2d, v16.2d, v15.2d
    str q30, [x25, #960]
    ldur q6, [x1, #113]
    str q18, [x25, #1104]
    ldur q8, [x2, #113]
    ldur q27, [x1, #114]
    ldur q3, [x2, #114]
    addp v9.4s, v29.4s, v1.4s
    trn1 v25.4s, v19.4s, v5.4s
    trn1 v28.4s, v21.4s, v11.4s
    srshl v16.4s, v25.4s, v31.4s
    ushl v30.2d, v2.2d, v22.2d
    srshl v18.4s, v28.4s, v31.4s
    ushl v19.2d, v20.2d, v22.2d
    ushl v5.2d, v17.2d, v23.2d
    ushl v21.2d, v10.2d, v23.2d
    str q0, [x0, #112]
    str q4, [x8, #112]
    ldur q11, [x1, #241]
    str q7, [x25, #112]
    ldur q25, [x2, #241]
    ldur q2, [x1, #242]
    ldur q28, [x2, #242]
    addp v20.4s, v16.4s, v18.4s
    trn1 v17.4s, v30.4s, v5.4s
    trn1 v10.4s, v19.4s, v21.4s
    srshl v30.4s, v17.4s, v31.4s
    srshl v5.4s, v10.4s, v31.4s
    str q29, [x0, #256]
    str q1, [x8, #256]
    ldur q19, [x10, #113]
    str q9, [x25, #256]
    ldur q21, [x11, #113]
    ldur q17, [x10, #114]
    ldur q10, [x11, #114]
    str q16, [x0, #400]
    str q18, [x8, #400]
    str q20, [x25, #400]
    ushl v6.2d, v6.2d, v12.2d
    ushl v8.2d, v8.2d, v12.2d
    ushl v27.2d, v27.2d, v13.2d
    ushl v3.2d, v3.2d, v13.2d
    str q30, [x0, #544]
    str q5, [x8, #544]
    trn1 v6.4s, v6.4s, v27.4s
    addp v27.4s, v30.4s, v5.4s
    str q27, [x25, #544]
    trn1 v8.4s, v8.4s, v3.4s
    sub v3.4s, v29.4s, v0.4s
    sub v0.4s, v16.4s, v0.4s
    sub v16.4s, v30.4s, v16.4s
    sub v29.4s, v30.4s, v29.4s
    sub v30.4s, v16.4s, v3.4s
    srshl v6.4s, v6.4s, v31.4s
    ushl v11.2d, v11.2d, v14.2d
    str q3, [x9, #112]
    sub v3.4s, v1.4s, v4.4s
    sub v4.4s, v18.4s, v4.4s
    sub v18.4s, v5.4s, v18.4s
    sub v1.4s, v5.4s, v1.4s
    ldur d5, [x10, #242]
    srshl v8.4s, v8.4s, v31.4s
    ushl v25.2d, v25.2d, v14.2d
    str q16, [x9, #256]
    ldur d16, [x11, #242]
    ushl v2.2d, v2.2d, v15.2d
    str q0, [x9, #400]
    sub v0.4s, v18.4s, v3.4s
    ushl v28.2d, v28.2d, v15.2d
    str q29, [x9, #544]
    ldur d29, [x10, #248]
    str q30, [x9, #688]
    ldur d30, [x11, #248]
    trn1 v11.4s, v11.4s, v2.4s
    sub v2.4s, v9.4s, v7.4s
    sub v7.4s, v20.4s, v7.4s
    sub v20.4s, v27.4s, v20.4s
    sub v9.4s, v27.4s, v9.4s
    addp v27.4s, v6.4s, v8.4s
    str q3, [x3, #112]
    trn1 v3.4s, v25.4s, v28.4s
    str q18, [x3, #256]
    str q4, [x3, #400]
    str q1, [x3, #544]
    str q0, [x3, #688]
    srshl v25.4s, v11.4s, v31.4s
    ushl v28.2d, v19.2d, v22.2d
    str q2, [x25, #688]
    srshl v18.4s, v3.4s, v31.4s
    ushl v4.2d, v21.2d, v22.2d
    ushl v1.2d, v17.2d, v23.2d
    str q20, [x25, #832]
    ushl v0.2d, v10.2d, v23.2d
    str q7, [x25, #976]
    str q9, [x25, #1120]
    addp v11.4s, v25.4s, v18.4s
    trn1 v19.4s, v28.4s, v1.4s
    trn1 v2.4s, v4.4s, v0.4s
    zip1 v3.2d, v5.2d, v16.2d
    srshl v21.4s, v19.4s, v31.4s
    srshl v17.4s, v2.4s, v31.4s
    ushr v20.2d, v3.2d, #3
    ushr v10.2d, v3.2d, #31
    str q6, [x0, #128]
    str q8, [x8, #128]
    trn1 v7.4s, v20.4s, v10.4s
    zip1 v9.2d, v29.2d, v30.2d
    str q27, [x25, #128]
    ushr v28.2d, v9.2d, #12
    ushr v1.2d, v9.2d, #40
    addp v4.4s, v21.4s, v17.4s
    srshl v0.4s, v7.4s, v31.4s
    trn1 v5.4s, v28.4s, v1.4s
    srshl v16.4s, v5.4s, v31.4s
    str q25, [x0, #272]
    str q18, [x8, #272]
    str q11, [x25, #272]
    zip1 v19.2d, v0.2d, v16.2d
    zip2 v2.2d, v0.2d, v16.2d
    addp v3.4s, v19.4s, v2.4s
    sub v20.4s, v25.4s, v6.4s
    sub v10.4s, v19.4s, v21.4s
    str q21, [x0, #416]
    sub v29.4s, v21.4s, v6.4s
    str q17, [x8, #416]
    sub v30.4s, v19.4s, v25.4s
    sub v9.4s, v10.4s, v20.4s
    str q4, [x25, #416]
    sub v7.4s, v18.4s, v8.4s
    sub v28.4s, v2.4s, v17.4s
    sub v1.4s, v17.4s, v8.4s
    sub v5.4s, v2.4s, v18.4s
    sub v0.4s, v28.4s, v7.4s
    sub v16.4s, v11.4s, v27.4s
    str q19, [x0, #560]
    sub v6.4s, v3.4s, v4.4s
    str q2, [x8, #560]
    sub v21.4s, v4.4s, v27.4s
    str q3, [x25, #560]
    sub v25.4s, v3.4s, v11.4s
    str q20, [x9, #128]
    str q10, [x9, #272]
    str q29, [x9, #416]
    str q30, [x9, #560]
    str q9, [x9, #704]
    str q7, [x3, #128]
    str q28, [x3, #272]
    str q1, [x3, #416]
    str q5, [x3, #560]
    str q0, [x3, #704]
    str q16, [x25, #704]
    str q6, [x25, #848]
    str q21, [x25, #992]
    str q25, [x25, #1136]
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
    sub x29, x1, #1, lsl #12
    mov x7, x4
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    mov x16, x5
    mov x21, x13
    add x28, x29, #560
    ldp x5, x26, [x28, #0]
    mov x4, #0
    mov x9, #0
    mov x20, x14
    sub x5, x5, x6
    mov x10, #0
    mov x12, #0
    add x6, x6, x12, lsl #1
    mov x13, x7
    ldur d16, [x13, #0]
    ldur d17, [x13, #7]
    add x22, x13, #256
    sub x8, x5, x11
    mov x14, x16
    ldur d30, [x14, #0]
    ldur d0, [x14, #7]
    add x23, x14, #256
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x6, x6, x9, asr #28
    adr x24, .Lwk_round_shifts
    ldr q31, [x24]
    ldp q12, q13, [x24, #16]
    ldp q14, q15, [x24, #48]
    ldp q22, q23, [x24, #80]
    ldp q24, q26, [x24, #112]
    add x10, x6, x10, asr #57
    ldp x6, x12, [x29, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    bfi x4, x10, #0, #57
    ldur q1, [x13, #127]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #16]
    add x6, x6, x8, asr #28
    ldur q2, [x14, #127]
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    ldp x6, x11, [x29, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    shl v29.2d, v16.2d, #3
    sub x8, x5, x11
    orr x27, x4, x10, lsl #57
    ubfx x4, x10, #7, #50
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldp x6, x12, [x29, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    zip1 v17.2d, v17.2d, v0.2d
    sub x9, x5, x12
    orr x4, x4, x10, lsl #50
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x6, x6, x8, asr #28
    zip1 v0.2d, v16.2d, v17.2d
    ext v29.16b, v1.16b, v1.16b, #1
    zip2 v4.2d, v16.2d, v17.2d
    ext v30.16b, v2.16b, v2.16b, #1
    ushl v16.2d, v1.2d, v14.2d
    ldur q3, [x22, #-1]
    ushl v17.2d, v2.2d, v14.2d
    addp v8.4s, v0.4s, v4.4s
    ldur q5, [x23, #-1]
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v7.4s, v6.4s, v31.4s
    stp x27, x4, [x0, #-512]
    ubfx x4, x10, #14, #43
    add x10, x6, x10, asr #57
    ldp x6, x11, [x29, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    orr x27, x4, x10, lsl #43
    ubfx x4, x10, #21, #36
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q0, [x3, #0]
    ext v29.16b, v3.16b, v3.16b, #1
    str q4, [x20, #0]
    ext v30.16b, v5.16b, v5.16b, #1
    str q8, [x25, #0]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #64]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    add x10, x7, x10, asr #57
    ushl v16.2d, v3.2d, v22.2d
    orr x4, x4, x10, lsl #36
    addp v9.4s, v1.4s, v7.4s
    ushl v17.2d, v5.2d, v22.2d
    ldur q10, [x22, #127]
    ushl v29.2d, v29.2d, v23.2d
    ldur q11, [x23, #127]
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v2.4s, v2.4s, v31.4s
    sub x8, x5, x11
    srshl v6.4s, v6.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #144]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #80]
    str q7, [x20, #144]
    ext v29.16b, v10.16b, v10.16b, #1
    str q9, [x25, #144]
    stp x27, x4, [x0, #-496]
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #29
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v30.16b, v11.16b, v11.16b, #1
    ushl v16.2d, v10.2d, v24.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v10.4s, v2.4s, v6.4s
    ushl v17.2d, v11.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    stp x27, x4, [x0, #-480]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #15
    ubfx x4, x10, #49, #8
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #192]
    trn1 v18.4s, v17.4s, v30.4s
    add x10, x7, x10, asr #57
    srshl v3.4s, v3.4s, v31.4s
    orr x4, x4, x10, lsl #8
    srshl v19.4s, v18.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x3, #288]
    str q6, [x20, #288]
    str q10, [x25, #288]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    addp v11.4s, v3.4s, v19.4s
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    stp x27, x4, [x0, #-464]
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #58
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v20.4s, v3.4s, v1.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v17.4s, v16.4s
    ldur q25, [x13, #13]
    ldur q27, [x14, #13]
    stp x27, x4, [x0, #-448]
    ubfx x4, x10, #13, #44
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #128]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #44
    sub v28.4s, v7.4s, v4.4s
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    sub v5.4s, v19.4s, v6.4s
    str q3, [x3, #432]
    orr x4, x4, x10, lsl #37
    sub v29.4s, v6.4s, v4.4s
    str q19, [x20, #432]
    sub v19.4s, v19.4s, v7.4s
    str q11, [x25, #432]
    sub v30.4s, v5.4s, v28.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v2.16b, v25.16b, v25.16b, #1
    str q16, [x21, #0]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    sub v0.4s, v9.4s, v8.4s
    ext v1.16b, v27.16b, v27.16b, #1
    str q17, [x21, #144]
    sub v3.4s, v11.4s, v10.4s
    str q18, [x21, #288]
    sub v6.4s, v10.4s, v8.4s
    sub x5, x26, x6
    ushl v16.2d, v25.2d, v14.2d
    ldur q4, [x13, #141]
    sub v7.4s, v11.4s, v9.4s
    add x6, x6, x11, lsl #1
    str q20, [x21, #432]
    sub x9, x5, x12
    ushl v17.2d, v27.2d, v14.2d
    ldur q18, [x14, #141]
    str q21, [x21, #576]
    ushl v10.2d, v2.2d, v15.2d
    ushl v8.2d, v1.2d, v15.2d
    trn1 v25.4s, v16.4s, v10.4s
    add x28, x2, #576
    trn1 v11.4s, v17.4s, v8.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-432]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    stp x27, x4, [x0, #-432]
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #30
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    srshl v9.4s, v25.4s, v31.4s
    srshl v20.4s, v11.4s, v31.4s
    str q28, [x15, #0]
    str q5, [x15, #144]
    stp x27, x4, [x0, #-416]
    ubfx x4, x10, #41, #16
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q29, [x15, #288]
    str q19, [x15, #432]
    str q30, [x15, #576]
    str q0, [x25, #576]
    str q3, [x25, #720]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-416]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    str q6, [x25, #864]
    ext v29.16b, v4.16b, v4.16b, #1
    str q7, [x25, #1008]
    add x10, x7, x10, asr #57
    ext v30.16b, v18.16b, v18.16b, #1
    orr x27, x4, x10, lsl #16
    ubfx x4, x10, #48, #9
    add x10, x16, x10, asr #57
    ushl v16.2d, v4.2d, v22.2d
    orr x4, x4, x10, lsl #9
    addp v8.4s, v9.4s, v20.4s
    ushl v17.2d, v18.2d, v22.2d
    ldur q27, [x22, #13]
    ushl v29.2d, v29.2d, v23.2d
    ldur q21, [x23, #13]
    sub x5, x5, x6
    ushl v30.2d, v30.2d, v23.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-400]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q9, [x3, #16]
    str q20, [x20, #16]
    ext v29.16b, v27.16b, v27.16b, #1
    stp x27, x4, [x0, #-400]
    ubfx x4, x10, #55, #2
    add x10, x17, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #59
    ubfx x4, x10, #5, #52
    str q8, [x25, #16]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v30.16b, v21.16b, v21.16b, #1
    ushl v16.2d, v27.2d, v24.2d
    addp v2.4s, v1.4s, v5.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-384]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    ushl v17.2d, v21.2d, v24.2d
    ldur q10, [x22, #142]
    ushl v29.2d, v29.2d, v26.2d
    ldur q25, [x23, #142]
    ushl v30.2d, v30.2d, v26.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #52
    trn1 v11.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v28.4s, v11.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x3, #160]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q5, [x20, #160]
    ext v29.16b, v10.16b, v10.16b, #1
    str q2, [x25, #160]
    ext v30.16b, v25.16b, v25.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-368]
    ushl v16.2d, v10.2d, v12.2d
    ushl v17.2d, v25.2d, v12.2d
    addp v10.4s, v28.4s, v6.4s
    ushl v29.2d, v29.2d, v13.2d
    stp x27, x4, [x0, #-384]
    ubfx x4, x10, #12, #45
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #45
    ubfx x4, x10, #19, #38
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v13.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    stp x27, x4, [x0, #-368]
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #31
    ubfx x4, x10, #33, #24
    srshl v7.4s, v7.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-352]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #24
    str q28, [x3, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #304]
    str q10, [x25, #304]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v11.4s, v3.4s, v7.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-336]
    sub v16.4s, v1.4s, v9.4s
    sub v17.4s, v3.4s, v28.4s
    sub v18.4s, v28.4s, v9.4s
    sub v19.4s, v3.4s, v1.4s
    stp x27, x4, [x0, #-352]
    ubfx x4, x10, #40, #17
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #17
    ubfx x4, x10, #47, #10
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #10
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v0.4s, v17.4s, v16.4s
    sub x9, x5, x12
    ldur q4, [x13, #27]
    ldur q27, [x14, #27]
    stp x27, x4, [x0, #-336]
    ubfx x4, x10, #54, #3
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-320]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v21.4s, v5.4s, v20.4s
    orr x27, x4, x10, lsl #60
    ubfx x4, x10, #4, #53
    sub v25.4s, v7.4s, v6.4s
    add x10, x16, x10, asr #57
    str q3, [x3, #448]
    orr x4, x4, x10, lsl #53
    sub v29.4s, v6.4s, v20.4s
    str q7, [x20, #448]
    sub v30.4s, v7.4s, v5.4s
    str q11, [x25, #448]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    sub v20.4s, v25.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v28.16b, v4.16b, v4.16b, #1
    str q16, [x21, #16]
    sub v9.4s, v2.4s, v8.4s
    ext v1.16b, v27.16b, v27.16b, #1
    str q17, [x21, #160]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v3.4s, v11.4s, v10.4s
    ushl v16.2d, v4.2d, v22.2d
    str q18, [x21, #304]
    sub v6.4s, v10.4s, v8.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub v7.4s, v11.4s, v2.4s
    ushl v17.2d, v27.2d, v22.2d
    ldur q5, [x13, #155]
    str q19, [x21, #448]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ushl v4.2d, v28.2d, v23.2d
    ldur q18, [x14, #155]
    str q0, [x21, #592]
    sub x9, x5, x12
    ushl v10.2d, v1.2d, v23.2d
    trn1 v0.4s, v16.4s, v4.4s
    trn1 v4.4s, v17.4s, v10.4s
    srshl v0.4s, v0.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-304]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp x27, x4, [x0, #-320]
    ubfx x4, x10, #11, #46
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #46
    ubfx x4, x10, #18, #39
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub x8, x5, x11
    srshl v4.4s, v4.4s, v31.4s
    str q21, [x15, #16]
    str q25, [x15, #160]
    stp x27, x4, [x0, #-304]
    ubfx x4, x10, #25, #32
    str q29, [x15, #304]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q30, [x15, #448]
    str q20, [x15, #592]
    str q9, [x25, #592]
    str q3, [x25, #736]
    str q6, [x25, #880]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-288]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    str q7, [x25, #1024]
    ext v29.16b, v5.16b, v5.16b, #1
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #32
    ext v30.16b, v18.16b, v18.16b, #1
    ubfx x4, x10, #32, #25
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #25
    ushl v16.2d, v5.2d, v24.2d
    addp v8.4s, v0.4s, v4.4s
    ushl v17.2d, v18.2d, v24.2d
    ldur q11, [x22, #28]
    ushl v29.2d, v29.2d, v26.2d
    ldur q2, [x23, #28]
    ushl v30.2d, v30.2d, v26.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v1.4s, v16.4s, v29.4s
    sub x8, x5, x11
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-272]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q0, [x3, #32]
    str q4, [x20, #32]
    str q8, [x25, #32]
    ext v29.16b, v11.16b, v11.16b, #1
    stp x27, x4, [x0, #-288]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #18
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #11
    ext v30.16b, v2.16b, v2.16b, #1
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v16.2d, v11.2d, v12.2d
    addp v9.4s, v1.4s, v5.4s
    ushl v17.2d, v2.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-256]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    stp x27, x4, [x0, #-272]
    ubfx x4, x10, #53, #4
    ushl v30.2d, v30.2d, v13.2d
    ldur q27, [x22, #156]
    trn1 v2.4s, v16.4s, v29.4s
    ldur q19, [x23, #156]
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    trn1 v6.4s, v17.4s, v30.4s
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #61
    srshl v2.4s, v2.4s, v31.4s
    ubfx x4, x10, #3, #54
    add x10, x17, x10, asr #57
    srshl v6.4s, v6.4s, v31.4s
    orr x4, x4, x10, lsl #54
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #176]
    str q5, [x20, #176]
    str q9, [x25, #176]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-240]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v29.16b, v27.16b, v27.16b, #1
    ext v30.16b, v19.16b, v19.16b, #1
    ushl v16.2d, v27.2d, v14.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v10.4s, v2.4s, v6.4s
    sub x9, x5, x12
    ushl v17.2d, v19.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    stp x27, x4, [x0, #-256]
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #47
    ubfx x4, x10, #17, #40
    trn1 v3.4s, v16.4s, v29.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-224]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #40
    srshl v7.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x3, #320]
    str q6, [x20, #320]
    str q10, [x25, #320]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v11.4s, v3.4s, v7.4s
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-208]
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    stp x27, x4, [x0, #-240]
    ubfx x4, x10, #24, #33
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #33
    ubfx x4, x10, #31, #26
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #26
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v20.4s, v17.4s, v16.4s
    ldur q28, [x13, #41]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q21, [x14, #41]
    stp x27, x4, [x0, #-224]
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #19
    ubfx x4, x10, #45, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-192]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    sub v25.4s, v5.4s, v4.4s
    sub v27.4s, v7.4s, v6.4s
    str q3, [x3, #464]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v29.4s, v6.4s, v4.4s
    str q7, [x20, #464]
    str q11, [x25, #464]
    sub v30.4s, v7.4s, v5.4s
    sub v2.4s, v27.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v0.16b, v28.16b, v28.16b, #1
    str q16, [x21, #32]
    str q17, [x21, #176]
    sub v1.4s, v9.4s, v8.4s
    ext v3.16b, v21.16b, v21.16b, #1
    sub v6.4s, v11.4s, v10.4s
    ushl v16.2d, v28.2d, v24.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q18, [x21, #320]
    sub v4.4s, v10.4s, v8.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ushl v17.2d, v21.2d, v24.2d
    sub v21.4s, v11.4s, v9.4s
    ldur q7, [x13, #170]
    str q19, [x21, #464]
    sub x5, x26, x6
    str q20, [x21, #608]
    add x6, x6, x11, lsl #1
    ushl v5.2d, v0.2d, v26.2d
    ldur q28, [x14, #170]
    sub x9, x5, x12
    ushl v18.2d, v3.2d, v26.2d
    trn1 v0.4s, v16.4s, v5.4s
    trn1 v10.4s, v17.4s, v18.4s
    srshl v0.4s, v0.4s, v31.4s
    stp x27, x4, [x0, #-208]
    ubfx x4, x10, #52, #5
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #62
    ubfx x4, x10, #2, #55
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-176]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v8.4s, v10.4s, v31.4s
    str q25, [x15, #32]
    str q27, [x15, #176]
    str q29, [x15, #320]
    stp x27, x4, [x0, #-192]
    ubfx x4, x10, #9, #48
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q30, [x15, #464]
    str q2, [x15, #608]
    str q1, [x25, #608]
    str q6, [x25, #752]
    str q4, [x25, #896]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-160]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    ext v29.16b, v7.16b, v7.16b, #1
    str q21, [x25, #1040]
    add x10, x7, x10, asr #57
    ext v30.16b, v28.16b, v28.16b, #1
    orr x27, x4, x10, lsl #48
    ubfx x4, x10, #16, #41
    add x10, x16, x10, asr #57
    ushl v16.2d, v7.2d, v12.2d
    orr x4, x4, x10, lsl #41
    addp v11.4s, v0.4s, v8.4s
    ushl v17.2d, v28.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    ldur q9, [x22, #42]
    sub x5, x5, x6
    trn1 v1.4s, v16.4s, v29.4s
    ldur q19, [x23, #42]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-144]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q0, [x3, #48]
    str q8, [x20, #48]
    str q11, [x25, #48]
    stp x27, x4, [x0, #-176]
    ubfx x4, x10, #23, #34
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #34
    ubfx x4, x10, #30, #27
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #27
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v29.16b, v9.16b, v9.16b, #1
    ext v30.16b, v19.16b, v19.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-128]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    ushl v16.2d, v9.2d, v14.2d
    ldur q20, [x22, #170]
    stp x27, x4, [x0, #-160]
    ubfx x4, x10, #37, #20
    addp v9.4s, v1.4s, v5.4s
    add x10, x7, x10, asr #57
    ushl v17.2d, v19.2d, v14.2d
    orr x27, x4, x10, lsl #20
    ldur q3, [x23, #170]
    ubfx x4, x10, #44, #13
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    sub x5, x5, x6
    srshl v2.4s, v2.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v6.4s, v6.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #192]
    str q5, [x20, #192]
    ext v29.16b, v20.16b, v20.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-112]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q9, [x25, #192]
    ext v30.16b, v3.16b, v3.16b, #1
    ushl v16.2d, v20.2d, v22.2d
    addp v10.4s, v2.4s, v6.4s
    ushl v17.2d, v3.2d, v22.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v23.2d
    stp x27, x4, [x0, #-144]
    ubfx x4, x10, #51, #6
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #63
    ubfx x4, x10, #1, #56
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-96]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #56
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x3, #336]
    str q6, [x20, #336]
    str q10, [x25, #336]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v18.4s, v3.4s, v7.4s
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-80]
    sub v25.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    stp x27, x4, [x0, #-128]
    ubfx x4, x10, #8, #49
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #49
    ubfx x4, x10, #15, #42
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #42
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v20.4s, v17.4s, v16.4s
    ldur q27, [x13, #56]
    ldur q4, [x14, #56]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x27, x4, [x0, #-112]
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #35
    ubfx x4, x10, #29, #28
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-64]
    add x24, x6, x8, asr #28
    sub v21.4s, v5.4s, v8.4s
    sub v28.4s, v7.4s, v6.4s
    str q3, [x3, #480]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v29.4s, v6.4s, v8.4s
    str q7, [x20, #480]
    sub v30.4s, v7.4s, v5.4s
    str q18, [x25, #480]
    sub v2.4s, v28.4s, v21.4s
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v0.16b, v27.16b, v27.16b, #1
    str q16, [x21, #48]
    ext v1.16b, v4.16b, v4.16b, #1
    sub v3.4s, v9.4s, v11.4s
    str q17, [x21, #192]
    sub v6.4s, v18.4s, v10.4s
    ushl v16.2d, v27.2d, v12.2d
    str q25, [x21, #336]
    sub v8.4s, v10.4s, v11.4s
    sub x8, x5, x11
    ushl v17.2d, v4.2d, v12.2d
    sub v7.4s, v18.4s, v9.4s
    str q19, [x21, #480]
    ushl v5.2d, v0.2d, v13.2d
    str q20, [x21, #624]
    ushl v27.2d, v1.2d, v13.2d
    ldur q25, [x13, #184]
    trn1 v0.4s, v16.4s, v5.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q10, [x14, #184]
    trn1 v4.4s, v17.4s, v27.4s
    srshl v0.4s, v0.4s, v31.4s
    stp x27, x4, [x0, #-96]
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #21
    ubfx x4, x10, #43, #14
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #14
    srshl v4.4s, v4.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-48]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x15, #48]
    sub x8, x5, x11
    str q28, [x15, #192]
    str q29, [x15, #336]
    stp x27, x4, [x0, #-80]
    ubfx x4, x10, #50, #7
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #7
    mov x4, #0
    str q30, [x15, #480]
    str q2, [x15, #624]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q3, [x25, #624]
    str q6, [x25, #768]
    str q8, [x25, #912]
    str q7, [x25, #1056]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-32]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    add x10, x7, x10, asr #57
    bfi x4, x10, #0, #57
    ext v29.16b, v25.16b, v25.16b, #1
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #57
    ext v30.16b, v10.16b, v10.16b, #1
    ushl v16.2d, v25.2d, v14.2d
    ldur q11, [x22, #56]
    addp v8.4s, v0.4s, v4.4s
    ushl v17.2d, v10.2d, v14.2d
    ldur q18, [x23, #56]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushl v29.2d, v29.2d, v15.2d
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v5.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-16]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q0, [x3, #64]
    stp x27, x4, [x0, #-64]
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #50
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #43
    ext v29.16b, v11.16b, v11.16b, #1
    str q4, [x20, #64]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q8, [x25, #64]
    ext v30.16b, v18.16b, v18.16b, #1
    ushl v16.2d, v11.2d, v22.2d
    stp x27, x4, [x0, #-48]
    ubfx x4, x10, #21, #36
    addp v9.4s, v1.4s, v5.4s
    ushl v17.2d, v18.2d, v22.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #0]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    ldur q19, [x22, #184]
    ushl v29.2d, v29.2d, v23.2d
    ldur q20, [x23, #184]
    ushl v30.2d, v30.2d, v23.2d
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #36
    trn1 v2.4s, v16.4s, v29.4s
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    trn1 v6.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #208]
    str q5, [x20, #208]
    ext v29.16b, v19.16b, v19.16b, #1
    str q9, [x25, #208]
    ext v30.16b, v20.16b, v20.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #16]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v19.2d, v24.2d
    ushl v17.2d, v20.2d, v24.2d
    addp v10.4s, v2.4s, v6.4s
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    stp x27, x4, [x0, #-32]
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #22
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #15
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    stp x27, x4, [x0, #-16]
    ubfx x4, x10, #49, #8
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #8
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q2, [x3, #352]
    sub x8, x5, x11
    str q6, [x20, #352]
    str q10, [x25, #352]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v11.4s, v3.4s, v7.4s
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    ldur q27, [x13, #70]
    ldur q21, [x14, #70]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x27, x4, [x0, #0]
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #51
    ubfx x4, x10, #13, #44
    sub v28.4s, v5.4s, v4.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #64]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    sub v25.4s, v7.4s, v6.4s
    str q3, [x3, #496]
    sub v29.4s, v6.4s, v4.4s
    str q7, [x20, #496]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    str q11, [x25, #496]
    sub v30.4s, v7.4s, v5.4s
    sub v2.4s, v25.4s, v28.4s
    sub x5, x5, x6
    ext v0.16b, v27.16b, v27.16b, #1
    str q16, [x21, #64]
    sub v1.4s, v9.4s, v8.4s
    ext v3.16b, v21.16b, v21.16b, #1
    str q17, [x21, #208]
    sub v6.4s, v11.4s, v10.4s
    ushl v16.2d, v27.2d, v14.2d
    str q18, [x21, #352]
    sub v4.4s, v10.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q7, [x13, #198]
    sub v5.4s, v11.4s, v9.4s
    ushl v17.2d, v21.2d, v14.2d
    str q19, [x21, #496]
    ldur q27, [x14, #198]
    ushl v18.2d, v0.2d, v15.2d
    str q20, [x21, #640]
    ushl v10.2d, v3.2d, v15.2d
    trn1 v0.4s, v16.4s, v18.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v8.4s, v17.4s, v10.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v11.4s, v8.4s, v31.4s
    stp x27, x4, [x0, #16]
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #37
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q28, [x15, #64]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #80]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q25, [x15, #208]
    str q29, [x15, #352]
    stp x27, x4, [x0, #32]
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #23
    ubfx x4, x10, #41, #16
    str q30, [x15, #496]
    str q2, [x15, #640]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x25, #640]
    str q6, [x25, #784]
    ext v29.16b, v7.16b, v7.16b, #1
    str q4, [x25, #928]
    str q5, [x25, #1072]
    ext v30.16b, v27.16b, v27.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    ushl v16.2d, v7.2d, v22.2d
    add x10, x7, x10, asr #57
    addp v8.4s, v0.4s, v11.4s
    orr x4, x4, x10, lsl #16
    ushl v17.2d, v27.2d, v22.2d
    ldur q9, [x22, #70]
    ushl v29.2d, v29.2d, v23.2d
    ldur q21, [x23, #70]
    ushl v30.2d, v30.2d, v23.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    sub x5, x5, x6
    srshl v1.4s, v1.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q0, [x3, #80]
    str q11, [x20, #80]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    ext v29.16b, v9.16b, v9.16b, #1
    str q8, [x25, #80]
    ext v30.16b, v21.16b, v21.16b, #1
    stp x27, x4, [x0, #48]
    ubfx x4, x10, #48, #9
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #9
    ubfx x4, x10, #55, #2
    add x10, x17, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #59
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v9.2d, v24.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v9.4s, v1.4s, v5.4s
    ushl v17.2d, v21.2d, v24.2d
    sub x9, x5, x12
    ldur q19, [x22, #199]
    ushl v29.2d, v29.2d, v26.2d
    ldur q20, [x23, #199]
    ushl v30.2d, v30.2d, v26.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    stp x27, x4, [x0, #64]
    ubfx x4, x10, #5, #52
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #128]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    srshl v2.4s, v2.4s, v31.4s
    add x10, x7, x10, asr #57
    srshl v6.4s, v6.4s, v31.4s
    orr x27, x4, x10, lsl #52
    ubfx x4, x10, #12, #45
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x3, #224]
    str q5, [x20, #224]
    str q9, [x25, #224]
    ext v29.16b, v19.16b, v19.16b, #1
    ext v30.16b, v20.16b, v20.16b, #1
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v16.2d, v19.2d, v12.2d
    ushl v17.2d, v20.2d, v12.2d
    addp v10.4s, v2.4s, v6.4s
    ushl v29.2d, v29.2d, v13.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #144]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushl v30.2d, v30.2d, v13.2d
    sub x8, x5, x11
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    stp x27, x4, [x0, #80]
    ubfx x4, x10, #19, #38
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #38
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #31
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x27, x4, [x0, #96]
    ubfx x4, x10, #33, #24
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #160]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #24
    str q2, [x3, #368]
    ubfx x4, x10, #40, #17
    add x10, x16, x10, asr #57
    str q6, [x20, #368]
    orr x4, x4, x10, lsl #17
    sub x5, x5, x6
    str q10, [x25, #368]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v18.4s, v3.4s, v7.4s
    sub x9, x5, x12
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v28.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #176]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v19.4s, v3.4s, v1.4s
    sub x8, x5, x11
    sub v20.4s, v17.4s, v16.4s
    ldur q25, [x13, #84]
    ldur q4, [x14, #84]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    stp x27, x4, [x0, #112]
    ubfx x4, x10, #47, #10
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #10
    ubfx x4, x10, #54, #3
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v27.4s, v5.4s, v11.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    sub v21.4s, v7.4s, v6.4s
    ldp x5, x26, [x28, #192]
    str q3, [x3, #512]
    sub v29.4s, v6.4s, v11.4s
    str q7, [x20, #512]
    add x10, x7, x10, asr #57
    str q18, [x25, #512]
    sub v30.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #60
    sub v2.4s, v21.4s, v27.4s
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ext v0.16b, v25.16b, v25.16b, #1
    str q16, [x21, #80]
    sub v1.4s, v9.4s, v8.4s
    ext v3.16b, v4.16b, v4.16b, #1
    str q17, [x21, #224]
    sub v6.4s, v18.4s, v10.4s
    ushl v16.2d, v25.2d, v22.2d
    sub v11.4s, v10.4s, v8.4s
    str q28, [x21, #368]
    sub x5, x5, x6
    sub v7.4s, v18.4s, v9.4s
    ushl v17.2d, v4.2d, v22.2d
    add x6, x6, x12, lsl #1
    ldur q5, [x13, #212]
    str q19, [x21, #512]
    sub x8, x5, x11
    ushl v25.2d, v0.2d, v23.2d
    ldur q10, [x14, #212]
    str q20, [x21, #656]
    ushl v8.2d, v3.2d, v23.2d
    trn1 v0.4s, v16.4s, v25.4s
    trn1 v4.4s, v17.4s, v8.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    stp x27, x4, [x0, #128]
    ubfx x4, x10, #4, #53
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #53
    ubfx x4, x10, #11, #46
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q27, [x15, #80]
    str q21, [x15, #224]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #208]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q29, [x15, #368]
    str q30, [x15, #512]
    stp x27, x4, [x0, #144]
    ubfx x4, x10, #18, #39
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #39
    ubfx x4, x10, #25, #32
    str q2, [x15, #656]
    str q1, [x25, #656]
    str q6, [x25, #800]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q11, [x25, #944]
    str q7, [x25, #1088]
    ext v29.16b, v5.16b, v5.16b, #1
    ext v30.16b, v10.16b, v10.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #224]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    ushl v16.2d, v5.2d, v24.2d
    add x10, x7, x10, asr #57
    addp v8.4s, v0.4s, v4.4s
    ushl v17.2d, v10.2d, v24.2d
    ldur q28, [x22, #85]
    orr x4, x4, x10, lsl #32
    ushl v29.2d, v29.2d, v26.2d
    ldur q18, [x23, #85]
    ushl v30.2d, v30.2d, v26.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x5, x6
    srshl v5.4s, v5.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q0, [x3, #96]
    str q4, [x20, #96]
    str q8, [x25, #96]
    ext v29.16b, v28.16b, v28.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #240]
    ext v30.16b, v18.16b, v18.16b, #1
    stp x27, x4, [x0, #160]
    ubfx x4, x10, #32, #25
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #25
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #18
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v28.2d, v12.2d
    addp v9.4s, v1.4s, v5.4s
    ushl v17.2d, v18.2d, v12.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    stp x27, x4, [x0, #176]
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #11
    ubfx x4, x10, #53, #4
    ldur q19, [x22, #213]
    trn1 v2.4s, v16.4s, v29.4s
    ldur q20, [x23, #213]
    trn1 v6.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #256]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x3, #240]
    str q5, [x20, #240]
    str q9, [x25, #240]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v29.16b, v19.16b, v19.16b, #1
    ext v30.16b, v20.16b, v20.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #272]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v19.2d, v14.2d
    ushl v17.2d, v20.2d, v14.2d
    addp v10.4s, v2.4s, v6.4s
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v3.4s, v16.4s, v29.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v7.4s, v17.4s, v30.4s
    stp x27, x4, [x0, #192]
    ubfx x4, x10, #3, #54
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #54
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #47
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #288]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    stp x27, x4, [x0, #208]
    ubfx x4, x10, #17, #40
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #40
    ubfx x4, x10, #24, #33
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    str q2, [x3, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #384]
    str q10, [x25, #384]
    addp v11.4s, v3.4s, v7.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v1.4s, v0.4s
    sub x9, x5, x12
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #304]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur q25, [x13, #98]
    sub x8, x5, x11
    ldur q27, [x14, #98]
    stp x27, x4, [x0, #224]
    ubfx x4, x10, #31, #26
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #26
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #19
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v5.4s, v4.4s
    sub v28.4s, v7.4s, v6.4s
    str q3, [x3, #528]
    sub v29.4s, v6.4s, v4.4s
    stp x27, x4, [x0, #240]
    ubfx x4, x10, #45, #12
    str q7, [x20, #528]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    ldp x5, x26, [x28, #320]
    sub v30.4s, v7.4s, v5.4s
    str q11, [x25, #528]
    sub v2.4s, v28.4s, v21.4s
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #12
    ubfx x4, x10, #52, #5
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #62
    ext v0.16b, v25.16b, v25.16b, #1
    str q16, [x21, #96]
    sub v1.4s, v9.4s, v8.4s
    ext v3.16b, v27.16b, v27.16b, #1
    str q17, [x21, #240]
    sub v6.4s, v11.4s, v10.4s
    ushl v16.2d, v25.2d, v24.2d
    sub v4.4s, v10.4s, v8.4s
    sub x5, x5, x6
    str q18, [x21, #384]
    sub v7.4s, v11.4s, v9.4s
    ushl v17.2d, v27.2d, v24.2d
    add x6, x6, x12, lsl #1
    ldur q5, [x13, #227]
    str q19, [x21, #528]
    sub x8, x5, x11
    ushl v25.2d, v0.2d, v26.2d
    ldur q10, [x14, #227]
    str q20, [x21, #672]
    ushl v8.2d, v3.2d, v26.2d
    trn1 v0.4s, v16.4s, v25.4s
    trn1 v18.4s, v17.4s, v8.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v0.4s, v0.4s, v31.4s
    srshl v11.4s, v18.4s, v31.4s
    str q21, [x15, #96]
    str q28, [x15, #240]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #336]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q29, [x15, #384]
    str q30, [x15, #528]
    stp x27, x4, [x0, #256]
    ubfx x4, x10, #2, #55
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #55
    ubfx x4, x10, #9, #48
    str q2, [x15, #672]
    str q1, [x25, #672]
    str q6, [x25, #816]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q4, [x25, #960]
    ext v29.16b, v5.16b, v5.16b, #1
    str q7, [x25, #1104]
    ext v30.16b, v10.16b, v10.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #352]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    ushl v16.2d, v5.2d, v12.2d
    add x10, x7, x10, asr #57
    addp v8.4s, v0.4s, v11.4s
    ushl v17.2d, v10.2d, v12.2d
    orr x4, x4, x10, lsl #48
    ushl v29.2d, v29.2d, v13.2d
    ldur q9, [x22, #99]
    ushl v30.2d, v30.2d, v13.2d
    ldur q27, [x23, #99]
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x5, x6
    srshl v5.4s, v5.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q0, [x3, #112]
    str q11, [x20, #112]
    str q8, [x25, #112]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #368]
    stp x27, x4, [x0, #272]
    ubfx x4, x10, #16, #41
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #41
    ubfx x4, x10, #23, #34
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #34
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v29.16b, v9.16b, v9.16b, #1
    ext v30.16b, v27.16b, v27.16b, #1
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v16.2d, v9.2d, v14.2d
    addp v9.4s, v1.4s, v5.4s
    ushl v17.2d, v27.2d, v14.2d
    ldur q24, [x22, #227]
    ushl v29.2d, v29.2d, v15.2d
    ldur q19, [x23, #227]
    stp x27, x4, [x0, #288]
    ubfx x4, x10, #30, #27
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #27
    ubfx x4, x10, #37, #20
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #384]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    ushl v30.2d, v30.2d, v15.2d
    trn1 v2.4s, v16.4s, v29.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #20
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x3, #256]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q5, [x20, #256]
    ext v29.16b, v24.16b, v24.16b, #1
    str q9, [x25, #256]
    ext v30.16b, v19.16b, v19.16b, #1
    ushl v16.2d, v24.2d, v22.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #400]
    addp v10.4s, v2.4s, v6.4s
    ushl v17.2d, v19.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    stp x27, x4, [x0, #304]
    ubfx x4, x10, #44, #13
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #13
    ubfx x4, x10, #51, #6
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #63
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v7.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    stp x27, x4, [x0, #320]
    ubfx x4, x10, #1, #56
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #416]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #56
    ubfx x4, x10, #8, #49
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #49
    str q2, [x3, #400]
    str q6, [x20, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q10, [x25, #400]
    sub x8, x5, x11
    addp v20.4s, v3.4s, v7.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub v17.4s, v3.4s, v2.4s
    sub x9, x5, x12
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    add x29, x29, #3680
    sub v26.4s, v17.4s, v16.4s
    add x28, x29, #416
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #0]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #0]
    sub x5, x5, x6
    ldur q25, [x13, #113]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q21, [x14, #113]
    stp x27, x4, [x0, #336]
    ubfx x4, x10, #15, #42
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #42
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v28.4s, v5.4s, v11.4s
    str q3, [x3, #544]
    sub v4.4s, v7.4s, v6.4s
    stp x27, x4, [x0, #352]
    ubfx x4, x10, #29, #28
    sub v27.4s, v6.4s, v11.4s
    str q7, [x20, #544]
    str q20, [x25, #544]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #32]
    sub v24.4s, v7.4s, v5.4s
    ldp x5, x26, [x28, #16]
    sub v29.4s, v4.4s, v28.4s
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #28
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #21
    str q16, [x21, #112]
    ext v30.16b, v25.16b, v25.16b, #1
    sub v2.4s, v9.4s, v8.4s
    str q17, [x21, #256]
    sub v0.4s, v20.4s, v10.4s
    ext v1.16b, v21.16b, v21.16b, #1
    sub v3.4s, v10.4s, v8.4s
    ushl v16.2d, v25.2d, v12.2d
    str q18, [x21, #400]
    sub v6.4s, v20.4s, v9.4s
    add x1, x1, #512
    ushl v17.2d, v21.2d, v12.2d
    str q19, [x21, #544]
    ushl v11.2d, v30.2d, v13.2d
    str q26, [x21, #688]
    sub x5, x5, x6
    ushl v30.2d, v1.2d, v13.2d
    ldur q7, [x13, #241]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v5.4s, v16.4s, v11.4s
    ldur q10, [x14, #241]
    trn1 v8.4s, v17.4s, v30.4s
    srshl v25.4s, v5.4s, v31.4s
    srshl v18.4s, v8.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q28, [x15, #112]
    str q4, [x15, #256]
    str q27, [x15, #400]
    str q24, [x15, #544]
    stp x27, x4, [x0, #368]
    ubfx x4, x10, #43, #14
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #14
    ubfx x4, x10, #50, #7
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q29, [x15, #688]
    str q2, [x25, #688]
    str q0, [x25, #832]
    str q3, [x25, #976]
    str q6, [x25, #1120]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v29.16b, v7.16b, v7.16b, #1
    ext v30.16b, v10.16b, v10.16b, #1
    stp x27, x4, [x0, #384]
    mov x4, #0
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    ushl v16.2d, v7.2d, v14.2d
    add x10, x7, x10, asr #57
    ldur q20, [x22, #113]
    bfi x4, x10, #0, #57
    addp v8.4s, v25.4s, v18.4s
    add x10, x16, x10, asr #57
    ushl v17.2d, v10.2d, v14.2d
    orr x27, x4, x10, lsl #57
    ldur q9, [x23, #113]
    ubfx x4, x10, #7, #50
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #50
    trn1 v1.4s, v16.4s, v29.4s
    sub x5, x5, x6
    trn1 v5.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q25, [x3, #128]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #64]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q18, [x20, #128]
    ext v29.16b, v20.16b, v20.16b, #1
    str q8, [x25, #128]
    ext v30.16b, v9.16b, v9.16b, #1
    ushl v16.2d, v20.2d, v22.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    addp v21.4s, v1.4s, v5.4s
    sub x9, x5, x12
    ushl v17.2d, v9.2d, v22.2d
    ldur d12, [x22, #242]
    ushl v29.2d, v29.2d, v23.2d
    ldur d19, [x23, #242]
    stp x27, x4, [x0, #400]
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #43
    ubfx x4, x10, #21, #36
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #80]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    srshl v6.4s, v6.4s, v31.4s
    ldur d17, [x22, #248]
    ldur d30, [x23, #248]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x3, #272]
    str q5, [x20, #272]
    str q21, [x25, #272]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v10.4s, v2.4s, v6.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    zip1 v16.2d, v12.2d, v19.2d
    stp x27, x4, [x0, #416]
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    orr x27, x4, x10, lsl #29
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushr v29.2d, v16.2d, #3
    ushr v26.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v26.4s
    srshl v16.4s, v16.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x27, x4, [x0, #432]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    orr x27, x4, x10, lsl #15
    ubfx x4, x10, #49, #8
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    add x24, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    ushr v30.2d, v17.2d, #40
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    str q2, [x3, #416]
    str q6, [x20, #416]
    str q10, [x25, #416]
    sub x5, x5, x6
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    zip2 v7.2d, v16.2d, v17.2d
    addp v11.4s, v3.4s, v7.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    sub x5, x26, x6
    sub v16.4s, v1.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v17.4s, v3.4s, v2.4s
    sub v13.4s, v2.4s, v25.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #128]
    stp x27, x4, [x0, #448]
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #58
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    sub v28.4s, v5.4s, v18.4s
    mov x6, xzr
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mov x12, xzr
    sub x9, x5, x12
    sub v4.4s, v7.4s, v6.4s
    stp x27, x4, [x0, #464]
    ubfx x4, x10, #13, #44
    str q3, [x3, #560]
    sub v18.4s, v6.4s, v18.4s
    str q7, [x20, #560]
    sub v27.4s, v7.4s, v5.4s
    str q11, [x25, #560]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    sub v24.4s, v4.4s, v28.4s
    add x10, x7, x10, asr #57
    orr x27, x4, x10, lsl #44
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q16, [x21, #128]
    sub v0.4s, v21.4s, v8.4s
    str q17, [x21, #272]
    sub v14.4s, v11.4s, v10.4s
    sub v15.4s, v10.4s, v8.4s
    str q13, [x21, #416]
    sub v21.4s, v11.4s, v21.4s
    str q19, [x21, #560]
    str q20, [x21, #704]
    str q28, [x15, #128]
    str q4, [x15, #272]
    str q18, [x15, #416]
    str q27, [x15, #560]
    stp x27, x4, [x0, #480]
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    orr x27, x4, x10, lsl #30
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q24, [x15, #704]
    str q0, [x25, #704]
    str q14, [x25, #848]
    str q15, [x25, #992]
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
    ldr q21, [x1, #1136]
    ldr q23, [x1, #1696]
    ldr q24, [x1, #1984]
    ldr q28, [x1, #2544]
    ldr q29, [x1, #2832]
    ldr q22, [x1, #3392]
    ldr q25, [x1, #3680]
    ldp w23, w24, [sp, #8]
    ldr q26, [x1, #4240]
    ldr q27, [x1, #4528]
    smull x26, w4, w23
    smull x27, w5, w23
    ldr q30, [x1, #5088]
    ldr q31, [x1, #5376]
    add v19.2d, v19.2d, v20.2d
    smull x28, w22, w24
    sub v20.2d, v19.2d, v23.2d
    smaddl x27, w4, w24, x27
    sub v23.2d, v19.2d, v24.2d
    ldr q19, [x1, #5936]
    ldr q24, [x1, #6224]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    ldp w23, w24, [sp, #24]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    sub v26.2d, v29.2d, v27.2d
    smaddl x28, w21, w23, x28
    str q28, [x0, #288]
    ldr q29, [x1, #320]
    add v27.2d, v26.2d, v25.2d
    ldr q28, [x1, #880]
    sub v30.2d, v18.2d, v30.2d
    ldr q25, [x1, #1168]
    add v18.2d, v23.2d, v30.2d
    smull x29, w22, w23
    smaddl x28, w20, w24, x28
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #1728]
    smaddl x29, w21, w24, x29
    sub v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #2016]
    ldp w23, w24, [sp, #40]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    str q27, [x0, #1728]
    ldr q27, [x1, #32]
    add v26.2d, v26.2d, v22.2d
    ldr q22, [x1, #2576]
    smaddl x28, w19, w23, x28
    add v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #2864]
    smaddl x29, w20, w23, x29
    str q18, [x0, #576]
    add v23.2d, v26.2d, v23.2d
    ldr q18, [x1, #3424]
    sub v26.2d, v20.2d, v31.2d
    ldr q20, [x1, #3712]
    smaddl x28, w17, w24, x28
    sub v23.2d, v23.2d, v31.2d
    smaddl x29, w19, w24, x29
    smlal v26.2d, v0.2s, v9.2s
    add v31.2d, v29.2d, v28.2d
    ldr q28, [x1, #4272]
    ldp w23, w24, [sp, #56]
    str q30, [x0, #1440]
    ldr q29, [x1, #4560]
    sub v30.2d, v31.2d, v19.2d
    smaddl x28, w16, w23, x28
    smlal2 v23.2d, v0.4s, v17.4s
    sub v19.2d, v31.2d, v24.2d
    smlal v23.2d, v1.2s, v17.2s
    smaddl x29, w17, w23, x29
    add v31.2d, v30.2d, v27.2d
    smlal2 v23.2d, v1.4s, v16.4s
    ldr q24, [x1, #5120]
    smaddl x28, w15, w24, x28
    add v25.2d, v25.2d, v22.2d
    smaddl x29, w16, w24, x29
    smlal v23.2d, v2.2s, v16.2s
    ldr q22, [x1, #5408]
    add v27.2d, v27.2d, v25.2d
    smlal2 v23.2d, v2.4s, v15.4s
    ldp w23, w24, [sp, #72]
    smaddl x28, w14, w23, x28
    add v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #5968]
    add v25.2d, v20.2d, v25.2d
    smlal v23.2d, v3.2s, v15.2s
    str q31, [x0, #320]
    smlal2 v23.2d, v3.4s, v14.4s
    smaddl x29, w15, w23, x29
    ldr q31, [x1, #6256]
    sub v28.2d, v21.2d, v28.2d
    smlal v23.2d, v4.2s, v14.2s
    smaddl x28, w13, w24, x28
    sub v21.2d, v21.2d, v29.2d
    add v29.2d, v21.2d, v20.2d
    smlal2 v23.2d, v4.4s, v13.4s
    smlal v23.2d, v5.2s, v13.2s
    smaddl x29, w14, w24, x29
    sub v20.2d, v27.2d, v24.2d
    smlal2 v23.2d, v5.4s, v12.4s
    add v27.2d, v19.2d, v20.2d
    ldr q24, [x1, #560]
    smlal v23.2d, v6.2s, v12.2s
    ldp w23, w24, [sp, #88]
    smlal2 v23.2d, v6.4s, v11.4s
    add v22.2d, v22.2d, v18.2d
    ldr q18, [x1, #704]
    str q29, [x0, #1760]
    ldr q29, [x1, #1408]
    smaddl x28, w12, w23, x28
    sub v25.2d, v25.2d, v31.2d
    ldr q31, [x1, #1552]
    smlal v23.2d, v7.2s, v11.2s
    smaddl x29, w13, w23, x29
    smlal2 v23.2d, v7.4s, v10.4s
    add v30.2d, v30.2d, v20.2d
    add v20.2d, v28.2d, v25.2d
    smaddl x28, w11, w24, x28
    smaddl x29, w12, w24, x29
    str q27, [x0, #608]
    ldr q27, [x1, #2256]
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #2400]
    add v30.2d, v30.2d, v28.2d
    ldr q28, [x1, #3104]
    smlal v23.2d, v8.2s, v10.2s
    ldp w23, w24, [sp, #104]
    smaddl x28, w10, w23, x28
    add v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #3248]
    smaddl x29, w11, w23, x29
    smlal2 v23.2d, v8.4s, v9.4s
    sub v30.2d, v30.2d, v22.2d
    sub v21.2d, v21.2d, v22.2d
    ldr q22, [x1, #3952]
    str q20, [x0, #1472]
    ldr q20, [x1, #4096]
    smaddl x28, w9, w24, x28
    add v18.2d, v18.2d, v29.2d
    smaddl x29, w10, w24, x29
    smlal v30.2d, v0.2s, v10.2s
    ldr q29, [x1, #4800]
    ldp w23, w24, [sp, #120]
    sub v27.2d, v18.2d, v27.2d
    str q26, [x0, #864]
    ldr q26, [x1, #4944]
    sub v18.2d, v18.2d, v25.2d
    smlal2 v30.2d, v0.4s, v9.4s
    smaddl x28, w8, w23, x28
    str q23, [x0, #1152]
    smlal v30.2d, v1.2s, v9.2s
    add v25.2d, v27.2d, v24.2d
    smlal2 v21.2d, v1.4s, v17.4s
    ldr q23, [x1, #5648]
    smaddl x29, w9, w23, x29
    smaddl x28, w7, w24, x28
    add v31.2d, v31.2d, v28.2d
    smlal v21.2d, v2.2s, v17.2s
    ldr q28, [x1, #5792]
    add v24.2d, v24.2d, v31.2d
    smlal2 v21.2d, v2.4s, v16.4s
    smaddl x29, w8, w24, x29
    ldp w23, w24, [sp, #136]
    add v19.2d, v19.2d, v22.2d
    ldr q22, [x1, #6496]
    smlal v21.2d, v3.2s, v16.2s
    add v31.2d, v20.2d, v31.2d
    smlal2 v21.2d, v3.4s, v15.4s
    smaddl x28, w6, w23, x28
    str q25, [x2, #144]
    ldr q25, [x1, #6640]
    sub v29.2d, v19.2d, v29.2d
    smlal v21.2d, v4.2s, v15.2s
    smaddl x29, w7, w23, x29
    sub v19.2d, v19.2d, v26.2d
    add v26.2d, v19.2d, v20.2d
    smlal2 v21.2d, v4.4s, v14.4s
    smlal v21.2d, v5.2s, v14.2s
    smaddl x28, w5, w24, x28
    sub v20.2d, v24.2d, v23.2d
    smlal2 v21.2d, v5.4s, v13.4s
    add v24.2d, v18.2d, v20.2d
    smaddl x29, w6, w24, x29
    smlal v21.2d, v6.2s, v13.2s
    ldr q23, [x1, #1200]
    add v28.2d, v28.2d, v22.2d
    smlal2 v21.2d, v6.4s, v12.4s
    sub v22.2d, v31.2d, v25.2d
    str q26, [x2, #864]
    smlal v21.2d, v7.2s, v12.2s
    add v31.2d, v29.2d, v22.2d
    ldr q25, [x1, #64]
    add v26.2d, v27.2d, v20.2d
    smlal2 v21.2d, v7.4s, v11.4s
    add v27.2d, v19.2d, v22.2d
    ldr q20, [x1, #2896]
    add v29.2d, v26.2d, v29.2d
    smlal v21.2d, v8.2s, v11.2s
    str q24, [x2, #288]
    add v18.2d, v27.2d, v18.2d
    ldr q19, [x1, #1760]
    sub v22.2d, v29.2d, v28.2d
    ldr q26, [x1, #352]
    sub v24.2d, v18.2d, v28.2d
    smlal2 v21.2d, v8.4s, v10.4s
    ldr q27, [x1, #912]
    ldr q29, [x1, #2048]
    ldr q18, [x1, #3456]
    ldr q28, [x1, #3744]
    str q31, [x2, #720]
    ldr q31, [x1, #2608]
    add v26.2d, v26.2d, v27.2d
    ldr q27, [x1, #4304]
    str q30, [x0, #896]
    ldr q30, [x1, #4592]
    sub v19.2d, v26.2d, v19.2d
    str q21, [x0, #1184]
    ldr q21, [x1, #5152]
    sub v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #5440]
    add v23.2d, v23.2d, v31.2d
    ldr q31, [x1, #6000]
    add v20.2d, v20.2d, v18.2d
    ldr q18, [x1, #6288]
    sub v27.2d, v20.2d, v27.2d
    sub v20.2d, v20.2d, v30.2d
    add v30.2d, v19.2d, v25.2d
    add v25.2d, v25.2d, v23.2d
    add v23.2d, v28.2d, v23.2d
    str q30, [x0, #352]
    fmov d30, x26
    mov v30.d[1], x27
    add v22.2d, v22.2d, v30.2d
    str q22, [x2, #432]
    fmov d30, x28
    smull x28, w8, w23
    smaddl x28, w7, w24, x28
    mov v30.d[1], x29
    add v22.2d, v24.2d, v30.2d
    smull x29, w9, w23
    smaddl x29, w8, w24, x29
    ldp w23, w24, [sp, #120]
    str q22, [x2, #576]
    smaddl x28, w10, w23, x28
    smaddl x29, w11, w23, x29
    ldr q24, [x1, #384]
    add v30.2d, v20.2d, v28.2d
    ldr q22, [x1, #944]
    sub v28.2d, v25.2d, v21.2d
    ldr q25, [x1, #1232]
    add v21.2d, v26.2d, v28.2d
    smaddl x28, w9, w24, x28
    smaddl x29, w10, w24, x29
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #1792]
    ldp w23, w24, [sp, #104]
    sub v18.2d, v23.2d, v18.2d
    ldr q23, [x1, #2080]
    add v19.2d, v19.2d, v28.2d
    add v28.2d, v27.2d, v18.2d
    smaddl x28, w12, w23, x28
    str q30, [x0, #1792]
    ldr q30, [x1, #2640]
    add v20.2d, v20.2d, v18.2d
    ldr q18, [x1, #2928]
    smaddl x29, w13, w23, x29
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #96]
    smaddl x28, w11, w24, x28
    str q21, [x0, #640]
    add v21.2d, v20.2d, v26.2d
    ldr q20, [x1, #3488]
    sub v26.2d, v19.2d, v29.2d
    ldr q19, [x1, #3776]
    sub v21.2d, v21.2d, v29.2d
    smaddl x29, w12, w24, x29
    ldp w23, w24, [sp, #88]
    add v29.2d, v24.2d, v22.2d
    smlal v26.2d, v0.2s, v11.2s
    ldr q24, [x1, #4336]
    smaddl x28, w14, w23, x28
    ldr q22, [x1, #4624]
    sub v31.2d, v29.2d, v31.2d
    str q28, [x0, #1504]
    sub v28.2d, v29.2d, v23.2d
    smlal2 v26.2d, v0.4s, v10.4s
    smaddl x29, w15, w23, x29
    smlal v26.2d, v1.2s, v10.2s
    add v29.2d, v31.2d, v27.2d
    smlal2 v26.2d, v1.4s, v9.4s
    ldr q23, [x1, #5184]
    smaddl x28, w13, w24, x28
    smaddl x29, w14, w24, x29
    add v25.2d, v25.2d, v30.2d
    ldr q30, [x1, #5472]
    ldp w23, w24, [sp, #72]
    smlal v26.2d, v2.2s, v9.2s
    add v27.2d, v27.2d, v25.2d
    smlal2 v21.2d, v2.4s, v17.4s
    smaddl x28, w16, w23, x28
    add v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #6032]
    add v25.2d, v19.2d, v25.2d
    smlal v21.2d, v3.2s, v17.2s
    smaddl x29, w17, w23, x29
    smlal2 v21.2d, v3.4s, v16.4s
    str q29, [x0, #384]
    sub v29.2d, v18.2d, v24.2d
    ldr q24, [x1, #6320]
    smaddl x28, w15, w24, x28
    smlal v21.2d, v4.2s, v16.2s
    sub v18.2d, v18.2d, v22.2d
    smaddl x29, w16, w24, x29
    add v22.2d, v18.2d, v19.2d
    smlal2 v21.2d, v4.4s, v15.4s
    smlal v21.2d, v5.2s, v15.2s
    sub v19.2d, v27.2d, v23.2d
    ldp w23, w24, [sp, #56]
    smlal2 v21.2d, v5.4s, v14.4s
    ldr q27, [x1, #576]
    add v23.2d, v28.2d, v19.2d
    smlal v21.2d, v6.2s, v14.2s
    smlal2 v21.2d, v6.4s, v13.4s
    smaddl x28, w19, w23, x28
    add v30.2d, v30.2d, v20.2d
    ldr q20, [x1, #720]
    str q22, [x0, #1824]
    ldr q22, [x1, #1424]
    smaddl x29, w20, w23, x29
    sub v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #1568]
    smlal v21.2d, v7.2s, v13.2s
    smaddl x28, w17, w24, x28
    add v31.2d, v31.2d, v19.2d
    add v19.2d, v29.2d, v25.2d
    smlal2 v21.2d, v7.4s, v12.4s
    smaddl x29, w19, w24, x29
    str q23, [x0, #672]
    ldr q23, [x1, #2272]
    add v18.2d, v18.2d, v25.2d
    ldr q25, [x1, #2416]
    add v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #3120]
    ldp w23, w24, [sp, #40]
    smlal v21.2d, v8.2s, v12.2s
    smaddl x28, w21, w23, x28
    add v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #3264]
    smaddl x29, w22, w23, x29
    smlal2 v21.2d, v8.4s, v11.4s
    sub v31.2d, v31.2d, v30.2d
    sub v18.2d, v18.2d, v30.2d
    ldr q30, [x1, #3968]
    str q19, [x0, #1536]
    ldr q19, [x1, #4112]
    smaddl x28, w20, w24, x28
    smaddl x29, w21, w24, x29
    add v20.2d, v20.2d, v22.2d
    smlal v31.2d, v0.2s, v12.2s
    ldr q22, [x1, #4816]
    ldp w23, w24, [sp, #24]
    sub v23.2d, v20.2d, v23.2d
    smull x26, w4, w23
    str q26, [x0, #928]
    ldr q26, [x1, #4960]
    sub v20.2d, v20.2d, v25.2d
    smlal2 v31.2d, v0.4s, v11.4s
    str q21, [x0, #1216]
    smlal v31.2d, v1.2s, v11.2s
    add v25.2d, v23.2d, v27.2d
    smlal2 v31.2d, v1.4s, v10.4s
    ldr q21, [x1, #5664]
    smull x27, w5, w23
    smaddl x28, w22, w24, x28
    add v24.2d, v24.2d, v29.2d
    smaddl x27, w4, w24, x27
    smlal v31.2d, v2.2s, v10.2s
    ldr q29, [x1, #5808]
    add v27.2d, v27.2d, v24.2d
    smlal2 v31.2d, v2.4s, v9.4s
    ldp w23, w24, [sp, #8]
    add v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #6512]
    add v24.2d, v19.2d, v24.2d
    smlal v31.2d, v3.2s, v9.2s
    smaddl x26, w6, w23, x26
    str q25, [x2, #160]
    smlal2 v18.2d, v3.4s, v17.4s
    ldr q25, [x1, #6656]
    sub v22.2d, v28.2d, v22.2d
    smlal v18.2d, v4.2s, v17.2s
    smaddl x27, w7, w23, x27
    sub v28.2d, v28.2d, v26.2d
    add v26.2d, v28.2d, v19.2d
    smlal2 v18.2d, v4.4s, v16.4s
    smlal v18.2d, v5.2s, v16.2s
    smaddl x26, w5, w24, x26
    sub v19.2d, v27.2d, v21.2d
    smlal2 v18.2d, v5.4s, v15.4s
    smaddl x27, w6, w24, x27
    add v27.2d, v20.2d, v19.2d
    smlal v18.2d, v6.2s, v15.2s
    ldr q21, [x1, #1264]
    add v29.2d, v29.2d, v30.2d
    smlal2 v18.2d, v6.4s, v14.4s
    sub v30.2d, v24.2d, v25.2d
    str q26, [x2, #880]
    smlal v18.2d, v7.2s, v14.2s
    add v24.2d, v22.2d, v30.2d
    ldr q25, [x1, #128]
    add v26.2d, v23.2d, v19.2d
    smlal2 v18.2d, v7.4s, v13.4s
    add v23.2d, v28.2d, v30.2d
    ldr q19, [x1, #2960]
    add v28.2d, v26.2d, v22.2d
    smlal v18.2d, v8.2s, v13.2s
    str q27, [x2, #304]
    add v30.2d, v23.2d, v20.2d
    ldr q23, [x1, #1824]
    sub v26.2d, v28.2d, v29.2d
    ldr q22, [x1, #416]
    sub v27.2d, v30.2d, v29.2d
    smlal2 v18.2d, v8.4s, v12.4s
    ldr q20, [x1, #976]
    ldr q28, [x1, #2112]
    ldr q30, [x1, #3520]
    ldr q29, [x1, #3808]
    str q24, [x2, #736]
    ldr q24, [x1, #2672]
    add v22.2d, v22.2d, v20.2d
    ldr q20, [x1, #4368]
    str q31, [x0, #960]
    ldr q31, [x1, #4656]
    sub v23.2d, v22.2d, v23.2d
    str q18, [x0, #1248]
    ldr q18, [x1, #5216]
    sub v22.2d, v22.2d, v28.2d
    ldr q28, [x1, #5504]
    add v21.2d, v21.2d, v24.2d
    ldr q24, [x1, #6064]
    add v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #6352]
    sub v20.2d, v19.2d, v20.2d
    sub v19.2d, v19.2d, v31.2d
    add v31.2d, v23.2d, v25.2d
    add v25.2d, v25.2d, v21.2d
    add v21.2d, v29.2d, v21.2d
    str q31, [x0, #416]
    fmov d31, x26
    smull x26, w8, w23
    smaddl x26, w7, w24, x26
    mov v31.d[1], x27
    add v26.2d, v26.2d, v31.2d
    smull x27, w9, w23
    smaddl x27, w8, w24, x27
    ldp w23, w24, [sp, #24]
    str q26, [x2, #448]
    smaddl x26, w6, w23, x26
    fmov d31, x28
    mov v31.d[1], x29
    add v26.2d, v27.2d, v31.2d
    str q26, [x2, #592]
    smaddl x27, w7, w23, x27
    ldr q27, [x1, #448]
    add v31.2d, v19.2d, v29.2d
    ldr q26, [x1, #1008]
    sub v29.2d, v25.2d, v18.2d
    ldr q25, [x1, #1296]
    add v18.2d, v22.2d, v29.2d
    smaddl x26, w5, w24, x26
    smaddl x27, w6, w24, x27
    add v28.2d, v28.2d, v24.2d
    ldr q24, [x1, #1856]
    ldp w23, w24, [sp, #40]
    sub v21.2d, v21.2d, v30.2d
    ldr q30, [x1, #2144]
    add v29.2d, v23.2d, v29.2d
    add v23.2d, v20.2d, v21.2d
    smaddl x26, w4, w23, x26
    str q31, [x0, #1856]
    ldr q31, [x1, #2704]
    add v19.2d, v19.2d, v21.2d
    ldr q21, [x1, #2992]
    smaddl x27, w5, w23, x27
    add v29.2d, v29.2d, v20.2d
    ldr q20, [x1, #160]
    smull x28, w22, w24
    str q18, [x0, #704]
    add v18.2d, v19.2d, v22.2d
    ldr q19, [x1, #3552]
    sub v22.2d, v29.2d, v28.2d
    ldr q29, [x1, #3840]
    sub v18.2d, v18.2d, v28.2d
    smaddl x27, w4, w24, x27
    ldp w23, w24, [sp, #56]
    add v28.2d, v27.2d, v26.2d
    smlal v22.2d, v0.2s, v13.2s
    ldr q27, [x1, #4400]
    smaddl x28, w21, w23, x28
    ldr q26, [x1, #4688]
    sub v24.2d, v28.2d, v24.2d
    str q23, [x0, #1568]
    sub v23.2d, v28.2d, v30.2d
    smlal2 v22.2d, v0.4s, v12.4s
    smull x29, w22, w23
    smlal v22.2d, v1.2s, v12.2s
    add v28.2d, v24.2d, v20.2d
    smlal2 v22.2d, v1.4s, v11.4s
    ldr q30, [x1, #5248]
    smaddl x28, w20, w24, x28
    smaddl x29, w21, w24, x29
    add v25.2d, v25.2d, v31.2d
    ldr q31, [x1, #5536]
    ldp w23, w24, [sp, #72]
    smlal v22.2d, v2.2s, v11.2s
    add v20.2d, v20.2d, v25.2d
    smlal2 v22.2d, v2.4s, v10.4s
    smaddl x28, w19, w23, x28
    add v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #6096]
    add v25.2d, v29.2d, v25.2d
    smlal v22.2d, v3.2s, v10.2s
    smaddl x29, w20, w23, x29
    smlal2 v22.2d, v3.4s, v9.4s
    str q28, [x0, #448]
    sub v28.2d, v21.2d, v27.2d
    ldr q27, [x1, #6384]
    smaddl x28, w17, w24, x28
    smlal v22.2d, v4.2s, v9.2s
    sub v21.2d, v21.2d, v26.2d
    smaddl x29, w19, w24, x29
    add v29.2d, v21.2d, v29.2d
    smlal2 v18.2d, v4.4s, v17.4s
    smlal v18.2d, v5.2s, v17.2s
    sub v26.2d, v20.2d, v30.2d
    ldp w23, w24, [sp, #88]
    smlal2 v18.2d, v5.4s, v16.4s
    ldr q20, [x1, #592]
    add v30.2d, v23.2d, v26.2d
    smlal v18.2d, v6.2s, v16.2s
    smlal2 v18.2d, v6.4s, v15.4s
    smaddl x28, w16, w23, x28
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #736]
    str q29, [x0, #1888]
    ldr q29, [x1, #1440]
    smaddl x29, w17, w23, x29
    sub v25.2d, v25.2d, v27.2d
    ldr q27, [x1, #1584]
    smlal v18.2d, v7.2s, v15.2s
    smaddl x28, w15, w24, x28
    add v24.2d, v24.2d, v26.2d
    add v26.2d, v28.2d, v25.2d
    smlal2 v18.2d, v7.4s, v14.4s
    smaddl x29, w16, w24, x29
    str q30, [x0, #736]
    ldr q30, [x1, #2288]
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #2432]
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #3136]
    ldp w23, w24, [sp, #104]
    smlal v18.2d, v8.2s, v14.2s
    smaddl x28, w14, w23, x28
    add v21.2d, v21.2d, v23.2d
    ldr q23, [x1, #3280]
    smaddl x29, w15, w23, x29
    smlal2 v18.2d, v8.4s, v13.4s
    sub v24.2d, v24.2d, v31.2d
    sub v21.2d, v21.2d, v31.2d
    ldr q31, [x1, #3984]
    str q26, [x0, #1600]
    ldr q26, [x1, #4128]
    smaddl x28, w13, w24, x28
    smaddl x29, w14, w24, x29
    add v19.2d, v19.2d, v29.2d
    smlal v24.2d, v0.2s, v14.2s
    ldr q29, [x1, #4832]
    ldp w23, w24, [sp, #120]
    sub v30.2d, v19.2d, v30.2d
    smaddl x28, w12, w23, x28
    str q22, [x0, #992]
    ldr q22, [x1, #4976]
    sub v19.2d, v19.2d, v25.2d
    smlal2 v24.2d, v0.4s, v13.4s
    str q18, [x0, #1280]
    smlal v24.2d, v1.2s, v13.2s
    add v25.2d, v30.2d, v20.2d
    smlal2 v24.2d, v1.4s, v12.4s
    ldr q18, [x1, #5680]
    smaddl x29, w13, w23, x29
    smaddl x28, w11, w24, x28
    add v27.2d, v27.2d, v28.2d
    smaddl x29, w12, w24, x29
    smlal v24.2d, v2.2s, v12.2s
    ldr q28, [x1, #5824]
    add v20.2d, v20.2d, v27.2d
    smlal2 v24.2d, v2.4s, v11.4s
    ldp w23, w24, [sp, #136]
    add v23.2d, v23.2d, v31.2d
    ldr q31, [x1, #6528]
    add v27.2d, v26.2d, v27.2d
    smlal v24.2d, v3.2s, v11.2s
    smaddl x28, w10, w23, x28
    str q25, [x2, #176]
    smlal2 v24.2d, v3.4s, v10.4s
    ldr q25, [x1, #6672]
    sub v29.2d, v23.2d, v29.2d
    smlal v24.2d, v4.2s, v10.2s
    smaddl x29, w11, w23, x29
    sub v23.2d, v23.2d, v22.2d
    add v22.2d, v23.2d, v26.2d
    smlal2 v24.2d, v4.4s, v9.4s
    smlal v24.2d, v5.2s, v9.2s
    smaddl x28, w9, w24, x28
    sub v26.2d, v20.2d, v18.2d
    smlal2 v21.2d, v5.4s, v17.4s
    smaddl x29, w10, w24, x29
    add v20.2d, v19.2d, v26.2d
    smlal v21.2d, v6.2s, v17.2s
    ldr q18, [x1, #1328]
    add v28.2d, v28.2d, v31.2d
    smlal2 v21.2d, v6.4s, v16.4s
    sub v31.2d, v27.2d, v25.2d
    str q22, [x2, #896]
    smlal v21.2d, v7.2s, v16.2s
    add v27.2d, v29.2d, v31.2d
    ldr q25, [x1, #192]
    add v22.2d, v30.2d, v26.2d
    smlal2 v21.2d, v7.4s, v15.4s
    add v31.2d, v23.2d, v31.2d
    ldr q30, [x1, #3024]
    add v29.2d, v22.2d, v29.2d
    smlal v21.2d, v8.2s, v15.2s
    str q20, [x2, #320]
    add v26.2d, v31.2d, v19.2d
    ldr q23, [x1, #1888]
    sub v22.2d, v29.2d, v28.2d
    ldr q19, [x1, #480]
    sub v20.2d, v26.2d, v28.2d
    smlal2 v21.2d, v8.4s, v14.4s
    ldr q31, [x1, #1040]
    ldr q29, [x1, #2176]
    ldr q26, [x1, #3584]
    ldr q28, [x1, #3872]
    str q27, [x2, #752]
    ldr q27, [x1, #2736]
    add v19.2d, v19.2d, v31.2d
    ldr q31, [x1, #4432]
    str q24, [x0, #1024]
    ldr q24, [x1, #4720]
    sub v23.2d, v19.2d, v23.2d
    str q21, [x0, #1312]
    ldr q21, [x1, #5280]
    sub v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #5568]
    add v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #6128]
    add v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #6416]
    sub v31.2d, v30.2d, v31.2d
    sub v30.2d, v30.2d, v24.2d
    add v24.2d, v23.2d, v25.2d
    add v25.2d, v25.2d, v18.2d
    add v18.2d, v28.2d, v18.2d
    str q24, [x0, #480]
    fmov d24, x26
    mov v24.d[1], x27
    add v22.2d, v22.2d, v24.2d
    str q22, [x2, #464]
    fmov d24, x28
    smull x28, w12, w23
    smaddl x28, w11, w24, x28
    mov v24.d[1], x29
    add v22.2d, v20.2d, v24.2d
    smull x29, w13, w23
    smaddl x29, w12, w24, x29
    ldp w23, w24, [sp, #120]
    str q22, [x2, #608]
    smaddl x28, w14, w23, x28
    smaddl x29, w15, w23, x29
    ldr q20, [x1, #512]
    add v24.2d, v30.2d, v28.2d
    ldr q22, [x1, #1072]
    sub v28.2d, v25.2d, v21.2d
    ldr q25, [x1, #1360]
    add v21.2d, v19.2d, v28.2d
    smaddl x28, w13, w24, x28
    smaddl x29, w14, w24, x29
    add v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #1920]
    ldp w23, w24, [sp, #104]
    sub v18.2d, v18.2d, v26.2d
    ldr q26, [x1, #2208]
    add v23.2d, v23.2d, v28.2d
    add v28.2d, v31.2d, v18.2d
    smaddl x28, w16, w23, x28
    str q24, [x0, #1920]
    ldr q24, [x1, #2768]
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #3056]
    smaddl x29, w17, w23, x29
    add v23.2d, v23.2d, v31.2d
    ldr q31, [x1, #224]
    smaddl x28, w15, w24, x28
    str q21, [x0, #768]
    add v21.2d, v30.2d, v19.2d
    ldr q30, [x1, #3616]
    sub v19.2d, v23.2d, v29.2d
    ldr q23, [x1, #3904]
    sub v21.2d, v21.2d, v29.2d
    smaddl x29, w16, w24, x29
    ldp w23, w24, [sp, #88]
    add v29.2d, v20.2d, v22.2d
    smlal v19.2d, v0.2s, v15.2s
    ldr q20, [x1, #4464]
    smaddl x28, w19, w23, x28
    ldr q22, [x1, #4752]
    sub v27.2d, v29.2d, v27.2d
    str q28, [x0, #1632]
    sub v26.2d, v29.2d, v26.2d
    smlal2 v19.2d, v0.4s, v14.4s
    smaddl x29, w20, w23, x29
    smlal v19.2d, v1.2s, v14.2s
    add v28.2d, v27.2d, v31.2d
    smlal2 v19.2d, v1.4s, v13.4s
    ldr q29, [x1, #5312]
    smaddl x28, w17, w24, x28
    smaddl x29, w19, w24, x29
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #5600]
    ldp w23, w24, [sp, #72]
    smlal v19.2d, v2.2s, v13.2s
    add v31.2d, v31.2d, v25.2d
    smlal2 v19.2d, v2.4s, v12.4s
    smaddl x28, w21, w23, x28
    add v18.2d, v18.2d, v30.2d
    ldr q30, [x1, #6160]
    add v25.2d, v23.2d, v25.2d
    smlal v19.2d, v3.2s, v12.2s
    smaddl x29, w22, w23, x29
    smlal2 v19.2d, v3.4s, v11.4s
    str q28, [x0, #512]
    sub v28.2d, v18.2d, v20.2d
    ldr q20, [x1, #6448]
    smaddl x28, w20, w24, x28
    smlal v19.2d, v4.2s, v11.2s
    sub v18.2d, v18.2d, v22.2d
    smaddl x29, w21, w24, x29
    add v22.2d, v18.2d, v23.2d
    smlal2 v19.2d, v4.4s, v10.4s
    smlal v19.2d, v5.2s, v10.2s
    sub v23.2d, v31.2d, v29.2d
    ldp w23, w24, [sp, #56]
    smlal2 v19.2d, v5.4s, v9.4s
    ldr q31, [x1, #608]
    add v29.2d, v26.2d, v23.2d
    smlal v19.2d, v6.2s, v9.2s
    smlal2 v21.2d, v6.4s, v17.4s
    smull x26, w4, w23
    add v30.2d, v24.2d, v30.2d
    ldr q24, [x1, #752]
    str q22, [x0, #1952]
    ldr q22, [x1, #1456]
    smull x27, w5, w23
    sub v25.2d, v25.2d, v20.2d
    ldr q20, [x1, #1600]
    smlal v21.2d, v7.2s, v17.2s
    smaddl x28, w22, w24, x28
    add v27.2d, v27.2d, v23.2d
    add v23.2d, v28.2d, v25.2d
    smlal2 v21.2d, v7.4s, v16.4s
    smaddl x27, w4, w24, x27
    str q29, [x0, #800]
    ldr q29, [x1, #2304]
    add v18.2d, v18.2d, v25.2d
    ldr q25, [x1, #2448]
    add v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #3152]
    ldp w23, w24, [sp, #40]
    smlal v21.2d, v8.2s, v16.2s
    smaddl x26, w6, w23, x26
    add v18.2d, v18.2d, v26.2d
    ldr q26, [x1, #3296]
    smaddl x27, w7, w23, x27
    smlal2 v21.2d, v8.4s, v15.4s
    sub v27.2d, v27.2d, v30.2d
    sub v18.2d, v18.2d, v30.2d
    ldr q30, [x1, #4000]
    str q23, [x0, #1664]
    ldr q23, [x1, #4144]
    smaddl x26, w5, w24, x26
    smaddl x27, w6, w24, x27
    add v24.2d, v24.2d, v22.2d
    smlal v27.2d, v0.2s, v16.2s
    ldr q22, [x1, #4848]
    ldp w23, w24, [sp, #24]
    sub v29.2d, v24.2d, v29.2d
    smaddl x26, w8, w23, x26
    str q19, [x0, #1056]
    ldr q19, [x1, #4992]
    sub v24.2d, v24.2d, v25.2d
    smlal2 v27.2d, v0.4s, v15.4s
    str q21, [x0, #1344]
    smlal v27.2d, v1.2s, v15.2s
    add v25.2d, v29.2d, v31.2d
    smlal2 v27.2d, v1.4s, v14.4s
    ldr q21, [x1, #5696]
    smaddl x27, w9, w23, x27
    smaddl x26, w7, w24, x26
    add v20.2d, v20.2d, v28.2d
    smaddl x27, w8, w24, x27
    smlal v27.2d, v2.2s, v14.2s
    ldr q28, [x1, #5840]
    add v31.2d, v31.2d, v20.2d
    smlal2 v27.2d, v2.4s, v13.4s
    ldp w23, w24, [sp, #8]
    add v26.2d, v26.2d, v30.2d
    ldr q30, [x1, #6544]
    add v20.2d, v23.2d, v20.2d
    smlal v27.2d, v3.2s, v13.2s
    smaddl x26, w10, w23, x26
    str q25, [x2, #192]
    smlal2 v27.2d, v3.4s, v12.4s
    ldr q25, [x1, #6688]
    sub v22.2d, v26.2d, v22.2d
    smlal v27.2d, v4.2s, v12.2s
    smaddl x27, w11, w23, x27
    sub v26.2d, v26.2d, v19.2d
    add v19.2d, v26.2d, v23.2d
    smlal2 v27.2d, v4.4s, v11.4s
    smlal v27.2d, v5.2s, v11.2s
    smaddl x26, w9, w24, x26
    sub v23.2d, v31.2d, v21.2d
    smlal2 v27.2d, v5.4s, v10.4s
    smaddl x27, w10, w24, x27
    add v31.2d, v24.2d, v23.2d
    smlal v27.2d, v6.2s, v10.2s
    ldr q21, [x1, #1392]
    add v28.2d, v28.2d, v30.2d
    smlal2 v27.2d, v6.4s, v9.4s
    sub v20.2d, v20.2d, v25.2d
    str q19, [x2, #912]
    smlal v27.2d, v7.2s, v9.2s
    add v30.2d, v22.2d, v20.2d
    ldr q25, [x1, #256]
    add v19.2d, v29.2d, v23.2d
    smlal2 v18.2d, v7.4s, v17.4s
    add v29.2d, v26.2d, v20.2d
    ldr q23, [x1, #3088]
    add v26.2d, v19.2d, v22.2d
    smlal v18.2d, v8.2s, v17.2s
    str q31, [x2, #336]
    add v20.2d, v29.2d, v24.2d
    ldr q19, [x1, #1952]
    sub v22.2d, v26.2d, v28.2d
    ldr q31, [x1, #544]
    sub v29.2d, v20.2d, v28.2d
    smlal2 v18.2d, v8.4s, v16.4s
    ldr q20, [x1, #1104]
    ldr q24, [x1, #2240]
    ldr q26, [x1, #3648]
    ldr q28, [x1, #3936]
    str q30, [x2, #768]
    ldr q30, [x1, #2800]
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #4496]
    str q27, [x0, #1088]
    ldr q27, [x1, #4784]
    sub v19.2d, v31.2d, v19.2d
    str q18, [x0, #1376]
    ldr q18, [x1, #5344]
    sub v31.2d, v31.2d, v24.2d
    ldr q24, [x1, #5632]
    add v30.2d, v21.2d, v30.2d
    ldr q21, [x1, #6192]
    add v23.2d, v23.2d, v26.2d
    ldr q26, [x1, #6480]
    sub v20.2d, v23.2d, v20.2d
    sub v23.2d, v23.2d, v27.2d
    add v27.2d, v19.2d, v25.2d
    add v25.2d, v25.2d, v30.2d
    add v30.2d, v28.2d, v30.2d
    str q27, [x0, #544]
    fmov d27, x26
    smull x26, w12, w23
    smaddl x26, w11, w24, x26
    mov v27.d[1], x27
    add v27.2d, v22.2d, v27.2d
    smull x27, w13, w23
    smaddl x27, w12, w24, x27
    ldp w23, w24, [sp, #24]
    str q27, [x2, #480]
    fmov d22, x28
    smaddl x26, w10, w23, x26
    mov v22.d[1], x29
    add v27.2d, v29.2d, v22.2d
    str q27, [x2, #624]
    ldr q29, [x1, #304]
    add v22.2d, v23.2d, v28.2d
    ldr q27, [x1, #864]
    sub v28.2d, v25.2d, v18.2d
    ldr q25, [x1, #1152]
    smaddl x27, w11, w23, x27
    add v18.2d, v31.2d, v28.2d
    smaddl x26, w9, w24, x26
    smaddl x27, w10, w24, x27
    add v24.2d, v24.2d, v21.2d
    ldr q21, [x1, #1712]
    sub v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #2000]
    ldp w23, w24, [sp, #40]
    add v19.2d, v19.2d, v28.2d
    add v28.2d, v20.2d, v30.2d
    str q22, [x0, #1984]
    ldr q22, [x1, #16]
    add v23.2d, v23.2d, v30.2d
    ldr q30, [x1, #2560]
    smaddl x26, w8, w23, x26
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #2848]
    smaddl x27, w9, w23, x27
    str q18, [x0, #832]
    add v23.2d, v23.2d, v31.2d
    ldr q18, [x1, #3408]
    smaddl x26, w7, w24, x26
    sub v31.2d, v19.2d, v24.2d
    ldr q19, [x1, #3696]
    sub v23.2d, v23.2d, v24.2d
    smaddl x27, w8, w24, x27
    smlal v31.2d, v0.2s, v17.2s
    add v24.2d, v29.2d, v27.2d
    ldp w23, w24, [sp, #56]
    str q28, [x0, #1696]
    sub v29.2d, v24.2d, v21.2d
    smlal2 v31.2d, v0.4s, v16.4s
    ldr q28, [x1, #4256]
    smaddl x26, w6, w23, x26
    sub v26.2d, v24.2d, v26.2d
    ldr q27, [x1, #4544]
    ext v0.16b, v0.16b, v0.16b, #8
    smlal v31.2d, v1.2s, v16.2s
    smaddl x27, w7, w23, x27
    add v21.2d, v29.2d, v22.2d
    smlal2 v31.2d, v1.4s, v15.4s
    smaddl x26, w5, w24, x26
    ext v1.16b, v1.16b, v1.16b, #8
    ldr q24, [x1, #5104]
    add v25.2d, v25.2d, v30.2d
    smlal v31.2d, v2.2s, v15.2s
    smaddl x27, w6, w24, x27
    ldp w23, w24, [sp, #72]
    add v30.2d, v22.2d, v25.2d
    smlal2 v31.2d, v2.4s, v14.4s
    ldr q22, [x1, #5392]
    ext v2.16b, v2.16b, v2.16b, #8
    str q21, [x0, #304]
    add v21.2d, v20.2d, v18.2d
    ldr q18, [x1, #5952]
    add v20.2d, v19.2d, v25.2d
    smlal v31.2d, v3.2s, v14.2s
    smaddl x26, w4, w23, x26
    smlal2 v31.2d, v3.4s, v13.4s
    smaddl x27, w5, w23, x27
    smull x28, w22, w24
    ext v3.16b, v3.16b, v3.16b, #8
    ldr q25, [x1, #6240]
    sub v28.2d, v21.2d, v28.2d
    smlal v31.2d, v4.2s, v13.2s
    sub v21.2d, v21.2d, v27.2d
    smaddl x27, w4, w24, x27
    smlal2 v31.2d, v4.4s, v12.4s
    add v27.2d, v21.2d, v19.2d
    ldp w23, w24, [sp, #88]
    ext v4.16b, v4.16b, v4.16b, #8
    smlal v31.2d, v5.2s, v12.2s
    smlal2 v31.2d, v5.4s, v11.4s
    sub v19.2d, v30.2d, v24.2d
    add v30.2d, v26.2d, v19.2d
    smaddl x28, w21, w23, x28
    ext v5.16b, v5.16b, v5.16b, #8
    smlal v31.2d, v6.2s, v11.2s
    ldr q24, [x1, #624]
    str q27, [x0, #1744]
    add v27.2d, v22.2d, v18.2d
    smlal2 v31.2d, v6.4s, v10.4s
    ldr q22, [x1, #768]
    smull x29, w22, w23
    ldr q18, [x1, #1472]
    ext v6.16b, v6.16b, v6.16b, #8
    sub v25.2d, v20.2d, v25.2d
    ldr q20, [x1, #1616]
    smlal v31.2d, v7.2s, v10.2s
    smaddl x28, w20, w24, x28
    smaddl x29, w21, w24, x29
    add v29.2d, v29.2d, v19.2d
    add v19.2d, v28.2d, v25.2d
    smlal2 v31.2d, v7.4s, v9.4s
    str q30, [x0, #592]
    ldr q30, [x1, #2320]
    ldp w23, w24, [sp, #104]
    ext v7.16b, v7.16b, v7.16b, #8
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #2464]
    add v29.2d, v29.2d, v28.2d
    ldr q28, [x1, #3168]
    smlal v31.2d, v8.2s, v9.2s
    smaddl x28, w19, w23, x28
    smaddl x29, w20, w23, x29
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #3312]
    smaddl x28, w17, w24, x28
    smlal2 v23.2d, v8.4s, v17.4s
    sub v29.2d, v29.2d, v27.2d
    ext v8.16b, v8.16b, v8.16b, #8
    str q19, [x0, #1456]
    ldr q19, [x1, #4016]
    sub v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #4160]
    smaddl x29, w19, w24, x29
    add v22.2d, v22.2d, v18.2d
    ldp w23, w24, [sp, #120]
    smlal2 v29.2d, v0.4s, v9.4s
    ldr q18, [x1, #4864]
    smaddl x28, w16, w23, x28
    sub v30.2d, v22.2d, v30.2d
    str q31, [x0, #1120]
    ldr q31, [x1, #5008]
    sub v22.2d, v22.2d, v25.2d
    smlal v29.2d, v0.2s, v9.2s
    smaddl x29, w17, w23, x29
    str q23, [x0, #1408]
    smlal2 v21.2d, v1.4s, v17.4s
    add v25.2d, v30.2d, v24.2d
    smlal v21.2d, v1.2s, v17.2s
    ldr q23, [x1, #5712]
    smaddl x28, w15, w24, x28
    smaddl x29, w16, w24, x29
    add v20.2d, v20.2d, v28.2d
    ldr q28, [x1, #5856]
    add v24.2d, v24.2d, v20.2d
    smlal2 v21.2d, v2.4s, v16.4s
    smlal v21.2d, v2.2s, v16.2s
    ldp w23, w24, [sp, #136]
    add v26.2d, v26.2d, v19.2d
    ldr q19, [x1, #6560]
    smlal2 v21.2d, v3.4s, v15.4s
    smaddl x28, w14, w23, x28
    add v20.2d, v27.2d, v20.2d
    smlal v21.2d, v3.2s, v15.2s
    str q25, [x2, #208]
    smaddl x29, w15, w23, x29
    sub v25.2d, v26.2d, v18.2d
    ldr q18, [x1, #6704]
    smlal2 v21.2d, v4.4s, v14.4s
    sub v26.2d, v26.2d, v31.2d
    add v31.2d, v26.2d, v27.2d
    smlal v21.2d, v4.2s, v14.2s
    smaddl x28, w13, w24, x28
    smlal2 v21.2d, v5.4s, v13.4s
    sub v27.2d, v24.2d, v23.2d
    smaddl x29, w14, w24, x29
    add v24.2d, v22.2d, v27.2d
    smlal v21.2d, v5.2s, v13.2s
    smlal2 v21.2d, v6.4s, v12.4s
    ldr q23, [x1, #1184]
    add v28.2d, v28.2d, v19.2d
    smlal v21.2d, v6.2s, v12.2s
    sub v20.2d, v20.2d, v18.2d
    str q31, [x2, #928]
    smlal2 v21.2d, v7.4s, v11.4s
    add v19.2d, v25.2d, v20.2d
    ldr q18, [x1, #48]
    smlal v21.2d, v7.2s, v11.2s
    add v31.2d, v30.2d, v27.2d
    add v30.2d, v26.2d, v20.2d
    ldr q27, [x1, #2880]
    add v26.2d, v31.2d, v25.2d
    smlal2 v21.2d, v8.4s, v10.4s
    str q24, [x2, #352]
    add v20.2d, v30.2d, v22.2d
    ldr q31, [x1, #1744]
    sub v30.2d, v26.2d, v28.2d
    ldr q25, [x1, #336]
    smlal v21.2d, v8.2s, v10.2s
    ldr q24, [x1, #896]
    sub v22.2d, v20.2d, v28.2d
    ldr q26, [x1, #2032]
    ldr q20, [x1, #3440]
    ldr q28, [x1, #3728]
    str q19, [x2, #784]
    ldr q19, [x1, #2592]
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #4288]
    str q29, [x0, #880]
    ldr q29, [x1, #4576]
    sub v31.2d, v25.2d, v31.2d
    str q21, [x0, #1168]
    ldr q21, [x1, #5136]
    sub v26.2d, v25.2d, v26.2d
    ldr q25, [x1, #5424]
    add v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #5984]
    add v27.2d, v27.2d, v20.2d
    ldr q20, [x1, #6272]
    sub v24.2d, v27.2d, v24.2d
    sub v27.2d, v27.2d, v29.2d
    add v29.2d, v31.2d, v18.2d
    add v18.2d, v18.2d, v23.2d
    add v23.2d, v28.2d, v23.2d
    str q29, [x0, #336]
    fmov d29, x26
    mov v29.d[1], x27
    add v30.2d, v30.2d, v29.2d
    str q30, [x2, #496]
    fmov d29, x28
    smull x28, w16, w23
    smaddl x28, w15, w24, x28
    mov v29.d[1], x29
    add v30.2d, v22.2d, v29.2d
    smull x29, w17, w23
    smaddl x29, w16, w24, x29
    ldp w23, w24, [sp, #120]
    str q30, [x2, #640]
    smaddl x28, w19, w23, x28
    smaddl x29, w20, w23, x29
    ldr q22, [x1, #368]
    add v29.2d, v27.2d, v28.2d
    ldr q30, [x1, #928]
    sub v28.2d, v18.2d, v21.2d
    ldr q18, [x1, #1216]
    add v21.2d, v26.2d, v28.2d
    smaddl x28, w17, w24, x28
    smaddl x29, w19, w24, x29
    add v25.2d, v25.2d, v19.2d
    ldr q19, [x1, #1776]
    ldp w23, w24, [sp, #104]
    sub v23.2d, v23.2d, v20.2d
    ldr q20, [x1, #2064]
    add v31.2d, v31.2d, v28.2d
    add v28.2d, v24.2d, v23.2d
    smaddl x28, w21, w23, x28
    str q29, [x0, #1776]
    ldr q29, [x1, #2624]
    add v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #2912]
    smaddl x29, w22, w23, x29
    add v31.2d, v31.2d, v24.2d
    ldr q24, [x1, #80]
    smaddl x28, w20, w24, x28
    str q21, [x0, #624]
    add v21.2d, v27.2d, v26.2d
    ldr q27, [x1, #3472]
    sub v26.2d, v31.2d, v25.2d
    ldr q31, [x1, #3760]
    sub v21.2d, v21.2d, v25.2d
    smaddl x29, w21, w24, x29
    ldp w23, w24, [sp, #88]
    add v25.2d, v22.2d, v30.2d
    smlal2 v26.2d, v0.4s, v10.4s
    ldr q22, [x1, #4320]
    smull x26, w4, w23
    ldr q30, [x1, #4608]
    sub v19.2d, v25.2d, v19.2d
    str q28, [x0, #1488]
    sub v28.2d, v25.2d, v20.2d
    smlal v26.2d, v0.2s, v10.2s
    smull x27, w5, w23
    smlal2 v26.2d, v1.4s, v9.4s
    add v25.2d, v19.2d, v24.2d
    smlal v26.2d, v1.2s, v9.2s
    ldr q20, [x1, #5168]
    smaddl x28, w22, w24, x28
    smaddl x27, w4, w24, x27
    add v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #5456]
    ldp w23, w24, [sp, #72]
    smlal2 v21.2d, v2.4s, v17.4s
    add v24.2d, v24.2d, v18.2d
    smlal v21.2d, v2.2s, v17.2s
    smaddl x26, w6, w23, x26
    add v23.2d, v23.2d, v27.2d
    ldr q27, [x1, #6016]
    add v18.2d, v31.2d, v18.2d
    smlal2 v21.2d, v3.4s, v16.4s
    smaddl x27, w7, w23, x27
    smlal v21.2d, v3.2s, v16.2s
    str q25, [x0, #368]
    sub v25.2d, v23.2d, v22.2d
    ldr q22, [x1, #6304]
    smaddl x26, w5, w24, x26
    smlal2 v21.2d, v4.4s, v15.4s
    sub v23.2d, v23.2d, v30.2d
    smaddl x27, w6, w24, x27
    add v30.2d, v23.2d, v31.2d
    smlal v21.2d, v4.2s, v15.2s
    smlal2 v21.2d, v5.4s, v14.4s
    sub v31.2d, v24.2d, v20.2d
    ldp w23, w24, [sp, #56]
    smlal v21.2d, v5.2s, v14.2s
    ldr q24, [x1, #640]
    add v20.2d, v28.2d, v31.2d
    smlal2 v21.2d, v6.4s, v13.4s
    smlal v21.2d, v6.2s, v13.2s
    smaddl x26, w8, w23, x26
    add v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #784]
    str q30, [x0, #1808]
    ldr q30, [x1, #1488]
    smaddl x27, w9, w23, x27
    sub v18.2d, v18.2d, v22.2d
    ldr q22, [x1, #1632]
    smlal2 v21.2d, v7.4s, v12.4s
    smaddl x26, w7, w24, x26
    add v19.2d, v19.2d, v31.2d
    add v31.2d, v25.2d, v18.2d
    smlal v21.2d, v7.2s, v12.2s
    smaddl x27, w8, w24, x27
    str q20, [x0, #656]
    ldr q20, [x1, #2336]
    add v18.2d, v23.2d, v18.2d
    ldr q23, [x1, #2480]
    add v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #3184]
    ldp w23, w24, [sp, #40]
    smlal2 v21.2d, v8.4s, v11.4s
    smaddl x26, w10, w23, x26
    add v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #3328]
    smaddl x27, w11, w23, x27
    smlal v21.2d, v8.2s, v11.2s
    sub v19.2d, v19.2d, v29.2d
    sub v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #4032]
    str q31, [x0, #1520]
    ldr q31, [x1, #4176]
    smaddl x26, w9, w24, x26
    smaddl x27, w10, w24, x27
    add v27.2d, v27.2d, v30.2d
    smlal2 v19.2d, v0.4s, v11.4s
    ldr q30, [x1, #4880]
    ldp w23, w24, [sp, #24]
    sub v20.2d, v27.2d, v20.2d
    smaddl x26, w12, w23, x26
    str q26, [x0, #912]
    ldr q26, [x1, #5024]
    sub v27.2d, v27.2d, v23.2d
    smlal v19.2d, v0.2s, v11.2s
    str q21, [x0, #1200]
    smlal2 v19.2d, v1.4s, v10.4s
    add v23.2d, v20.2d, v24.2d
    smlal v19.2d, v1.2s, v10.2s
    ldr q21, [x1, #5728]
    smaddl x27, w13, w23, x27
    smaddl x26, w11, w24, x26
    add v22.2d, v22.2d, v25.2d
    smaddl x27, w12, w24, x27
    smlal2 v19.2d, v2.4s, v9.4s
    ldr q25, [x1, #5872]
    add v24.2d, v24.2d, v22.2d
    smlal v19.2d, v2.2s, v9.2s
    ldp w23, w24, [sp, #8]
    add v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #6576]
    add v22.2d, v31.2d, v22.2d
    smlal2 v18.2d, v3.4s, v17.4s
    smaddl x26, w14, w23, x26
    str q23, [x2, #224]
    smlal v18.2d, v3.2s, v17.2s
    ldr q23, [x1, #6720]
    sub v30.2d, v28.2d, v30.2d
    smlal2 v18.2d, v4.4s, v16.4s
    smaddl x27, w15, w23, x27
    sub v28.2d, v28.2d, v26.2d
    add v26.2d, v28.2d, v31.2d
    smlal v18.2d, v4.2s, v16.2s
    smlal2 v18.2d, v5.4s, v15.4s
    smaddl x26, w13, w24, x26
    sub v31.2d, v24.2d, v21.2d
    smlal v18.2d, v5.2s, v15.2s
    smaddl x27, w14, w24, x27
    add v24.2d, v27.2d, v31.2d
    smlal2 v18.2d, v6.4s, v14.4s
    ldr q21, [x1, #1248]
    add v25.2d, v25.2d, v29.2d
    smlal v18.2d, v6.2s, v14.2s
    sub v29.2d, v22.2d, v23.2d
    str q26, [x2, #944]
    smlal2 v18.2d, v7.4s, v13.4s
    add v22.2d, v30.2d, v29.2d
    ldr q23, [x1, #112]
    add v26.2d, v20.2d, v31.2d
    smlal v18.2d, v7.2s, v13.2s
    add v31.2d, v28.2d, v29.2d
    ldr q29, [x1, #2944]
    add v20.2d, v26.2d, v30.2d
    smlal2 v18.2d, v8.4s, v12.4s
    str q24, [x2, #368]
    add v28.2d, v31.2d, v27.2d
    ldr q26, [x1, #1808]
    sub v30.2d, v20.2d, v25.2d
    ldr q24, [x1, #400]
    sub v31.2d, v28.2d, v25.2d
    smlal v18.2d, v8.2s, v12.2s
    ldr q20, [x1, #960]
    ldr q27, [x1, #2096]
    ldr q28, [x1, #3504]
    ldr q25, [x1, #3792]
    str q22, [x2, #800]
    ldr q22, [x1, #2656]
    add v24.2d, v24.2d, v20.2d
    ldr q20, [x1, #4352]
    str q19, [x0, #944]
    ldr q19, [x1, #4640]
    sub v26.2d, v24.2d, v26.2d
    str q18, [x0, #1232]
    ldr q18, [x1, #5200]
    sub v24.2d, v24.2d, v27.2d
    ldr q27, [x1, #5488]
    add v21.2d, v21.2d, v22.2d
    ldr q22, [x1, #6048]
    add v29.2d, v29.2d, v28.2d
    ldr q28, [x1, #6336]
    sub v20.2d, v29.2d, v20.2d
    sub v29.2d, v29.2d, v19.2d
    add v19.2d, v26.2d, v23.2d
    add v23.2d, v23.2d, v21.2d
    add v21.2d, v25.2d, v21.2d
    str q19, [x0, #400]
    fmov d19, x26
    smull x26, w16, w23
    smaddl x26, w15, w24, x26
    mov v19.d[1], x27
    add v30.2d, v30.2d, v19.2d
    smull x27, w17, w23
    smaddl x27, w16, w24, x27
    ldp w23, w24, [sp, #24]
    str q30, [x2, #512]
    smaddl x26, w14, w23, x26
    fmov d19, x28
    mov v19.d[1], x29
    add v30.2d, v31.2d, v19.2d
    str q30, [x2, #656]
    smaddl x27, w15, w23, x27
    ldr q31, [x1, #432]
    add v19.2d, v29.2d, v25.2d
    ldr q30, [x1, #992]
    sub v25.2d, v23.2d, v18.2d
    ldr q23, [x1, #1280]
    add v18.2d, v24.2d, v25.2d
    smaddl x26, w13, w24, x26
    smaddl x27, w14, w24, x27
    add v27.2d, v27.2d, v22.2d
    ldr q22, [x1, #1840]
    ldp w23, w24, [sp, #40]
    sub v21.2d, v21.2d, v28.2d
    ldr q28, [x1, #2128]
    add v26.2d, v26.2d, v25.2d
    add v25.2d, v20.2d, v21.2d
    smaddl x26, w12, w23, x26
    str q19, [x0, #1840]
    ldr q19, [x1, #2688]
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #2976]
    smaddl x27, w13, w23, x27
    add v26.2d, v26.2d, v20.2d
    ldr q20, [x1, #144]
    smaddl x26, w11, w24, x26
    str q18, [x0, #688]
    add v18.2d, v29.2d, v24.2d
    ldr q29, [x1, #3536]
    sub v24.2d, v26.2d, v27.2d
    ldr q26, [x1, #3824]
    sub v27.2d, v18.2d, v27.2d
    smaddl x27, w12, w24, x27
    ldp w23, w24, [sp, #56]
    add v18.2d, v31.2d, v30.2d
    smlal2 v24.2d, v0.4s, v12.4s
    ldr q31, [x1, #4384]
    smaddl x26, w10, w23, x26
    ldr q30, [x1, #4672]
    sub v22.2d, v18.2d, v22.2d
    str q25, [x0, #1552]
    sub v25.2d, v18.2d, v28.2d
    smlal v24.2d, v0.2s, v12.2s
    smaddl x27, w11, w23, x27
    smlal2 v24.2d, v1.4s, v11.4s
    add v18.2d, v22.2d, v20.2d
    smlal v24.2d, v1.2s, v11.2s
    ldr q28, [x1, #5232]
    smaddl x26, w9, w24, x26
    smaddl x27, w10, w24, x27
    add v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #5520]
    ldp w23, w24, [sp, #72]
    smlal2 v24.2d, v2.4s, v10.4s
    add v20.2d, v20.2d, v23.2d
    smlal v24.2d, v2.2s, v10.2s
    smaddl x26, w8, w23, x26
    add v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #6080]
    add v23.2d, v26.2d, v23.2d
    smlal2 v24.2d, v3.4s, v9.4s
    smaddl x27, w9, w23, x27
    smlal v24.2d, v3.2s, v9.2s
    str q18, [x0, #432]
    sub v31.2d, v21.2d, v31.2d
    ldr q18, [x1, #6368]
    smaddl x26, w7, w24, x26
    smlal2 v27.2d, v4.4s, v17.4s
    sub v21.2d, v21.2d, v30.2d
    smaddl x27, w8, w24, x27
    add v30.2d, v21.2d, v26.2d
    smlal v27.2d, v4.2s, v17.2s
    smlal2 v27.2d, v5.4s, v16.4s
    sub v26.2d, v20.2d, v28.2d
    ldp w23, w24, [sp, #88]
    smlal v27.2d, v5.2s, v16.2s
    ldr q20, [x1, #656]
    add v28.2d, v25.2d, v26.2d
    smlal2 v27.2d, v6.4s, v15.4s
    smlal v27.2d, v6.2s, v15.2s
    smaddl x26, w6, w23, x26
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #800]
    str q30, [x0, #1872]
    ldr q30, [x1, #1504]
    smaddl x27, w7, w23, x27
    sub v23.2d, v23.2d, v18.2d
    ldr q18, [x1, #1648]
    smlal2 v27.2d, v7.4s, v14.4s
    smaddl x26, w5, w24, x26
    add v22.2d, v22.2d, v26.2d
    add v26.2d, v31.2d, v23.2d
    smlal v27.2d, v7.2s, v14.2s
    smaddl x27, w6, w24, x27
    str q28, [x0, #720]
    ldr q28, [x1, #2352]
    add v21.2d, v21.2d, v23.2d
    ldr q23, [x1, #2496]
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #3200]
    ldp w23, w24, [sp, #104]
    smlal2 v27.2d, v8.4s, v13.4s
    smaddl x26, w4, w23, x26
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #3344]
    smaddl x27, w5, w23, x27
    smlal v27.2d, v8.2s, v13.2s
    sub v22.2d, v22.2d, v19.2d
    sub v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #4048]
    str q26, [x0, #1584]
    ldr q26, [x1, #4192]
    smull x28, w22, w24
    smaddl x27, w4, w24, x27
    add v29.2d, v29.2d, v30.2d
    smlal2 v22.2d, v0.4s, v13.4s
    ldr q30, [x1, #4896]
    ldp w23, w24, [sp, #120]
    sub v28.2d, v29.2d, v28.2d
    smaddl x28, w21, w23, x28
    str q24, [x0, #976]
    ldr q24, [x1, #5040]
    sub v29.2d, v29.2d, v23.2d
    smlal v22.2d, v0.2s, v13.2s
    str q27, [x0, #1264]
    smlal2 v22.2d, v1.4s, v12.4s
    add v23.2d, v28.2d, v20.2d
    smlal v22.2d, v1.2s, v12.2s
    ldr q27, [x1, #5744]
    smull x29, w22, w23
    smaddl x28, w20, w24, x28
    add v18.2d, v18.2d, v31.2d
    smaddl x29, w21, w24, x29
    smlal2 v22.2d, v2.4s, v11.4s
    ldr q31, [x1, #5888]
    add v20.2d, v20.2d, v18.2d
    smlal v22.2d, v2.2s, v11.2s
    ldp w23, w24, [sp, #136]
    add v25.2d, v25.2d, v19.2d
    ldr q19, [x1, #6592]
    add v18.2d, v26.2d, v18.2d
    smlal2 v22.2d, v3.4s, v10.4s
    smaddl x28, w19, w23, x28
    str q23, [x2, #240]
    smlal v22.2d, v3.2s, v10.2s
    ldr q23, [x1, #6736]
    sub v30.2d, v25.2d, v30.2d
    smlal2 v22.2d, v4.4s, v9.4s
    smaddl x29, w20, w23, x29
    sub v25.2d, v25.2d, v24.2d
    add v24.2d, v25.2d, v26.2d
    smlal v22.2d, v4.2s, v9.2s
    smlal2 v21.2d, v5.4s, v17.4s
    smaddl x28, w17, w24, x28
    sub v26.2d, v20.2d, v27.2d
    smlal v21.2d, v5.2s, v17.2s
    smaddl x29, w19, w24, x29
    add v20.2d, v29.2d, v26.2d
    smlal2 v21.2d, v6.4s, v16.4s
    ldr q27, [x1, #1312]
    add v31.2d, v31.2d, v19.2d
    smlal v21.2d, v6.2s, v16.2s
    sub v19.2d, v18.2d, v23.2d
    str q24, [x2, #960]
    smlal2 v21.2d, v7.4s, v15.4s
    add v18.2d, v30.2d, v19.2d
    ldr q23, [x1, #176]
    add v28.2d, v28.2d, v26.2d
    smlal v21.2d, v7.2s, v15.2s
    add v24.2d, v25.2d, v19.2d
    ldr q26, [x1, #3008]
    add v25.2d, v28.2d, v30.2d
    smlal2 v21.2d, v8.4s, v14.4s
    str q20, [x2, #384]
    add v19.2d, v24.2d, v29.2d
    ldr q28, [x1, #1872]
    sub v30.2d, v25.2d, v31.2d
    ldr q20, [x1, #464]
    sub v19.2d, v19.2d, v31.2d
    smlal v21.2d, v8.2s, v14.2s
    ldr q24, [x1, #1024]
    ldr q29, [x1, #2160]
    ldr q25, [x1, #3568]
    ldr q31, [x1, #3856]
    str q18, [x2, #816]
    ldr q18, [x1, #2720]
    add v20.2d, v20.2d, v24.2d
    ldr q24, [x1, #4416]
    str q22, [x0, #1008]
    ldr q22, [x1, #4704]
    sub v28.2d, v20.2d, v28.2d
    str q21, [x0, #1296]
    ldr q21, [x1, #5264]
    sub v20.2d, v20.2d, v29.2d
    ldr q29, [x1, #5552]
    add v27.2d, v27.2d, v18.2d
    ldr q18, [x1, #6112]
    add v26.2d, v26.2d, v25.2d
    ldr q25, [x1, #6400]
    sub v24.2d, v26.2d, v24.2d
    sub v26.2d, v26.2d, v22.2d
    add v22.2d, v28.2d, v23.2d
    add v23.2d, v23.2d, v27.2d
    add v27.2d, v31.2d, v27.2d
    str q22, [x0, #464]
    fmov d22, x26
    mov v22.d[1], x27
    add v30.2d, v30.2d, v22.2d
    str q30, [x2, #528]
    fmov d22, x28
    smull x28, w21, w23
    smaddl x28, w20, w24, x28
    mov v22.d[1], x29
    add v30.2d, v19.2d, v22.2d
    smull x29, w22, w23
    smaddl x29, w21, w24, x29
    ldp w23, w24, [sp, #120]
    str q30, [x2, #672]
    smull x26, w4, w23
    smull x27, w5, w23
    ldr q19, [x1, #496]
    add v22.2d, v26.2d, v31.2d
    ldr q30, [x1, #1056]
    sub v31.2d, v23.2d, v21.2d
    ldr q23, [x1, #1344]
    add v21.2d, v20.2d, v31.2d
    smaddl x28, w22, w24, x28
    smaddl x27, w4, w24, x27
    add v29.2d, v29.2d, v18.2d
    ldr q18, [x1, #1904]
    ldp w23, w24, [sp, #104]
    sub v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #2192]
    add v28.2d, v28.2d, v31.2d
    add v31.2d, v24.2d, v27.2d
    smaddl x26, w6, w23, x26
    str q22, [x0, #1904]
    ldr q22, [x1, #2752]
    add v26.2d, v26.2d, v27.2d
    ldr q27, [x1, #3040]
    smaddl x27, w7, w23, x27
    add v28.2d, v28.2d, v24.2d
    ldr q24, [x1, #208]
    smaddl x26, w5, w24, x26
    str q21, [x0, #752]
    add v21.2d, v26.2d, v20.2d
    ldr q26, [x1, #3600]
    sub v20.2d, v28.2d, v29.2d
    ldr q28, [x1, #3888]
    sub v21.2d, v21.2d, v29.2d
    smaddl x27, w6, w24, x27
    ldp w23, w24, [sp, #88]
    add v29.2d, v19.2d, v30.2d
    smlal2 v20.2d, v0.4s, v14.4s
    ldr q19, [x1, #4448]
    smaddl x26, w8, w23, x26
    ldr q30, [x1, #4736]
    sub v18.2d, v29.2d, v18.2d
    str q31, [x0, #1616]
    sub v31.2d, v29.2d, v25.2d
    smlal v20.2d, v0.2s, v14.2s
    smaddl x27, w9, w23, x27
    smlal2 v20.2d, v1.4s, v13.4s
    add v29.2d, v18.2d, v24.2d
    smlal v20.2d, v1.2s, v13.2s
    ldr q25, [x1, #5296]
    smaddl x26, w7, w24, x26
    smaddl x27, w8, w24, x27
    add v23.2d, v23.2d, v22.2d
    ldr q22, [x1, #5584]
    ldp w23, w24, [sp, #72]
    smlal2 v20.2d, v2.4s, v12.4s
    add v24.2d, v24.2d, v23.2d
    smlal v20.2d, v2.2s, v12.2s
    smaddl x26, w10, w23, x26
    add v27.2d, v27.2d, v26.2d
    ldr q26, [x1, #6144]
    add v23.2d, v28.2d, v23.2d
    smlal2 v20.2d, v3.4s, v11.4s
    smaddl x27, w11, w23, x27
    smlal v20.2d, v3.2s, v11.2s
    str q29, [x0, #496]
    sub v29.2d, v27.2d, v19.2d
    ldr q19, [x1, #6432]
    smaddl x26, w9, w24, x26
    smlal2 v20.2d, v4.4s, v10.4s
    sub v27.2d, v27.2d, v30.2d
    smaddl x27, w10, w24, x27
    add v30.2d, v27.2d, v28.2d
    smlal v20.2d, v4.2s, v10.2s
    smlal2 v20.2d, v5.4s, v9.4s
    sub v28.2d, v24.2d, v25.2d
    ldp w23, w24, [sp, #56]
    smlal v20.2d, v5.2s, v9.2s
    ldr q24, [x1, #672]
    add v25.2d, v31.2d, v28.2d
    smlal2 v21.2d, v6.4s, v17.4s
    smlal v21.2d, v6.2s, v17.2s
    smaddl x26, w12, w23, x26
    add v22.2d, v22.2d, v26.2d
    ldr q26, [x1, #816]
    str q30, [x0, #1936]
    ldr q30, [x1, #1520]
    smaddl x27, w13, w23, x27
    sub v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #1664]
    smlal2 v21.2d, v7.4s, v16.4s
    smaddl x26, w11, w24, x26
    add v28.2d, v18.2d, v28.2d
    add v18.2d, v29.2d, v23.2d
    smlal v21.2d, v7.2s, v16.2s
    smaddl x27, w12, w24, x27
    str q25, [x0, #784]
    ldr q25, [x1, #2368]
    add v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #2512]
    add v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #3216]
    ldp w23, w24, [sp, #40]
    smlal2 v21.2d, v8.4s, v15.4s
    smaddl x26, w14, w23, x26
    add v27.2d, v27.2d, v31.2d
    ldr q31, [x1, #3360]
    smaddl x27, w15, w23, x27
    smlal v21.2d, v8.2s, v15.2s
    sub v28.2d, v28.2d, v22.2d
    sub v27.2d, v27.2d, v22.2d
    ldr q22, [x1, #4064]
    str q18, [x0, #1648]
    ldr q18, [x1, #4208]
    smaddl x26, w13, w24, x26
    smaddl x27, w14, w24, x27
    add v26.2d, v26.2d, v30.2d
    smlal2 v28.2d, v0.4s, v15.4s
    ldr q30, [x1, #4912]
    ldp w23, w24, [sp, #24]
    sub v25.2d, v26.2d, v25.2d
    smaddl x26, w16, w23, x26
    str q20, [x0, #1040]
    ldr q20, [x1, #5056]
    sub v26.2d, v26.2d, v23.2d
    smlal v28.2d, v0.2s, v15.2s
    str q21, [x0, #1328]
    smlal2 v28.2d, v1.4s, v14.4s
    add v23.2d, v25.2d, v24.2d
    smlal v28.2d, v1.2s, v14.2s
    ldr q21, [x1, #5760]
    smaddl x27, w17, w23, x27
    smaddl x26, w15, w24, x26
    add v19.2d, v19.2d, v29.2d
    smaddl x27, w16, w24, x27
    smlal2 v28.2d, v2.4s, v13.4s
    ldr q29, [x1, #5904]
    add v24.2d, v24.2d, v19.2d
    smlal v28.2d, v2.2s, v13.2s
    ldp w23, w24, [sp, #8]
    add v31.2d, v31.2d, v22.2d
    ldr q22, [x1, #6608]
    add v19.2d, v18.2d, v19.2d
    smlal2 v28.2d, v3.4s, v12.4s
    smaddl x26, w19, w23, x26
    str q23, [x2, #256]
    smlal v28.2d, v3.2s, v12.2s
    ldr q23, [x1, #6752]
    sub v30.2d, v31.2d, v30.2d
    smlal2 v28.2d, v4.4s, v11.4s
    smaddl x27, w20, w23, x27
    sub v31.2d, v31.2d, v20.2d
    add v18.2d, v31.2d, v18.2d
    smlal v28.2d, v4.2s, v11.2s
    smlal2 v28.2d, v5.4s, v10.4s
    smaddl x26, w17, w24, x26
    sub v20.2d, v24.2d, v21.2d
    smlal v28.2d, v5.2s, v10.2s
    smaddl x27, w19, w24, x27
    add v24.2d, v26.2d, v20.2d
    smlal2 v28.2d, v6.4s, v9.4s
    ldr q21, [x1, #1376]
    add v29.2d, v29.2d, v22.2d
    smlal v28.2d, v6.2s, v9.2s
    sub v22.2d, v19.2d, v23.2d
    str q18, [x2, #976]
    smlal2 v27.2d, v7.4s, v17.4s
    add v19.2d, v30.2d, v22.2d
    ldr q18, [x1, #240]
    add v23.2d, v25.2d, v20.2d
    smlal v27.2d, v7.2s, v17.2s
    add v31.2d, v31.2d, v22.2d
    ldr q25, [x1, #3072]
    add v20.2d, v23.2d, v30.2d
    smlal2 v27.2d, v8.4s, v16.4s
    str q24, [x2, #400]
    add v22.2d, v31.2d, v26.2d
    ldr q23, [x1, #1936]
    sub v30.2d, v20.2d, v29.2d
    ldr q24, [x1, #528]
    sub v31.2d, v22.2d, v29.2d
    smlal v27.2d, v8.2s, v16.2s
    ldr q20, [x1, #1088]
    ldr q26, [x1, #2224]
    ldr q22, [x1, #3632]
    ldr q29, [x1, #3920]
    str q19, [x2, #832]
    ldr q19, [x1, #2784]
    add v24.2d, v24.2d, v20.2d
    ldr q20, [x1, #4480]
    str q28, [x0, #1072]
    ldr q28, [x1, #4768]
    sub v23.2d, v24.2d, v23.2d
    str q27, [x0, #1360]
    ldr q27, [x1, #5328]
    sub v26.2d, v24.2d, v26.2d
    ldr q24, [x1, #5616]
    add v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #6176]
    add v25.2d, v25.2d, v22.2d
    add v22.2d, v23.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    add v21.2d, v29.2d, v21.2d
    sub v20.2d, v25.2d, v20.2d
    str q22, [x0, #528]
    ldr q22, [x1, #6464]
    sub v28.2d, v25.2d, v28.2d
    fmov d25, x26
    smull x26, w21, w23
    smaddl x26, w20, w24, x26
    mov v25.d[1], x27
    add v30.2d, v30.2d, v25.2d
    smull x27, w22, w23
    smaddl x27, w21, w24, x27
    ldp w23, w24, [sp, #24]
    smaddl x26, w19, w23, x26
    smaddl x27, w20, w23, x27
    str q30, [x2, #544]
    fmov d25, x28
    mov v25.d[1], x29
    add v30.2d, v31.2d, v25.2d
    str q30, [x2, #688]
    smaddl x26, w17, w24, x26
    add v31.2d, v28.2d, v29.2d
    ldr q25, [x1, #1120]
    ldr q30, [x1, #1968]
    sub v29.2d, v18.2d, v27.2d
    smaddl x27, w19, w24, x27
    add v18.2d, v26.2d, v29.2d
    ldr q27, [x1, #2816]
    ldp w23, w24, [sp, #40]
    add v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #3664]
    smaddl x26, w16, w23, x26
    sub v21.2d, v21.2d, v22.2d
    ldr q22, [x1, #4512]
    smaddl x27, w17, w23, x27
    smaddl x26, w15, w24, x26
    add v29.2d, v23.2d, v29.2d
    add v23.2d, v20.2d, v21.2d
    str q31, [x0, #1968]
    ldr q31, [x1, #272]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #5360]
    smaddl x27, w16, w24, x27
    add v29.2d, v29.2d, v20.2d
    ldp w23, w24, [sp, #56]
    str q18, [x0, #816]
    add v20.2d, v28.2d, v26.2d
    smaddl x26, w14, w23, x26
    sub v18.2d, v29.2d, v24.2d
    ldr q28, [x1, #6208]
    smaddl x27, w15, w23, x27
    sub v26.2d, v20.2d, v24.2d
    smaddl x26, w13, w24, x26
    sub v29.2d, v25.2d, v30.2d
    smlal2 v18.2d, v0.4s, v16.4s
    add v20.2d, v29.2d, v31.2d
    str q23, [x0, #1680]
    smlal v18.2d, v0.2s, v16.2s
    smaddl x27, w14, w24, x27
    add v24.2d, v31.2d, v27.2d
    smlal2 v18.2d, v1.4s, v15.4s
    sub v30.2d, v19.2d, v22.2d
    smlal v18.2d, v1.2s, v15.2s
    ldp w23, w24, [sp, #72]
    ldr q23, [x1, #688]
    sub v31.2d, v24.2d, v21.2d
    smaddl x26, w12, w23, x26
    add v22.2d, v25.2d, v31.2d
    smlal2 v18.2d, v2.4s, v14.4s
    ldr q24, [x1, #832]
    str q20, [x0, #560]
    smlal v18.2d, v2.2s, v14.2s
    ldr q21, [x1, #1536]
    smaddl x27, w13, w23, x27
    ldr q20, [x1, #1680]
    smlal2 v18.2d, v3.4s, v13.4s
    smaddl x26, w11, w24, x26
    add v29.2d, v29.2d, v31.2d
    add v31.2d, v30.2d, v27.2d
    str q19, [x0, #2000]
    add v19.2d, v19.2d, v27.2d
    smaddl x27, w12, w24, x27
    smlal v18.2d, v3.2s, v13.2s
    ldr q27, [x1, #2384]
    ldp w23, w24, [sp, #88]
    add v29.2d, v29.2d, v30.2d
    ldr q30, [x1, #2528]
    smaddl x26, w10, w23, x26
    str q22, [x0, #848]
    smlal2 v18.2d, v4.4s, v12.4s
    add v22.2d, v19.2d, v25.2d
    smaddl x27, w11, w23, x27
    sub v19.2d, v29.2d, v28.2d
    smaddl x26, w9, w24, x26
    sub v28.2d, v22.2d, v28.2d
    smlal v18.2d, v4.2s, v12.2s
    str q31, [x0, #1712]
    smlal2 v18.2d, v5.4s, v11.4s
    smlal v18.2d, v5.2s, v11.2s
    ldr q22, [x1, #3232]
    smlal2 v18.2d, v6.4s, v10.4s
    smaddl x27, w10, w24, x27
    smlal v18.2d, v6.2s, v10.2s
    smlal2 v18.2d, v7.4s, v9.4s
    ldr q25, [x1, #3376]
    ldp w23, w24, [sp, #104]
    smlal v18.2d, v7.2s, v9.2s
    smlal2 v26.2d, v8.4s, v17.4s
    smaddl x26, w8, w23, x26
    smlal v26.2d, v8.2s, v17.2s
    ldr q29, [x1, #4080]
    ldr q31, [x1, #4224]
    smaddl x27, w9, w23, x27
    smaddl x26, w7, w24, x26
    add v24.2d, v24.2d, v21.2d
    smlal2 v19.2d, v0.4s, v17.4s
    ldr q21, [x1, #4928]
    smaddl x27, w8, w24, x27
    sub v27.2d, v24.2d, v27.2d
    ldp w23, w24, [sp, #120]
    str q18, [x0, #1104]
    ldr q18, [x1, #5072]
    smlal v19.2d, v0.2s, v17.2s
    sub v30.2d, v24.2d, v30.2d
    str q26, [x0, #1392]
    smlal2 v19.2d, v1.4s, v16.4s
    smaddl x26, w6, w23, x26
    add v24.2d, v27.2d, v23.2d
    smlal v19.2d, v1.2s, v16.2s
    ldr q26, [x1, #5776]
    smaddl x27, w7, w23, x27
    add v20.2d, v20.2d, v22.2d
    smaddl x26, w5, w24, x26
    smlal2 v19.2d, v2.4s, v15.4s
    ldr q22, [x1, #5920]
    add v23.2d, v23.2d, v20.2d
    smlal v19.2d, v2.2s, v15.2s
    mov x29, xzr
    smaddl x27, w6, w24, x27
    add v25.2d, v25.2d, v29.2d
    ldr q29, [x1, #6624]
    ldp w23, w24, [sp, #136]
    add v20.2d, v31.2d, v20.2d
    smlal2 v19.2d, v3.4s, v14.4s
    str q24, [x2, #272]
    smlal v19.2d, v3.2s, v14.2s
    smaddl x26, w4, w23, x26
    ldr q24, [x1, #6768]
    sub v21.2d, v25.2d, v21.2d
    smlal2 v19.2d, v4.4s, v13.4s
    smaddl x27, w5, w23, x27
    sub v25.2d, v25.2d, v18.2d
    add v18.2d, v25.2d, v31.2d
    smlal v19.2d, v4.2s, v13.2s
    smlal2 v19.2d, v5.4s, v12.4s
    smull x28, w22, w24
    sub v31.2d, v23.2d, v26.2d
    smaddl x27, w4, w24, x27
    smlal v19.2d, v5.2s, v12.2s
    add v23.2d, v30.2d, v31.2d
    smlal2 v19.2d, v6.4s, v11.4s
    add v29.2d, v22.2d, v29.2d
    smlal v19.2d, v6.2s, v11.2s
    str q18, [x2, #992]
    sub v24.2d, v20.2d, v24.2d
    smlal2 v19.2d, v7.4s, v10.4s
    add v22.2d, v21.2d, v24.2d
    smlal v19.2d, v7.2s, v10.2s
    add v26.2d, v27.2d, v31.2d
    add v18.2d, v25.2d, v24.2d
    add v20.2d, v26.2d, v21.2d
    smlal2 v19.2d, v8.4s, v9.4s
    str q23, [x2, #416]
    add v21.2d, v18.2d, v30.2d
    sub v27.2d, v20.2d, v29.2d
    smlal v19.2d, v8.2s, v9.2s
    sub v23.2d, v21.2d, v29.2d
    str q22, [x2, #848]
    str q19, [x0, #1136]
    str q28, [x0, #1424]
    fmov d25, x26
    mov v25.d[1], x27
    add v27.2d, v27.2d, v25.2d
    str q27, [x2, #560]
    fmov d24, x28
    mov v24.d[1], x29
    add v26.2d, v23.2d, v24.2d
    str q26, [x2, #704]
    add sp, sp, #144
    ret
.text
.p2align 5
.Ldifference_stream_carry:
    ldr q14, [sp, #2592]
    ldr q15, [sp, #2608]
    ldr q22, [sp, #2624]
    ldr q23, [sp, #2640]
    movi v31.2d, #0
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #2656]
    ldr q15, [sp, #2672]
    add v7.2d, v18.2d, v18.2d
    sub x11, x0, #256
    add x2, sp, #3072
    ldp q16, q24, [x2, #80]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    ssra v7.2d, v17.2d, #28
    usra v0.2d, v19.2d, #7
    add x3, sp, #3, lsl #12
    ext v20.16b, v31.16b, v7.16b, #8
    add x7, x2, #3200
    add v0.2d, v0.2d, v20.2d
    add x6, x3, #800
    adds xzr, xzr, xzr
    addp v25.2d, v22.2d, v23.2d
    add x16, x0, #512
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #2688]
    ldr q23, [sp, #2704]
    mov x4, #0
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #112]
    mov x10, #0
    shl v27.2d, v25.2d, #36
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ldp x13, x15, [x0, #0]
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    ldur x9, [x11, #-256]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #2720]
    ldr q15, [sp, #2736]
    fmov x21, d0
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    ldur x12, [x11, #-249]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v0.d[1]
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #-242]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #144]
    fmov x23, d1
    ldur x24, [x11, #-235]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    umov x29, v1.d[1]
    usra v3.2d, v27.2d, #7
    ldr q22, [sp, #2752]
    ext v28.16b, v9.16b, v10.16b, #8
    ldr q23, [sp, #2768]
    add v3.2d, v3.2d, v28.2d
    ubfx x12, x12, #1, #57
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #2784]
    ldr q15, [sp, #2800]
    add x22, x22, x12
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x17
    add v11.2d, v18.2d, v18.2d
    ldur x26, [x11, #-228]
    ssra v11.2d, v17.2d, #28
    add x29, x29, x24
    usra v4.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d2
    bfi x4, x10, #0, #57
    ext v20.16b, v10.16b, v11.16b, #8
    add x10, x22, x10, asr #57
    add v4.2d, v4.2d, v20.2d
    orr x4, x4, x10, lsl #57
    ldur x27, [x11, #-221]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v2.d[1]
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #-214]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #176]
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    fmov x23, d3
    ldur x5, [x11, #-207]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v12.2d, v26.2d, v26.2d
    adcs x15, x15, x4
    ssra v12.2d, v25.2d, #28
    ubfx x4, x10, #14, #43
    usra v5.2d, v27.2d, #7
    stp x13, x15, [x0, #0]
    add x10, x29, x10, asr #57
    umov x29, v3.d[1]
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    ldp x13, x15, [x0, #16]
    orr x4, x4, x10, lsl #43
    ldr q22, [sp, #2816]
    ldr q23, [sp, #2832]
    ubfx x27, x27, #5, #57
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #2848]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #2864]
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v13.2d, v18.2d, v18.2d
    ldr q16, [sp, #3280]
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    ssra v13.2d, v17.2d, #28
    ldur x9, [x11, #-199]
    orr x4, x4, x10, lsl #36
    usra v6.2d, v19.2d, #7
    fmov x21, d4
    ext v20.16b, v12.16b, v13.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #28, #29
    add v6.2d, v6.2d, v20.2d
    stp x13, x15, [x0, #16]
    add x10, x22, x10, asr #57
    ldur x12, [x11, #-192]
    orr x4, x4, x10, lsl #29
    ldp x13, x15, [x0, #32]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v4.d[1]
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #-185]
    sub v25.2d, v24.2d, v25.2d
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    fmov x23, d5
    ldur x24, [x11, #-178]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    adcs x15, x15, x4
    ubfx x4, x10, #42, #15
    usra v0.2d, v27.2d, #7
    ext v28.16b, v13.16b, v7.16b, #8
    stp x13, x15, [x0, #32]
    add x10, x29, x10, asr #57
    umov x29, v5.d[1]
    add v0.2d, v0.2d, v28.2d
    ldr q22, [sp, #10512]
    orr x4, x4, x10, lsl #15
    ldr q23, [sp, #10528]
    ldp x13, x15, [x0, #48]
    ldr q24, [sp, #12672]
    ubfx x12, x12, #1, #57
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10544]
    add x22, x22, x12
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #10560]
    shl v19.2d, v17.2d, #36
    add x23, x23, x17
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    add x29, x29, x24
    ldur x26, [x11, #-171]
    add x10, x21, x10, asr #57
    usra v1.2d, v19.2d, #7
    orr x4, x4, x10, lsl #8
    fmov x21, d6
    ext v20.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v20.2d
    adcs x15, x15, x4
    ubfx x4, x10, #56, #1
    ldur x27, [x11, #-164]
    stp x13, x15, [x0, #48]
    add x10, x22, x10, asr #57
    ldp x13, x15, [x0, #64]
    bfi x4, x10, #1, #57
    addp v25.2d, v22.2d, v23.2d
    umov x22, v6.d[1]
    uzp1 v2.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #-157]
    orr x4, x4, x10, lsl #58
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-400]
    fmov x23, d0
    ldur x5, [x11, #-150]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v9.2d, v26.2d, v26.2d
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    umov x29, v0.d[1]
    orr x4, x4, x10, lsl #51
    ssra v9.2d, v25.2d, #28
    usra v2.2d, v27.2d, #7
    ext v28.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v28.2d
    ldr q22, [sp, #10576]
    ldr q23, [sp, #10592]
    adcs x15, x15, x4
    ubfx x4, x10, #13, #44
    stp x13, x15, [x0, #64]
    ubfx x27, x27, #5, #57
    ldp x13, x15, [x0, #80]
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10608]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #10624]
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v10.2d, v18.2d, v18.2d
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    ssra v10.2d, v17.2d, #28
    ldur x9, [x11, #-142]
    orr x4, x4, x10, lsl #44
    usra v3.2d, v19.2d, #7
    fmov x21, d1
    ext v20.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    add v3.2d, v3.2d, v20.2d
    ldur x12, [x11, #-135]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v1.d[1]
    uzp1 v4.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #27, #30
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #-128]
    stp x13, x15, [x0, #80]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-368]
    ldp x13, x15, [x0, #96]
    orr x4, x4, x10, lsl #30
    fmov x23, d2
    ldur x24, [x11, #-121]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    umov x29, v2.d[1]
    orr x4, x4, x10, lsl #23
    usra v4.2d, v27.2d, #7
    ldr q22, [sp, #10640]
    ext v28.16b, v10.16b, v11.16b, #8
    ldr q23, [sp, #10656]
    add v4.2d, v4.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #41, #16
    stp x13, x15, [x0, #96]
    ubfx x12, x12, #1, #57
    ldp x13, x15, [x0, #112]
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10672]
    ldr q15, [sp, #10688]
    add x22, x22, x12
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x17
    add v12.2d, v18.2d, v18.2d
    ldur x26, [x11, #-114]
    ssra v12.2d, v17.2d, #28
    add x29, x29, x24
    usra v5.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d3
    orr x4, x4, x10, lsl #16
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    ldur x27, [x11, #-107]
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    addp v25.2d, v22.2d, v23.2d
    umov x22, v3.d[1]
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #-100]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-336]
    adcs x15, x15, x4
    ubfx x4, x10, #55, #2
    ldur x5, [x11, #-93]
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x0, #112]
    add x10, x23, x10, asr #57
    fmov x23, d4
    ubfx x26, x26, #4, #57
    add v13.2d, v26.2d, v26.2d
    ldp x13, x15, [x0, #128]
    ssra v13.2d, v25.2d, #28
    bfi x4, x10, #2, #57
    usra v6.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    umov x29, v4.d[1]
    ext v28.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v28.2d
    orr x4, x4, x10, lsl #59
    ldr q22, [sp, #10704]
    ldr q23, [sp, #10720]
    ubfx x27, x27, #5, #57
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10736]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #10752]
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v7.2d, v18.2d, v18.2d
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    ssra v7.2d, v17.2d, #28
    ldur x9, [x11, #-85]
    orr x4, x4, x10, lsl #52
    usra v0.2d, v19.2d, #7
    fmov x21, d5
    ext v20.16b, v13.16b, v7.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #12, #45
    add v0.2d, v0.2d, v20.2d
    stp x13, x15, [x0, #128]
    add x10, x22, x10, asr #57
    ldur x12, [x11, #-78]
    orr x4, x4, x10, lsl #45
    ldp x13, x15, [x0, #144]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v5.d[1]
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #-71]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-304]
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #38
    fmov x23, d6
    ldur x24, [x11, #-64]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    adcs x15, x15, x4
    ubfx x4, x10, #26, #31
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    stp x13, x15, [x0, #144]
    add x10, x29, x10, asr #57
    umov x29, v6.d[1]
    add v1.2d, v1.2d, v28.2d
    ldr q22, [sp, #10768]
    orr x4, x4, x10, lsl #31
    ldr q23, [sp, #10784]
    ldp x13, x15, [x0, #160]
    ubfx x12, x12, #1, #57
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10800]
    add x22, x22, x12
    ldr q15, [sp, #10816]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x17
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ldur x26, [x11, #-57]
    add x29, x29, x24
    add x10, x21, x10, asr #57
    usra v2.2d, v19.2d, #7
    fmov x21, d0
    orr x4, x4, x10, lsl #24
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    ldur x27, [x11, #-50]
    adcs x15, x15, x4
    ubfx x4, x10, #40, #17
    stp x13, x15, [x0, #160]
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    umov x22, v0.d[1]
    ldp x13, x15, [x0, #176]
    orr x4, x4, x10, lsl #17
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #-43]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-272]
    ldur x5, [x11, #-36]
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    fmov x23, d1
    orr x4, x4, x10, lsl #10
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    usra v3.2d, v27.2d, #7
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #54, #3
    ldr q22, [sp, #10832]
    ldr q23, [sp, #10848]
    stp x13, x15, [x0, #176]
    add x10, x29, x10, asr #57
    umov x29, v1.d[1]
    bfi x4, x10, #3, #57
    ldp x13, x15, [x0, #192]
    ubfx x27, x27, #5, #57
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10864]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #10880]
    add x23, x23, x28
    shl v19.2d, v17.2d, #36
    add v11.2d, v18.2d, v18.2d
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    ssra v11.2d, v17.2d, #28
    ldur x9, [x11, #-28]
    orr x4, x4, x10, lsl #60
    usra v4.2d, v19.2d, #7
    fmov x21, d2
    ext v20.16b, v10.16b, v11.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #53
    add v4.2d, v4.2d, v20.2d
    ldur x12, [x11, #-21]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v2.d[1]
    uzp1 v5.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #11, #46
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #-14]
    stp x13, x15, [x0, #192]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-240]
    orr x4, x4, x10, lsl #46
    ldp x13, x15, [x0, #208]
    fmov x23, d3
    ldur x24, [x11, #-7]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    umov x29, v3.d[1]
    orr x4, x4, x10, lsl #39
    usra v5.2d, v27.2d, #7
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    ldr q22, [sp, #10896]
    ldr q23, [sp, #10912]
    adcs x15, x15, x4
    ubfx x4, x10, #25, #32
    stp x13, x15, [x0, #208]
    ubfx x12, x12, #1, #57
    ldp x13, x15, [x0, #224]
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    add x22, x22, x12
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10928]
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #10944]
    add x23, x23, x17
    shl v19.2d, v17.2d, #36
    add v13.2d, v18.2d, v18.2d
    add x29, x29, x24
    add x10, x21, x10, asr #57
    ssra v13.2d, v17.2d, #28
    ldur x26, [x11, #0]
    orr x4, x4, x10, lsl #32
    usra v6.2d, v19.2d, #7
    fmov x21, d4
    ext v20.16b, v12.16b, v13.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    add v6.2d, v6.2d, v20.2d
    ldur x27, [x11, #7]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v4.d[1]
    uzp1 v0.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #39, #18
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #14]
    stp x13, x15, [x0, #224]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-208]
    ldp x13, x15, [x0, #240]
    orr x4, x4, x10, lsl #18
    fmov x23, d5
    ldur x5, [x11, #21]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ldr q22, [sp, #10960]
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    umov x29, v5.d[1]
    orr x4, x4, x10, lsl #11
    usra v0.2d, v27.2d, #7
    ldr q23, [sp, #10976]
    ext v28.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #53, #4
    stp x13, x15, [x0, #240]
    ubfx x27, x27, #5, #57
    ldp x13, x15, [x0, #256]
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #10992]
    ldr q15, [sp, #11008]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v8.2d, v18.2d, v18.2d
    ldur x9, [x11, #29]
    ssra v8.2d, v17.2d, #28
    add x29, x29, x5, lsr #7
    usra v1.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d6
    bfi x4, x10, #4, #57
    ext v20.16b, v7.16b, v8.16b, #8
    add x10, x22, x10, asr #57
    add v1.2d, v1.2d, v20.2d
    orr x4, x4, x10, lsl #61
    ldur x12, [x11, #36]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v6.d[1]
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #43]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-176]
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #54
    fmov x23, d0
    ldur x24, [x11, #50]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v9.2d, v26.2d, v26.2d
    adcs x15, x15, x4
    ssra v9.2d, v25.2d, #28
    ubfx x4, x10, #10, #47
    usra v2.2d, v27.2d, #7
    stp x13, x15, [x0, #256]
    add x10, x29, x10, asr #57
    umov x29, v0.d[1]
    ext v28.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v28.2d
    ldp x13, x15, [x0, #272]
    orr x4, x4, x10, lsl #47
    ldr q22, [sp, #11024]
    ldr q23, [sp, #11040]
    ubfx x12, x12, #1, #57
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    add x22, x22, x12
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11056]
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #11072]
    add x23, x23, x17
    shl v19.2d, v17.2d, #36
    add v10.2d, v18.2d, v18.2d
    add x29, x29, x24
    add x10, x21, x10, asr #57
    ssra v10.2d, v17.2d, #28
    ldur x26, [x11, #57]
    orr x4, x4, x10, lsl #40
    usra v3.2d, v19.2d, #7
    fmov x21, d1
    ext v20.16b, v9.16b, v10.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #24, #33
    add v3.2d, v3.2d, v20.2d
    stp x13, x15, [x0, #272]
    add x10, x22, x10, asr #57
    ldur x27, [x11, #64]
    orr x4, x4, x10, lsl #33
    ldp x13, x15, [x0, #288]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v1.d[1]
    uzp1 v4.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #71]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-144]
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    fmov x23, d2
    ldur x5, [x11, #78]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    adcs x15, x15, x4
    ubfx x4, x10, #38, #19
    usra v4.2d, v27.2d, #7
    ext v28.16b, v10.16b, v11.16b, #8
    ldr q22, [sp, #11088]
    stp x13, x15, [x0, #288]
    add x10, x29, x10, asr #57
    umov x29, v2.d[1]
    add v4.2d, v4.2d, v28.2d
    ldr q23, [sp, #11104]
    orr x4, x4, x10, lsl #19
    ldp x13, x15, [x0, #304]
    ubfx x27, x27, #5, #57
    adcs x13, x13, x4
    ubfx x4, x10, #45, #12
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11120]
    add x22, x22, x27
    ldr q15, [sp, #11136]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ldur x9, [x11, #86]
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    usra v5.2d, v19.2d, #7
    fmov x21, d3
    orr x4, x4, x10, lsl #12
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    ldur x12, [x11, #93]
    adcs x15, x15, x4
    ubfx x4, x10, #52, #5
    stp x13, x15, [x0, #304]
    add x10, x22, x10, asr #57
    addp v25.2d, v22.2d, v23.2d
    umov x22, v3.d[1]
    ldp x13, x15, [x0, #320]
    bfi x4, x10, #5, #57
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #100]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-112]
    orr x4, x4, x10, lsl #62
    fmov x23, d4
    ldur x24, [x11, #107]
    shl v27.2d, v25.2d, #36
    ubfx x9, x9, #0, #57
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    umov x29, v4.d[1]
    orr x4, x4, x10, lsl #55
    usra v6.2d, v27.2d, #7
    ext v28.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v28.2d
    ldr q22, [sp, #11152]
    ldr q23, [sp, #11168]
    adcs x15, x15, x4
    ubfx x4, x10, #9, #48
    stp x13, x15, [x0, #320]
    ubfx x12, x12, #1, #57
    ldp x13, x15, [x0, #336]
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    add x22, x22, x12
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11184]
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #11200]
    add x23, x23, x17
    shl v19.2d, v17.2d, #36
    add v7.2d, v18.2d, v18.2d
    add x29, x29, x24
    add x10, x21, x10, asr #57
    ssra v7.2d, v17.2d, #28
    ldur x26, [x11, #114]
    orr x4, x4, x10, lsl #48
    usra v0.2d, v19.2d, #7
    fmov x21, d5
    ext v20.16b, v13.16b, v7.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    add v0.2d, v0.2d, v20.2d
    ldur x27, [x11, #121]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v5.d[1]
    uzp1 v1.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #23, #34
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #128]
    stp x13, x15, [x0, #336]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-80]
    ldp x13, x15, [x0, #352]
    orr x4, x4, x10, lsl #34
    fmov x23, d6
    ldur x5, [x11, #135]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ldr q22, [sp, #11216]
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    umov x29, v6.d[1]
    orr x4, x4, x10, lsl #27
    usra v1.2d, v27.2d, #7
    ldr q23, [sp, #11232]
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #37, #20
    stp x13, x15, [x0, #352]
    ubfx x27, x27, #5, #57
    ldp x13, x15, [x0, #368]
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11248]
    ldr q15, [sp, #11264]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x28
    add v9.2d, v18.2d, v18.2d
    ldur x9, [x11, #143]
    ssra v9.2d, v17.2d, #28
    add x29, x29, x5, lsr #7
    usra v2.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d0
    orr x4, x4, x10, lsl #20
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    ldur x12, [x11, #150]
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #13
    addp v25.2d, v22.2d, v23.2d
    umov x22, v0.d[1]
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #157]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-48]
    adcs x15, x15, x4
    ubfx x4, x10, #51, #6
    ldur x24, [x11, #164]
    shl v27.2d, v25.2d, #36
    stp x13, x15, [x0, #368]
    add x10, x23, x10, asr #57
    fmov x23, d1
    ubfx x9, x9, #0, #57
    add v10.2d, v26.2d, v26.2d
    ldp x13, x15, [x0, #384]
    ssra v10.2d, v25.2d, #28
    bfi x4, x10, #6, #57
    usra v3.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    umov x29, v1.d[1]
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    orr x4, x4, x10, lsl #63
    ldr q22, [sp, #11280]
    ldr q23, [sp, #11296]
    ubfx x12, x12, #1, #57
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    add x22, x22, x12
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11312]
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #11328]
    add x23, x23, x17
    shl v19.2d, v17.2d, #36
    add v11.2d, v18.2d, v18.2d
    add x29, x29, x24
    add x10, x21, x10, asr #57
    ssra v11.2d, v17.2d, #28
    ldur x26, [x11, #171]
    orr x4, x4, x10, lsl #56
    usra v4.2d, v19.2d, #7
    fmov x21, d2
    ext v20.16b, v10.16b, v11.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #8, #49
    add v4.2d, v4.2d, v20.2d
    stp x13, x15, [x0, #384]
    add x10, x22, x10, asr #57
    ldur x27, [x11, #178]
    orr x4, x4, x10, lsl #49
    ldp x13, x15, [x0, #400]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v2.d[1]
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #185]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-16]
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    fmov x23, d3
    ldur x5, [x11, #192]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    adcs x15, x15, x4
    ubfx x4, x10, #22, #35
    usra v5.2d, v27.2d, #7
    ext v28.16b, v11.16b, v12.16b, #8
    stp x13, x15, [x0, #400]
    add x10, x29, x10, asr #57
    umov x29, v3.d[1]
    add v5.2d, v5.2d, v28.2d
    orr x4, x4, x10, lsl #35
    ldr q22, [sp, #11344]
    ldp x13, x15, [x0, #416]
    ldr q23, [sp, #11360]
    ubfx x27, x27, #5, #57
    adcs x13, x13, x4
    ubfx x4, x10, #29, #28
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11376]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    ldr q15, [sp, #11392]
    add x23, x23, x28
    shl v19.2d, v17.2d, #36
    add v13.2d, v18.2d, v18.2d
    add x29, x29, x5, lsr #7
    add x10, x21, x10, asr #57
    ssra v13.2d, v17.2d, #28
    orr x4, x4, x10, lsl #28
    ldur x9, [x11, #200]
    usra v6.2d, v19.2d, #7
    fmov x21, d4
    ext v20.16b, v12.16b, v13.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #36, #21
    add v6.2d, v6.2d, v20.2d
    stp x13, x15, [x0, #416]
    add x10, x22, x10, asr #57
    ldur x12, [x11, #207]
    ldp x13, x15, [x0, #432]
    orr x4, x4, x10, lsl #21
    addp v25.2d, v22.2d, v23.2d
    umov x22, v4.d[1]
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x17, [x11, #214]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #16]
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    add v7.2d, v26.2d, v26.2d
    fmov x23, d5
    ldur x24, [x11, #221]
    ssra v7.2d, v25.2d, #28
    adcs x15, x15, x4
    ubfx x4, x10, #50, #7
    ubfx x9, x9, #0, #57
    usra v0.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    umov x29, v5.d[1]
    ext v28.16b, v13.16b, v7.16b, #8
    stp x13, x15, [x0, #432]
    add v0.2d, v0.2d, v28.2d
    ldr q22, [sp, #11408]
    ldp x13, x15, [x0, #448]
    orr x4, x4, x10, lsl #7
    ldr q23, [sp, #11424]
    ubfx x12, x12, #1, #57
    adcs x13, x13, x4
    mov x4, #0
    ubfx x17, x17, #2, #57
    add x21, x21, x9
    ubfx x24, x24, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11440]
    add x22, x22, x12
    ldr q15, [sp, #11456]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add x23, x23, x17
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ldur x26, [x11, #228]
    add x29, x29, x24
    add x10, x21, x10, asr #57
    usra v1.2d, v19.2d, #7
    fmov x21, d6
    bfi x4, x10, #0, #57
    ext v20.16b, v7.16b, v8.16b, #8
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    add v1.2d, v1.2d, v20.2d
    ldur x27, [x11, #235]
    addp v25.2d, v22.2d, v23.2d
    umov x22, v6.d[1]
    adcs x15, x15, x4
    ubfx x4, x10, #7, #50
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldur x28, [x11, #242]
    stp x13, x15, [x0, #448]
    add x10, x23, x10, asr #57
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #48]
    ldp x13, x15, [x0, #464]
    orr x4, x4, x10, lsl #50
    fmov x23, d0
    ldur x5, [x11, #248]
    shl v27.2d, v25.2d, #36
    ubfx x26, x26, #4, #57
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    adcs x13, x13, x4
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    umov x29, v0.d[1]
    orr x4, x4, x10, lsl #43
    usra v2.2d, v27.2d, #7
    ext v28.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v28.2d
    ldr q22, [sp, #11472]
    ldr q23, [sp, #11488]
    adcs x15, x15, x4
    ubfx x4, x10, #21, #36
    stp x13, x15, [x0, #464]
    ubfx x27, x27, #5, #57
    ldp x13, x15, [x0, #480]
    ubfx x28, x28, #6, #57
    add x21, x21, x26
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11504]
    ldr q15, [sp, #11520]
    add x22, x22, x27
    sub v17.2d, v16.2d, v17.2d
    add x23, x23, x28
    shl v19.2d, v17.2d, #36
    add v10.2d, v18.2d, v18.2d
    add x29, x29, x5, lsr #15
    add x10, x21, x10, asr #57
    ssra v10.2d, v17.2d, #28
    fmov x21, d1
    orr x4, x4, x10, lsl #36
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    add v3.2d, v3.2d, v20.2d
    umov x22, v1.d[1]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #35, #22
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #11536]
    ldr q23, [sp, #11552]
    stp x13, x15, [x0, #480]
    add x10, x23, x10, asr #57
    fmov x23, d2
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #80]
    orr x4, x4, x10, lsl #22
    ldp x13, x15, [x0, #496]
    shl v27.2d, v25.2d, #36
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    usra v4.2d, v27.2d, #7
    ext v28.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v28.2d
    adcs x13, x13, x4
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    umov x29, v2.d[1]
    orr x4, x4, x10, lsl #15
    adcs x15, x15, x4
    ubfx x4, x10, #49, #8
    stp x13, x15, [x0, #496]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #0]
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11568]
    ldr q15, [sp, #11584]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d3
    orr x4, x4, x10, lsl #8
    ext v20.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v20.2d
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    umov x22, v3.d[1]
    bfi x4, x10, #1, #57
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    fmov x23, d4
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #112]
    ldr q22, [sp, #11600]
    orr x4, x4, x10, lsl #58
    ldr q23, [sp, #11616]
    shl v27.2d, v25.2d, #36
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    usra v6.2d, v27.2d, #7
    ext v28.16b, v12.16b, v13.16b, #8
    adcs x15, x15, x4
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #6, #51
    stp x13, x15, [x16, #0]
    add x10, x29, x10, asr #57
    umov x29, v4.d[1]
    ldp x13, x15, [x16, #16]
    orr x4, x4, x10, lsl #51
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #13, #44
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11632]
    ldr q15, [sp, #11648]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v7.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v7.2d, v17.2d, #28
    fmov x21, d5
    orr x4, x4, x10, lsl #44
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #20, #37
    add v0.2d, v0.2d, v20.2d
    stp x13, x15, [x16, #16]
    add x10, x22, x10, asr #57
    umov x22, v5.d[1]
    orr x4, x4, x10, lsl #37
    ldp x13, x15, [x16, #32]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #11664]
    ldr q23, [sp, #11680]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #144]
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    fmov x23, d6
    orr x4, x4, x10, lsl #30
    shl v27.2d, v25.2d, #36
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #34, #23
    stp x13, x15, [x16, #32]
    add x10, x29, x10, asr #57
    umov x29, v6.d[1]
    orr x4, x4, x10, lsl #23
    ldp x13, x15, [x16, #48]
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #41, #16
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11696]
    ldr q15, [sp, #11712]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    add x10, x21, x10, asr #57
    fmov x21, d0
    usra v2.2d, v19.2d, #7
    orr x4, x4, x10, lsl #16
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    adcs x15, x15, x4
    ubfx x4, x10, #48, #9
    stp x13, x15, [x16, #48]
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    addp v25.2d, v22.2d, v23.2d
    ldp x13, x15, [x16, #64]
    orr x4, x4, x10, lsl #9
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #176]
    ldr q22, [sp, #11728]
    ldr q23, [sp, #11744]
    shl v27.2d, v25.2d, #36
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    fmov x23, d1
    bfi x4, x10, #2, #57
    usra v3.2d, v27.2d, #7
    add x10, x29, x10, asr #57
    umov x29, v1.d[1]
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    orr x4, x4, x10, lsl #59
    adcs x15, x15, x4
    ubfx x4, x10, #5, #52
    stp x13, x15, [x16, #64]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #80]
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11760]
    ldr q15, [sp, #11776]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v11.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v11.2d, v17.2d, #28
    fmov x21, d2
    orr x4, x4, x10, lsl #52
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    add v4.2d, v4.2d, v20.2d
    umov x22, v2.d[1]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #19, #38
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #11792]
    ldr q23, [sp, #11808]
    stp x13, x15, [x16, #80]
    add x10, x23, x10, asr #57
    fmov x23, d3
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #208]
    ldp x13, x15, [x16, #96]
    orr x4, x4, x10, lsl #38
    shl v27.2d, v25.2d, #36
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    usra v5.2d, v27.2d, #7
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    umov x29, v3.d[1]
    orr x4, x4, x10, lsl #31
    adcs x15, x15, x4
    ubfx x4, x10, #33, #24
    stp x13, x15, [x16, #96]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #112]
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11824]
    ldr q15, [sp, #11840]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    usra v6.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d4
    orr x4, x4, x10, lsl #24
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    orr x4, x4, x10, lsl #17
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #240]
    ldr q22, [sp, #11856]
    ldr q23, [sp, #11872]
    shl v27.2d, v25.2d, #36
    add v7.2d, v26.2d, v26.2d
    adcs x15, x15, x4
    ubfx x4, x10, #47, #10
    ssra v7.2d, v25.2d, #28
    usra v0.2d, v27.2d, #7
    stp x13, x15, [x16, #112]
    add x10, x23, x10, asr #57
    fmov x23, d5
    ext v28.16b, v13.16b, v7.16b, #8
    ldp x13, x15, [x16, #128]
    add v0.2d, v0.2d, v28.2d
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    umov x29, v5.d[1]
    bfi x4, x10, #3, #57
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11888]
    ldr q15, [sp, #11904]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v8.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v8.2d, v17.2d, #28
    fmov x21, d6
    orr x4, x4, x10, lsl #60
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #4, #53
    add v1.2d, v1.2d, v20.2d
    stp x13, x15, [x16, #128]
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    ldp x13, x15, [x16, #144]
    orr x4, x4, x10, lsl #53
    addp v25.2d, v22.2d, v23.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #272]
    ldr q22, [sp, #11920]
    ldr q23, [sp, #11936]
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    fmov x23, d0
    orr x4, x4, x10, lsl #46
    shl v27.2d, v25.2d, #36
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    usra v2.2d, v27.2d, #7
    ext v28.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    umov x29, v0.d[1]
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    orr x4, x4, x10, lsl #39
    adcs x13, x13, x4
    ubfx x4, x10, #25, #32
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #11952]
    ldr q15, [sp, #11968]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v10.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v10.2d, v17.2d, #28
    fmov x21, d1
    orr x4, x4, x10, lsl #32
    usra v3.2d, v19.2d, #7
    ext v20.16b, v9.16b, v10.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #32, #25
    add v3.2d, v3.2d, v20.2d
    stp x13, x15, [x16, #160]
    add x10, x22, x10, asr #57
    umov x22, v1.d[1]
    orr x4, x4, x10, lsl #25
    ldp x13, x15, [x16, #176]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #11984]
    ldr q23, [sp, #12000]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #304]
    adcs x13, x13, x4
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    fmov x23, d2
    orr x4, x4, x10, lsl #18
    shl v27.2d, v25.2d, #36
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    usra v4.2d, v27.2d, #7
    ext v28.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #46, #11
    stp x13, x15, [x16, #176]
    add x10, x29, x10, asr #57
    umov x29, v2.d[1]
    orr x4, x4, x10, lsl #11
    ldp x13, x15, [x16, #192]
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #53, #4
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #12016]
    ldr q15, [sp, #12032]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    add x10, x21, x10, asr #57
    fmov x21, d3
    usra v5.2d, v19.2d, #7
    bfi x4, x10, #4, #57
    ext v20.16b, v11.16b, v12.16b, #8
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #61
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    addp v25.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #3, #54
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    stp x13, x15, [x16, #192]
    add x10, x23, x10, asr #57
    fmov x23, d4
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #336]
    ldr q22, [sp, #12048]
    ldp x13, x15, [x16, #208]
    orr x4, x4, x10, lsl #54
    ldr q23, [sp, #12064]
    shl v27.2d, v25.2d, #36
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    usra v6.2d, v27.2d, #7
    ext v28.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v28.2d
    adcs x13, x13, x4
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    umov x29, v4.d[1]
    orr x4, x4, x10, lsl #47
    adcs x15, x15, x4
    ubfx x4, x10, #17, #40
    stp x13, x15, [x16, #208]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #224]
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #12080]
    ldr q15, [sp, #12096]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v7.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v7.2d, v17.2d, #28
    fmov x21, d5
    orr x4, x4, x10, lsl #40
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    add v0.2d, v0.2d, v20.2d
    umov x22, v5.d[1]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #31, #26
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #12112]
    ldr q23, [sp, #12128]
    stp x13, x15, [x16, #224]
    add x10, x23, x10, asr #57
    fmov x23, d6
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #368]
    ldp x13, x15, [x16, #240]
    orr x4, x4, x10, lsl #26
    shl v27.2d, v25.2d, #36
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    adcs x13, x13, x4
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    umov x29, v6.d[1]
    orr x4, x4, x10, lsl #19
    adcs x15, x15, x4
    ubfx x4, x10, #45, #12
    stp x13, x15, [x16, #240]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #256]
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #12144]
    ldr q15, [sp, #12160]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    usra v2.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d0
    orr x4, x4, x10, lsl #12
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    adcs x13, x13, x4
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    bfi x4, x10, #5, #57
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    add x10, x23, x10, asr #57
    fmov x23, d1
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #400]
    ldr q22, [sp, #12176]
    orr x4, x4, x10, lsl #62
    ldr q23, [sp, #12192]
    shl v27.2d, v25.2d, #36
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    usra v3.2d, v27.2d, #7
    ext v28.16b, v9.16b, v10.16b, #8
    adcs x15, x15, x4
    add v3.2d, v3.2d, v28.2d
    ubfx x4, x10, #2, #55
    stp x13, x15, [x16, #256]
    add x10, x29, x10, asr #57
    umov x29, v1.d[1]
    ldp x13, x15, [x16, #272]
    orr x4, x4, x10, lsl #55
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #9, #48
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #12208]
    ldr q15, [sp, #12224]
    sub v17.2d, v16.2d, v17.2d
    ldr q16, [sp, #13520]
    shl v19.2d, v17.2d, #36
    add v11.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v11.2d, v17.2d, #28
    fmov x21, d2
    orr x4, x4, x10, lsl #48
    usra v4.2d, v19.2d, #7
    ext v20.16b, v10.16b, v11.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #16, #41
    add v4.2d, v4.2d, v20.2d
    stp x13, x15, [x16, #272]
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    orr x4, x4, x10, lsl #41
    ldp x13, x15, [x16, #288]
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #6272]
    ldr q23, [sp, #6288]
    sub v25.2d, v24.2d, v25.2d
    ldr q24, [sp, #6688]
    adcs x13, x13, x4
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    fmov x23, d3
    orr x4, x4, x10, lsl #34
    shl v27.2d, v25.2d, #36
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    usra v5.2d, v27.2d, #7
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #30, #27
    stp x13, x15, [x16, #288]
    add x10, x29, x10, asr #57
    umov x29, v3.d[1]
    orr x4, x4, x10, lsl #27
    ldp x13, x15, [x16, #304]
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #37, #20
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #6304]
    ldr q15, [sp, #6320]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    add x10, x21, x10, asr #57
    fmov x21, d4
    usra v6.2d, v19.2d, #7
    orr x4, x4, x10, lsl #20
    ext v20.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v20.2d
    adcs x15, x15, x4
    ubfx x4, x10, #44, #13
    stp x13, x15, [x16, #304]
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    ldp x13, x15, [x16, #320]
    orr x4, x4, x10, lsl #13
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #432]
    ldr q22, [sp, #6336]
    ldr q23, [sp, #6352]
    shl v27.2d, v25.2d, #36
    add v7.2d, v26.2d, v26.2d
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    fmov x23, d5
    bfi x4, x10, #6, #57
    ssra v7.2d, v25.2d, #28
    add x10, x29, x10, asr #57
    umov x29, v5.d[1]
    usra v0.2d, v27.2d, #7
    ext v28.16b, v13.16b, v7.16b, #8
    orr x4, x4, x10, lsl #63
    add v0.2d, v0.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #1, #56
    stp x13, x15, [x16, #320]
    ldp x13, x15, [x16, #336]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #6368]
    ldr q15, [sp, #6384]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v8.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    fmov x21, d6
    ssra v8.2d, v17.2d, #28
    orr x4, x4, x10, lsl #56
    usra v1.2d, v19.2d, #7
    ext v20.16b, v7.16b, v8.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x4, x4, x10, lsl #49
    add v1.2d, v1.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #15, #42
    uzp1 v2.2d, v22.2d, v23.2d
    stp x13, x15, [x16, #336]
    add x10, x23, x10, asr #57
    fmov x23, d0
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #6400]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #464]
    ldr q23, [sp, #6416]
    ldp x13, x15, [x16, #352]
    orr x4, x4, x10, lsl #42
    shl v27.2d, v25.2d, #36
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    usra v2.2d, v27.2d, #7
    ext v28.16b, v8.16b, v9.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    umov x29, v0.d[1]
    orr x4, x4, x10, lsl #35
    add v2.2d, v2.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #29, #28
    stp x13, x15, [x16, #352]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #368]
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #6432]
    ldr q15, [sp, #6448]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v10.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v10.2d, v17.2d, #28
    orr x4, x4, x10, lsl #28
    usra v3.2d, v19.2d, #7
    fmov x21, d1
    ext v20.16b, v9.16b, v10.16b, #8
    adcs x13, x13, x4
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #21
    umov x22, v1.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    adcs x15, x15, x4
    ubfx x4, x10, #43, #14
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #6464]
    ldr q23, [sp, #6480]
    stp x13, x15, [x16, #368]
    add x10, x23, x10, asr #57
    fmov x23, d2
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #496]
    orr x4, x4, x10, lsl #14
    shl v27.2d, v25.2d, #36
    ldp x13, x15, [x16, #384]
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    usra v4.2d, v27.2d, #7
    ext v28.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v28.2d
    adcs x13, x13, x4
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    umov x29, v2.d[1]
    orr x4, x4, x10, lsl #7
    adcs x15, x15, x4
    mov x4, #0
    stp x13, x15, [x16, #384]
    addp v17.2d, v14.2d, v15.2d
    ldp x13, x15, [x16, #400]
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldr q14, [sp, #6496]
    ldr q15, [sp, #6512]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    usra v5.2d, v19.2d, #7
    add x10, x21, x10, asr #57
    fmov x21, d3
    bfi x4, x10, #0, #57
    ext v20.16b, v11.16b, v12.16b, #8
    add x10, x22, x10, asr #57
    add v5.2d, v5.2d, v20.2d
    umov x22, v3.d[1]
    orr x4, x4, x10, lsl #57
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #528]
    ldr q22, [sp, #6528]
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    fmov x23, d4
    orr x4, x4, x10, lsl #50
    shl v27.2d, v25.2d, #36
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    usra v6.2d, v27.2d, #7
    ext v28.16b, v12.16b, v13.16b, #8
    adcs x15, x15, x4
    add v6.2d, v6.2d, v28.2d
    ubfx x4, x10, #14, #43
    stp x13, x15, [x16, #400]
    add x10, x29, x10, asr #57
    umov x29, v4.d[1]
    ldp x13, x15, [x16, #416]
    orr x4, x4, x10, lsl #43
    addp v17.2d, v14.2d, v15.2d
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    add v7.2d, v18.2d, v18.2d
    add x10, x21, x10, asr #57
    ssra v7.2d, v17.2d, #28
    fmov x21, d5
    orr x4, x4, x10, lsl #36
    usra v0.2d, v19.2d, #7
    ext v20.16b, v13.16b, v7.16b, #8
    adcs x15, x15, x4
    ubfx x4, x10, #28, #29
    add v0.2d, v0.2d, v20.2d
    stp x13, x15, [x16, #416]
    add x10, x22, x10, asr #57
    umov x22, v5.d[1]
    orr x4, x4, x10, lsl #29
    ldp x13, x15, [x16, #432]
    addp v25.2d, v22.2d, v31.2d
    uzp1 v1.2d, v22.2d, v31.2d
    uzp2 v26.2d, v22.2d, v31.2d
    sub v25.2d, v24.2d, v25.2d
    shl v27.2d, v25.2d, #36
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    fmov x23, d6
    orr x4, x4, x10, lsl #22
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    usra v1.2d, v27.2d, #7
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    adcs x15, x15, x4
    ubfx x4, x10, #42, #15
    stp x13, x15, [x16, #432]
    add x10, x29, x10, asr #57
    umov x29, v6.d[1]
    orr x4, x4, x10, lsl #15
    ldp x13, x15, [x16, #448]
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    add x10, x21, x10, asr #57
    fmov x21, d0
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    bfi x4, x10, #1, #57
    stp x13, x15, [x16, #448]
    add x10, x23, x10, asr #57
    fmov x23, d1
    ldp x13, x15, [x16, #464]
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    umov x29, v1.d[1]
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    ubfx x4, x10, #13, #44
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #2
    stp x13, x15, [x16, #496]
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
                                                 // Instructions:    707
                                                 // Expected cycles: 176
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ------------------------------------------------------------------------------ cycle (expected) ------------------------------------------------------------------------------->
                                                 // 0                        25                       50                       75                       100                      125                      150                      175
                                                 // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|
        ldp q31, q30, [x1, #0]                   // *...............................................................................................................................................................................
        ldp q29, q28, [x1, #32]                  // *...............................................................................................................................................................................
        ldp q18, q17, [x2, #64]                  // *...............................................................................................................................................................................
        ldp q22, q21, [x2, #0]                   // *...............................................................................................................................................................................
        ext v13.16B, v31.16B, v31.16B, #8        // .*..............................................................................................................................................................................
        ldp w4, w29, [x3, #16]                   // .*..............................................................................................................................................................................
        ldp w10, w11, [x3, #24]                  // .*..............................................................................................................................................................................
        ldr q23, [x1, #128]                      // .*..............................................................................................................................................................................
        ext v12.16B, v30.16B, v30.16B, #8        // ..*.............................................................................................................................................................................
        ldr q14, [x2, #128]                      // ..*.............................................................................................................................................................................
        ldp w12, w13, [x3, #40]                  // ..*.............................................................................................................................................................................
        ldp w6, w7, [x3, #32]                    // ..*.............................................................................................................................................................................
        ldp q20, q19, [x2, #32]                  // ...*............................................................................................................................................................................
        smull2 v9.2D, v13.4S, v22.4S             // ...*............................................................................................................................................................................
        ldp q27, q26, [x1, #64]                  // ...*............................................................................................................................................................................
        smull v7.2D, v30.2S, v21.2S              // ...*............................................................................................................................................................................
        smull v10.2D, v31.2S, v22.2S             // ....*...........................................................................................................................................................................
        ldp q25, q24, [x1, #96]                  // ....*...........................................................................................................................................................................
        ldp q16, q15, [x2, #96]                  // ....*...........................................................................................................................................................................
        smull2 v6.2D, v30.4S, v20.4S             // ....*...........................................................................................................................................................................
        smlal v9.2D, v13.2S, v22.2S              // .....*..........................................................................................................................................................................
        smull x24, w4, w10                       // .....*..........................................................................................................................................................................
        ext v11.16B, v29.16B, v29.16B, #8        // .....*..........................................................................................................................................................................
        ext v4.16B, v30.16B, v29.16B, #8         // .....*..........................................................................................................................................................................
        ldp w1, w2, [x3, #0]                     // ......*.........................................................................................................................................................................
        smull v13.2D, v13.2S, v21.2S             // ......*.........................................................................................................................................................................
        smull x26, w29, w13                      // ......*.........................................................................................................................................................................
        ldp w8, w9, [x3, #8]                     // ......*.........................................................................................................................................................................
        smlal v7.2D, v12.2S, v20.2S              // .......*........................................................................................................................................................................
        smaddl x24, w29, w12, x24                // .......*........................................................................................................................................................................
        smlal2 v7.2D, v11.4S, v21.4S             // .......*........................................................................................................................................................................
        smull x27, w6, w13                       // .......*........................................................................................................................................................................
        smull v8.2D, v31.2S, v21.2S              // ........*.......................................................................................................................................................................
        smull x28, w7, w13                       // ........*.......................................................................................................................................................................
        sub v4.4S, v31.4S, v4.4S                 // ........*.......................................................................................................................................................................
        smlal2 v13.2D, v12.4S, v22.4S            // ........*.......................................................................................................................................................................
        smlal2 v13.2D, v30.4S, v21.4S            // .........*......................................................................................................................................................................
        smaddl x26, w6, w12, x26                 // .........*......................................................................................................................................................................
        ext v3.16B, v21.16B, v20.16B, #8         // .........*......................................................................................................................................................................
        smull x14, w1, w8                        // .........*......................................................................................................................................................................
        ext v2.16B, v21.16B, v21.16B, #8         // ..........*.....................................................................................................................................................................
        smlal v6.2D, v29.2S, v20.2S              // ..........*.....................................................................................................................................................................
        smull x15, w1, w9                        // ..........*.....................................................................................................................................................................
        sub v12.4S, v12.4S, v29.4S               // ..........*.....................................................................................................................................................................
        sub v2.4S, v2.4S, v20.4S                 // ...........*....................................................................................................................................................................
        smull x16, w1, w10                       // ...........*....................................................................................................................................................................
        smlal2 v8.2D, v31.4S, v22.4S             // ...........*....................................................................................................................................................................
        sub v3.4S, v22.4S, v3.4S                 // ...........*....................................................................................................................................................................
        smull x21, w2, w10                       // ............*...................................................................................................................................................................
        smaddl x16, w2, w9, x16                  // ............*...................................................................................................................................................................
        add v1.2D, v9.2D, v7.2D                  // ............*...................................................................................................................................................................
        smaddl x21, w4, w9, x21                  // ............*...................................................................................................................................................................
        sub w1, w1, w29                          // .............*..................................................................................................................................................................
        add v0.2D, v10.2D, v13.2D                // .............*..................................................................................................................................................................
        smlsl2 v13.2D, v4.4S, v2.4S              // .............*..................................................................................................................................................................
        smlsl2 v13.2D, v12.4S, v3.4S             // .............*..................................................................................................................................................................
        smlsl2 v7.2D, v12.4S, v2.4S              // ..............*.................................................................................................................................................................
        smaddl x26, w7, w11, x26                 // ..............*.................................................................................................................................................................
        smlal2 v6.2D, v29.4S, v21.4S             // ..............*.................................................................................................................................................................
        smaddl x15, w2, w8, x15                  // ..............*.................................................................................................................................................................
        sub w9, w9, w12                          // ...............*................................................................................................................................................................
        smaddl x27, w7, w12, x27                 // ...............*................................................................................................................................................................
        ext v12.16B, v12.16B, v4.16B, #8         // ...............*................................................................................................................................................................
        smull2 v2.2D, v12.4S, v2.4S              // ...............*................................................................................................................................................................
        smlsl v0.2D, v4.2S, v3.2S                // ................*...............................................................................................................................................................
        sub w10, w10, w13                        // ................*...............................................................................................................................................................
        smaddl x21, w29, w11, x21                // ................*...............................................................................................................................................................
        ldp w12, w13, [x3, #88]                  // ................*...............................................................................................................................................................
        smlal v8.2D, v30.2S, v22.2S              // .................*..............................................................................................................................................................
        smaddl x16, w4, w8, x16                  // .................*..............................................................................................................................................................
        sub w2, w2, w6                           // .................*..............................................................................................................................................................
        ext v3.16B, v3.16B, v3.16B, #8           // .................*..............................................................................................................................................................
        smull2 v5.2D, v11.4S, v20.4S             // ..................*.............................................................................................................................................................
        smaddl x24, w6, w11, x24                 // ..................*.............................................................................................................................................................
        ldp w6, w5, [x3, #80]                    // ..................*.............................................................................................................................................................
        stp q10, q9, [x0, #-320]                 // ..................*............................................................................................................................................................. // @slothy:writes=["raw0_0", "raw0_1"]
        smlsl v1.2D, v4.2S, v3.2S                // ...................*............................................................................................................................................................
        sub w8, w8, w11                          // ...................*............................................................................................................................................................
        sub w4, w4, w7                           // ...................*............................................................................................................................................................
        smlsl2 v1.2D, v4.4S, v3.4S               // ...................*............................................................................................................................................................
        add x20, x16, x26                        // ....................*...........................................................................................................................................................
        smsubl x20, w1, w10, x20                 // ....................*...........................................................................................................................................................
        smsubl x20, w4, w8, x20                  // ....................*...........................................................................................................................................................
        sub v2.2D, v6.2D, v2.2D                  // ....................*...........................................................................................................................................................
        smull2 v10.2D, v27.4S, v17.4S            // .....................*..........................................................................................................................................................
        add x17, x14, x21                        // .....................*..........................................................................................................................................................
        smull v9.2D, v28.2S, v18.2S              // .....................*..........................................................................................................................................................
        ext v3.16B, v3.16B, v3.16B, #8           // .....................*..........................................................................................................................................................
        smsubl x20, w2, w9, x20                  // ......................*.........................................................................................................................................................
        add x19, x15, x24                        // ......................*.........................................................................................................................................................
        smsubl x19, w1, w9, x19                  // ......................*.........................................................................................................................................................
        add v2.2D, v8.2D, v2.2D                  // ......................*.........................................................................................................................................................
        smlsl v2.2D, v12.2S, v3.2S               // .......................*........................................................................................................................................................
        smsubl x19, w2, w8, x19                  // .......................*........................................................................................................................................................
        smlsl2 v2.2D, v4.4S, v3.4S               // .......................*........................................................................................................................................................
        stp x14, x15, [x0, #240]                 // .......................*........................................................................................................................................................ // @slothy:writes=["raw5_0", "raw5_1"]
        ext v12.16B, v26.16B, v26.16B, #8        // ........................*.......................................................................................................................................................
        smsubl x21, w2, w10, x21                 // ........................*.......................................................................................................................................................
        smlal v5.2D, v11.2S, v20.2S              // ........................*.......................................................................................................................................................
        ext v4.16B, v18.16B, v17.16B, #8         // ........................*.......................................................................................................................................................
        smsubl x17, w1, w8, x17                  // .........................*......................................................................................................................................................
        ldp w1, w2, [x3, #48]                    // .........................*......................................................................................................................................................
        smull2 v11.2D, v29.4S, v20.4S            // .........................*......................................................................................................................................................
        ext v3.16B, v27.16B, v26.16B, #8         // .........................*......................................................................................................................................................
        smsubl x24, w4, w10, x24                 // ..........................*.....................................................................................................................................................
        ldp w10, w11, [x3, #72]                  // ..........................*.....................................................................................................................................................
        stp q8, q0, [x0, #-288]                  // ..........................*..................................................................................................................................................... // @slothy:writes=["raw0_2", "raw0_3"]
        smlal v10.2D, v26.2S, v17.2S             // ..........................*.....................................................................................................................................................
        smsubl x21, w4, w9, x21                  // ...........................*....................................................................................................................................................
        ldp w4, w29, [x3, #64]                   // ...........................*....................................................................................................................................................
        smlal2 v9.2D, v28.4S, v19.4S             // ...........................*....................................................................................................................................................
        sub v8.4S, v19.4S, v4.4S                 // ...........................*....................................................................................................................................................
        smull x22, w6, w13                       // ............................*...................................................................................................................................................
        ldp w8, w9, [x3, #56]                    // ............................*...................................................................................................................................................
        smull x23, w5, w13                       // ............................*...................................................................................................................................................
        ext v0.16B, v28.16B, v28.16B, #8         // ............................*...................................................................................................................................................
        sub v4.4S, v28.4S, v3.4S                 // .............................*..................................................................................................................................................
        smlal v9.2D, v27.2S, v19.2S              // .............................*..................................................................................................................................................
        smlal2 v11.2D, v0.4S, v19.4S             // .............................*..................................................................................................................................................
        smaddl x25, w5, w12, x22                 // .............................*..................................................................................................................................................
        ext v3.16B, v27.16B, v27.16B, #8         // ..............................*.................................................................................................................................................
        stp x19, x20, [x0, #272]                 // ..............................*................................................................................................................................................. // @slothy:writes=["raw5_4", "raw5_5"]
        smlal v11.2D, v0.2S, v19.2S              // ..............................*.................................................................................................................................................
        smull v0.2D, v0.2S, v18.2S               // ..............................*.................................................................................................................................................
        smull x15, w2, w10                       // ...............................*................................................................................................................................................
        add v6.2D, v6.2D, v9.2D                  // ...............................*................................................................................................................................................
        smull x7, w29, w13                       // ...............................*................................................................................................................................................
        stp q1, q2, [x0, #-256]                  // ...............................*................................................................................................................................................ // @slothy:writes=["raw0_4", "raw0_5"]
        smlal v5.2D, v28.2S, v19.2S              // ................................*...............................................................................................................................................
        smull x14, w4, w10                       // ................................*...............................................................................................................................................
        stp x16, x17, [x0, #256]                 // ................................*............................................................................................................................................... // @slothy:writes=["raw5_2", "raw5_3"]
        add v7.2D, v7.2D, v11.2D                 // ................................*...............................................................................................................................................
        smull v1.2D, v27.2S, v18.2S              // .................................*..............................................................................................................................................
        smaddl x28, w1, w9, x28                  // .................................*..............................................................................................................................................
        smlal2 v10.2D, v26.4S, v18.4S            // .................................*..............................................................................................................................................
        smaddl x28, w2, w8, x28                  // .................................*..............................................................................................................................................
        smlal2 v0.2D, v3.4S, v19.4S              // ..................................*.............................................................................................................................................
        smull x22, w1, w10                       // ..................................*.............................................................................................................................................
        sub w10, w10, w13                        // ..................................*.............................................................................................................................................
        add v13.2D, v13.2D, v5.2D                // ..................................*.............................................................................................................................................
        smaddl x15, w4, w9, x15                  // ...................................*............................................................................................................................................
        add x24, x24, x28                        // ...................................*............................................................................................................................................
        smlal2 v0.2D, v27.4S, v18.4S             // ...................................*............................................................................................................................................
        smaddl x19, w2, w9, x22                  // ...................................*............................................................................................................................................
        smlal v1.2D, v3.2S, v17.2S               // ....................................*...........................................................................................................................................
        sub w2, w2, w6                           // ....................................*...........................................................................................................................................
        sub v2.4S, v3.4S, v26.4S                 // ....................................*...........................................................................................................................................
        smaddl x20, w4, w8, x19                  // ....................................*...........................................................................................................................................
        sub w9, w9, w12                          // .....................................*..........................................................................................................................................
        smlal2 v1.2D, v12.4S, v18.4S             // .....................................*..........................................................................................................................................
        add v3.2D, v9.2D, v10.2D                 // .....................................*..........................................................................................................................................
        smaddl x17, w6, w12, x7                  // .....................................*..........................................................................................................................................
        sub w4, w4, w5                           // ......................................*.........................................................................................................................................
        add v5.2D, v5.2D, v0.2D                  // ......................................*.........................................................................................................................................
        smlsl2 v0.2D, v2.4S, v8.4S               // ......................................*.........................................................................................................................................
        smaddl x17, w5, w11, x17                 // ......................................*.........................................................................................................................................
        ext v9.16B, v2.16B, v4.16B, #8           // .......................................*........................................................................................................................................
        add x26, x26, x20                        // .......................................*........................................................................................................................................
        smlsl2 v3.2D, v4.4S, v8.4S               // .......................................*........................................................................................................................................
        smlsl v5.2D, v4.2S, v8.2S                // .......................................*........................................................................................................................................
        smaddl x27, w1, w8, x27                  // ........................................*.......................................................................................................................................
        add v11.2D, v11.2D, v1.2D                // ........................................*.......................................................................................................................................
        sub w8, w8, w11                          // ........................................*.......................................................................................................................................
        add x16, x20, x17                        // ........................................*.......................................................................................................................................
        smlsl v3.2D, v9.2S, v8.2S                // .........................................*......................................................................................................................................
        ext v2.16B, v8.16B, v8.16B, #8           // .........................................*......................................................................................................................................
        smaddl x15, w29, w11, x15                // .........................................*......................................................................................................................................
        smsubl x13, w2, w9, x16                  // .........................................*......................................................................................................................................
        smull2 v8.2D, v12.4S, v17.4S             // ..........................................*.....................................................................................................................................
        add x21, x21, x27                        // ..........................................*.....................................................................................................................................
        stp x21, x24, [x0, #288]                 // ..........................................*..................................................................................................................................... // @slothy:writes=["raw5_6", "raw5_7"]
        stp q6, q5, [x0, #-192]                  // ..........................................*..................................................................................................................................... // @slothy:writes=["raw0_8", "raw0_9"]
        smsubl x22, w4, w8, x13                  // ...........................................*....................................................................................................................................
        smlsl v11.2D, v4.2S, v2.2S               // ...........................................*....................................................................................................................................
        stp q13, q7, [x0, #-224]                 // ...........................................*.................................................................................................................................... // @slothy:writes=["raw0_6", "raw0_7"]
        sub w1, w1, w29                          // ...........................................*....................................................................................................................................
        add x27, x27, x15                        // ............................................*...................................................................................................................................
        sub v31.4S, v31.4S, v28.4S               // ............................................*...................................................................................................................................
        smsubl x15, w4, w9, x15                  // ............................................*...................................................................................................................................
        smlsl2 v11.2D, v4.4S, v2.4S              // ............................................*...................................................................................................................................
        ext v6.16B, v18.16B, v18.16B, #8         // .............................................*..................................................................................................................................
        ldp w19, w13, [x3, #136]                 // .............................................*..................................................................................................................................
        smull v5.2D, v25.2S, v15.2S              // .............................................*..................................................................................................................................
        ldp w7, w5, [x3, #128]                   // .............................................*..................................................................................................................................
        smaddl x16, w29, w12, x14                // ..............................................*.................................................................................................................................
        ext v13.16B, v23.16B, v23.16B, #8        // ..............................................*.................................................................................................................................
        smlal v8.2D, v12.2S, v17.2S              // ..............................................*.................................................................................................................................
        sub v12.4S, v6.4S, v17.4S                // ..............................................*.................................................................................................................................
        smsubl x27, w1, w8, x27                  // ...............................................*................................................................................................................................
        stp x26, x27, [x0, #304]                 // ...............................................*................................................................................................................................ // @slothy:writes=["raw5_8", "raw5_9"]
        smlal v8.2D, v25.2S, v16.2S              // ...............................................*................................................................................................................................
        smaddl x16, w6, w11, x16                 // ...............................................*................................................................................................................................
        smull2 v7.2D, v26.4S, v17.4S             // ................................................*...............................................................................................................................
        sub v30.4S, v30.4S, v27.4S               // ................................................*...............................................................................................................................
        smsubl x14, w1, w10, x22                 // ................................................*...............................................................................................................................
        ldp w20, w29, [x3, #112]                 // ................................................*...............................................................................................................................
        smlsl2 v3.2D, v9.4S, v12.4S              // .................................................*..............................................................................................................................
        ldp w21, w11, [x3, #120]                 // .................................................*..............................................................................................................................
        smlsl2 v0.2D, v4.4S, v12.4S              // .................................................*..............................................................................................................................
        stp q11, q3, [x0, #-160]                 // .................................................*.............................................................................................................................. // @slothy:writes=["raw0_10", "raw0_11"]
        smsubl x15, w2, w10, x15                 // ..................................................*.............................................................................................................................
        ext v12.16B, v12.16B, v12.16B, #8        // ..................................................*.............................................................................................................................
        add x28, x28, x16                        // ..................................................*.............................................................................................................................
        smlal2 v5.2D, v25.4S, v16.4S             // ..................................................*.............................................................................................................................
        ldp w24, w12, [x3, #96]                  // ...................................................*............................................................................................................................
        smsubl x28, w1, w9, x28                  // ...................................................*............................................................................................................................
        ldp w26, w9, [x3, #104]                  // ...................................................*............................................................................................................................
        smlal v5.2D, v24.2S, v16.2S              // ...................................................*............................................................................................................................
        smsubl x16, w4, w10, x16                 // ....................................................*...........................................................................................................................
        ext v2.16B, v25.16B, v25.16B, #8         // ....................................................*...........................................................................................................................
        smull2 v6.2D, v24.4S, v14.4S             // ....................................................*...........................................................................................................................
        smull x27, w29, w13                      // ....................................................*...........................................................................................................................
        smlsl v1.2D, v9.2S, v12.2S               // .....................................................*..........................................................................................................................
        smsubl x28, w2, w8, x28                  // .....................................................*..........................................................................................................................
        stp x28, x14, [x0, #320]                 // .....................................................*.......................................................................................................................... // @slothy:writes=["raw5_10", "raw5_11"]
        ext v4.16B, v24.16B, v23.16B, #8         // .....................................................*..........................................................................................................................
        smlal2 v7.2D, v2.4S, v16.4S              // ......................................................*.........................................................................................................................
        ext v11.16B, v24.16B, v24.16B, #8        // ......................................................*.........................................................................................................................
        smaddl x27, w7, w19, x27                 // ......................................................*.........................................................................................................................
        smlal v7.2D, v2.2S, v16.2S               // ......................................................*.........................................................................................................................
        ext v3.16B, v15.16B, v14.16B, #8         // .......................................................*........................................................................................................................
        smull x28, w7, w13                       // .......................................................*........................................................................................................................
        smull v9.2D, v2.2S, v15.2S               // .......................................................*........................................................................................................................
        add v2.2D, v0.2D, v8.2D                  // .......................................................*........................................................................................................................
        smull x6, w20, w21                       // ........................................................*.......................................................................................................................
        sub v29.4S, v29.4S, v26.4S               // ........................................................*.......................................................................................................................
        smull x22, w24, w21                      // ........................................................*.......................................................................................................................
        smlal v6.2D, v23.2S, v14.2S              // ........................................................*.......................................................................................................................
        sub v22.4S, v22.4S, v19.4S               // .........................................................*......................................................................................................................
        smlal2 v6.2D, v23.4S, v15.4S             // .........................................................*......................................................................................................................
        smaddl x1, w24, w9, x23                  // .........................................................*......................................................................................................................
        add v10.2D, v10.2D, v5.2D                // .........................................................*......................................................................................................................
        smlal2 v9.2D, v11.4S, v16.4S             // ..........................................................*.....................................................................................................................
        smaddl x4, w24, w26, x25                 // ..........................................................*.....................................................................................................................
        sub v12.4S, v16.4S, v3.4S                // ..........................................................*.....................................................................................................................
        smull v0.2D, v24.2S, v15.2S              // ..........................................................*.....................................................................................................................
        sub w10, w24, w29                        // ...........................................................*....................................................................................................................
        smull x24, w12, w21                      // ...........................................................*....................................................................................................................
        sub v3.4S, v25.4S, v4.4S                 // ...........................................................*....................................................................................................................
        smlal2 v9.2D, v24.4S, v15.4S             // ...........................................................*....................................................................................................................
        smaddl x2, w12, w9, x22                  // ............................................................*...................................................................................................................
        add x15, x15, x4                         // ............................................................*...................................................................................................................
        sub v16.4S, v19.4S, v16.4S               // ............................................................*...................................................................................................................
        smull2 v4.2D, v13.4S, v14.4S             // ............................................................*...................................................................................................................
        smaddl x24, w20, w9, x24                 // .............................................................*..................................................................................................................
        add v19.2D, v5.2D, v6.2D                 // .............................................................*..................................................................................................................
        sub w8, w21, w13                         // .............................................................*..................................................................................................................
        smlal v0.2D, v11.2S, v14.2S              // .............................................................*..................................................................................................................
        sub v11.4S, v11.4S, v23.4S               // ..............................................................*.................................................................................................................
        smaddl x24, w29, w11, x24                // ..............................................................*.................................................................................................................
        smlal2 v0.2D, v13.4S, v15.4S             // ..............................................................*.................................................................................................................
        smaddl x21, w20, w26, x2                 // ..............................................................*.................................................................................................................
        add v5.2D, v8.2D, v9.2D                  // ...............................................................*................................................................................................................
        add x14, x4, x24                         // ...............................................................*................................................................................................................
        smaddl x23, w12, w26, x1                 // ...............................................................*................................................................................................................
        smlal v4.2D, v13.2S, v14.2S              // ...............................................................*................................................................................................................
        sub w25, w26, w11                        // ................................................................*...............................................................................................................
        add x17, x17, x21                        // ................................................................*...............................................................................................................
        sub v20.4S, v20.4S, v17.4S               // ................................................................*...............................................................................................................
        add x16, x16, x23                        // ................................................................*...............................................................................................................
        smaddl x27, w5, w11, x27                 // .................................................................*..............................................................................................................
        smsubl x22, w10, w25, x14                // .................................................................*..............................................................................................................
        sub v21.4S, v21.4S, v18.4S               // .................................................................*..............................................................................................................
        sub w2, w12, w7                          // .................................................................*..............................................................................................................
        smull2 v8.2D, v23.4S, v14.4S             // ..................................................................*.............................................................................................................
        sub w9, w9, w19                          // ..................................................................*.............................................................................................................
        sub w4, w20, w5                          // ..................................................................*.............................................................................................................
        smaddl x28, w5, w19, x28                 // ..................................................................*.............................................................................................................
        add x21, x21, x27                        // ...................................................................*............................................................................................................
        smaddl x26, w29, w19, x6                 // ...................................................................*............................................................................................................
        add x1, x17, x27                         // ...................................................................*............................................................................................................
        ldp w14, w12, [x3, #80]                  // ...................................................................*............................................................................................................
        add v13.2D, v9.2D, v4.2D                 // ....................................................................*...........................................................................................................
        add x24, x24, x28                        // ....................................................................*...........................................................................................................
        add x20, x22, x28                        // ....................................................................*...........................................................................................................
        add v9.2D, v1.2D, v7.2D                  // ....................................................................*...........................................................................................................
        stp x27, x28, [x0, #496]                 // .....................................................................*.......................................................................................................... // @slothy:writes=["raw5_32", "raw5_33"]
        smlsl v5.2D, v3.2S, v12.2S               // .....................................................................*..........................................................................................................
        smsubl x21, w2, w9, x21                  // .....................................................................*..........................................................................................................
        smlsl2 v13.2D, v11.4S, v12.4S            // .....................................................................*..........................................................................................................
        ext v11.16B, v11.16B, v3.16B, #8         // ......................................................................*.........................................................................................................
        stp x15, x16, [x0, #336]                 // ......................................................................*......................................................................................................... // @slothy:writes=["raw5_12", "raw5_13"]
        smull x29, w5, w13                       // ......................................................................*.........................................................................................................
        add v1.2D, v7.2D, v0.2D                  // ......................................................................*.........................................................................................................
        smlsl2 v19.2D, v3.4S, v12.4S             // .......................................................................*........................................................................................................
        sub w6, w12, w5                          // .......................................................................*........................................................................................................
        smaddl x26, w7, w11, x26                 // .......................................................................*........................................................................................................
        smlsl v19.2D, v11.2S, v12.2S             // .......................................................................*........................................................................................................
        sub w27, w14, w7                         // ........................................................................*.......................................................................................................
        ext v7.16B, v12.16B, v12.16B, #8         // ........................................................................*.......................................................................................................
        str x29, [x0, #512]                      // ........................................................................*....................................................................................................... // @slothy:writes=["raw5_34"]
        sub v25.4S, v28.4S, v25.4S               // ........................................................................*.......................................................................................................
        smsubl x21, w4, w25, x21                 // .........................................................................*......................................................................................................
        smsubl x24, w4, w9, x24                  // .........................................................................*......................................................................................................
        sub v24.4S, v27.4S, v24.4S               // .........................................................................*......................................................................................................
        add x28, x23, x26                        // .........................................................................*......................................................................................................
        ldp w12, w5, [x3, #88]                   // ..........................................................................*.....................................................................................................
        add x26, x26, x29                        // ..........................................................................*.....................................................................................................
        smlsl v1.2D, v3.2S, v7.2S                // ..........................................................................*.....................................................................................................
        smsubl x26, w4, w8, x26                  // ..........................................................................*.....................................................................................................
        ldp w4, w11, [x3, #112]                  // ...........................................................................*....................................................................................................
        smlsl2 v1.2D, v3.4S, v7.4S               // ...........................................................................*....................................................................................................
        ext v12.16B, v15.16B, v15.16B, #8        // ...........................................................................*....................................................................................................
        smsubl x14, w10, w9, x28                 // ...........................................................................*....................................................................................................
        ldp x7, x23, [x0, #320]                  // ............................................................................*................................................................................................... // @slothy:reads=["raw5_10", "raw5_11"]
        stp q6, q4, [x0, #192]                   // ............................................................................*................................................................................................... // @slothy:writes=["raw0_32", "raw0_33"]
        ldp q27, q28, [x0, #-192]                // ............................................................................*................................................................................................... // @slothy:reads=["raw0_8", "raw0_9"]
        add v7.2D, v10.2D, v6.2D                 // ............................................................................*...................................................................................................
        sub v6.4S, v12.4S, v14.4S                // .............................................................................*..................................................................................................
        smsubl x21, w10, w8, x21                 // .............................................................................*..................................................................................................
        add x16, x16, x26                        // .............................................................................*..................................................................................................
        ldp w9, w28, [x3, #64]                   // .............................................................................*..................................................................................................
        smsubl x24, w2, w8, x24                  // ..............................................................................*.................................................................................................
        sub w13, w5, w13                         // ..............................................................................*.................................................................................................
        smlsl2 v13.2D, v3.4S, v6.4S              // ..............................................................................*.................................................................................................
        ldp q12, q3, [x0, #-160]                 // ..............................................................................*................................................................................................. // @slothy:reads=["raw0_10", "raw0_11"]
        sub w12, w12, w19                        // ...............................................................................*................................................................................................
        smsubl x10, w2, w25, x14                 // ...............................................................................*................................................................................................
        sub v14.4S, v17.4S, v14.4S               // ...............................................................................*................................................................................................
        sub v15.4S, v18.4S, v15.4S               // ...............................................................................*................................................................................................
        str x21, [x0, #472]                      // ................................................................................*............................................................................................... // @slothy:writes=["raw5_29"]
        stp x24, x26, [x0, #480]                 // ................................................................................*............................................................................................... // @slothy:writes=["raw5_30", "raw5_31"]
        ldp x8, x26, [x0, #288]                  // ................................................................................*............................................................................................... // @slothy:reads=["raw5_6", "raw5_7"]
        stp x10, x21, [x0, #368]                 // ................................................................................*............................................................................................... // @slothy:writes=["raw5_16", "raw5_17"]
        add v27.2D, v27.2D, v7.2D                // .................................................................................*..............................................................................................
        smlsl2 v19.2D, v11.4S, v6.4S             // .................................................................................*..............................................................................................
        add x21, x21, x23                        // .................................................................................*..............................................................................................
        add x15, x15, x24                        // .................................................................................*..............................................................................................
        ldp w5, w2, [x3, #96]                    // ..................................................................................*.............................................................................................
        ldp w19, w25, [x3, #48]                  // ..................................................................................*.............................................................................................
        add x14, x10, x29                        // ..................................................................................*.............................................................................................
        add v17.2D, v0.2D, v8.2D                 // ..................................................................................*.............................................................................................
        smlsl v27.2D, v25.2S, v15.2S             // ...................................................................................*............................................................................................
        sub w4, w9, w4                           // ...................................................................................*............................................................................................
        sub w29, w28, w11                        // ...................................................................................*............................................................................................
        smlsl2 v7.2D, v24.4S, v14.4S             // ...................................................................................*............................................................................................
        sub v23.4S, v26.4S, v23.4S               // ....................................................................................*...........................................................................................
        str q8, [x0, #224]                       // ....................................................................................*........................................................................................... // @slothy:writes=["raw0_34"]
        ldp w10, w11, [x3, #120]                 // ....................................................................................*...........................................................................................
        smlsl2 v27.2D, v25.4S, v16.4S            // ....................................................................................*...........................................................................................
        add v18.2D, v1.2D, v8.2D                 // .....................................................................................*..........................................................................................
        add x26, x26, x16                        // .....................................................................................*..........................................................................................
        smsubl x16, w4, w13, x16                 // .....................................................................................*..........................................................................................
        smlsl v27.2D, v24.2S, v16.2S             // .....................................................................................*..........................................................................................
        ext v0.16B, v6.16B, v6.16B, #8           // ......................................................................................*.........................................................................................
        add x24, x8, x15                         // ......................................................................................*.........................................................................................
        ldp w8, w9, [x3, #104]                   // ......................................................................................*.........................................................................................
        smsubl x16, w29, w12, x16                // ......................................................................................*.........................................................................................
        ldp w23, w28, [x3, #72]                  // .......................................................................................*........................................................................................
        sub w19, w19, w5                         // .......................................................................................*........................................................................................
        smlsl v7.2D, v23.2S, v14.2S              // .......................................................................................*........................................................................................
        add x5, x7, x14                          // .......................................................................................*........................................................................................
        smsubl x7, w6, w13, x14                  // ........................................................................................*.......................................................................................
        smsubl x21, w19, w13, x21                // ........................................................................................*.......................................................................................
        add v26.2D, v19.2D, v3.2D                // ........................................................................................*.......................................................................................
        sub w2, w25, w2                          // ........................................................................................*.......................................................................................
        smlsl v17.2D, v11.2S, v0.2S              // .........................................................................................*......................................................................................
        smsubl x15, w2, w13, x15                 // .........................................................................................*......................................................................................
        ldp w14, w25, [x3, #56]                  // .........................................................................................*......................................................................................
        sub w11, w28, w11                        // .........................................................................................*......................................................................................
        ext v8.16B, v25.16B, v25.16B, #8         // ..........................................................................................*.....................................................................................
        ldp q6, q3, [x0, #-224]                  // ..........................................................................................*..................................................................................... // @slothy:reads=["raw0_6", "raw0_7"]
        smsubl x15, w4, w12, x15                 // ..........................................................................................*.....................................................................................
        smlsl2 v7.2D, v23.4S, v15.4S             // ..........................................................................................*.....................................................................................
        sub w10, w23, w10                        // ...........................................................................................*....................................................................................
        add v11.2D, v12.2D, v18.2D               // ...........................................................................................*....................................................................................
        smsubl x21, w2, w12, x21                 // ...........................................................................................*....................................................................................
        smlsl2 v18.2D, v23.4S, v14.4S            // ...........................................................................................*....................................................................................
        ext v0.16B, v24.16B, v24.16B, #8         // ............................................................................................*...................................................................................
        smlsl2 v26.2D, v8.4S, v14.4S             // ............................................................................................*...................................................................................
        smsubl x21, w4, w11, x21                 // ............................................................................................*...................................................................................
        stp q13, q17, [x0, #160]                 // ............................................................................................*................................................................................... // @slothy:writes=["raw0_30", "raw0_31"]
        smsubl x28, w19, w12, x5                 // .............................................................................................*..................................................................................
        smlsl v26.2D, v8.2S, v14.2S              // .............................................................................................*..................................................................................
        add v12.2D, v9.2D, v17.2D                // .............................................................................................*..................................................................................
        str q19, [x0, #144]                      // .............................................................................................*.................................................................................. // @slothy:writes=["raw0_29"]
        smlsl2 v26.2D, v0.4S, v15.4S             // ..............................................................................................*.................................................................................
        ext v17.16B, v23.16B, v23.16B, #8        // ..............................................................................................*.................................................................................
        smsubl x21, w29, w10, x21                // ..............................................................................................*.................................................................................
        smlsl v26.2D, v0.2S, v15.2S              // ..............................................................................................*.................................................................................
        add v13.2D, v2.2D, v13.2D                // ...............................................................................................*................................................................................
        ldp x23, x5, [x0, #304]                  // ...............................................................................................*................................................................................ // @slothy:reads=["raw5_8", "raw5_9"]
        smsubl x28, w2, w11, x28                 // ...............................................................................................*................................................................................
        sub w8, w14, w8                          // ...............................................................................................*................................................................................
        smlsl v11.2D, v25.2S, v14.2S             // ................................................................................................*...............................................................................
        smsubl x16, w27, w11, x16                // ................................................................................................*...............................................................................
        sub w9, w25, w9                          // ................................................................................................*...............................................................................
        add v3.2D, v3.2D, v12.2D                 // ................................................................................................*...............................................................................
        smlsl2 v11.2D, v25.4S, v15.4S            // .................................................................................................*..............................................................................
        smsubl x24, w19, w8, x24                 // .................................................................................................*..............................................................................
        add v6.2D, v6.2D, v13.2D                 // .................................................................................................*..............................................................................
        smlsl2 v13.2D, v25.4S, v14.4S            // .................................................................................................*..............................................................................
        add v4.2D, v5.2D, v4.2D                  // ..................................................................................................*.............................................................................
        smsubl x26, w19, w9, x26                 // ..................................................................................................*.............................................................................
        smlsl2 v26.2D, v17.4S, v16.4S            // ..................................................................................................*.............................................................................
        smlsl2 v3.2D, v8.4S, v16.4S              // ..................................................................................................*.............................................................................
        smsubl x16, w6, w10, x16                 // ...................................................................................................*............................................................................
        smsubl x26, w2, w8, x26                  // ...................................................................................................*............................................................................
        add v28.2D, v28.2D, v4.2D                // ...................................................................................................*............................................................................
        add x14, x5, x20                         // ...................................................................................................*............................................................................
        smlsl v13.2D, v24.2S, v14.2S             // ....................................................................................................*...........................................................................
        smsubl x25, w27, w13, x20                // ....................................................................................................*...........................................................................
        add x20, x23, x1                         // ....................................................................................................*...........................................................................
        smlsl v11.2D, v24.2S, v15.2S             // ....................................................................................................*...........................................................................
        smsubl x25, w6, w12, x25                 // .....................................................................................................*..........................................................................
        smsubl x13, w29, w13, x1                 // .....................................................................................................*..........................................................................
        smlsl2 v4.2D, v17.4S, v14.4S             // .....................................................................................................*..........................................................................
        stp x25, x7, [x0, #456]                  // .....................................................................................................*.......................................................................... // @slothy:writes=["raw5_27", "raw5_28"]
        ldp w1, w25, [x3, #40]                   // ......................................................................................................*.........................................................................
        smsubl x7, w27, w12, x13                 // ......................................................................................................*.........................................................................
        ldp w12, w13, [x3, #136]                 // ......................................................................................................*.........................................................................
        smlsl v4.2D, v17.2S, v14.2S              // ......................................................................................................*.........................................................................
        smsubl x14, w19, w11, x14                // .......................................................................................................*........................................................................
        smlsl2 v11.2D, v24.4S, v16.4S            // .......................................................................................................*........................................................................
        smsubl x14, w2, w10, x14                 // .......................................................................................................*........................................................................
        smlsl2 v12.2D, v0.4S, v14.4S             // .......................................................................................................*........................................................................
        smsubl x19, w19, w10, x20                // ........................................................................................................*.......................................................................
        smlsl v12.2D, v0.2S, v14.2S              // ........................................................................................................*.......................................................................
        smsubl x20, w2, w9, x19                  // ........................................................................................................*.......................................................................
        ldp w2, w19, [x3, #0]                    // ........................................................................................................*.......................................................................
        sub w12, w1, w12                         // .........................................................................................................*......................................................................
        smlsl v3.2D, v8.2S, v16.2S               // .........................................................................................................*......................................................................
        stp q4, q18, [x0, #112]                  // .........................................................................................................*...................................................................... // @slothy:writes=["raw0_27", "raw0_28"]
        sub w13, w25, w13                        // .........................................................................................................*......................................................................
        ldp w1, w25, [x3, #96]                   // ..........................................................................................................*.....................................................................
        add v14.4S, v20.4S, v14.4S               // ..........................................................................................................*.....................................................................
        smsubl x28, w4, w10, x28                 // ..........................................................................................................*.....................................................................
        smlsl2 v13.2D, v24.4S, v15.4S            // ..........................................................................................................*.....................................................................
        add v24.4S, v30.4S, v24.4S               // ...........................................................................................................*....................................................................
        smlsl v13.2D, v23.2S, v15.2S             // ...........................................................................................................*....................................................................
        smsubl x7, w6, w11, x7                   // ...........................................................................................................*....................................................................
        smsubl x15, w29, w11, x15                // ...........................................................................................................*....................................................................
        smlsl v6.2D, v25.2S, v16.2S              // ............................................................................................................*...................................................................
        smsubl x15, w27, w10, x15                // ............................................................................................................*...................................................................
        ldp w10, w11, [x3, #24]                  // ............................................................................................................*...................................................................
        stp x16, x7, [x0, #440]                  // ............................................................................................................*................................................................... // @slothy:writes=["raw5_25", "raw5_26"]
        ldp w16, w7, [x3, #120]                  // .............................................................................................................*..................................................................
        smlsl v26.2D, v17.2S, v16.2S             // .............................................................................................................*..................................................................
        sub w1, w2, w1                           // .............................................................................................................*..................................................................
        smsubl x2, w4, w8, x20                   // .............................................................................................................*..................................................................
        add v25.4S, v31.4S, v25.4S               // ..............................................................................................................*.................................................................
        sub w20, w19, w25                        // ..............................................................................................................*.................................................................
        smlsl2 v13.2D, v23.4S, v16.4S            // ..............................................................................................................*.................................................................
        smsubl x19, w29, w9, x28                 // ..............................................................................................................*.................................................................
        ext v4.16B, v24.16B, v24.16B, #8         // ...............................................................................................................*................................................................
        smlsl2 v28.2D, v8.4S, v15.4S             // ...............................................................................................................*................................................................
        ext v18.16B, v25.16B, v25.16B, #8        // ...............................................................................................................*................................................................
        smlsl2 v12.2D, v17.4S, v15.4S            // ...............................................................................................................*................................................................
        ldp w25, w28, [x3, #112]                 // ................................................................................................................*...............................................................
        smsubl x4, w4, w9, x14                   // ................................................................................................................*...............................................................
        smlsl v12.2D, v17.2S, v15.2S             // ................................................................................................................*...............................................................
        smsubl x21, w27, w9, x21                 // ................................................................................................................*...............................................................
        smlsl v28.2D, v8.2S, v15.2S              // .................................................................................................................*..............................................................
        sub w11, w11, w7                         // .................................................................................................................*..............................................................
        add v15.4S, v21.4S, v15.4S               // .................................................................................................................*..............................................................
        ldp w14, w7, [x3, #104]                  // .................................................................................................................*..............................................................
        sub w10, w10, w16                        // ..................................................................................................................*.............................................................
        stp q26, q13, [x0, #48]                  // ..................................................................................................................*............................................................. // @slothy:writes=["raw0_23", "raw0_24"]
        smlsl v1.2D, v25.2S, v14.2S              // ..................................................................................................................*.............................................................
        smsubl x15, w6, w9, x15                  // ..................................................................................................................*.............................................................
        ldp w16, w9, [x3, #16]                   // ...................................................................................................................*............................................................
        smlsl v11.2D, v23.2S, v16.2S             // ...................................................................................................................*............................................................
        smsubl x29, w29, w8, x4                  // ...................................................................................................................*............................................................
        stp q12, q7, [x0, #80]                   // ...................................................................................................................*............................................................ // @slothy:writes=["raw0_25", "raw0_26"]
        smlsl2 v19.2D, v18.4S, v14.4S            // ....................................................................................................................*...........................................................
        smsubl x21, w6, w8, x21                  // ....................................................................................................................*...........................................................
        ldp w6, w4, [x3, #32]                    // ....................................................................................................................*...........................................................
        add v23.4S, v29.4S, v23.4S               // ....................................................................................................................*...........................................................
        smsubl x22, w1, w11, x22                 // .....................................................................................................................*..........................................................
        smlsl v10.2D, v25.2S, v15.2S             // .....................................................................................................................*..........................................................
        smsubl x27, w27, w8, x19                 // .....................................................................................................................*..........................................................
        ldp x8, x19, [x0, #336]                  // .....................................................................................................................*.......................................................... // @slothy:reads=["raw5_12", "raw5_13"]
        sub w9, w9, w28                          // ......................................................................................................................*.........................................................
        sub w28, w16, w25                        // ......................................................................................................................*.........................................................
        ldp w16, w25, [x3, #8]                   // ......................................................................................................................*.........................................................
        ext v13.16B, v23.16B, v23.16B, #8        // ......................................................................................................................*.........................................................
        stp x21, x15, [x0, #424]                 // .......................................................................................................................*........................................................ // @slothy:writes=["raw5_23", "raw5_24"]
        ldp w21, w15, [x3, #128]                 // .......................................................................................................................*........................................................
        sub w25, w25, w7                         // .......................................................................................................................*........................................................
        sub w7, w16, w14                         // .......................................................................................................................*........................................................
        ldp x16, x14, [x0, #368]                 // ........................................................................................................................*....................................................... // @slothy:reads=["raw5_16", "raw5_17"]
        smlsl2 v5.2D, v18.4S, v15.4S             // ........................................................................................................................*.......................................................
        smlsl v5.2D, v18.2S, v15.2S              // ........................................................................................................................*.......................................................
        smsubl x24, w20, w13, x24                // ........................................................................................................................*.......................................................
        smlsl2 v11.2D, v23.4S, v14.4S            // .........................................................................................................................*......................................................
        str q11, [x0, #32]                       // .........................................................................................................................*...................................................... // @slothy:writes=["raw0_22"]
        sub w4, w4, w15                          // .........................................................................................................................*......................................................
        smlsl v19.2D, v18.2S, v14.2S             // .........................................................................................................................*......................................................
        smsubl x15, w9, w13, x2                  // ..........................................................................................................................*.....................................................
        sub w6, w6, w21                          // ..........................................................................................................................*.....................................................
        smlsl2 v6.2D, v25.4S, v14.4S             // ..........................................................................................................................*.....................................................
        smsubl x24, w28, w12, x24                // ..........................................................................................................................*.....................................................
        add v17.4S, v22.4S, v16.4S               // ...........................................................................................................................*....................................................
        smlsl2 v1.2D, v25.4S, v15.4S             // ...........................................................................................................................*....................................................
        smlsl2 v19.2D, v4.4S, v15.4S             // ...........................................................................................................................*....................................................
        smsubl x26, w28, w13, x26                // ...........................................................................................................................*....................................................
        ldp w2, w21, [x3, #72]                   // ............................................................................................................................*...................................................
        smlsl2 v28.2D, v0.4S, v16.4S             // ............................................................................................................................*...................................................
        ldp q8, q26, [x0, #-256]                 // ............................................................................................................................*................................................... // @slothy:reads=["raw0_4", "raw0_5"]
        smsubl x26, w9, w12, x26                 // ............................................................................................................................*...................................................
        smsubl x17, w1, w10, x17                 // .............................................................................................................................*..................................................
        smlsl v19.2D, v4.2S, v15.2S              // .............................................................................................................................*..................................................
        smlsl v6.2D, v24.2S, v14.2S              // .............................................................................................................................*..................................................
        smsubl x24, w9, w11, x24                 // .............................................................................................................................*..................................................
        smlsl2 v27.2D, v24.4S, v14.4S            // ..............................................................................................................................*.................................................
        smsubl x27, w4, w13, x27                 // ..............................................................................................................................*.................................................
        str x27, [x0, #416]                      // ..............................................................................................................................*................................................. // @slothy:writes=["raw5_22"]
        smlsl v28.2D, v0.2S, v16.2S              // ..............................................................................................................................*.................................................
        smsubl x24, w6, w10, x24                 // ...............................................................................................................................*................................................
        smlsl v1.2D, v24.2S, v15.2S              // ...............................................................................................................................*................................................
        smsubl x26, w6, w11, x26                 // ...............................................................................................................................*................................................
        smlsl2 v3.2D, v4.4S, v14.4S              // ...............................................................................................................................*................................................
        smsubl x24, w4, w25, x24                 // ................................................................................................................................*...............................................
        smlsl v27.2D, v23.2S, v14.2S             // ................................................................................................................................*...............................................
        smsubl x27, w6, w12, x15                 // ................................................................................................................................*...............................................
        smlsl2 v27.2D, v23.4S, v15.4S            // ................................................................................................................................*...............................................
        smlsl2 v6.2D, v24.4S, v15.4S             // .................................................................................................................................*..............................................
        smsubl x27, w4, w11, x27                 // .................................................................................................................................*..............................................
        smlsl2 v9.2D, v18.4S, v17.4S             // .................................................................................................................................*..............................................
        smsubl x15, w1, w12, x16                 // .................................................................................................................................*..............................................
        smsubl x16, w1, w13, x14                 // ..................................................................................................................................*.............................................
        smlsl2 v28.2D, v13.4S, v14.4S            // ..................................................................................................................................*.............................................
        ldp q16, q12, [x0, #-160]                // ..................................................................................................................................*............................................. // @slothy:reads=["raw0_10", "raw0_11"]
        smsubl x14, w6, w13, x29                 // ..................................................................................................................................*.............................................
        ldp x13, x29, [x0, #272]                 // ...................................................................................................................................*............................................ // @slothy:reads=["raw5_4", "raw5_5"]
        smlsl v28.2D, v13.2S, v14.2S             // ...................................................................................................................................*............................................
        stp q27, q28, [x0, #0]                   // ...................................................................................................................................*............................................ // @slothy:writes=["raw0_20", "raw0_21"]
        smsubl x15, w20, w11, x15                // ...................................................................................................................................*............................................
        ldp q7, q11, [x0, #-224]                 // ....................................................................................................................................*........................................... // @slothy:reads=["raw0_6", "raw0_7"]
        smlsl2 v19.2D, v13.4S, v17.4S            // ....................................................................................................................................*...........................................
        smsubl x16, w20, w12, x16                // ....................................................................................................................................*...........................................
        smlsl v19.2D, v13.2S, v17.2S             // ....................................................................................................................................*...........................................
        smsubl x11, w28, w11, x16                // .....................................................................................................................................*..........................................
        smlsl v6.2D, v23.2S, v15.2S              // .....................................................................................................................................*..........................................
        smsubl x16, w4, w12, x14                 // .....................................................................................................................................*..........................................
        ldp w12, w14, [x3, #24]                  // .....................................................................................................................................*..........................................
        stp x27, x16, [x0, #400]                 // ......................................................................................................................................*......................................... // @slothy:writes=["raw5_20", "raw5_21"]
        ldp x27, x16, [x0, #256]                 // ......................................................................................................................................*......................................... // @slothy:reads=["raw5_2", "raw5_3"]
        smsubl x15, w28, w10, x15                // ......................................................................................................................................*.........................................
        smlsl2 v10.2D, v25.4S, v17.4S            // ......................................................................................................................................*.........................................
        smsubl x11, w9, w10, x11                 // .......................................................................................................................................*........................................
        smlsl2 v5.2D, v4.4S, v17.4S              // .......................................................................................................................................*........................................
        sub w12, w12, w2                         // .......................................................................................................................................*........................................
        smsubl x2, w20, w10, x22                 // .......................................................................................................................................*........................................
        smlsl2 v6.2D, v23.4S, v17.4S             // ........................................................................................................................................*.......................................
        sub w22, w14, w21                        // ........................................................................................................................................*.......................................
        ldp x14, x21, [x0, #320]                 // ........................................................................................................................................*....................................... // @slothy:reads=["raw5_10", "raw5_11"]
        smlsl2 v1.2D, v24.4S, v17.4S             // ........................................................................................................................................*.......................................
        smsubl x26, w4, w10, x26                 // .........................................................................................................................................*......................................
        stp x24, x26, [x0, #384]                 // .........................................................................................................................................*...................................... // @slothy:writes=["raw5_18", "raw5_19"]
        ldp w10, w24, [x3, #80]                  // .........................................................................................................................................*......................................
        ldp q0, q27, [x0, #-192]                 // .........................................................................................................................................*...................................... // @slothy:reads=["raw0_8", "raw0_9"]
        smsubl x26, w6, w25, x11                 // ..........................................................................................................................................*.....................................
        smlsl v1.2D, v23.2S, v17.2S              // ..........................................................................................................................................*.....................................
        ldp q28, q23, [x0, #-288]                // ..........................................................................................................................................*..................................... // @slothy:reads=["raw0_2", "raw0_3"]
        smlsl v5.2D, v4.2S, v17.2S               // ..........................................................................................................................................*.....................................
        smsubl x11, w4, w7, x26                  // ...........................................................................................................................................*....................................
        ldp w4, w26, [x3, #32]                   // ...........................................................................................................................................*....................................
        add x13, x13, x14                        // ...........................................................................................................................................*....................................
        smlsl v9.2D, v18.2S, v17.2S              // ...........................................................................................................................................*....................................
        smsubl x14, w9, w25, x15                 // ............................................................................................................................................*...................................
        add x15, x29, x21                        // ............................................................................................................................................*...................................
        ldp x29, x21, [x0, #288]                 // ............................................................................................................................................*................................... // @slothy:reads=["raw5_6", "raw5_7"]
        smlsl v2.2D, v25.2S, v17.2S              // ............................................................................................................................................*...................................
        smsubl x6, w6, w7, x14                   // .............................................................................................................................................*..................................
        add x14, x6, x13                         // .............................................................................................................................................*..................................
        add v16.2D, v8.2D, v16.2D                // .............................................................................................................................................*..................................
        add x6, x11, x15                         // .............................................................................................................................................*..................................
        smsubl x11, w20, w25, x17                // ..............................................................................................................................................*.................................
        smlsl v10.2D, v24.2S, v17.2S             // ..............................................................................................................................................*.................................
        smlsl v3.2D, v4.2S, v14.2S               // ..............................................................................................................................................*.................................
        add v24.2D, v26.2D, v12.2D               // ..............................................................................................................................................*.................................
        smsubl x17, w1, w25, x19                 // ...............................................................................................................................................*................................
        str x6, [x0, #376]                       // ...............................................................................................................................................*................................ // @slothy:writes=["raw5_17"]
        ldp x19, x6, [x0, #240]                  // ...............................................................................................................................................*................................ // @slothy:reads=["raw5_0", "raw5_1"]
        smsubl x20, w20, w7, x17                 // ...............................................................................................................................................*................................
        add v18.2D, v1.2D, v16.2D                // ................................................................................................................................................*...............................
        sub w17, w4, w10                         // ................................................................................................................................................*...............................
        ldp w4, w10, [x3, #8]                    // ................................................................................................................................................*...............................
        smlsl2 v3.2D, v13.4S, v15.4S             // ................................................................................................................................................*...............................
        sub w26, w26, w24                        // .................................................................................................................................................*..............................
        smsubl x24, w28, w25, x2                 // .................................................................................................................................................*..............................
        ldp w25, w2, [x3, #56]                   // .................................................................................................................................................*..............................
        smlsl v3.2D, v13.2S, v15.2S              // .................................................................................................................................................*..............................
        stp q6, q3, [x0, #-32]                   // ..................................................................................................................................................*............................. // @slothy:writes=["raw0_18", "raw0_19"]
        smsubl x9, w9, w7, x24                   // ..................................................................................................................................................*.............................
        add x24, x19, x29                        // ..................................................................................................................................................*.............................
        ldp w19, w29, [x3, #48]                  // ..................................................................................................................................................*.............................
        sub w10, w10, w2                         // ...................................................................................................................................................*............................
        sub w2, w4, w25                          // ...................................................................................................................................................*............................
        ldp w4, w25, [x3, #0]                    // ...................................................................................................................................................*............................
        smsubl x1, w1, w7, x8                    // ...................................................................................................................................................*............................
        add x8, x6, x21                          // ....................................................................................................................................................*...........................
        ldp q6, q25, [x0, #-320]                 // ....................................................................................................................................................*........................... // @slothy:reads=["raw0_0", "raw0_1"]
        smsubl x6, w28, w7, x11                  // ....................................................................................................................................................*...........................
        ldp w21, w28, [x3, #16]                  // ....................................................................................................................................................*...........................
        ext v8.16B, v31.16B, v31.16B, #8         // .....................................................................................................................................................*..........................
        add x7, x20, x8                          // .....................................................................................................................................................*..........................
        ldp w11, w20, [x3, #64]                  // .....................................................................................................................................................*..........................
        add x1, x1, x24                          // .....................................................................................................................................................*..........................
        add v17.2D, v19.2D, v24.2D               // ......................................................................................................................................................*.........................
        smlsl v16.2D, v31.2S, v20.2S             // ......................................................................................................................................................*.........................
        smlsl2 v16.2D, v31.4S, v21.4S            // ......................................................................................................................................................*.........................
        smlsl2 v18.2D, v29.4S, v20.4S            // ......................................................................................................................................................*.........................
        add v15.2D, v23.2D, v27.2D               // .......................................................................................................................................................*........................
        sub w4, w4, w19                          // .......................................................................................................................................................*........................
        sub w19, w25, w29                        // .......................................................................................................................................................*........................
        add x25, x27, x23                        // .......................................................................................................................................................*........................
        add x27, x16, x5                         // ........................................................................................................................................................*.......................
        add v13.2D, v28.2D, v0.2D                // ........................................................................................................................................................*.......................
        smsubl x29, w4, w2, x24                  // ........................................................................................................................................................*.......................
        smlsl v16.2D, v30.2S, v21.2S             // ........................................................................................................................................................*.......................
        smsubl x24, w4, w10, x8                  // .........................................................................................................................................................*......................
        ldp w23, w16, [x3, #88]                  // .........................................................................................................................................................*......................
        ldp w5, w8, [x3, #40]                    // .........................................................................................................................................................*......................
        smsubl x24, w19, w2, x24                 // .........................................................................................................................................................*......................
        stp x29, x24, [x0, #288]                 // ..........................................................................................................................................................*..................... // @slothy:writes=["raw5_6", "raw5_7"]
        add x29, x6, x25                         // ..........................................................................................................................................................*.....................
        add v10.2D, v10.2D, v13.2D               // ..........................................................................................................................................................*.....................
        add x24, x9, x27                         // ..........................................................................................................................................................*.....................
        smlsl v13.2D, v31.2S, v21.2S             // ...........................................................................................................................................................*....................
        add v3.2D, v5.2D, v15.2D                 // ...........................................................................................................................................................*....................
        smsubl x6, w4, w12, x25                  // ...........................................................................................................................................................*....................
        smlsl2 v15.2D, v8.4S, v21.4S             // ...........................................................................................................................................................*....................
        smsubl x9, w19, w10, x6                  // ............................................................................................................................................................*...................
        add v14.2D, v6.2D, v7.2D                 // ............................................................................................................................................................*...................
        ext v4.16B, v30.16B, v30.16B, #8         // ............................................................................................................................................................*...................
        smsubl x27, w4, w22, x27                 // ............................................................................................................................................................*...................
        smlsl2 v13.2D, v31.4S, v22.4S            // .............................................................................................................................................................*..................
        sub w25, w28, w20                        // .............................................................................................................................................................*..................
        sub w6, w21, w11                         // .............................................................................................................................................................*..................
        smlsl2 v10.2D, v30.4S, v20.4S            // .............................................................................................................................................................*..................
        smsubl x27, w19, w12, x27                // ..............................................................................................................................................................*.................
        smsubl x28, w6, w2, x9                   // ..............................................................................................................................................................*.................
        add v23.2D, v25.2D, v11.2D               // ..............................................................................................................................................................*.................
        smsubl x27, w6, w10, x27                 // ..............................................................................................................................................................*.................
        smlsl v13.2D, v30.2S, v22.2S             // ...............................................................................................................................................................*................
        sub w20, w5, w23                         // ...............................................................................................................................................................*................
        smlsl2 v24.2D, v8.4S, v20.4S             // ...............................................................................................................................................................*................
        smsubl x27, w25, w2, x27                 // ...............................................................................................................................................................*................
        smlsl v10.2D, v29.2S, v20.2S             // ................................................................................................................................................................*...............
        sub w21, w8, w16                         // ................................................................................................................................................................*...............
        add v9.2D, v9.2D, v23.2D                 // ................................................................................................................................................................*...............
        smsubl x11, w4, w20, x13                 // ................................................................................................................................................................*...............
        smlsl v15.2D, v8.2S, v21.2S              // .................................................................................................................................................................*..............
        smsubl x9, w4, w21, x15                  // .................................................................................................................................................................*..............
        add v2.2D, v2.2D, v14.2D                 // .................................................................................................................................................................*..............
        smsubl x5, w19, w22, x11                 // .................................................................................................................................................................*..............
        smsubl x23, w19, w20, x9                 // ..................................................................................................................................................................*.............
        ext v28.16B, v29.16B, v29.16B, #8        // ..................................................................................................................................................................*.............
        smlsl v24.2D, v8.2S, v20.2S              // ..................................................................................................................................................................*.............
        smsubl x15, w6, w21, x7                  // ..................................................................................................................................................................*.............
        smlsl2 v15.2D, v4.4S, v22.4S             // ...................................................................................................................................................................*............
        smsubl x16, w6, w12, x5                  // ...................................................................................................................................................................*............
        smsubl x13, w6, w22, x23                 // ...................................................................................................................................................................*............
        smlsl2 v16.2D, v30.4S, v22.4S            // ...................................................................................................................................................................*............
        smsubl x11, w25, w10, x16                // ....................................................................................................................................................................*...........
        stp x28, x27, [x0, #304]                 // ....................................................................................................................................................................*........... // @slothy:writes=["raw5_8", "raw5_9"]
        smlsl2 v2.2D, v31.4S, v20.4S             // ....................................................................................................................................................................*...........
        smlsl2 v23.2D, v8.4S, v22.4S             // ....................................................................................................................................................................*...........
        smsubl x8, w19, w21, x1                  // .....................................................................................................................................................................*..........
        smlsl2 v24.2D, v4.4S, v21.4S             // .....................................................................................................................................................................*..........
        smsubl x4, w6, w20, x8                   // .....................................................................................................................................................................*..........
        smlsl2 v9.2D, v4.4S, v20.4S              // .....................................................................................................................................................................*..........
        smsubl x9, w25, w22, x4                  // ......................................................................................................................................................................*.........
        smlsl v24.2D, v4.2S, v21.2S              // ......................................................................................................................................................................*.........
        smlsl v9.2D, v4.2S, v20.2S               // ......................................................................................................................................................................*.........
        smsubl x7, w25, w12, x13                 // ......................................................................................................................................................................*.........
        smlsl v14.2D, v31.2S, v22.2S             // .......................................................................................................................................................................*........
        smsubl x16, w25, w21, x29                // .......................................................................................................................................................................*........
        smlsl2 v9.2D, v28.4S, v21.4S             // .......................................................................................................................................................................*........
        smsubl x28, w17, w2, x11                 // .......................................................................................................................................................................*........
        smlsl v23.2D, v8.2S, v22.2S              // ........................................................................................................................................................................*.......
        stp q14, q23, [x0, #-224]                // ........................................................................................................................................................................*....... // @slothy:writes=["raw0_6", "raw0_7"]
        smsubl x15, w25, w20, x15                // ........................................................................................................................................................................*.......
        smsubl x19, w17, w10, x7                 // ........................................................................................................................................................................*.......
        smlsl v9.2D, v28.2S, v21.2S              // .........................................................................................................................................................................*......
        smlsl v2.2D, v30.2S, v20.2S              // .........................................................................................................................................................................*......
        smsubl x1, w17, w12, x9                  // .........................................................................................................................................................................*......
        smlsl2 v2.2D, v30.4S, v21.4S             // .........................................................................................................................................................................*......
        smsubl x15, w17, w22, x15                // ..........................................................................................................................................................................*.....
        smsubl x5, w17, w21, x24                 // ..........................................................................................................................................................................*.....
        smlsl v2.2D, v29.2S, v21.2S              // ..........................................................................................................................................................................*.....
        smlsl2 v24.2D, v28.4S, v22.4S            // ..........................................................................................................................................................................*.....
        smsubl x23, w26, w2, x19                 // ...........................................................................................................................................................................*....
        stp x28, x23, [x0, #320]                 // ...........................................................................................................................................................................*.... // @slothy:writes=["raw5_10", "raw5_11"]
        smlsl2 v3.2D, v28.4S, v20.4S             // ...........................................................................................................................................................................*....
        stp q18, q17, [x0, #-64]                 // ...........................................................................................................................................................................*.... // @slothy:writes=["raw0_16", "raw0_17"]
        smlsl v24.2D, v28.2S, v22.2S             // ............................................................................................................................................................................*...
        smsubl x19, w26, w21, x14                // ............................................................................................................................................................................*...
        str x19, [x0, #368]                      // ............................................................................................................................................................................*... // @slothy:writes=["raw5_16"]
        smsubl x21, w26, w10, x1                 // ............................................................................................................................................................................*...
        smlsl2 v2.2D, v29.4S, v22.4S             // .............................................................................................................................................................................*..
        stp q2, q9, [x0, #-128]                  // .............................................................................................................................................................................*.. // @slothy:writes=["raw0_12", "raw0_13"]
        smlsl2 v10.2D, v29.4S, v21.4S            // .............................................................................................................................................................................*..
        smsubl x15, w26, w12, x15                // .............................................................................................................................................................................*..
        stp x21, x15, [x0, #336]                 // ..............................................................................................................................................................................*. // @slothy:writes=["raw5_12", "raw5_13"]
        smsubl x16, w17, w20, x16                // ..............................................................................................................................................................................*.
        smlsl v3.2D, v28.2S, v20.2S              // ..............................................................................................................................................................................*.
        stp q10, q3, [x0, #-96]                  // ..............................................................................................................................................................................*. // @slothy:writes=["raw0_14", "raw0_15"]
        smsubl x17, w26, w20, x5                 // ...............................................................................................................................................................................*
        smlsl v15.2D, v4.2S, v22.2S              // ...............................................................................................................................................................................*
        stp q13, q15, [x0, #-192]                // ...............................................................................................................................................................................* // @slothy:writes=["raw0_8", "raw0_9"]
        smsubl x16, w26, w22, x16                // ...............................................................................................................................................................................*
        stp x16, x17, [x0, #352]                 // ................................................................................................................................................................................* // @slothy:writes=["raw5_14", "raw5_15"]
        smlsl v16.2D, v29.2S, v22.2S             // ................................................................................................................................................................................*
        stp q16, q24, [x0, #-160]                // ................................................................................................................................................................................* // @slothy:writes=["raw0_10", "raw0_11"]

                                                  // ------------------------------------------------------------------------------- cycle (expected) ------------------------------------------------------------------------------->
                                                  // 0                        25                       50                       75                       100                      125                      150                      175
                                                  // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|-
        // ldp q31, q30, [x1, #0]                 // *................................................................................................................................................................................
        // ldr q23, [x1, #128]                    // .*...............................................................................................................................................................................
        // ldp q22, q21, [x2, #0]                 // *................................................................................................................................................................................
        // ldp w12, w13, [x3, #40]                // ..*..............................................................................................................................................................................
        // ldp q29, q28, [x1, #32]                // *................................................................................................................................................................................
        // ldp w4, w29, [x3, #16]                 // .*...............................................................................................................................................................................
        // ldp q20, q19, [x2, #32]                // ...*.............................................................................................................................................................................
        // ldp w10, w11, [x3, #24]                // .*...............................................................................................................................................................................
        // ldp q18, q17, [x2, #64]                // *................................................................................................................................................................................
        // ldr q14, [x2, #128]                    // ..*..............................................................................................................................................................................
        // ext v13.16b, v31.16b, v31.16b, #8      // .*...............................................................................................................................................................................
        // smull2 v9.2d, v13.4s, v22.4s           // ...*.............................................................................................................................................................................
        // ldp q27, q26, [x1, #64]                // ...*.............................................................................................................................................................................
        // smull v7.2d, v30.2s, v21.2s            // ...*.............................................................................................................................................................................
        // ext v12.16b, v30.16b, v30.16b, #8      // ..*..............................................................................................................................................................................
        // ldp w6, w7, [x3, #32]                  // ..*..............................................................................................................................................................................
        // smull v10.2d, v31.2s, v22.2s           // ....*............................................................................................................................................................................
        // ldp q25, q24, [x1, #96]                // ....*............................................................................................................................................................................
        // ldp q16, q15, [x2, #96]                // ....*............................................................................................................................................................................
        // smull2 v6.2d, v30.4s, v20.4s           // ....*............................................................................................................................................................................
        // smlal v9.2d, v13.2s, v22.2s            // .....*...........................................................................................................................................................................
        // smull x24, w4, w10                     // .....*...........................................................................................................................................................................
        // ext v11.16b, v29.16b, v29.16b, #8      // .....*...........................................................................................................................................................................
        // ext v4.16b, v30.16b, v29.16b, #8       // .....*...........................................................................................................................................................................
        // ldp w1, w2, [x3, #0]                   // ......*..........................................................................................................................................................................
        // smull v13.2d, v13.2s, v21.2s           // ......*..........................................................................................................................................................................
        // smull x26, w29, w13                    // ......*..........................................................................................................................................................................
        // ldp w8, w9, [x3, #8]                   // ......*..........................................................................................................................................................................
        // smlal v7.2d, v12.2s, v20.2s            // .......*.........................................................................................................................................................................
        // smaddl x24, w29, w12, x24              // .......*.........................................................................................................................................................................
        // smlal2 v7.2d, v11.4s, v21.4s           // .......*.........................................................................................................................................................................
        // smull x27, w6, w13                     // .......*.........................................................................................................................................................................
        // smull v8.2d, v31.2s, v21.2s            // ........*........................................................................................................................................................................
        // smull x28, w7, w13                     // ........*........................................................................................................................................................................
        // sub v4.4s, v31.4s, v4.4s               // ........*........................................................................................................................................................................
        // smlal2 v13.2d, v12.4s, v22.4s          // ........*........................................................................................................................................................................
        // smlal2 v13.2d, v30.4s, v21.4s          // .........*.......................................................................................................................................................................
        // smaddl x26, w6, w12, x26               // .........*.......................................................................................................................................................................
        // ext v3.16b, v21.16b, v20.16b, #8       // .........*.......................................................................................................................................................................
        // smull x14, w1, w8                      // .........*.......................................................................................................................................................................
        // ext v2.16b, v21.16b, v21.16b, #8       // ..........*......................................................................................................................................................................
        // smlal v6.2d, v29.2s, v20.2s            // ..........*......................................................................................................................................................................
        // smull x15, w1, w9                      // ..........*......................................................................................................................................................................
        // sub v12.4s, v12.4s, v29.4s             // ..........*......................................................................................................................................................................
        // sub v2.4s, v2.4s, v20.4s               // ...........*.....................................................................................................................................................................
        // smull x16, w1, w10                     // ...........*.....................................................................................................................................................................
        // smlal2 v8.2d, v31.4s, v22.4s           // ...........*.....................................................................................................................................................................
        // sub v3.4s, v22.4s, v3.4s               // ...........*.....................................................................................................................................................................
        // smull x21, w2, w10                     // ............*....................................................................................................................................................................
        // smaddl x16, w2, w9, x16                // ............*....................................................................................................................................................................
        // add v1.2d, v9.2d, v7.2d                // ............*....................................................................................................................................................................
        // smaddl x21, w4, w9, x21                // ............*....................................................................................................................................................................
        // sub w1, w1, w29                        // .............*...................................................................................................................................................................
        // add v0.2d, v10.2d, v13.2d              // .............*...................................................................................................................................................................
        // smlsl2 v13.2d, v4.4s, v2.4s            // .............*...................................................................................................................................................................
        // smlsl2 v13.2d, v12.4s, v3.4s           // .............*...................................................................................................................................................................
        // smlsl2 v7.2d, v12.4s, v2.4s            // ..............*..................................................................................................................................................................
        // smaddl x26, w7, w11, x26               // ..............*..................................................................................................................................................................
        // smlal2 v6.2d, v29.4s, v21.4s           // ..............*..................................................................................................................................................................
        // smaddl x15, w2, w8, x15                // ..............*..................................................................................................................................................................
        // sub w9, w9, w12                        // ...............*.................................................................................................................................................................
        // smaddl x27, w7, w12, x27               // ...............*.................................................................................................................................................................
        // ext v12.16b, v12.16b, v4.16b, #8       // ...............*.................................................................................................................................................................
        // smull2 v2.2d, v12.4s, v2.4s            // ...............*.................................................................................................................................................................
        // smlsl v0.2d, v4.2s, v3.2s              // ................*................................................................................................................................................................
        // sub w10, w10, w13                      // ................*................................................................................................................................................................
        // smaddl x21, w29, w11, x21              // ................*................................................................................................................................................................
        // ldp w12, w13, [x3, #88]                // ................*................................................................................................................................................................
        // smlal v8.2d, v30.2s, v22.2s            // .................*...............................................................................................................................................................
        // smaddl x16, w4, w8, x16                // .................*...............................................................................................................................................................
        // sub w2, w2, w6                         // .................*...............................................................................................................................................................
        // ext v3.16b, v3.16b, v3.16b, #8         // .................*...............................................................................................................................................................
        // smull2 v5.2d, v11.4s, v20.4s           // ..................*..............................................................................................................................................................
        // smaddl x24, w6, w11, x24               // ..................*..............................................................................................................................................................
        // ldp w6, w5, [x3, #80]                  // ..................*..............................................................................................................................................................
        // stp q10, q9, [x0, #-320]               // ..................*..............................................................................................................................................................
        // smlsl v1.2d, v4.2s, v3.2s              // ...................*.............................................................................................................................................................
        // sub w8, w8, w11                        // ...................*.............................................................................................................................................................
        // sub w4, w4, w7                         // ...................*.............................................................................................................................................................
        // smlsl2 v1.2d, v4.4s, v3.4s             // ...................*.............................................................................................................................................................
        // add x20, x16, x26                      // ....................*............................................................................................................................................................
        // smsubl x20, w1, w10, x20               // ....................*............................................................................................................................................................
        // smsubl x20, w4, w8, x20                // ....................*............................................................................................................................................................
        // sub v2.2d, v6.2d, v2.2d                // ....................*............................................................................................................................................................
        // smull2 v10.2d, v27.4s, v17.4s          // .....................*...........................................................................................................................................................
        // add x17, x14, x21                      // .....................*...........................................................................................................................................................
        // smull v9.2d, v28.2s, v18.2s            // .....................*...........................................................................................................................................................
        // ext v3.16b, v3.16b, v3.16b, #8         // .....................*...........................................................................................................................................................
        // smsubl x20, w2, w9, x20                // ......................*..........................................................................................................................................................
        // add x19, x15, x24                      // ......................*..........................................................................................................................................................
        // smsubl x19, w1, w9, x19                // ......................*..........................................................................................................................................................
        // add v2.2d, v8.2d, v2.2d                // ......................*..........................................................................................................................................................
        // smlsl v2.2d, v12.2s, v3.2s             // .......................*.........................................................................................................................................................
        // smsubl x19, w2, w8, x19                // .......................*.........................................................................................................................................................
        // smlsl2 v2.2d, v4.4s, v3.4s             // .......................*.........................................................................................................................................................
        // stp x14, x15, [x0, #240]               // .......................*.........................................................................................................................................................
        // ext v12.16b, v26.16b, v26.16b, #8      // ........................*........................................................................................................................................................
        // smsubl x21, w2, w10, x21               // ........................*........................................................................................................................................................
        // smlal v5.2d, v11.2s, v20.2s            // ........................*........................................................................................................................................................
        // ext v4.16b, v18.16b, v17.16b, #8       // ........................*........................................................................................................................................................
        // smsubl x17, w1, w8, x17                // .........................*.......................................................................................................................................................
        // ldp w1, w2, [x3, #48]                  // .........................*.......................................................................................................................................................
        // smull2 v11.2d, v29.4s, v20.4s          // .........................*.......................................................................................................................................................
        // ext v3.16b, v27.16b, v26.16b, #8       // .........................*.......................................................................................................................................................
        // smsubl x24, w4, w10, x24               // ..........................*......................................................................................................................................................
        // ldp w10, w11, [x3, #72]                // ..........................*......................................................................................................................................................
        // stp q8, q0, [x0, #-288]                // ..........................*......................................................................................................................................................
        // smlal v10.2d, v26.2s, v17.2s           // ..........................*......................................................................................................................................................
        // smsubl x21, w4, w9, x21                // ...........................*.....................................................................................................................................................
        // ldp w4, w29, [x3, #64]                 // ...........................*.....................................................................................................................................................
        // smlal2 v9.2d, v28.4s, v19.4s           // ...........................*.....................................................................................................................................................
        // sub v8.4s, v19.4s, v4.4s               // ...........................*.....................................................................................................................................................
        // smull x22, w6, w13                     // ............................*....................................................................................................................................................
        // ldp w8, w9, [x3, #56]                  // ............................*....................................................................................................................................................
        // smull x23, w5, w13                     // ............................*....................................................................................................................................................
        // ext v0.16b, v28.16b, v28.16b, #8       // ............................*....................................................................................................................................................
        // sub v4.4s, v28.4s, v3.4s               // .............................*...................................................................................................................................................
        // smlal v9.2d, v27.2s, v19.2s            // .............................*...................................................................................................................................................
        // smlal2 v11.2d, v0.4s, v19.4s           // .............................*...................................................................................................................................................
        // smaddl x25, w5, w12, x22               // .............................*...................................................................................................................................................
        // ext v3.16b, v27.16b, v27.16b, #8       // ..............................*..................................................................................................................................................
        // stp x19, x20, [x0, #272]               // ..............................*..................................................................................................................................................
        // smlal v11.2d, v0.2s, v19.2s            // ..............................*..................................................................................................................................................
        // smull v0.2d, v0.2s, v18.2s             // ..............................*..................................................................................................................................................
        // smull x15, w2, w10                     // ...............................*.................................................................................................................................................
        // add v6.2d, v6.2d, v9.2d                // ...............................*.................................................................................................................................................
        // smull x7, w29, w13                     // ...............................*.................................................................................................................................................
        // stp q1, q2, [x0, #-256]                // ...............................*.................................................................................................................................................
        // smlal v5.2d, v28.2s, v19.2s            // ................................*................................................................................................................................................
        // smull x14, w4, w10                     // ................................*................................................................................................................................................
        // stp x16, x17, [x0, #256]               // ................................*................................................................................................................................................
        // add v7.2d, v7.2d, v11.2d               // ................................*................................................................................................................................................
        // smull v1.2d, v27.2s, v18.2s            // .................................*...............................................................................................................................................
        // smaddl x28, w1, w9, x28                // .................................*...............................................................................................................................................
        // smlal2 v10.2d, v26.4s, v18.4s          // .................................*...............................................................................................................................................
        // smaddl x28, w2, w8, x28                // .................................*...............................................................................................................................................
        // smlal2 v0.2d, v3.4s, v19.4s            // ..................................*..............................................................................................................................................
        // smull x22, w1, w10                     // ..................................*..............................................................................................................................................
        // sub w10, w10, w13                      // ..................................*..............................................................................................................................................
        // add v13.2d, v13.2d, v5.2d              // ..................................*..............................................................................................................................................
        // smaddl x15, w4, w9, x15                // ...................................*.............................................................................................................................................
        // add x24, x24, x28                      // ...................................*.............................................................................................................................................
        // smlal2 v0.2d, v27.4s, v18.4s           // ...................................*.............................................................................................................................................
        // smaddl x19, w2, w9, x22                // ...................................*.............................................................................................................................................
        // smlal v1.2d, v3.2s, v17.2s             // ....................................*............................................................................................................................................
        // sub w2, w2, w6                         // ....................................*............................................................................................................................................
        // sub v2.4s, v3.4s, v26.4s               // ....................................*............................................................................................................................................
        // smaddl x20, w4, w8, x19                // ....................................*............................................................................................................................................
        // sub w9, w9, w12                        // .....................................*...........................................................................................................................................
        // smlal2 v1.2d, v12.4s, v18.4s           // .....................................*...........................................................................................................................................
        // add v3.2d, v9.2d, v10.2d               // .....................................*...........................................................................................................................................
        // smaddl x17, w6, w12, x7                // .....................................*...........................................................................................................................................
        // sub w4, w4, w5                         // ......................................*..........................................................................................................................................
        // add v5.2d, v5.2d, v0.2d                // ......................................*..........................................................................................................................................
        // smlsl2 v0.2d, v2.4s, v8.4s             // ......................................*..........................................................................................................................................
        // smaddl x17, w5, w11, x17               // ......................................*..........................................................................................................................................
        // ext v9.16b, v2.16b, v4.16b, #8         // .......................................*.........................................................................................................................................
        // add x26, x26, x20                      // .......................................*.........................................................................................................................................
        // smlsl2 v3.2d, v4.4s, v8.4s             // .......................................*.........................................................................................................................................
        // smlsl v5.2d, v4.2s, v8.2s              // .......................................*.........................................................................................................................................
        // smaddl x27, w1, w8, x27                // ........................................*........................................................................................................................................
        // add v11.2d, v11.2d, v1.2d              // ........................................*........................................................................................................................................
        // sub w8, w8, w11                        // ........................................*........................................................................................................................................
        // add x16, x20, x17                      // ........................................*........................................................................................................................................
        // smlsl v3.2d, v9.2s, v8.2s              // .........................................*.......................................................................................................................................
        // ext v2.16b, v8.16b, v8.16b, #8         // .........................................*.......................................................................................................................................
        // smaddl x15, w29, w11, x15              // .........................................*.......................................................................................................................................
        // smsubl x13, w2, w9, x16                // .........................................*.......................................................................................................................................
        // smull2 v8.2d, v12.4s, v17.4s           // ..........................................*......................................................................................................................................
        // add x21, x21, x27                      // ..........................................*......................................................................................................................................
        // stp x21, x24, [x0, #288]               // ..........................................*......................................................................................................................................
        // stp q6, q5, [x0, #-192]                // ..........................................*......................................................................................................................................
        // smsubl x22, w4, w8, x13                // ...........................................*.....................................................................................................................................
        // smlsl v11.2d, v4.2s, v2.2s             // ...........................................*.....................................................................................................................................
        // stp q13, q7, [x0, #-224]               // ...........................................*.....................................................................................................................................
        // sub w1, w1, w29                        // ...........................................*.....................................................................................................................................
        // add x27, x27, x15                      // ............................................*....................................................................................................................................
        // sub v31.4s, v31.4s, v28.4s             // ............................................*....................................................................................................................................
        // smsubl x15, w4, w9, x15                // ............................................*....................................................................................................................................
        // smlsl2 v11.2d, v4.4s, v2.4s            // ............................................*....................................................................................................................................
        // ext v6.16b, v18.16b, v18.16b, #8       // .............................................*...................................................................................................................................
        // ldp w19, w13, [x3, #136]               // .............................................*...................................................................................................................................
        // smull v5.2d, v25.2s, v15.2s            // .............................................*...................................................................................................................................
        // ldp w7, w5, [x3, #128]                 // .............................................*...................................................................................................................................
        // smaddl x16, w29, w12, x14              // ..............................................*..................................................................................................................................
        // ext v13.16b, v23.16b, v23.16b, #8      // ..............................................*..................................................................................................................................
        // smlal v8.2d, v12.2s, v17.2s            // ..............................................*..................................................................................................................................
        // sub v12.4s, v6.4s, v17.4s              // ..............................................*..................................................................................................................................
        // smsubl x27, w1, w8, x27                // ...............................................*.................................................................................................................................
        // stp x26, x27, [x0, #304]               // ...............................................*.................................................................................................................................
        // smlal v8.2d, v25.2s, v16.2s            // ...............................................*.................................................................................................................................
        // smaddl x16, w6, w11, x16               // ...............................................*.................................................................................................................................
        // smull2 v7.2d, v26.4s, v17.4s           // ................................................*................................................................................................................................
        // sub v30.4s, v30.4s, v27.4s             // ................................................*................................................................................................................................
        // smsubl x14, w1, w10, x22               // ................................................*................................................................................................................................
        // ldp w20, w29, [x3, #112]               // ................................................*................................................................................................................................
        // smlsl2 v3.2d, v9.4s, v12.4s            // .................................................*...............................................................................................................................
        // ldp w21, w11, [x3, #120]               // .................................................*...............................................................................................................................
        // smlsl2 v0.2d, v4.4s, v12.4s            // .................................................*...............................................................................................................................
        // stp q11, q3, [x0, #-160]               // .................................................*...............................................................................................................................
        // smsubl x15, w2, w10, x15               // ..................................................*..............................................................................................................................
        // ext v12.16b, v12.16b, v12.16b, #8      // ..................................................*..............................................................................................................................
        // add x28, x28, x16                      // ..................................................*..............................................................................................................................
        // smlal2 v5.2d, v25.4s, v16.4s           // ..................................................*..............................................................................................................................
        // ldp w24, w12, [x3, #96]                // ...................................................*.............................................................................................................................
        // smsubl x28, w1, w9, x28                // ...................................................*.............................................................................................................................
        // ldp w26, w9, [x3, #104]                // ...................................................*.............................................................................................................................
        // smlal v5.2d, v24.2s, v16.2s            // ...................................................*.............................................................................................................................
        // smsubl x16, w4, w10, x16               // ....................................................*............................................................................................................................
        // ext v2.16b, v25.16b, v25.16b, #8       // ....................................................*............................................................................................................................
        // smull2 v6.2d, v24.4s, v14.4s           // ....................................................*............................................................................................................................
        // smull x27, w29, w13                    // ....................................................*............................................................................................................................
        // smlsl v1.2d, v9.2s, v12.2s             // .....................................................*...........................................................................................................................
        // smsubl x28, w2, w8, x28                // .....................................................*...........................................................................................................................
        // stp x28, x14, [x0, #320]               // .....................................................*...........................................................................................................................
        // ext v4.16b, v24.16b, v23.16b, #8       // .....................................................*...........................................................................................................................
        // smlal2 v7.2d, v2.4s, v16.4s            // ......................................................*..........................................................................................................................
        // ext v11.16b, v24.16b, v24.16b, #8      // ......................................................*..........................................................................................................................
        // smaddl x27, w7, w19, x27               // ......................................................*..........................................................................................................................
        // smlal v7.2d, v2.2s, v16.2s             // ......................................................*..........................................................................................................................
        // ext v3.16b, v15.16b, v14.16b, #8       // .......................................................*.........................................................................................................................
        // smull x28, w7, w13                     // .......................................................*.........................................................................................................................
        // smull v9.2d, v2.2s, v15.2s             // .......................................................*.........................................................................................................................
        // add v2.2d, v0.2d, v8.2d                // .......................................................*.........................................................................................................................
        // smull x6, w20, w21                     // ........................................................*........................................................................................................................
        // sub v29.4s, v29.4s, v26.4s             // ........................................................*........................................................................................................................
        // smull x22, w24, w21                    // ........................................................*........................................................................................................................
        // smlal v6.2d, v23.2s, v14.2s            // ........................................................*........................................................................................................................
        // sub v22.4s, v22.4s, v19.4s             // .........................................................*.......................................................................................................................
        // smlal2 v6.2d, v23.4s, v15.4s           // .........................................................*.......................................................................................................................
        // smaddl x1, w24, w9, x23                // .........................................................*.......................................................................................................................
        // add v10.2d, v10.2d, v5.2d              // .........................................................*.......................................................................................................................
        // smlal2 v9.2d, v11.4s, v16.4s           // ..........................................................*......................................................................................................................
        // smaddl x4, w24, w26, x25               // ..........................................................*......................................................................................................................
        // sub v12.4s, v16.4s, v3.4s              // ..........................................................*......................................................................................................................
        // smull v0.2d, v24.2s, v15.2s            // ..........................................................*......................................................................................................................
        // sub w10, w24, w29                      // ...........................................................*.....................................................................................................................
        // smull x24, w12, w21                    // ...........................................................*.....................................................................................................................
        // sub v3.4s, v25.4s, v4.4s               // ...........................................................*.....................................................................................................................
        // smlal2 v9.2d, v24.4s, v15.4s           // ...........................................................*.....................................................................................................................
        // smaddl x2, w12, w9, x22                // ............................................................*....................................................................................................................
        // add x15, x15, x4                       // ............................................................*....................................................................................................................
        // sub v16.4s, v19.4s, v16.4s             // ............................................................*....................................................................................................................
        // smull2 v4.2d, v13.4s, v14.4s           // ............................................................*....................................................................................................................
        // smaddl x24, w20, w9, x24               // .............................................................*...................................................................................................................
        // add v19.2d, v5.2d, v6.2d               // .............................................................*...................................................................................................................
        // sub w8, w21, w13                       // .............................................................*...................................................................................................................
        // smlal v0.2d, v11.2s, v14.2s            // .............................................................*...................................................................................................................
        // sub v11.4s, v11.4s, v23.4s             // ..............................................................*..................................................................................................................
        // smaddl x24, w29, w11, x24              // ..............................................................*..................................................................................................................
        // smlal2 v0.2d, v13.4s, v15.4s           // ..............................................................*..................................................................................................................
        // smaddl x21, w20, w26, x2               // ..............................................................*..................................................................................................................
        // add v5.2d, v8.2d, v9.2d                // ...............................................................*.................................................................................................................
        // add x14, x4, x24                       // ...............................................................*.................................................................................................................
        // smaddl x23, w12, w26, x1               // ...............................................................*.................................................................................................................
        // smlal v4.2d, v13.2s, v14.2s            // ...............................................................*.................................................................................................................
        // sub w25, w26, w11                      // ................................................................*................................................................................................................
        // add x17, x17, x21                      // ................................................................*................................................................................................................
        // sub v20.4s, v20.4s, v17.4s             // ................................................................*................................................................................................................
        // add x16, x16, x23                      // ................................................................*................................................................................................................
        // smaddl x27, w5, w11, x27               // .................................................................*...............................................................................................................
        // smsubl x22, w10, w25, x14              // .................................................................*...............................................................................................................
        // sub v21.4s, v21.4s, v18.4s             // .................................................................*...............................................................................................................
        // sub w2, w12, w7                        // .................................................................*...............................................................................................................
        // smull2 v8.2d, v23.4s, v14.4s           // ..................................................................*..............................................................................................................
        // sub w9, w9, w19                        // ..................................................................*..............................................................................................................
        // sub w4, w20, w5                        // ..................................................................*..............................................................................................................
        // smaddl x28, w5, w19, x28               // ..................................................................*..............................................................................................................
        // add x21, x21, x27                      // ...................................................................*.............................................................................................................
        // smaddl x26, w29, w19, x6               // ...................................................................*.............................................................................................................
        // add x1, x17, x27                       // ...................................................................*.............................................................................................................
        // ldp w14, w12, [x3, #80]                // ...................................................................*.............................................................................................................
        // add v13.2d, v9.2d, v4.2d               // ....................................................................*............................................................................................................
        // add x24, x24, x28                      // ....................................................................*............................................................................................................
        // add x20, x22, x28                      // ....................................................................*............................................................................................................
        // add v9.2d, v1.2d, v7.2d                // ....................................................................*............................................................................................................
        // stp x27, x28, [x0, #496]               // .....................................................................*...........................................................................................................
        // smlsl v5.2d, v3.2s, v12.2s             // .....................................................................*...........................................................................................................
        // smsubl x21, w2, w9, x21                // .....................................................................*...........................................................................................................
        // smlsl2 v13.2d, v11.4s, v12.4s          // .....................................................................*...........................................................................................................
        // ext v11.16b, v11.16b, v3.16b, #8       // ......................................................................*..........................................................................................................
        // stp x15, x16, [x0, #336]               // ......................................................................*..........................................................................................................
        // smull x29, w5, w13                     // ......................................................................*..........................................................................................................
        // add v1.2d, v7.2d, v0.2d                // ......................................................................*..........................................................................................................
        // smlsl2 v19.2d, v3.4s, v12.4s           // .......................................................................*.........................................................................................................
        // sub w6, w12, w5                        // .......................................................................*.........................................................................................................
        // smaddl x26, w7, w11, x26               // .......................................................................*.........................................................................................................
        // smlsl v19.2d, v11.2s, v12.2s           // .......................................................................*.........................................................................................................
        // sub w27, w14, w7                       // ........................................................................*........................................................................................................
        // ext v7.16b, v12.16b, v12.16b, #8       // ........................................................................*........................................................................................................
        // str x29, [x0, #512]                    // ........................................................................*........................................................................................................
        // sub v25.4s, v28.4s, v25.4s             // ........................................................................*........................................................................................................
        // smsubl x21, w4, w25, x21               // .........................................................................*.......................................................................................................
        // smsubl x24, w4, w9, x24                // .........................................................................*.......................................................................................................
        // sub v24.4s, v27.4s, v24.4s             // .........................................................................*.......................................................................................................
        // add x28, x23, x26                      // .........................................................................*.......................................................................................................
        // ldp w12, w5, [x3, #88]                 // ..........................................................................*......................................................................................................
        // add x26, x26, x29                      // ..........................................................................*......................................................................................................
        // smlsl v1.2d, v3.2s, v7.2s              // ..........................................................................*......................................................................................................
        // smsubl x26, w4, w8, x26                // ..........................................................................*......................................................................................................
        // ldp w4, w11, [x3, #112]                // ...........................................................................*.....................................................................................................
        // smlsl2 v1.2d, v3.4s, v7.4s             // ...........................................................................*.....................................................................................................
        // ext v12.16b, v15.16b, v15.16b, #8      // ...........................................................................*.....................................................................................................
        // smsubl x14, w10, w9, x28               // ...........................................................................*.....................................................................................................
        // ldp x7, x23, [x0, #320]                // ............................................................................*....................................................................................................
        // stp q6, q4, [x0, #192]                 // ............................................................................*....................................................................................................
        // ldp q27, q28, [x0, #-192]              // ............................................................................*....................................................................................................
        // add v7.2d, v10.2d, v6.2d               // ............................................................................*....................................................................................................
        // sub v6.4s, v12.4s, v14.4s              // .............................................................................*...................................................................................................
        // smsubl x21, w10, w8, x21               // .............................................................................*...................................................................................................
        // add x16, x16, x26                      // .............................................................................*...................................................................................................
        // ldp w9, w28, [x3, #64]                 // .............................................................................*...................................................................................................
        // smsubl x24, w2, w8, x24                // ..............................................................................*..................................................................................................
        // sub w13, w5, w13                       // ..............................................................................*..................................................................................................
        // smlsl2 v13.2d, v3.4s, v6.4s            // ..............................................................................*..................................................................................................
        // ldp q12, q3, [x0, #-160]               // ..............................................................................*..................................................................................................
        // sub w12, w12, w19                      // ...............................................................................*.................................................................................................
        // smsubl x10, w2, w25, x14               // ...............................................................................*.................................................................................................
        // sub v14.4s, v17.4s, v14.4s             // ...............................................................................*.................................................................................................
        // sub v15.4s, v18.4s, v15.4s             // ...............................................................................*.................................................................................................
        // str x21, [x0, #472]                    // ................................................................................*................................................................................................
        // stp x24, x26, [x0, #480]               // ................................................................................*................................................................................................
        // ldp x8, x26, [x0, #288]                // ................................................................................*................................................................................................
        // stp x10, x21, [x0, #368]               // ................................................................................*................................................................................................
        // add v27.2d, v27.2d, v7.2d              // .................................................................................*...............................................................................................
        // smlsl2 v19.2d, v11.4s, v6.4s           // .................................................................................*...............................................................................................
        // add x21, x21, x23                      // .................................................................................*...............................................................................................
        // add x15, x15, x24                      // .................................................................................*...............................................................................................
        // ldp w5, w2, [x3, #96]                  // ..................................................................................*..............................................................................................
        // ldp w19, w25, [x3, #48]                // ..................................................................................*..............................................................................................
        // add x14, x10, x29                      // ..................................................................................*..............................................................................................
        // add v17.2d, v0.2d, v8.2d               // ..................................................................................*..............................................................................................
        // sub w4, w9, w4                         // ...................................................................................*.............................................................................................
        // sub w29, w28, w11                      // ...................................................................................*.............................................................................................
        // smlsl v27.2d, v25.2s, v15.2s           // ...................................................................................*.............................................................................................
        // str q8, [x0, #224]                     // ....................................................................................*............................................................................................
        // ldp w10, w11, [x3, #120]               // ....................................................................................*............................................................................................
        // smlsl2 v7.2d, v24.4s, v14.4s           // ...................................................................................*.............................................................................................
        // sub v23.4s, v26.4s, v23.4s             // ....................................................................................*............................................................................................
        // smlsl2 v27.2d, v25.4s, v16.4s          // ....................................................................................*............................................................................................
        // add v18.2d, v1.2d, v8.2d               // .....................................................................................*...........................................................................................
        // add x26, x26, x16                      // .....................................................................................*...........................................................................................
        // smsubl x16, w4, w13, x16               // .....................................................................................*...........................................................................................
        // smlsl v27.2d, v24.2s, v16.2s           // .....................................................................................*...........................................................................................
        // ext v0.16b, v6.16b, v6.16b, #8         // ......................................................................................*..........................................................................................
        // add x24, x8, x15                       // ......................................................................................*..........................................................................................
        // ldp w8, w9, [x3, #104]                 // ......................................................................................*..........................................................................................
        // smsubl x16, w29, w12, x16              // ......................................................................................*..........................................................................................
        // ldp w23, w28, [x3, #72]                // .......................................................................................*.........................................................................................
        // sub w19, w19, w5                       // .......................................................................................*.........................................................................................
        // smlsl v7.2d, v23.2s, v14.2s            // .......................................................................................*.........................................................................................
        // add x5, x7, x14                        // .......................................................................................*.........................................................................................
        // smsubl x7, w6, w13, x14                // ........................................................................................*........................................................................................
        // smsubl x21, w19, w13, x21              // ........................................................................................*........................................................................................
        // add v26.2d, v19.2d, v3.2d              // ........................................................................................*........................................................................................
        // sub w2, w25, w2                        // ........................................................................................*........................................................................................
        // smlsl v17.2d, v11.2s, v0.2s            // .........................................................................................*.......................................................................................
        // smsubl x15, w2, w13, x15               // .........................................................................................*.......................................................................................
        // ldp w14, w25, [x3, #56]                // .........................................................................................*.......................................................................................
        // sub w11, w28, w11                      // .........................................................................................*.......................................................................................
        // ext v8.16b, v25.16b, v25.16b, #8       // ..........................................................................................*......................................................................................
        // ldp q6, q3, [x0, #-224]                // ..........................................................................................*......................................................................................
        // smsubl x15, w4, w12, x15               // ..........................................................................................*......................................................................................
        // smlsl2 v7.2d, v23.4s, v15.4s           // ..........................................................................................*......................................................................................
        // sub w10, w23, w10                      // ...........................................................................................*.....................................................................................
        // add v11.2d, v12.2d, v18.2d             // ...........................................................................................*.....................................................................................
        // smsubl x21, w2, w12, x21               // ...........................................................................................*.....................................................................................
        // smlsl2 v18.2d, v23.4s, v14.4s          // ...........................................................................................*.....................................................................................
        // ext v0.16b, v24.16b, v24.16b, #8       // ............................................................................................*....................................................................................
        // smlsl2 v26.2d, v8.4s, v14.4s           // ............................................................................................*....................................................................................
        // smsubl x21, w4, w11, x21               // ............................................................................................*....................................................................................
        // stp q13, q17, [x0, #160]               // ............................................................................................*....................................................................................
        // smsubl x28, w19, w12, x5               // .............................................................................................*...................................................................................
        // smlsl v26.2d, v8.2s, v14.2s            // .............................................................................................*...................................................................................
        // add v12.2d, v9.2d, v17.2d              // .............................................................................................*...................................................................................
        // str q19, [x0, #144]                    // .............................................................................................*...................................................................................
        // smlsl2 v26.2d, v0.4s, v15.4s           // ..............................................................................................*..................................................................................
        // ext v17.16b, v23.16b, v23.16b, #8      // ..............................................................................................*..................................................................................
        // smsubl x21, w29, w10, x21              // ..............................................................................................*..................................................................................
        // smlsl v26.2d, v0.2s, v15.2s            // ..............................................................................................*..................................................................................
        // add v13.2d, v2.2d, v13.2d              // ...............................................................................................*.................................................................................
        // ldp x23, x5, [x0, #304]                // ...............................................................................................*.................................................................................
        // smsubl x28, w2, w11, x28               // ...............................................................................................*.................................................................................
        // sub w8, w14, w8                        // ...............................................................................................*.................................................................................
        // smlsl v11.2d, v25.2s, v14.2s           // ................................................................................................*................................................................................
        // smsubl x16, w27, w11, x16              // ................................................................................................*................................................................................
        // sub w9, w25, w9                        // ................................................................................................*................................................................................
        // add v3.2d, v3.2d, v12.2d               // ................................................................................................*................................................................................
        // smlsl2 v11.2d, v25.4s, v15.4s          // .................................................................................................*...............................................................................
        // smsubl x24, w19, w8, x24               // .................................................................................................*...............................................................................
        // add v6.2d, v6.2d, v13.2d               // .................................................................................................*...............................................................................
        // smlsl2 v13.2d, v25.4s, v14.4s          // .................................................................................................*...............................................................................
        // add v4.2d, v5.2d, v4.2d                // ..................................................................................................*..............................................................................
        // smsubl x26, w19, w9, x26               // ..................................................................................................*..............................................................................
        // smlsl2 v26.2d, v17.4s, v16.4s          // ..................................................................................................*..............................................................................
        // smlsl2 v3.2d, v8.4s, v16.4s            // ..................................................................................................*..............................................................................
        // smsubl x16, w6, w10, x16               // ...................................................................................................*.............................................................................
        // smsubl x26, w2, w8, x26                // ...................................................................................................*.............................................................................
        // add v28.2d, v28.2d, v4.2d              // ...................................................................................................*.............................................................................
        // add x14, x5, x20                       // ...................................................................................................*.............................................................................
        // smlsl v13.2d, v24.2s, v14.2s           // ....................................................................................................*............................................................................
        // smsubl x25, w27, w13, x20              // ....................................................................................................*............................................................................
        // add x20, x23, x1                       // ....................................................................................................*............................................................................
        // smlsl v11.2d, v24.2s, v15.2s           // ....................................................................................................*............................................................................
        // smsubl x25, w6, w12, x25               // .....................................................................................................*...........................................................................
        // smsubl x13, w29, w13, x1               // .....................................................................................................*...........................................................................
        // smlsl2 v4.2d, v17.4s, v14.4s           // .....................................................................................................*...........................................................................
        // stp x25, x7, [x0, #456]                // .....................................................................................................*...........................................................................
        // ldp w1, w25, [x3, #40]                 // ......................................................................................................*..........................................................................
        // smsubl x7, w27, w12, x13               // ......................................................................................................*..........................................................................
        // ldp w12, w13, [x3, #136]               // ......................................................................................................*..........................................................................
        // smlsl v4.2d, v17.2s, v14.2s            // ......................................................................................................*..........................................................................
        // smsubl x14, w19, w11, x14              // .......................................................................................................*.........................................................................
        // smlsl2 v11.2d, v24.4s, v16.4s          // .......................................................................................................*.........................................................................
        // smsubl x14, w2, w10, x14               // .......................................................................................................*.........................................................................
        // smlsl2 v12.2d, v0.4s, v14.4s           // .......................................................................................................*.........................................................................
        // smsubl x19, w19, w10, x20              // ........................................................................................................*........................................................................
        // smlsl v12.2d, v0.2s, v14.2s            // ........................................................................................................*........................................................................
        // smsubl x20, w2, w9, x19                // ........................................................................................................*........................................................................
        // ldp w2, w19, [x3, #0]                  // ........................................................................................................*........................................................................
        // sub w12, w1, w12                       // .........................................................................................................*.......................................................................
        // smlsl v3.2d, v8.2s, v16.2s             // .........................................................................................................*.......................................................................
        // stp q4, q18, [x0, #112]                // .........................................................................................................*.......................................................................
        // sub w13, w25, w13                      // .........................................................................................................*.......................................................................
        // ldp w1, w25, [x3, #96]                 // ..........................................................................................................*......................................................................
        // add v14.4s, v20.4s, v14.4s             // ..........................................................................................................*......................................................................
        // smsubl x28, w4, w10, x28               // ..........................................................................................................*......................................................................
        // smlsl2 v13.2d, v24.4s, v15.4s          // ..........................................................................................................*......................................................................
        // add v24.4s, v30.4s, v24.4s             // ...........................................................................................................*.....................................................................
        // smlsl v13.2d, v23.2s, v15.2s           // ...........................................................................................................*.....................................................................
        // smsubl x7, w6, w11, x7                 // ...........................................................................................................*.....................................................................
        // smsubl x15, w29, w11, x15              // ...........................................................................................................*.....................................................................
        // smlsl v6.2d, v25.2s, v16.2s            // ............................................................................................................*....................................................................
        // smsubl x15, w27, w10, x15              // ............................................................................................................*....................................................................
        // ldp w10, w11, [x3, #24]                // ............................................................................................................*....................................................................
        // stp x16, x7, [x0, #440]                // ............................................................................................................*....................................................................
        // ldp w16, w7, [x3, #120]                // .............................................................................................................*...................................................................
        // smlsl v26.2d, v17.2s, v16.2s           // .............................................................................................................*...................................................................
        // sub w1, w2, w1                         // .............................................................................................................*...................................................................
        // smsubl x2, w4, w8, x20                 // .............................................................................................................*...................................................................
        // add v25.4s, v31.4s, v25.4s             // ..............................................................................................................*..................................................................
        // sub w20, w19, w25                      // ..............................................................................................................*..................................................................
        // smlsl2 v13.2d, v23.4s, v16.4s          // ..............................................................................................................*..................................................................
        // smsubl x19, w29, w9, x28               // ..............................................................................................................*..................................................................
        // ext v4.16b, v24.16b, v24.16b, #8       // ...............................................................................................................*.................................................................
        // smlsl2 v28.2d, v8.4s, v15.4s           // ...............................................................................................................*.................................................................
        // ext v18.16b, v25.16b, v25.16b, #8      // ...............................................................................................................*.................................................................
        // smlsl2 v12.2d, v17.4s, v15.4s          // ...............................................................................................................*.................................................................
        // ldp w25, w28, [x3, #112]               // ................................................................................................................*................................................................
        // smsubl x4, w4, w9, x14                 // ................................................................................................................*................................................................
        // smlsl v12.2d, v17.2s, v15.2s           // ................................................................................................................*................................................................
        // smsubl x21, w27, w9, x21               // ................................................................................................................*................................................................
        // smlsl v28.2d, v8.2s, v15.2s            // .................................................................................................................*...............................................................
        // sub w11, w11, w7                       // .................................................................................................................*...............................................................
        // add v15.4s, v21.4s, v15.4s             // .................................................................................................................*...............................................................
        // ldp w14, w7, [x3, #104]                // .................................................................................................................*...............................................................
        // sub w10, w10, w16                      // ..................................................................................................................*..............................................................
        // stp q26, q13, [x0, #48]                // ..................................................................................................................*..............................................................
        // smlsl v1.2d, v25.2s, v14.2s            // ..................................................................................................................*..............................................................
        // smsubl x15, w6, w9, x15                // ..................................................................................................................*..............................................................
        // ldp w16, w9, [x3, #16]                 // ...................................................................................................................*.............................................................
        // smlsl v11.2d, v23.2s, v16.2s           // ...................................................................................................................*.............................................................
        // smsubl x29, w29, w8, x4                // ...................................................................................................................*.............................................................
        // stp q12, q7, [x0, #80]                 // ...................................................................................................................*.............................................................
        // smlsl2 v19.2d, v18.4s, v14.4s          // ....................................................................................................................*............................................................
        // smsubl x21, w6, w8, x21                // ....................................................................................................................*............................................................
        // ldp w6, w4, [x3, #32]                  // ....................................................................................................................*............................................................
        // add v23.4s, v29.4s, v23.4s             // ....................................................................................................................*............................................................
        // smsubl x22, w1, w11, x22               // .....................................................................................................................*...........................................................
        // smlsl v10.2d, v25.2s, v15.2s           // .....................................................................................................................*...........................................................
        // smsubl x27, w27, w8, x19               // .....................................................................................................................*...........................................................
        // ldp x8, x19, [x0, #336]                // .....................................................................................................................*...........................................................
        // sub w9, w9, w28                        // ......................................................................................................................*..........................................................
        // sub w28, w16, w25                      // ......................................................................................................................*..........................................................
        // ldp w16, w25, [x3, #8]                 // ......................................................................................................................*..........................................................
        // ext v13.16b, v23.16b, v23.16b, #8      // ......................................................................................................................*..........................................................
        // stp x21, x15, [x0, #424]               // .......................................................................................................................*.........................................................
        // ldp w21, w15, [x3, #128]               // .......................................................................................................................*.........................................................
        // sub w25, w25, w7                       // .......................................................................................................................*.........................................................
        // sub w7, w16, w14                       // .......................................................................................................................*.........................................................
        // ldp x16, x14, [x0, #368]               // ........................................................................................................................*........................................................
        // smlsl2 v5.2d, v18.4s, v15.4s           // ........................................................................................................................*........................................................
        // smlsl v5.2d, v18.2s, v15.2s            // ........................................................................................................................*........................................................
        // smsubl x24, w20, w13, x24              // ........................................................................................................................*........................................................
        // smlsl2 v11.2d, v23.4s, v14.4s          // .........................................................................................................................*.......................................................
        // str q11, [x0, #32]                     // .........................................................................................................................*.......................................................
        // sub w4, w4, w15                        // .........................................................................................................................*.......................................................
        // smlsl v19.2d, v18.2s, v14.2s           // .........................................................................................................................*.......................................................
        // smsubl x15, w9, w13, x2                // ..........................................................................................................................*......................................................
        // sub w6, w6, w21                        // ..........................................................................................................................*......................................................
        // smlsl2 v6.2d, v25.4s, v14.4s           // ..........................................................................................................................*......................................................
        // smsubl x24, w28, w12, x24              // ..........................................................................................................................*......................................................
        // add v17.4s, v22.4s, v16.4s             // ...........................................................................................................................*.....................................................
        // smlsl2 v1.2d, v25.4s, v15.4s           // ...........................................................................................................................*.....................................................
        // smlsl2 v19.2d, v4.4s, v15.4s           // ...........................................................................................................................*.....................................................
        // smsubl x26, w28, w13, x26              // ...........................................................................................................................*.....................................................
        // ldp w2, w21, [x3, #72]                 // ............................................................................................................................*....................................................
        // smlsl2 v28.2d, v0.4s, v16.4s           // ............................................................................................................................*....................................................
        // ldp q8, q26, [x0, #-256]               // ............................................................................................................................*....................................................
        // smsubl x26, w9, w12, x26               // ............................................................................................................................*....................................................
        // smsubl x17, w1, w10, x17               // .............................................................................................................................*...................................................
        // smlsl v19.2d, v4.2s, v15.2s            // .............................................................................................................................*...................................................
        // smlsl v6.2d, v24.2s, v14.2s            // .............................................................................................................................*...................................................
        // smsubl x24, w9, w11, x24               // .............................................................................................................................*...................................................
        // smlsl2 v27.2d, v24.4s, v14.4s          // ..............................................................................................................................*..................................................
        // smsubl x27, w4, w13, x27               // ..............................................................................................................................*..................................................
        // str x27, [x0, #416]                    // ..............................................................................................................................*..................................................
        // smlsl v28.2d, v0.2s, v16.2s            // ..............................................................................................................................*..................................................
        // smsubl x24, w6, w10, x24               // ...............................................................................................................................*.................................................
        // smlsl v1.2d, v24.2s, v15.2s            // ...............................................................................................................................*.................................................
        // smsubl x26, w6, w11, x26               // ...............................................................................................................................*.................................................
        // smlsl2 v3.2d, v4.4s, v14.4s            // ...............................................................................................................................*.................................................
        // smsubl x24, w4, w25, x24               // ................................................................................................................................*................................................
        // smlsl v27.2d, v23.2s, v14.2s           // ................................................................................................................................*................................................
        // smsubl x27, w6, w12, x15               // ................................................................................................................................*................................................
        // smlsl2 v27.2d, v23.4s, v15.4s          // ................................................................................................................................*................................................
        // smlsl2 v6.2d, v24.4s, v15.4s           // .................................................................................................................................*...............................................
        // smsubl x27, w4, w11, x27               // .................................................................................................................................*...............................................
        // smlsl2 v9.2d, v18.4s, v17.4s           // .................................................................................................................................*...............................................
        // smsubl x15, w1, w12, x16               // .................................................................................................................................*...............................................
        // smsubl x16, w1, w13, x14               // ..................................................................................................................................*..............................................
        // smlsl2 v28.2d, v13.4s, v14.4s          // ..................................................................................................................................*..............................................
        // ldp q16, q12, [x0, #-160]              // ..................................................................................................................................*..............................................
        // smsubl x14, w6, w13, x29               // ..................................................................................................................................*..............................................
        // ldp x13, x29, [x0, #272]               // ...................................................................................................................................*.............................................
        // smlsl v28.2d, v13.2s, v14.2s           // ...................................................................................................................................*.............................................
        // stp q27, q28, [x0, #0]                 // ...................................................................................................................................*.............................................
        // smsubl x15, w20, w11, x15              // ...................................................................................................................................*.............................................
        // ldp q7, q11, [x0, #-224]               // ....................................................................................................................................*............................................
        // smlsl2 v19.2d, v13.4s, v17.4s          // ....................................................................................................................................*............................................
        // smsubl x16, w20, w12, x16              // ....................................................................................................................................*............................................
        // smlsl v19.2d, v13.2s, v17.2s           // ....................................................................................................................................*............................................
        // smsubl x11, w28, w11, x16              // .....................................................................................................................................*...........................................
        // smlsl v6.2d, v23.2s, v15.2s            // .....................................................................................................................................*...........................................
        // smsubl x16, w4, w12, x14               // .....................................................................................................................................*...........................................
        // ldp w12, w14, [x3, #24]                // .....................................................................................................................................*...........................................
        // stp x27, x16, [x0, #400]               // ......................................................................................................................................*..........................................
        // ldp x27, x16, [x0, #256]               // ......................................................................................................................................*..........................................
        // smsubl x15, w28, w10, x15              // ......................................................................................................................................*..........................................
        // smlsl2 v10.2d, v25.4s, v17.4s          // ......................................................................................................................................*..........................................
        // smsubl x11, w9, w10, x11               // .......................................................................................................................................*.........................................
        // smlsl2 v5.2d, v4.4s, v17.4s            // .......................................................................................................................................*.........................................
        // sub w12, w12, w2                       // .......................................................................................................................................*.........................................
        // smsubl x2, w20, w10, x22               // .......................................................................................................................................*.........................................
        // smlsl2 v6.2d, v23.4s, v17.4s           // ........................................................................................................................................*........................................
        // sub w22, w14, w21                      // ........................................................................................................................................*........................................
        // ldp x14, x21, [x0, #320]               // ........................................................................................................................................*........................................
        // smlsl2 v1.2d, v24.4s, v17.4s           // ........................................................................................................................................*........................................
        // smsubl x26, w4, w10, x26               // .........................................................................................................................................*.......................................
        // stp x24, x26, [x0, #384]               // .........................................................................................................................................*.......................................
        // ldp w10, w24, [x3, #80]                // .........................................................................................................................................*.......................................
        // ldp q0, q27, [x0, #-192]               // .........................................................................................................................................*.......................................
        // smsubl x26, w6, w25, x11               // ..........................................................................................................................................*......................................
        // smlsl v1.2d, v23.2s, v17.2s            // ..........................................................................................................................................*......................................
        // ldp q28, q23, [x0, #-288]              // ..........................................................................................................................................*......................................
        // smlsl v5.2d, v4.2s, v17.2s             // ..........................................................................................................................................*......................................
        // smsubl x11, w4, w7, x26                // ...........................................................................................................................................*.....................................
        // ldp w4, w26, [x3, #32]                 // ...........................................................................................................................................*.....................................
        // add x13, x13, x14                      // ...........................................................................................................................................*.....................................
        // smlsl v9.2d, v18.2s, v17.2s            // ...........................................................................................................................................*.....................................
        // smsubl x14, w9, w25, x15               // ............................................................................................................................................*....................................
        // add x15, x29, x21                      // ............................................................................................................................................*....................................
        // ldp x29, x21, [x0, #288]               // ............................................................................................................................................*....................................
        // smlsl v2.2d, v25.2s, v17.2s            // ............................................................................................................................................*....................................
        // smsubl x6, w6, w7, x14                 // .............................................................................................................................................*...................................
        // add x14, x6, x13                       // .............................................................................................................................................*...................................
        // add v16.2d, v8.2d, v16.2d              // .............................................................................................................................................*...................................
        // add x6, x11, x15                       // .............................................................................................................................................*...................................
        // smsubl x11, w20, w25, x17              // ..............................................................................................................................................*..................................
        // smlsl v10.2d, v24.2s, v17.2s           // ..............................................................................................................................................*..................................
        // smlsl v3.2d, v4.2s, v14.2s             // ..............................................................................................................................................*..................................
        // add v24.2d, v26.2d, v12.2d             // ..............................................................................................................................................*..................................
        // smsubl x17, w1, w25, x19               // ...............................................................................................................................................*.................................
        // str x6, [x0, #376]                     // ...............................................................................................................................................*.................................
        // ldp x19, x6, [x0, #240]                // ...............................................................................................................................................*.................................
        // smsubl x20, w20, w7, x17               // ...............................................................................................................................................*.................................
        // add v18.2d, v1.2d, v16.2d              // ................................................................................................................................................*................................
        // sub w17, w4, w10                       // ................................................................................................................................................*................................
        // ldp w4, w10, [x3, #8]                  // ................................................................................................................................................*................................
        // smlsl2 v3.2d, v13.4s, v15.4s           // ................................................................................................................................................*................................
        // sub w26, w26, w24                      // .................................................................................................................................................*...............................
        // smsubl x24, w28, w25, x2               // .................................................................................................................................................*...............................
        // ldp w25, w2, [x3, #56]                 // .................................................................................................................................................*...............................
        // smlsl v3.2d, v13.2s, v15.2s            // .................................................................................................................................................*...............................
        // stp q6, q3, [x0, #-32]                 // ..................................................................................................................................................*..............................
        // smsubl x9, w9, w7, x24                 // ..................................................................................................................................................*..............................
        // add x24, x19, x29                      // ..................................................................................................................................................*..............................
        // ldp w19, w29, [x3, #48]                // ..................................................................................................................................................*..............................
        // sub w10, w10, w2                       // ...................................................................................................................................................*.............................
        // sub w2, w4, w25                        // ...................................................................................................................................................*.............................
        // ldp w4, w25, [x3, #0]                  // ...................................................................................................................................................*.............................
        // smsubl x1, w1, w7, x8                  // ...................................................................................................................................................*.............................
        // add x8, x6, x21                        // ....................................................................................................................................................*............................
        // ldp q6, q25, [x0, #-320]               // ....................................................................................................................................................*............................
        // smsubl x6, w28, w7, x11                // ....................................................................................................................................................*............................
        // ldp w21, w28, [x3, #16]                // ....................................................................................................................................................*............................
        // ext v8.16b, v31.16b, v31.16b, #8       // .....................................................................................................................................................*...........................
        // add x7, x20, x8                        // .....................................................................................................................................................*...........................
        // ldp w11, w20, [x3, #64]                // .....................................................................................................................................................*...........................
        // add x1, x1, x24                        // .....................................................................................................................................................*...........................
        // add v17.2d, v19.2d, v24.2d             // ......................................................................................................................................................*..........................
        // smlsl v16.2d, v31.2s, v20.2s           // ......................................................................................................................................................*..........................
        // smlsl2 v16.2d, v31.4s, v21.4s          // ......................................................................................................................................................*..........................
        // smlsl2 v18.2d, v29.4s, v20.4s          // ......................................................................................................................................................*..........................
        // add v15.2d, v23.2d, v27.2d             // .......................................................................................................................................................*.........................
        // sub w4, w4, w19                        // .......................................................................................................................................................*.........................
        // sub w19, w25, w29                      // .......................................................................................................................................................*.........................
        // add x25, x27, x23                      // .......................................................................................................................................................*.........................
        // add x27, x16, x5                       // ........................................................................................................................................................*........................
        // add v13.2d, v28.2d, v0.2d              // ........................................................................................................................................................*........................
        // smsubl x29, w4, w2, x24                // ........................................................................................................................................................*........................
        // smlsl v16.2d, v30.2s, v21.2s           // ........................................................................................................................................................*........................
        // smsubl x24, w4, w10, x8                // .........................................................................................................................................................*.......................
        // ldp w23, w16, [x3, #88]                // .........................................................................................................................................................*.......................
        // ldp w5, w8, [x3, #40]                  // .........................................................................................................................................................*.......................
        // smsubl x24, w19, w2, x24               // .........................................................................................................................................................*.......................
        // stp x29, x24, [x0, #288]               // ..........................................................................................................................................................*......................
        // add x29, x6, x25                       // ..........................................................................................................................................................*......................
        // add v10.2d, v10.2d, v13.2d             // ..........................................................................................................................................................*......................
        // add x24, x9, x27                       // ..........................................................................................................................................................*......................
        // smlsl v13.2d, v31.2s, v21.2s           // ...........................................................................................................................................................*.....................
        // add v3.2d, v5.2d, v15.2d               // ...........................................................................................................................................................*.....................
        // smsubl x6, w4, w12, x25                // ...........................................................................................................................................................*.....................
        // smlsl2 v15.2d, v8.4s, v21.4s           // ...........................................................................................................................................................*.....................
        // smsubl x9, w19, w10, x6                // ............................................................................................................................................................*....................
        // add v14.2d, v6.2d, v7.2d               // ............................................................................................................................................................*....................
        // ext v4.16b, v30.16b, v30.16b, #8       // ............................................................................................................................................................*....................
        // smsubl x27, w4, w22, x27               // ............................................................................................................................................................*....................
        // smlsl2 v13.2d, v31.4s, v22.4s          // .............................................................................................................................................................*...................
        // sub w25, w28, w20                      // .............................................................................................................................................................*...................
        // sub w6, w21, w11                       // .............................................................................................................................................................*...................
        // smlsl2 v10.2d, v30.4s, v20.4s          // .............................................................................................................................................................*...................
        // smsubl x27, w19, w12, x27              // ..............................................................................................................................................................*..................
        // smsubl x28, w6, w2, x9                 // ..............................................................................................................................................................*..................
        // add v23.2d, v25.2d, v11.2d             // ..............................................................................................................................................................*..................
        // smsubl x27, w6, w10, x27               // ..............................................................................................................................................................*..................
        // smlsl v13.2d, v30.2s, v22.2s           // ...............................................................................................................................................................*.................
        // sub w20, w5, w23                       // ...............................................................................................................................................................*.................
        // smlsl2 v24.2d, v8.4s, v20.4s           // ...............................................................................................................................................................*.................
        // smsubl x27, w25, w2, x27               // ...............................................................................................................................................................*.................
        // smlsl v10.2d, v29.2s, v20.2s           // ................................................................................................................................................................*................
        // sub w21, w8, w16                       // ................................................................................................................................................................*................
        // add v9.2d, v9.2d, v23.2d               // ................................................................................................................................................................*................
        // smsubl x11, w4, w20, x13               // ................................................................................................................................................................*................
        // smlsl v15.2d, v8.2s, v21.2s            // .................................................................................................................................................................*...............
        // smsubl x9, w4, w21, x15                // .................................................................................................................................................................*...............
        // add v2.2d, v2.2d, v14.2d               // .................................................................................................................................................................*...............
        // smsubl x5, w19, w22, x11               // .................................................................................................................................................................*...............
        // smsubl x23, w19, w20, x9               // ..................................................................................................................................................................*..............
        // ext v28.16b, v29.16b, v29.16b, #8      // ..................................................................................................................................................................*..............
        // smlsl v24.2d, v8.2s, v20.2s            // ..................................................................................................................................................................*..............
        // smlsl2 v2.2d, v31.4s, v20.4s           // ....................................................................................................................................................................*............
        // smsubl x15, w6, w21, x7                // ..................................................................................................................................................................*..............
        // smsubl x8, w19, w21, x1                // .....................................................................................................................................................................*...........
        // smlsl2 v15.2d, v4.4s, v22.4s           // ...................................................................................................................................................................*.............
        // smsubl x16, w6, w12, x5                // ...................................................................................................................................................................*.............
        // smlsl2 v24.2d, v4.4s, v21.4s           // .....................................................................................................................................................................*...........
        // smlsl2 v9.2d, v4.4s, v20.4s            // .....................................................................................................................................................................*...........
        // smsubl x13, w6, w22, x23               // ...................................................................................................................................................................*.............
        // smlsl2 v16.2d, v30.4s, v22.4s          // ...................................................................................................................................................................*.............
        // smsubl x4, w6, w20, x8                 // .....................................................................................................................................................................*...........
        // smlsl v24.2d, v4.2s, v21.2s            // ......................................................................................................................................................................*..........
        // smsubl x11, w25, w10, x16              // ....................................................................................................................................................................*............
        // stp x28, x27, [x0, #304]               // ....................................................................................................................................................................*............
        // smsubl x9, w25, w22, x4                // ......................................................................................................................................................................*..........
        // smlsl v9.2d, v4.2s, v20.2s             // ......................................................................................................................................................................*..........
        // smlsl2 v23.2d, v8.4s, v22.4s           // ....................................................................................................................................................................*............
        // smsubl x7, w25, w12, x13               // ......................................................................................................................................................................*..........
        // smlsl v14.2d, v31.2s, v22.2s           // .......................................................................................................................................................................*.........
        // smsubl x16, w25, w21, x29              // .......................................................................................................................................................................*.........
        // smlsl2 v9.2d, v28.4s, v21.4s           // .......................................................................................................................................................................*.........
        // smsubl x28, w17, w2, x11               // .......................................................................................................................................................................*.........
        // smlsl v23.2d, v8.2s, v22.2s            // ........................................................................................................................................................................*........
        // stp q14, q23, [x0, #-224]              // ........................................................................................................................................................................*........
        // smsubl x15, w25, w20, x15              // ........................................................................................................................................................................*........
        // smsubl x19, w17, w10, x7               // ........................................................................................................................................................................*........
        // smlsl v9.2d, v28.2s, v21.2s            // .........................................................................................................................................................................*.......
        // smlsl v2.2d, v30.2s, v20.2s            // .........................................................................................................................................................................*.......
        // smsubl x1, w17, w12, x9                // .........................................................................................................................................................................*.......
        // smlsl2 v2.2d, v30.4s, v21.4s           // .........................................................................................................................................................................*.......
        // smsubl x15, w17, w22, x15              // ..........................................................................................................................................................................*......
        // smsubl x5, w17, w21, x24               // ..........................................................................................................................................................................*......
        // smlsl v2.2d, v29.2s, v21.2s            // ..........................................................................................................................................................................*......
        // smlsl2 v24.2d, v28.4s, v22.4s          // ..........................................................................................................................................................................*......
        // smsubl x23, w26, w2, x19               // ...........................................................................................................................................................................*.....
        // stp x28, x23, [x0, #320]               // ...........................................................................................................................................................................*.....
        // smlsl2 v3.2d, v28.4s, v20.4s           // ...........................................................................................................................................................................*.....
        // stp q18, q17, [x0, #-64]               // ...........................................................................................................................................................................*.....
        // smlsl v24.2d, v28.2s, v22.2s           // ............................................................................................................................................................................*....
        // smsubl x19, w26, w21, x14              // ............................................................................................................................................................................*....
        // str x19, [x0, #368]                    // ............................................................................................................................................................................*....
        // smsubl x21, w26, w10, x1               // ............................................................................................................................................................................*....
        // smlsl2 v2.2d, v29.4s, v22.4s           // .............................................................................................................................................................................*...
        // stp q2, q9, [x0, #-128]                // .............................................................................................................................................................................*...
        // smlsl2 v10.2d, v29.4s, v21.4s          // .............................................................................................................................................................................*...
        // smsubl x15, w26, w12, x15              // .............................................................................................................................................................................*...
        // stp x21, x15, [x0, #336]               // ..............................................................................................................................................................................*..
        // smsubl x16, w17, w20, x16              // ..............................................................................................................................................................................*..
        // smlsl v3.2d, v28.2s, v20.2s            // ..............................................................................................................................................................................*..
        // stp q10, q3, [x0, #-96]                // ..............................................................................................................................................................................*..
        // smsubl x17, w26, w20, x5               // ...............................................................................................................................................................................*.
        // smlsl v15.2d, v4.2s, v22.2s            // ...............................................................................................................................................................................*.
        // stp q13, q15, [x0, #-192]              // ...............................................................................................................................................................................*.
        // smsubl x16, w26, w22, x16              // ...............................................................................................................................................................................*.
        // stp x16, x17, [x0, #352]               // ................................................................................................................................................................................*
        // smlsl v16.2d, v29.2s, v22.2s           // ................................................................................................................................................................................*
        // stp q16, q24, [x0, #-160]              // ................................................................................................................................................................................*

slothy_zone40_end:
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
.text
.p2align 5
.Lwk_local_difference_pack:
    stp x19, x20, [sp, #-32]!
    str x21, [sp, #16]
    mov x19, x4
    ldr q17, [x19, #128]
    mov x20, x3
    ldr q16, [x20, #128]
    sub x3, x0, #512
    ldr q0, [x20, #272]
    adr x21, .Lwk_difference_radix
    ldp q30, q31, [x21]
    ldr q1, [x19, #272]
    mov x4, #0
    mov x9, #0
    mov x10, #0
    sub x29, x1, #1, lsl #12
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    mov x12, #0
    add x28, x29, #560
    ldp x5, x26, [x28, #0]
    ldr q2, [x20, #416]
    sub x5, x5, x6
    ldr q3, [x19, #416]
    add x6, x6, x12, lsl #1
    movi v4.4s, #0
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    ldr q5, [x19, #704]
    sub x5, x26, x6
    ldr q6, [x20, #704]
    sub v16.4s, v16.4s, v17.4s
    srshl v7.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q16, [x19, #848]
    ldr q17, [x20, #848]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #16]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #32]
    ldp x7, x17, [x3, #0]
    sub v8.4s, v0.4s, v1.4s
    srshl v9.4s, v8.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q10, [x19, #992]
    sub x8, x5, x11
    ldr q11, [x20, #992]
    sub v12.4s, v2.4s, v3.4s
    srshl v3.4s, v12.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    movi v13.4s, #0
    sub x5, x26, x6
    ldr q14, [x20, #0]
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #0]
    sub x9, x5, x12
    sub v15.4s, v5.4s, v6.4s
    srshl v5.4s, v15.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    sub v16.4s, v16.4s, v17.4s
    srshl v6.4s, v16.4s, v30.4s
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #57
    adds x7, x7, x4
    ubfx x4, x10, #7, #50
    ldr q17, [x20, #144]
    sub v16.4s, v10.4s, v11.4s
    srshl v18.4s, v16.4s, v30.4s
    add x10, x15, x10, asr #57
    ldr q19, [x19, #144]
    orr x4, x4, x10, lsl #50
    adcs x17, x17, x4
    ubfx x4, x10, #14, #43
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    sub v16.4s, v14.4s, v24.4s
    srshl v8.4s, v16.4s, v30.4s
    ext v25.16b, v4.16b, v8.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q20, [x20, #288]
    sub x8, x5, x11
    ldr q24, [x19, #288]
    add v0.4s, v16.4s, v25.4s
    mls v0.4s, v8.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v17.4s, v17.4s, v19.4s
    srshl v21.4s, v17.4s, v30.4s
    ext v25.16b, v7.16b, v21.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    ldr q19, [x20, #432]
    ldr q22, [x19, #432]
    add v1.4s, v17.4s, v25.4s
    mls v1.4s, v21.4s, v31.4s
    stp x7, x17, [x3, #0]
    ldp x7, x17, [x3, #16]
    adcs x7, x7, x4
    ubfx x4, x10, #21, #36
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    sub v23.4s, v20.4s, v24.4s
    srshl v10.4s, v23.4s, v30.4s
    ext v25.16b, v9.16b, v10.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v2.4s, v23.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #64]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    str q0, [x20, #0]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    sub v19.4s, v19.4s, v22.4s
    srshl v11.4s, v19.4s, v30.4s
    ext v25.16b, v3.16b, v11.16b, #12
    adcs x17, x17, x4
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    add v3.4s, v19.4s, v25.4s
    mls v3.4s, v11.4s, v31.4s
    str q1, [x20, #144]
    sub v26.4s, v1.4s, v0.4s
    ldr q16, [x19, #576]
    ldr q24, [x20, #576]
    sub v22.4s, v3.4s, v2.4s
    sub v23.4s, v2.4s, v0.4s
    sub v27.4s, v3.4s, v1.4s
    sub x5, x5, x6
    sub v25.4s, v22.4s, v26.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x20, #288]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    stp x7, x17, [x3, #16]
    ldp x7, x17, [x3, #32]
    adcs x7, x7, x4
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x17, x17, x4
    ubfx x4, x10, #42, #15
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q17, [x19, #720]
    ldr q28, [x20, #720]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #80]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    sub v16.4s, v16.4s, v24.4s
    srshl v12.4s, v16.4s, v30.4s
    ext v29.16b, v13.16b, v12.16b, #12
    sub x5, x5, x6
    stp x7, x17, [x3, #32]
    ldp x7, x17, [x3, #48]
    adcs x7, x7, x4
    ubfx x4, x10, #49, #8
    add x6, x6, x12, lsl #1
    str q3, [x20, #432]
    sub x8, x5, x11
    add v16.4s, v16.4s, v29.4s
    mls v16.4s, v12.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v0.4s, v0.4s, v16.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #192]
    str q26, [x20, #1152]
    str q22, [x20, #1296]
    add x10, x13, x10, asr #57
    str q23, [x20, #1440]
    sub v17.4s, v17.4s, v28.4s
    srshl v13.4s, v17.4s, v30.4s
    ext v15.16b, v5.16b, v13.16b, #12
    orr x4, x4, x10, lsl #8
    ldr q14, [x19, #864]
    adcs x17, x17, x4
    str q27, [x20, #1584]
    ldr q24, [x20, #864]
    ubfx x4, x10, #56, #1
    str q25, [x20, #1728]
    add x10, x14, x10, asr #57
    add v17.4s, v17.4s, v15.4s
    mls v17.4s, v13.4s, v31.4s
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub x5, x5, x6
    addp v1.4s, v1.4s, v17.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q16, [x20, #576]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    ldr q19, [x19, #1008]
    sub x5, x26, x6
    ldr q4, [x20, #1008]
    add x6, x6, x11, lsl #1
    str q0, [x25, #0]
    sub v7.4s, v14.4s, v24.4s
    srshl v14.4s, v7.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    sub x9, x5, x12
    stp x7, x17, [x3, #48]
    ldp x7, x17, [x3, #64]
    adcs x7, x7, x4
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x17, x17, x4
    ubfx x4, x10, #13, #44
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    add v20.4s, v7.4s, v25.4s
    mls v20.4s, v14.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    addp v2.4s, v2.4s, v20.4s
    stp x7, x17, [x3, #64]
    ldp x7, x17, [x3, #80]
    str q17, [x20, #720]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #128]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    sub v19.4s, v19.4s, v4.4s
    srshl v15.4s, v19.4s, v30.4s
    ext v25.16b, v18.16b, v15.16b, #12
    str q1, [x25, #144]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #44
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v15.4s, v31.4s
    adcs x7, x7, x4
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x17, x17, x4
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    addp v3.4s, v3.4s, v19.4s
    str q20, [x20, #864]
    sub v9.4s, v17.4s, v16.4s
    sub x5, x5, x6
    sub v22.4s, v19.4s, v20.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x25, #288]
    sub v23.4s, v20.4s, v16.4s
    sub v24.4s, v19.4s, v17.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    sub v25.4s, v22.4s, v9.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x7, x17, [x3, #80]
    ldp x7, x17, [x3, #96]
    adcs x7, x7, x4
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x17, x17, x4
    ubfx x4, x10, #41, #16
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    str q19, [x20, #1008]
    add x28, x2, #576
    ldp x5, x26, [x28, #-432]
    sub v29.4s, v1.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #16]
    sub x8, x5, x11
    ldr q26, [x19, #16]
    sub v28.4s, v3.4s, v2.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    stp x7, x17, [x3, #96]
    ldp x7, x17, [x3, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q3, [x25, #432]
    sub x9, x5, x12
    sub v5.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-416]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    add x10, x13, x10, asr #57
    sub v27.4s, v3.4s, v1.4s
    orr x4, x4, x10, lsl #16
    ldr q17, [x20, #160]
    adcs x7, x7, x4
    ubfx x4, x10, #48, #9
    ldr q6, [x19, #160]
    str q9, [x20, #1872]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #9
    str q22, [x20, #2016]
    adcs x17, x17, x4
    str q23, [x20, #2160]
    ubfx x4, x10, #55, #2
    str q24, [x20, #2304]
    sub v16.4s, v16.4s, v26.4s
    srshl v0.4s, v16.4s, v30.4s
    ext v7.16b, v8.16b, v0.16b, #12
    add x10, x15, x10, asr #57
    str q25, [x20, #2448]
    bfi x4, x10, #2, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #59
    ldr q18, [x20, #304]
    str q29, [x25, #576]
    add v8.4s, v16.4s, v7.4s
    mls v8.4s, v0.4s, v31.4s
    sub x5, x5, x6
    ldr q24, [x19, #304]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q28, [x25, #720]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub v17.4s, v17.4s, v6.4s
    srshl v1.4s, v17.4s, v30.4s
    ext v25.16b, v21.16b, v1.16b, #12
    sub x5, x26, x6
    str q5, [x25, #864]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q19, [x20, #448]
    ldr q4, [x19, #448]
    add v9.4s, v17.4s, v25.4s
    mls v9.4s, v1.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-400]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    str q27, [x25, #1008]
    stp x7, x17, [x3, #112]
    ldp x7, x17, [x3, #128]
    adcs x7, x7, x4
    ubfx x4, x10, #5, #52
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v18.4s, v18.4s, v24.4s
    srshl v2.4s, v18.4s, v30.4s
    ext v25.16b, v10.16b, v2.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    add v10.4s, v18.4s, v25.4s
    mls v10.4s, v2.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q8, [x20, #16]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    ldp x5, x26, [x28, #-384]
    sub v19.4s, v19.4s, v4.4s
    srshl v3.4s, v19.4s, v30.4s
    ext v25.16b, v11.16b, v3.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x17, x17, x4
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    ubfx x4, x10, #12, #45
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #45
    str q9, [x20, #160]
    ldr q16, [x19, #592]
    sub v21.4s, v9.4s, v8.4s
    ldr q24, [x20, #592]
    sub v22.4s, v11.4s, v10.4s
    sub v23.4s, v10.4s, v8.4s
    sub v20.4s, v11.4s, v9.4s
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q10, [x20, #304]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    stp x7, x17, [x3, #128]
    ldp x7, x17, [x3, #144]
    adcs x7, x7, x4
    ubfx x4, x10, #19, #38
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x17, x17, x4
    ubfx x4, x10, #26, #31
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #31
    ldr q17, [x19, #736]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q26, [x20, #736]
    sub x9, x5, x12
    sub v16.4s, v16.4s, v24.4s
    srshl v4.4s, v16.4s, v30.4s
    ext v29.16b, v12.16b, v4.16b, #12
    str q11, [x20, #448]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-368]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    add v16.4s, v16.4s, v29.4s
    mls v16.4s, v4.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp x7, x17, [x3, #144]
    ldp x7, x17, [x3, #160]
    adcs x7, x7, x4
    ubfx x4, x10, #33, #24
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    addp v8.4s, v8.4s, v16.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x20, #1168]
    str q22, [x20, #1312]
    str q23, [x20, #1456]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-352]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    ldr q18, [x19, #880]
    sub v17.4s, v17.4s, v26.4s
    srshl v5.4s, v17.4s, v30.4s
    ext v7.16b, v13.16b, v5.16b, #12
    str q20, [x20, #1600]
    ldr q24, [x20, #880]
    add x10, x13, x10, asr #57
    str q25, [x20, #1744]
    orr x4, x4, x10, lsl #24
    adcs x17, x17, x4
    add v17.4s, v17.4s, v7.4s
    mls v17.4s, v5.4s, v31.4s
    ubfx x4, x10, #40, #17
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v9.4s, v9.4s, v17.4s
    str q16, [x20, #592]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q19, [x19, #1024]
    ldr q28, [x20, #1024]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str q8, [x25, #16]
    sub v18.4s, v18.4s, v24.4s
    srshl v6.4s, v18.4s, v30.4s
    ext v25.16b, v14.16b, v6.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v6.4s, v31.4s
    stp x7, x17, [x3, #160]
    ldp x7, x17, [x3, #176]
    adcs x7, x7, x4
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x17, x17, x4
    ubfx x4, x10, #54, #3
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-336]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    addp v10.4s, v10.4s, v18.4s
    str q17, [x20, #736]
    stp x7, x17, [x3, #176]
    ldp x7, x17, [x3, #192]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v19.4s, v19.4s, v28.4s
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    str q9, [x25, #160]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-320]
    add x16, x6, x8, asr #28
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v7.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x7, x7, x4
    ubfx x4, x10, #4, #53
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #53
    addp v11.4s, v11.4s, v19.4s
    adcs x17, x17, x4
    ubfx x4, x10, #11, #46
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q18, [x20, #880]
    sub v21.4s, v17.4s, v16.4s
    sub v22.4s, v19.4s, v18.4s
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q10, [x25, #304]
    sub v23.4s, v18.4s, v16.4s
    sub v24.4s, v19.4s, v17.4s
    sub x5, x5, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q19, [x20, #1024]
    stp x7, x17, [x3, #192]
    ldp x7, x17, [x3, #208]
    adcs x7, x7, x4
    ubfx x4, x10, #18, #39
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x17, x17, x4
    ubfx x4, x10, #25, #32
    ldr q16, [x20, #32]
    sub v27.4s, v9.4s, v8.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-304]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldr q12, [x19, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v29.4s, v11.4s, v10.4s
    str q11, [x25, #448]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    stp x7, x17, [x3, #208]
    ldp x7, x17, [x3, #224]
    sub x5, x26, x6
    sub v26.4s, v10.4s, v8.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-288]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    sub v13.4s, v11.4s, v9.4s
    ldr q17, [x20, #176]
    ldr q20, [x19, #176]
    add x10, x13, x10, asr #57
    str q21, [x20, #1888]
    orr x4, x4, x10, lsl #32
    str q22, [x20, #2032]
    adcs x7, x7, x4
    str q23, [x20, #2176]
    ubfx x4, x10, #32, #25
    sub v16.4s, v16.4s, v12.4s
    srshl v8.4s, v16.4s, v30.4s
    ext v14.16b, v0.16b, v8.16b, #12
    add x10, x14, x10, asr #57
    str q24, [x20, #2320]
    orr x4, x4, x10, lsl #25
    str q25, [x20, #2464]
    adcs x17, x17, x4
    ubfx x4, x10, #39, #18
    add x10, x15, x10, asr #57
    add v0.4s, v16.4s, v14.4s
    mls v0.4s, v8.4s, v31.4s
    orr x4, x4, x10, lsl #18
    ldr q18, [x20, #320]
    str q27, [x25, #592]
    ldr q24, [x19, #320]
    str q29, [x25, #736]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v20.4s
    srshl v9.4s, v17.4s, v30.4s
    ext v25.16b, v1.16b, v9.16b, #12
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q26, [x25, #880]
    ldr q19, [x20, #464]
    str q13, [x25, #1024]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    ldr q28, [x19, #464]
    add v1.4s, v17.4s, v25.4s
    mls v1.4s, v9.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x7, x17, [x3, #224]
    ldp x7, x17, [x3, #240]
    adcs x7, x7, x4
    ubfx x4, x10, #46, #11
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x17, x17, x4
    ubfx x4, x10, #53, #4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-272]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v18.4s, v18.4s, v24.4s
    srshl v10.4s, v18.4s, v30.4s
    ext v25.16b, v2.16b, v10.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    str q0, [x20, #32]
    stp x7, x17, [x3, #240]
    ldp x7, x17, [x3, #256]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub v19.4s, v19.4s, v28.4s
    srshl v11.4s, v19.4s, v30.4s
    ext v25.16b, v3.16b, v11.16b, #12
    sub x9, x5, x12
    add v3.4s, v19.4s, v25.4s
    mls v3.4s, v11.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-256]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    ldr q16, [x19, #608]
    add x10, x13, x10, asr #57
    sub v21.4s, v1.4s, v0.4s
    bfi x4, x10, #4, #57
    str q1, [x20, #176]
    add x10, x14, x10, asr #57
    ldr q24, [x20, #608]
    sub v22.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #61
    sub v23.4s, v2.4s, v0.4s
    adcs x7, x7, x4
    sub v15.4s, v3.4s, v1.4s
    ubfx x4, x10, #3, #54
    add x10, x15, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #54
    adcs x17, x17, x4
    ubfx x4, x10, #10, #47
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #47
    str q2, [x20, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q17, [x19, #752]
    ldr q12, [x20, #752]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub v16.4s, v16.4s, v24.4s
    srshl v14.4s, v16.4s, v30.4s
    ext v27.16b, v4.16b, v14.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q3, [x20, #464]
    add v16.4s, v16.4s, v27.4s
    mls v16.4s, v14.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-240]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    stp x7, x17, [x3, #256]
    ldp x7, x17, [x3, #272]
    adcs x7, x7, x4
    ubfx x4, x10, #17, #40
    addp v0.4s, v0.4s, v16.4s
    str q21, [x20, #1184]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    str q22, [x20, #1328]
    sub x5, x26, x6
    str q23, [x20, #1472]
    add x6, x6, x11, lsl #1
    ldr q18, [x19, #896]
    sub x9, x5, x12
    str q15, [x20, #1616]
    ldr q24, [x20, #896]
    sub v17.4s, v17.4s, v12.4s
    srshl v13.4s, v17.4s, v30.4s
    ext v29.16b, v5.16b, v13.16b, #12
    str q25, [x20, #1760]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-224]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    add v17.4s, v17.4s, v29.4s
    mls v17.4s, v13.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x17, x17, x4
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    addp v1.4s, v1.4s, v17.4s
    str q16, [x20, #608]
    ldr q19, [x19, #1040]
    str q0, [x25, #32]
    ldr q20, [x20, #1040]
    sub v18.4s, v18.4s, v24.4s
    srshl v26.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v26.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v26.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    stp x7, x17, [x3, #272]
    ldp x7, x17, [x3, #288]
    adcs x7, x7, x4
    ubfx x4, x10, #31, #26
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x17, x17, x4
    ubfx x4, x10, #38, #19
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #19
    str q17, [x20, #752]
    addp v2.4s, v2.4s, v18.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-208]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp x7, x17, [x3, #288]
    ldp x7, x17, [x3, #304]
    adcs x7, x7, x4
    ubfx x4, x10, #45, #12
    sub x8, x5, x11
    str q1, [x25, #176]
    sub v19.4s, v19.4s, v20.4s
    srshl v15.4s, v19.4s, v30.4s
    ext v25.16b, v7.16b, v15.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v15.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-192]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    add x10, x13, x10, asr #57
    addp v3.4s, v3.4s, v19.4s
    orr x4, x4, x10, lsl #12
    adcs x17, x17, x4
    ubfx x4, x10, #52, #5
    str q18, [x20, #896]
    add x10, x14, x10, asr #57
    sub v21.4s, v17.4s, v16.4s
    bfi x4, x10, #5, #57
    add x10, x15, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #62
    sub v23.4s, v18.4s, v16.4s
    str q2, [x25, #320]
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q19, [x20, #1040]
    sub x9, x5, x12
    ldr q16, [x20, #48]
    sub v28.4s, v1.4s, v0.4s
    stp x7, x17, [x3, #304]
    ldp x7, x17, [x3, #320]
    adcs x7, x7, x4
    ubfx x4, x10, #2, #55
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x17, x17, x4
    ubfx x4, x10, #9, #48
    ldr q4, [x19, #48]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-176]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    sub x5, x5, x6
    str q3, [x25, #464]
    sub v27.4s, v3.4s, v2.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v12.4s, v2.4s, v0.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q17, [x20, #192]
    stp x7, x17, [x3, #320]
    ldp x7, x17, [x3, #336]
    sub x9, x5, x12
    sub v5.4s, v3.4s, v1.4s
    ldr q29, [x19, #192]
    str q21, [x20, #1904]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-160]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    str q22, [x20, #2048]
    str q23, [x20, #2192]
    add x10, x13, x10, asr #57
    sub v16.4s, v16.4s, v4.4s
    srshl v0.4s, v16.4s, v30.4s
    ext v6.16b, v8.16b, v0.16b, #12
    orr x4, x4, x10, lsl #48
    str q24, [x20, #2336]
    adcs x7, x7, x4
    str q25, [x20, #2480]
    ubfx x4, x10, #16, #41
    add x10, x14, x10, asr #57
    add v8.4s, v16.4s, v6.4s
    mls v8.4s, v0.4s, v31.4s
    orr x4, x4, x10, lsl #41
    adcs x17, x17, x4
    ldr q18, [x20, #336]
    str q28, [x25, #608]
    ubfx x4, x10, #23, #34
    ldr q24, [x19, #336]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #34
    str q27, [x25, #752]
    sub v17.4s, v17.4s, v29.4s
    srshl v1.4s, v17.4s, v30.4s
    ext v25.16b, v9.16b, v1.16b, #12
    str q12, [x25, #896]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q19, [x20, #480]
    ldr q20, [x19, #480]
    add v9.4s, v17.4s, v25.4s
    mls v9.4s, v1.4s, v31.4s
    sub x8, x5, x11
    str q5, [x25, #1040]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v18.4s, v18.4s, v24.4s
    srshl v2.4s, v18.4s, v30.4s
    ext v25.16b, v10.16b, v2.16b, #12
    stp x7, x17, [x3, #336]
    ldp x7, x17, [x3, #352]
    adcs x7, x7, x4
    ubfx x4, x10, #30, #27
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x17, x17, x4
    ubfx x4, x10, #37, #20
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-144]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    add v10.4s, v18.4s, v25.4s
    mls v10.4s, v2.4s, v31.4s
    str q8, [x20, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    stp x7, x17, [x3, #352]
    ldp x7, x17, [x3, #368]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub v19.4s, v19.4s, v20.4s
    srshl v3.4s, v19.4s, v30.4s
    ext v25.16b, v11.16b, v3.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    ldr q16, [x19, #624]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-128]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    str q9, [x20, #192]
    sub v21.4s, v9.4s, v8.4s
    ldr q24, [x20, #624]
    sub v22.4s, v11.4s, v10.4s
    add x10, x13, x10, asr #57
    sub v23.4s, v10.4s, v8.4s
    orr x4, x4, x10, lsl #20
    sub v7.4s, v11.4s, v9.4s
    adcs x7, x7, x4
    sub v25.4s, v22.4s, v21.4s
    ubfx x4, x10, #44, #13
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x17, x17, x4
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    str q10, [x20, #336]
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #63
    sub x5, x5, x6
    ldr q17, [x19, #768]
    add x6, x6, x12, lsl #1
    ldr q4, [x20, #768]
    sub x8, x5, x11
    sub v16.4s, v16.4s, v24.4s
    srshl v6.4s, v16.4s, v30.4s
    ext v28.16b, v14.16b, v6.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    str q11, [x20, #480]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    add v16.4s, v16.4s, v28.4s
    mls v16.4s, v6.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-112]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    addp v8.4s, v8.4s, v16.4s
    sub x5, x5, x6
    stp x7, x17, [x3, #368]
    ldp x7, x17, [x3, #384]
    adcs x7, x7, x4
    ubfx x4, x10, #1, #56
    str q21, [x20, #1200]
    add x6, x6, x12, lsl #1
    str q22, [x20, #1344]
    sub x8, x5, x11
    str q23, [x20, #1488]
    ldr q18, [x19, #912]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    str q7, [x20, #1632]
    ldr q24, [x20, #912]
    sub v17.4s, v17.4s, v4.4s
    srshl v5.4s, v17.4s, v30.4s
    ext v27.16b, v13.16b, v5.16b, #12
    sub x5, x26, x6
    str q25, [x20, #1776]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v17.4s, v17.4s, v27.4s
    mls v17.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-96]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x17, x17, x4
    ubfx x4, x10, #8, #49
    addp v9.4s, v9.4s, v17.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    str q16, [x20, #624]
    ldr q19, [x19, #1056]
    sub v18.4s, v18.4s, v24.4s
    srshl v29.4s, v18.4s, v30.4s
    ext v25.16b, v26.16b, v29.16b, #12
    ldr q24, [x20, #1056]
    str q8, [x25, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v29.4s, v31.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x26, x6
    stp x7, x17, [x3, #384]
    ldp x7, x17, [x3, #400]
    adcs x7, x7, x4
    ubfx x4, x10, #15, #42
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x17, x17, x4
    ubfx x4, x10, #22, #35
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #35
    add x6, x6, x11, lsl #1
    str q17, [x20, #768]
    sub x9, x5, x12
    addp v10.4s, v10.4s, v18.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-80]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    sub x5, x5, x6
    str q9, [x25, #192]
    add x6, x6, x12, lsl #1
    sub v19.4s, v19.4s, v24.4s
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    stp x7, x17, [x3, #400]
    ldp x7, x17, [x3, #416]
    adcs x7, x7, x4
    ubfx x4, x10, #29, #28
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v7.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-64]
    add x16, x6, x8, asr #28
    addp v11.4s, v11.4s, v19.4s
    add x10, x13, x10, asr #57
    str q18, [x20, #912]
    orr x4, x4, x10, lsl #28
    sub v21.4s, v17.4s, v16.4s
    adcs x17, x17, x4
    sub v22.4s, v19.4s, v18.4s
    ubfx x4, x10, #36, #21
    add x10, x14, x10, asr #57
    sub v23.4s, v18.4s, v16.4s
    orr x4, x4, x10, lsl #21
    sub v24.4s, v19.4s, v17.4s
    str q10, [x25, #336]
    sub v25.4s, v22.4s, v21.4s
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1056]
    sub x8, x5, x11
    sub v12.4s, v9.4s, v8.4s
    ldr q16, [x20, #64]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ldr q20, [x19, #64]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    stp x7, x17, [x3, #416]
    ldp x7, x17, [x3, #432]
    adcs x7, x7, x4
    ubfx x4, x10, #43, #14
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x17, x17, x4
    ubfx x4, x10, #50, #7
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #7
    sub x9, x5, x12
    str q11, [x25, #480]
    sub v14.4s, v11.4s, v10.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-48]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    sub v28.4s, v10.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q17, [x20, #208]
    sub x8, x5, x11
    ldr q4, [x19, #208]
    stp x7, x17, [x3, #432]
    ldp x7, x17, [x3, #448]
    adcs x7, x7, x4
    mov x4, #0
    str q21, [x20, #1920]
    sub v21.4s, v11.4s, v9.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    str q22, [x20, #2064]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q23, [x20, #2208]
    sub x9, x5, x12
    str q24, [x20, #2352]
    sub v16.4s, v16.4s, v20.4s
    srshl v8.4s, v16.4s, v30.4s
    ext v13.16b, v0.16b, v8.16b, #12
    str q25, [x20, #2496]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-32]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    ldr q18, [x20, #352]
    add v0.4s, v16.4s, v13.4s
    mls v0.4s, v8.4s, v31.4s
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    str q12, [x25, #624]
    add x10, x14, x10, asr #57
    ldr q24, [x19, #352]
    orr x4, x4, x10, lsl #57
    adcs x17, x17, x4
    ubfx x4, x10, #7, #50
    str q14, [x25, #768]
    add x10, x15, x10, asr #57
    sub v17.4s, v17.4s, v4.4s
    srshl v9.4s, v17.4s, v30.4s
    ext v25.16b, v1.16b, v9.16b, #12
    orr x4, x4, x10, lsl #50
    str q28, [x25, #912]
    ldr q19, [x20, #496]
    add v1.4s, v17.4s, v25.4s
    mls v1.4s, v9.4s, v31.4s
    ldr q27, [x19, #496]
    str q21, [x25, #1056]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v18.4s, v18.4s, v24.4s
    srshl v10.4s, v18.4s, v30.4s
    ext v25.16b, v2.16b, v10.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    stp x7, x17, [x3, #448]
    ldp x7, x17, [x3, #464]
    adcs x7, x7, x4
    ubfx x4, x10, #14, #43
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x17, x17, x4
    ubfx x4, x10, #21, #36
    str q0, [x20, #64]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #-16]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v19.4s, v19.4s, v27.4s
    srshl v11.4s, v19.4s, v30.4s
    ext v25.16b, v3.16b, v11.16b, #12
    sub x8, x5, x11
    stp x7, x17, [x3, #464]
    ldp x7, x17, [x3, #480]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    add v3.4s, v19.4s, v25.4s
    mls v3.4s, v11.4s, v31.4s
    ldr q16, [x19, #640]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #640]
    str q1, [x20, #208]
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    sub v22.4s, v3.4s, v2.4s
    sub v23.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #0]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    sub v26.4s, v3.4s, v1.4s
    sub v25.4s, v22.4s, v21.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x7, x7, x4
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    str q2, [x20, #352]
    adcs x17, x17, x4
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    ldr q17, [x19, #784]
    sub v16.4s, v16.4s, v24.4s
    srshl v12.4s, v16.4s, v30.4s
    ext v15.16b, v6.16b, v12.16b, #12
    ldr q24, [x20, #784]
    str q3, [x20, #496]
    sub x5, x5, x6
    add v16.4s, v16.4s, v15.4s
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q21, [x20, #1216]
    sub x9, x5, x12
    addp v0.4s, v0.4s, v16.4s
    str q22, [x20, #1360]
    str q23, [x20, #1504]
    stp x7, x17, [x3, #480]
    ldp x7, x17, [x3, #496]
    adcs x7, x7, x4
    ubfx x4, x10, #42, #15
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x17, x17, x4
    cset x24, cs
    ubfx x4, x10, #49, #8
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #16]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    str q26, [x20, #1648]
    ldr q18, [x19, #928]
    ldr q20, [x20, #928]
    sub x5, x5, x6
    str q25, [x20, #1792]
    add x6, x6, x12, lsl #1
    sub v17.4s, v17.4s, v24.4s
    srshl v13.4s, v17.4s, v30.4s
    ext v25.16b, v5.16b, v13.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v13.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    stp x7, x17, [x3, #496]
    ldp x7, x17, [x3, #0]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    addp v1.4s, v1.4s, v17.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #8
    str q16, [x20, #640]
    adcs x7, x7, x4
    sub v18.4s, v18.4s, v20.4s
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v29.16b, v14.16b, #12
    ldr q19, [x19, #1072]
    str q0, [x25, #64]
    ldr q24, [x20, #1072]
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v14.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q17, [x20, #784]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    addp v2.4s, v2.4s, v18.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x17, x17, x4
    str q1, [x25, #208]
    sub v19.4s, v19.4s, v24.4s
    srshl v15.4s, v19.4s, v30.4s
    ext v25.16b, v7.16b, v15.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    sub x8, x5, x11
    stp x7, x17, [x0, #0]
    ldp x7, x17, [x3, #16]
    adcs x7, x7, x4
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v15.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v3.4s, v3.4s, v19.4s
    str q18, [x20, #928]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    ldp x5, x26, [x28, #64]
    sub v21.4s, v17.4s, v16.4s
    sub v22.4s, v19.4s, v18.4s
    add x10, x13, x10, asr #57
    sub v23.4s, v18.4s, v16.4s
    orr x4, x4, x10, lsl #44
    adcs x17, x17, x4
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    str q2, [x25, #352]
    str q19, [x20, #1072]
    sub v4.4s, v1.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #80]
    sub x8, x5, x11
    ldr q28, [x19, #80]
    str q3, [x25, #496]
    sub v27.4s, v3.4s, v2.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub x5, x26, x6
    stp x7, x17, [x0, #16]
    ldp x7, x17, [x3, #32]
    adcs x7, x7, x4
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v6.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #80]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    str q21, [x20, #1936]
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x17, x17, x4
    ldr q17, [x20, #224]
    sub x5, x5, x6
    ldr q26, [x19, #224]
    sub v21.4s, v3.4s, v1.4s
    add x6, x6, x12, lsl #1
    str q22, [x20, #2080]
    sub x8, x5, x11
    str q23, [x20, #2224]
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    stp x7, x17, [x0, #32]
    ldp x7, x17, [x3, #48]
    adcs x7, x7, x4
    str q24, [x20, #2368]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    str q25, [x20, #2512]
    str x4, [x0, #560]
    ubfx x4, x10, #41, #16
    sub x5, x26, x6
    sub v16.4s, v16.4s, v28.4s
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v8.4s, v16.4s, v25.4s
    mls v8.4s, v0.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    str q4, [x25, #640]
    ldr q18, [x20, #368]
    ldr q24, [x19, #368]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x17, x17, x4
    str q27, [x25, #784]
    sub v17.4s, v17.4s, v26.4s
    srshl v1.4s, v17.4s, v30.4s
    ext v25.16b, v9.16b, v1.16b, #12
    str q6, [x25, #928]
    add v9.4s, v17.4s, v25.4s
    mls v9.4s, v1.4s, v31.4s
    ldr q19, [x20, #512]
    str q21, [x25, #1072]
    ldr q5, [x19, #512]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v18.4s, v18.4s, v24.4s
    srshl v2.4s, v18.4s, v30.4s
    ext v25.16b, v10.16b, v2.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    str q8, [x20, #80]
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #9
    add v10.4s, v18.4s, v25.4s
    mls v10.4s, v2.4s, v31.4s
    sub x5, x26, x6
    stp x7, x17, [x0, #48]
    ldp x7, x17, [x3, #64]
    adcs x7, x7, x4
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    add x10, x15, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x17, x17, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub v19.4s, v19.4s, v5.4s
    srshl v3.4s, v19.4s, v30.4s
    ext v25.16b, v11.16b, v3.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    ldr q16, [x19, #656]
    stp x7, x17, [x0, #64]
    ldp x7, x17, [x3, #80]
    ldr q24, [x20, #656]
    str q9, [x20, #224]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x26, x6
    sub v22.4s, v11.4s, v10.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v10.4s, v8.4s
    sub v20.4s, v11.4s, v9.4s
    sub v25.4s, v22.4s, v21.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    ldp x5, x26, [x28, #128]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #52
    str q10, [x20, #368]
    adcs x7, x7, x4
    sub v16.4s, v16.4s, v24.4s
    srshl v4.4s, v16.4s, v30.4s
    ext v29.16b, v12.16b, v4.16b, #12
    ldr q17, [x19, #800]
    ldr q24, [x20, #800]
    str q11, [x20, #512]
    add v16.4s, v16.4s, v29.4s
    mls v16.4s, v4.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q21, [x20, #1232]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    str q22, [x20, #1376]
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x17, x17, x4
    addp v8.4s, v8.4s, v16.4s
    str q23, [x20, #1520]
    sub x5, x26, x6
    str q20, [x20, #1664]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q25, [x20, #1808]
    ldr q18, [x19, #944]
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #38
    stp x7, x17, [x0, #80]
    ldp x7, x17, [x3, #96]
    adcs x7, x7, x4
    ldr q7, [x20, #944]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #144]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    sub v17.4s, v17.4s, v24.4s
    srshl v5.4s, v17.4s, v30.4s
    ext v25.16b, v13.16b, v5.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x17, x17, x4
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    sub x5, x26, x6
    stp x7, x17, [x0, #96]
    ldp x7, x17, [x3, #112]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v9.4s, v9.4s, v17.4s
    str q16, [x20, #656]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #160]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #24
    sub v18.4s, v18.4s, v7.4s
    srshl v6.4s, v18.4s, v30.4s
    ext v25.16b, v14.16b, v6.16b, #12
    adcs x7, x7, x4
    ldr q19, [x19, #1088]
    str q8, [x25, #80]
    ldr q24, [x20, #1088]
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v6.4s, v31.4s
    sub x5, x5, x6
    addp v10.4s, v10.4s, v18.4s
    add x6, x6, x12, lsl #1
    str q17, [x20, #800]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str q9, [x25, #224]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x17, x17, x4
    sub v19.4s, v19.4s, v24.4s
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #176]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp x7, x17, [x0, #112]
    ldp x7, x17, [x3, #128]
    adcs x7, x7, x4
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    str q18, [x20, #944]
    addp v11.4s, v11.4s, v19.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v17.4s, v16.4s
    sub v22.4s, v19.4s, v18.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x5, x26, [x28, #192]
    sub v23.4s, v18.4s, v16.4s
    sub v24.4s, v19.4s, v17.4s
    add x10, x13, x10, asr #57
    str q10, [x25, #368]
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #60
    adcs x17, x17, x4
    sub v28.4s, v9.4s, v8.4s
    str q19, [x20, #1088]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr q16, [x20, #96]
    ldr q27, [x19, #96]
    str q11, [x25, #512]
    sub v26.4s, v11.4s, v10.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #53
    sub v12.4s, v10.4s, v8.4s
    sub x5, x26, x6
    stp x7, x17, [x0, #128]
    ldp x7, x17, [x3, #144]
    adcs x7, x7, x4
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x20, #1952]
    ldr q17, [x20, #240]
    str q22, [x20, #2096]
    ldr q29, [x19, #240]
    str q23, [x20, #2240]
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x17, x17, x4
    sub v21.4s, v11.4s, v9.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #208]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    str q24, [x20, #2384]
    sub x5, x5, x6
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    add x6, x6, x12, lsl #1
    str q25, [x20, #2528]
    stp x7, x17, [x0, #144]
    ldp x7, x17, [x3, #160]
    adcs x7, x7, x4
    sub x8, x5, x11
    sub v16.4s, v16.4s, v27.4s
    srshl v8.4s, v16.4s, v30.4s
    ext v25.16b, v0.16b, v8.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    str q28, [x25, #656]
    sub x5, x26, x6
    ldr q18, [x20, #384]
    add v0.4s, v16.4s, v25.4s
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x19, #384]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #64]
    ldp x5, x26, [x28, #224]
    str q26, [x25, #800]
    sub v17.4s, v17.4s, v29.4s
    srshl v9.4s, v17.4s, v30.4s
    ext v25.16b, v1.16b, v9.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x17, x17, x4
    add v1.4s, v17.4s, v25.4s
    mls v1.4s, v9.4s, v31.4s
    str q12, [x25, #944]
    str q21, [x25, #1088]
    ldr q19, [x20, #528]
    ldr q20, [x19, #528]
    sub v18.4s, v18.4s, v24.4s
    srshl v10.4s, v18.4s, v30.4s
    ext v25.16b, v2.16b, v10.16b, #12
    str q0, [x20, #96]
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #25
    stp x7, x17, [x0, #160]
    ldp x7, x17, [x3, #176]
    adcs x7, x7, x4
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x26, x6
    sub v19.4s, v19.4s, v20.4s
    srshl v11.4s, v19.4s, v30.4s
    ext v25.16b, v3.16b, v11.16b, #12
    add x6, x6, x11, lsl #1
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x17, x17, x4
    sub x9, x5, x12
    str q1, [x20, #240]
    add v3.4s, v19.4s, v25.4s
    mls v3.4s, v11.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #240]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldr q16, [x19, #672]
    str x4, [x0, #696]
    ubfx x4, x10, #46, #11
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #11
    stp x7, x17, [x0, #176]
    ldp x7, x17, [x3, #192]
    adcs x7, x7, x4
    ldr q24, [x20, #672]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v21.4s, v1.4s, v0.4s
    sub x8, x5, x11
    sub v22.4s, v3.4s, v2.4s
    str x4, [x0, #704]
    ubfx x4, x10, #53, #4
    sub v23.4s, v2.4s, v0.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub v13.4s, v3.4s, v1.4s
    sub v25.4s, v22.4s, v21.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q2, [x20, #384]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #256]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #128]
    add x10, x13, x10, asr #57
    bfi x4, x10, #4, #57
    sub v16.4s, v16.4s, v24.4s
    srshl v12.4s, v16.4s, v30.4s
    ext v14.16b, v4.16b, v12.16b, #12
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #61
    ldr q17, [x19, #816]
    adcs x17, x17, x4
    ldr q24, [x20, #816]
    add v16.4s, v16.4s, v14.4s
    mls v16.4s, v12.4s, v31.4s
    str q3, [x20, #528]
    sub x5, x5, x6
    addp v0.4s, v0.4s, v16.4s
    add x6, x6, x12, lsl #1
    str q21, [x20, #1248]
    sub x8, x5, x11
    str q22, [x20, #1392]
    str q23, [x20, #1536]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    str q13, [x20, #1680]
    ldr q18, [x19, #960]
    str q25, [x20, #1824]
    sub x5, x26, x6
    ldr q15, [x20, #960]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v17.4s, v17.4s, v24.4s
    srshl v13.4s, v17.4s, v30.4s
    ext v25.16b, v5.16b, v13.16b, #12
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #54
    stp x7, x17, [x0, #192]
    ldp x7, x17, [x3, #208]
    adcs x7, x7, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #272]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x17, x17, x4
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    str q16, [x20, #672]
    addp v1.4s, v1.4s, v17.4s
    stp x7, x17, [x0, #208]
    ldp x7, x17, [x3, #224]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #288]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #192]
    sub v18.4s, v18.4s, v15.4s
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    ldr q19, [x19, #1104]
    add x10, x13, x10, asr #57
    str q0, [x25, #96]
    orr x4, x4, x10, lsl #40
    ldr q24, [x20, #1104]
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v14.4s, v31.4s
    adcs x7, x7, x4
    addp v2.4s, v2.4s, v18.4s
    str q17, [x20, #816]
    sub x5, x5, x6
    str q1, [x25, #240]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v19.4s, v24.4s
    srshl v15.4s, v19.4s, v30.4s
    ext v25.16b, v7.16b, v15.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x17, x17, x4
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v15.4s, v31.4s
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #26
    stp x7, x17, [x0, #224]
    ldp x7, x17, [x3, #240]
    adcs x7, x7, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #304]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    str q18, [x20, #960]
    sub x5, x5, x6
    addp v3.4s, v3.4s, v19.4s
    add x6, x6, x12, lsl #1
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x17, x17, x4
    sub x8, x5, x11
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    sub v21.4s, v17.4s, v16.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    stp x7, x17, [x0, #240]
    ldp x7, x17, [x3, #256]
    sub v22.4s, v19.4s, v18.4s
    str q2, [x25, #384]
    sub x5, x26, x6
    sub v23.4s, v18.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #320]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #256]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x7, x7, x4
    sub v27.4s, v1.4s, v0.4s
    str q19, [x20, #1104]
    ldr q16, [x20, #112]
    sub v28.4s, v3.4s, v2.4s
    ldr q26, [x19, #112]
    str q3, [x25, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v29.4s, v2.4s, v0.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x26, x6
    ldr q17, [x20, #256]
    str q21, [x20, #1968]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q20, [x19, #256]
    str q22, [x20, #2112]
    sub v21.4s, v3.4s, v1.4s
    str q23, [x20, #2256]
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    add x10, x14, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x17, x17, x4
    str q24, [x20, #2400]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #336]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    str q25, [x20, #2544]
    sub x5, x5, x6
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #55
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v26.4s
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    stp x7, x17, [x0, #256]
    ldp x7, x17, [x3, #272]
    adcs x7, x7, x4
    sub x8, x5, x11
    ldr q18, [x20, #400]
    str q27, [x25, #672]
    ldr q24, [x19, #400]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    add v8.4s, v16.4s, v25.4s
    mls v8.4s, v0.4s, v31.4s
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q28, [x25, #816]
    sub v17.4s, v17.4s, v20.4s
    srshl v1.4s, v17.4s, v30.4s
    ext v25.16b, v9.16b, v1.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #320]
    ldp x5, x26, [x28, #352]
    add x10, x13, x10, asr #57
    str q29, [x25, #960]
    add v9.4s, v17.4s, v25.4s
    mls v9.4s, v1.4s, v31.4s
    orr x4, x4, x10, lsl #48
    adcs x17, x17, x4
    ldr q19, [x20, #544]
    str q21, [x25, #1104]
    ldr q4, [x19, #544]
    sub v18.4s, v18.4s, v24.4s
    srshl v2.4s, v18.4s, v30.4s
    ext v25.16b, v10.16b, v2.16b, #12
    add v10.4s, v18.4s, v25.4s
    mls v10.4s, v2.4s, v31.4s
    str q8, [x20, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #41
    stp x7, x17, [x0, #272]
    ldp x7, x17, [x3, #288]
    adcs x7, x7, x4
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub v19.4s, v19.4s, v4.4s
    srshl v3.4s, v19.4s, v30.4s
    ext v25.16b, v11.16b, v3.16b, #12
    str q9, [x20, #256]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x17, x17, x4
    sub x9, x5, x12
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    ldr q16, [x19, #688]
    ldr q24, [x20, #688]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #368]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #27
    sub v21.4s, v9.4s, v8.4s
    stp x7, x17, [x0, #288]
    ldp x7, x17, [x3, #304]
    adcs x7, x7, x4
    sub v22.4s, v11.4s, v10.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v23.4s, v10.4s, v8.4s
    sub x8, x5, x11
    sub v5.4s, v11.4s, v9.4s
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    sub v25.4s, v22.4s, v21.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x26, x6
    str q10, [x20, #400]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #384]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #384]
    sub v16.4s, v16.4s, v24.4s
    srshl v4.4s, v16.4s, v30.4s
    ext v6.16b, v12.16b, v4.16b, #12
    add x10, x13, x10, asr #57
    ldr q17, [x19, #832]
    orr x4, x4, x10, lsl #20
    ldr q24, [x20, #832]
    adcs x17, x17, x4
    add v16.4s, v16.4s, v6.4s
    mls v16.4s, v4.4s, v31.4s
    str q11, [x20, #544]
    addp v8.4s, v8.4s, v16.4s
    str q21, [x20, #1264]
    str q22, [x20, #1408]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x20, #1552]
    sub x8, x5, x11
    str q5, [x20, #1696]
    ldr q18, [x19, #976]
    str q25, [x20, #1840]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    ldr q7, [x20, #976]
    sub v17.4s, v17.4s, v24.4s
    srshl v5.4s, v17.4s, v30.4s
    ext v25.16b, v13.16b, v5.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    stp x7, x17, [x0, #304]
    ldp x7, x17, [x3, #320]
    adcs x7, x7, x4
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #400]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x17, x17, x4
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q16, [x20, #688]
    addp v9.4s, v9.4s, v17.4s
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    stp x7, x17, [x0, #320]
    ldp x7, x17, [x3, #336]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q19, [x19, #1120]
    sub v18.4s, v18.4s, v7.4s
    srshl v6.4s, v18.4s, v30.4s
    ext v25.16b, v14.16b, v6.16b, #12
    str q8, [x25, #112]
    ldr q24, [x20, #1120]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #448]
    ldp x5, x26, [x28, #416]
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v6.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x7, x7, x4
    addp v10.4s, v10.4s, v18.4s
    str q17, [x20, #832]
    str q9, [x25, #256]
    sub v19.4s, v19.4s, v24.4s
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x17, x17, x4
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v7.4s, v31.4s
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q18, [x20, #976]
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #42
    stp x7, x17, [x0, #336]
    ldp x7, x17, [x3, #352]
    adcs x7, x7, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    addp v11.4s, v11.4s, v19.4s
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    add x28, x29, #416
    ldp x5, x26, [x28, #0]
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x17, x17, x4
    sub x5, x5, x6
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x8, x5, x11
    str q10, [x25, #400]
    sub v23.4s, v18.4s, v16.4s
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    stp x7, x17, [x0, #352]
    ldp x7, x17, [x3, #368]
    sub v24.4s, v19.4s, v17.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    sub x5, x26, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #32]
    ldp x5, x26, [x28, #16]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v26.4s, v9.4s, v8.4s
    str q19, [x20, #1120]
    adcs x7, x7, x4
    sub v27.4s, v11.4s, v10.4s
    ldr q16, [x20, #128]
    str q11, [x25, #544]
    ldr q28, [x19, #128]
    sub v20.4s, v10.4s, v8.4s
    add x1, x1, #512
    sub x5, x5, x6
    str q21, [x20, #1984]
    add x6, x6, x12, lsl #1
    ldr q17, [x20, #272]
    sub x8, x5, x11
    str q22, [x20, #2128]
    ldr q29, [x19, #272]
    str q23, [x20, #2272]
    sub v21.4s, v11.4s, v9.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    str q24, [x20, #2416]
    str q25, [x20, #2560]
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x17, x17, x4
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #14
    str q26, [x25, #688]
    stp x7, x17, [x0, #368]
    ldp x7, x17, [x3, #384]
    adcs x7, x7, x4
    sub v16.4s, v16.4s, v28.4s
    srshl v8.4s, v16.4s, v30.4s
    ext v25.16b, v0.16b, v8.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #32]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    ldr q18, [x20, #416]
    ldr q24, [x19, #416]
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x17, x17, x4
    add v0.4s, v16.4s, v25.4s
    mls v0.4s, v8.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q27, [x25, #832]
    str x4, [x0, #904]
    mov x4, #0
    stp x7, x17, [x0, #384]
    ldp x7, x17, [x3, #400]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    sub v17.4s, v17.4s, v29.4s
    srshl v9.4s, v17.4s, v30.4s
    ext v25.16b, v1.16b, v9.16b, #12
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    str q20, [x25, #976]
    sub x9, x5, x12
    ldr q19, [x20, #560]
    add v1.4s, v17.4s, v25.4s
    mls v1.4s, v9.4s, v31.4s
    ldr q12, [x19, #560]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #48]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    str q21, [x25, #1120]
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    sub v18.4s, v18.4s, v24.4s
    srshl v10.4s, v18.4s, v30.4s
    ext v25.16b, v2.16b, v10.16b, #12
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x7, x7, x4
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    str q0, [x20, #128]
    sub v19.4s, v19.4s, v12.4s
    srshl v11.4s, v19.4s, v30.4s
    ext v25.16b, v3.16b, v11.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x20, #272]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    add v3.4s, v19.4s, v25.4s
    mls v3.4s, v11.4s, v31.4s
    ldr q16, [x19, #704]
    sub x5, x26, x6
    ldr q24, [x20, #704]
    add x6, x6, x11, lsl #1
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x17, x17, x4
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    sub v22.4s, v3.4s, v2.4s
    sub v23.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #64]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    sub v13.4s, v3.4s, v1.4s
    stp x7, x17, [x0, #400]
    ldp x7, x17, [x3, #416]
    adcs x7, x7, x4
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q2, [x20, #416]
    sub x8, x5, x11
    str x4, [x0, #928]
    ubfx x4, x10, #21, #36
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q17, [x19, #848]
    sub v16.4s, v16.4s, v24.4s
    srshl v12.4s, v16.4s, v30.4s
    ext v14.16b, v4.16b, v12.16b, #12
    ldr q24, [x20, #848]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    ldp x5, x26, [x28, #80]
    add v16.4s, v16.4s, v14.4s
    mls v16.4s, v12.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    str q3, [x20, #560]
    adcs x17, x17, x4
    addp v0.4s, v0.4s, v16.4s
    str q21, [x20, #1280]
    str q22, [x20, #1424]
    str q23, [x20, #1568]
    str q13, [x20, #1712]
    str q25, [x20, #1856]
    ldr q18, [x19, #992]
    ldr q15, [x20, #992]
    sub v17.4s, v17.4s, v24.4s
    srshl v13.4s, v17.4s, v30.4s
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v13.4s, v31.4s
    sub x5, x26, x6
    stp x7, x17, [x0, #416]
    ldp x7, x17, [x3, #432]
    adcs x7, x7, x4
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q16, [x20, #704]
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x17, x17, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #96]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #192]
    addp v1.4s, v1.4s, v17.4s
    sub x5, x5, x6
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    add x6, x6, x12, lsl #1
    stp x7, x17, [x0, #432]
    ldp x7, x17, [x3, #448]
    adcs x7, x7, x4
    sub x8, x5, x11
    ldr q19, [x19, #1136]
    str q0, [x25, #128]
    ldr q24, [x20, #1136]
    sub v18.4s, v18.4s, v15.4s
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    str x4, [x0, #960]
    ubfx x4, x10, #49, #8
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v18.4s, v18.4s, v25.4s
    mls v18.4s, v14.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #112]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #8
    addp v2.4s, v2.4s, v18.4s
    adcs x17, x17, x4
    str q17, [x20, #848]
    sub v19.4s, v19.4s, v24.4s
    srshl v15.4s, v19.4s, v30.4s
    ext v25.16b, v7.16b, v15.16b, #12
    str q1, [x25, #272]
    sub x5, x5, x6
    add v19.4s, v19.4s, v25.4s
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    sub x5, x26, x6
    str q18, [x20, #992]
    add x6, x6, x11, lsl #1
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub x9, x5, x12
    addp v3.4s, v3.4s, v19.4s
    stp x7, x17, [x0, #448]
    ldp x7, x17, [x3, #464]
    adcs x7, x7, x4
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldp x5, x26, [x28, #128]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    str q2, [x25, #416]
    sub v21.4s, v17.4s, v16.4s
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x17, x17, x4
    sub v23.4s, v18.4s, v16.4s
    sub x8, x5, x11
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    stp x7, x17, [x0, #464]
    ldp x7, x17, [x3, #480]
    mov x6, xzr
    sub x5, x26, x6
    add x6, x6, x11, lsl #1
    mov x12, xzr
    sub x9, x5, x12
    sub v26.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q19, [x20, #1136]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v28.4s, v3.4s, v2.4s
    adcs x7, x7, x4
    str q3, [x25, #560]
    sub v8.4s, v2.4s, v0.4s
    str q21, [x20, #2000]
    sub v21.4s, v3.4s, v1.4s
    str q22, [x20, #2144]
    str q23, [x20, #2288]
    str q24, [x20, #2432]
    str q25, [x20, #2576]
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x17, x17, x4
    str q26, [x25, #704]
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    stp x7, x17, [x0, #480]
    ldp x7, x17, [x3, #496]
    adcs x7, x7, x4
    str q28, [x25, #848]
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x17, x17, x4
    adc x1, x24, xzr
    str x4, [x0, #1016]
    str q8, [x25, #992]
    stp x7, x17, [x0, #496]
    str q21, [x25, #1136]
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
